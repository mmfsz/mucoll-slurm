#!/bin/bash
# bib_digireco.sh <SIM_FILE> <FIRST> <NEV> <OUT_DIR> <BIB_N> <SEED> [options]
#
# DIGI + RECO of NEV events of an existing sim file, starting at entry FIRST, with
# BIB_N beam-induced-background files per beam overlaid at DIGI (1666 = 100 % BIB;
# 0 = no overlay, the no-BIB twin of the same events). SIM is reused untouched — BIB
# enters only at digitisation, so every BIB event has a no-BIB twin.
#
# With --reco-only, SIM_FILE is instead a digi file written by --digi-only, BIB_N only
# decides whether the hit collections are dropped, and SEED is unused.
#
# Options:
#   --split            run digi_steer.py then reco_steer.py (per-stage timing and
#                      memory, for benchmarking); default is the single-process
#                      digi_reco_steer.py, which never writes the ~1 GB/event digi file
#   --keep-digi        with --split, also keep the digi file (saved as soon as DIGI
#                      succeeds, so a failed RECO can be redone from it with --reco-only)
#   --digi-only        run digi_steer.py only and keep the digi file (no RECO)
#   --reco-only        run reco_steer.py only, on a digi file from --digi-only
#   --keep-hits        keep the hit collections in the reco output (--keepEverything)
#   --calo-coning      --doCaloConing (truth cone, 0.6 rad, before the BIB selection)
#   --tracker-coning   --doTrackerConing (truth helix cones, 30 mm)
#   --tagveto-coning   calorimeter coning as --calo-coning, but without cones around the
#                      hard-process tag muons/neutrinos (steering/*_tagveto.py + k4ext)
#   --pandora-calib DIR  Pandora theta-energy calibration in RECO, from the
#                      ecal_/hadronic_theta_energy_calib.json tables in DIR
#                      (--pandoraCalibration + MinCleanHitEnergy 1e9; see
#                      calibration/*/README.md). Without it RECO is the v3.3 default
#
# Each k4run is wrapped to print a "STAGE <name> wall_s=… maxrss_gb=… rc=…" line,
# which scripts/bib_bench_summary.py parses. Run inside the container. Output:
#   <OUT_DIR>/reco_output_e<FIRST>.edm4hep.root   (moved in only after its event count checks out)
#   <OUT_DIR>/digi_output_e<FIRST>.edm4hep.root   (--digi-only, same check)
set -e

SIM=$1; FIRST=$2; NEV=$3; OUT_DIR=$4; BIB_N=$5; SEED=$6
shift 6 || { echo "usage: $0 SIM FIRST NEV OUT_DIR BIB_N SEED [options]" >&2; exit 2; }
SPLIT=0; KEEP_DIGI=0; DIGI_ONLY=0; RECO_ONLY=0; KEEP_HITS=0; TAGVETO=0; CONING=(); RECO_CONING=()
CALIB_DIR=""
while [ $# -gt 0 ]; do
    case $1 in
        --pandora-calib) CALIB_DIR=$2; shift ;;
        --split) SPLIT=1 ;;
        --keep-digi) KEEP_DIGI=1 ;;
        --digi-only) DIGI_ONLY=1 ;;
        --reco-only) RECO_ONLY=1 ;;
        --keep-hits) KEEP_HITS=1 ;;
        --calo-coning) CONING+=(--doCaloConing) ;;
        --tagveto-coning) TAGVETO=1; CONING+=(--doCaloConing) ;;
        --tracker-coning) CONING+=(--doTrackerConing); RECO_CONING+=(--doTrackerConing) ;;
        *) echo "ERROR: unknown option $1" >&2; exit 2 ;;
    esac
    shift
done
[ -f "$SIM" ] || { echo "ERROR: no such sim file: $SIM" >&2; exit 2; }
[ $((SPLIT + DIGI_ONLY + RECO_ONLY)) -le 1 ] || { echo "ERROR: --split, --digi-only and --reco-only exclude each other" >&2; exit 2; }

SCRIPT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
BENCH="${MUCOLL_BENCHMARKS:-$(dirname "$SCRIPT_DIR")/mucoll-benchmarks-v3.3}"
GEO="${MUCOLL_GEOMETRY:-MAIA_v0}"
BIB_DIR="${MUCOLL_BIB:-/blue/avery/share/mucol/bib/BIB_v9}"
CPUS="${SLURM_CPUS_PER_TASK:-1}"

source "$SCRIPT_DIR/lib/env.sh"
source "$BENCH/setup_config.sh" "$BENCH" "$GEO" >/dev/null
CONFIG="$MUCOLL_CONFIG/$MUCOLL_CONFIG_NAME"
DIGI_STEER="$CONFIG/digi_steer.py"; DIGIRECO_STEER="$CONFIG/digi_reco_steer.py"
if [ "$TAGVETO" = 1 ]; then
    source "$SCRIPT_DIR/k4ext/env.sh" || exit 2
    DIGI_STEER="$SCRIPT_DIR/steering/digi_steer_tagveto.py"
    DIGIRECO_STEER="$SCRIPT_DIR/steering/digi_reco_steer_tagveto.py"
fi

# Overlay arguments. The overlay globs *.root in each directory and draws BIB_N
# distinct files per beam per event, seeded by (RandSeed, event number, run number);
# event numbers repeat across sim files, so SEED must differ between jobs.
OVERLAY=()
if [ "$BIB_N" -gt 0 ]; then
    for beam in sim_mp sim_mm; do
        n=$(find "$BIB_DIR/$beam" -maxdepth 1 -name '*.root' | wc -l)
        [ "$n" -ge "$BIB_N" ] || { echo "ERROR: $BIB_DIR/$beam has $n files, need >= $BIB_N" >&2; exit 2; }
    done
    OVERLAY=(--doOverlayFull --OverlayFullNumberBackground "$BIB_N"
             --OverlayFullPathToMuPlus "$BIB_DIR/sim_mp/"
             --OverlayFullPathToMuMinus "$BIB_DIR/sim_mm/")
fi
# In RECO --doOverlayFull only drops the hit collections from the output (they are
# >1 GB/event with BIB); --keepEverything keeps them.
SLIM=()
[ "$BIB_N" -gt 0 ] && SLIM=(--doOverlayFull)
[ "$KEEP_HITS" = 1 ] && SLIM+=(--keepEverything)

# Pandora theta-energy calibration (RECO only). MAIAConfig sends each table to its
# branch by metadata.energy_basis and sets the constants it was trained with; the
# tables also need Pandora's cluster hit cleaning off, which MAIAConfig does not set.
CALIB=()
if [ -n "$CALIB_DIR" ]; then
    for t in ecal hadronic; do
        [ -f "$CALIB_DIR/${t}_theta_energy_calib.json" ] || { echo "ERROR: no $CALIB_DIR/${t}_theta_energy_calib.json" >&2; exit 2; }
    done
    CALIB=(--pandoraCalibration "$CALIB_DIR/ecal_theta_energy_calib.json,$CALIB_DIR/hadronic_theta_energy_calib.json"
           --PandoraPFANew.MinCleanHitEnergy 1e9)
fi

# Same scratch logic as redo_digireco.sh (HPG's /scratch/local/$SLURM_JOB_ID is not
# writable; /tmp is a large node-local disk).
base=/tmp
[ -n "${SLURM_TMPDIR:-}" ] && [ -w "${SLURM_TMPDIR:-}" ] && base="$SLURM_TMPDIR"
[ -n "${SLURM_JOB_ID:-}" ] && [ -w "/scratch/local/$SLURM_JOB_ID" ] && base="/scratch/local/$SLURM_JOB_ID"
WORK="$base/bib_${SLURM_JOB_ID:-local}_$$"
mkdir -p "$WORK"
cd "$WORK"
trap 'cd /; rm -rf "$WORK"' EXIT
# MAIAConfig keeps its calibration-patched Pandora XML (mkstemp in $TMPDIR) after the
# job and prints what it changed; keep it in $WORK so it goes with the job.
[ ${#CALIB[@]} -gt 0 ] && export TMPDIR="$WORK"

# Run a command, then report its wall time and the peak RSS of its process tree.
stage() {
    local name=$1; shift
    python3 - "$name" "$@" <<'EOF'
import resource, subprocess, sys, time
name, cmd = sys.argv[1], sys.argv[2:]
t0 = time.time()
rc = subprocess.call(cmd)
rss = resource.getrusage(resource.RUSAGE_CHILDREN).ru_maxrss / 1024**2  # kB -> GB
print(f"STAGE {name} wall_s={time.time() - t0:.0f} maxrss_gb={rss:.2f} rc={rc}", flush=True)
sys.exit(rc)
EOF
}

COMMON=(-n "$NEV" --IOSvc.FirstEventEntry "$FIRST")
# Number of events in an EDM4hep file (empty if unreadable).
nevents() {
    python3 -c "
from podio.reading import get_reader
print(len(get_reader('$1').get('events')))" 2>/dev/null
}

echo "=== bib_digireco: $SIM entries [$FIRST, $((FIRST + NEV))) BIB_N=$BIB_N seed=$SEED" \
     "split=$SPLIT digi_only=$DIGI_ONLY reco_only=$RECO_ONLY coning=[${CONING[*]}] tagveto=$TAGVETO" \
     "pandora_calib=${CALIB_DIR:-off} cpus=$CPUS host=$(hostname) ==="
if [ "$DIGI_ONLY" = 1 ]; then
    stage digi k4run "$DIGI_STEER" "${COMMON[@]}" --RandSeed "$SEED" \
        "${OVERLAY[@]}" "${CONING[@]}" \
        --inputFiles "$SIM" --outputFile digi.edm4hep.root --histoFile digi_histos.root
    echo "STAGE_SIZE digi_mb=$(( $(stat -c %s digi.edm4hep.root) / 1048576 ))"
    n=$(nevents "$WORK/digi.edm4hep.root")
    echo "  digi: $n events"
    [ "$n" = "$NEV" ] || { echo "ERROR: digi has $n events, expected $NEV" >&2; exit 3; }
    mkdir -p "$OUT_DIR"
    mv digi.edm4hep.root "$OUT_DIR/digi_output_e${FIRST}.edm4hep.root"
    echo "Wrote $OUT_DIR/digi_output_e${FIRST}.edm4hep.root"
    exit 0
elif [ "$RECO_ONLY" = 1 ]; then
    # See the --split branch for the TTreeCache. The digi file holds only its own NEV
    # events, so RECO starts at entry 0; FIRST only names the output.
    echo "TTreeCache.Size: 0" > .rootrc
    stage reco k4run "$CONFIG/reco_steer.py" -n "$NEV" \
        "${SLIM[@]}" "${RECO_CONING[@]}" "${CALIB[@]}" --TrackingThreads "$CPUS" \
        --inputFiles "$SIM" --outputFile reco.edm4hep.root --histoFile reco_histos.root
elif [ "$SPLIT" = 1 ]; then
    stage digi k4run "$DIGI_STEER" "${COMMON[@]}" --RandSeed "$SEED" \
        "${OVERLAY[@]}" "${CONING[@]}" \
        --inputFiles "$SIM" --outputFile digi.edm4hep.root --histoFile digi_histos.root
    echo "STAGE_SIZE digi_mb=$(( $(stat -c %s digi.edm4hep.root) / 1048576 ))"
    if [ "$KEEP_DIGI" = 1 ]; then
        n=$(nevents "$WORK/digi.edm4hep.root")
        echo "  digi: $n events"
        [ "$n" = "$NEV" ] || { echo "ERROR: digi has $n events, expected $NEV" >&2; exit 3; }
        # Copied under a hidden name and renamed, so a partial copy is never taken for output.
        mkdir -p "$OUT_DIR"
        cp digi.edm4hep.root "$OUT_DIR/.digi_output_e${FIRST}.tmp"
        mv "$OUT_DIR/.digi_output_e${FIRST}.tmp" "$OUT_DIR/digi_output_e${FIRST}.edm4hep.root"
        echo "Wrote $OUT_DIR/digi_output_e${FIRST}.edm4hep.root"
    fi
    # A 100 % BIB digi event is ~2.3 GB compressed. ROOT sizes its default TTreeCache to
    # the entry, overflows a 32-bit int and throws std::bad_alloc on the first read, so
    # turn the cache off for RECO (ROOT reads ./.rootrc; we are in $WORK).
    echo "TTreeCache.Size: 0" > .rootrc
    # The digi file holds only the NEV processed events, so RECO starts at entry 0.
    stage reco k4run "$CONFIG/reco_steer.py" -n "$NEV" "${SLIM[@]}" "${RECO_CONING[@]}" \
        "${CALIB[@]}" --TrackingThreads "$CPUS" \
        --inputFiles digi.edm4hep.root --outputFile reco.edm4hep.root --histoFile reco_histos.root
else
    stage digireco k4run "$DIGIRECO_STEER" "${COMMON[@]}" --RandSeed "$SEED" \
        "${OVERLAY[@]}" "${SLIM[@]}" "${CONING[@]}" "${CALIB[@]}" --TrackingThreads "$CPUS" \
        --inputFiles "$SIM" --outputFile reco.edm4hep.root --histoFile reco_histos.root
fi
echo "STAGE_SIZE reco_mb=$(( $(stat -c %s reco.edm4hep.root) / 1048576 ))"

n=$(nevents "$WORK/reco.edm4hep.root")
echo "  reco: $n events"
[ "$n" = "$NEV" ] || { echo "ERROR: reco has $n events, expected $NEV" >&2; exit 3; }

mkdir -p "$OUT_DIR"
mv reco.edm4hep.root "$OUT_DIR/reco_output_e${FIRST}.edm4hep.root"
echo "Wrote $OUT_DIR/reco_output_e${FIRST}.edm4hep.root"
