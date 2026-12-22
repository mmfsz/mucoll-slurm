# Production log

Auto-appended by `submit.py` and `make_gridpack.py`. Each entry pins the git commit
that generated the jobs, their SLURM ids, and their output directories — so you can
`git checkout <sha>` to recover the exact code. Output dirs are relative to the
`muoncollider/` parent (`output/gridpacks/<gp>/`, `output/batch/<sample>/`).

**Container image** (all entries below): `ghcr.io/muoncollidersoft/mucoll-sim-ubuntu24:main` (build 2026-02-19); `mucoll-sim.sif` sha256 `77246efe33b18bba6e0ac6babe2d03241660b586639c41cac135db4b0239e97d`.

---

## 2026-06-15 — gridpacks + ZH/VBF hadronic batch (backfilled by hand)
- commit: `90333296150f4aa2223730a77587baf4b7ba5679` (generating code; the tree was
  dirty at submit time and committed as this SHA immediately after — physics-generating
  files are identical. Not pushed to remote yet.)
- settings: harmonized cuts (boson/quark |eta|<2.3); integration `5:50000:"gw", 10:100000`;
  100 jobs x 50 events = 5k events per sample.
- gridpacks (jobid -> output dir):
  - `ZH_bbbb_lhe`: 34744628 -> `output/gridpacks/mumu_ZH_bbbb_lhe_10TeV/`
  - `ZH_bbbb_whizard`: 34744629 -> `output/gridpacks/mumu_ZH_bbbb_whizard_10TeV/`
  - `vbfZ` (shared by both vbfZ_qq productions): 34744630 -> `output/gridpacks/mumu_vbfZ_pt500_10TeV/`
  - `nunuqq_Zmass_pt250`: 34744632 -> `output/gridpacks/mumu_nunuqq_Zmass_pt250_10TeV/`
  - `lnuqq_Wmass_pt250`: 34744633 -> `output/gridpacks/mumu_lnuqq_Wmass_pt250_10TeV/`
  - `nunubb_Hmass_pt250`: 34744634 -> `output/gridpacks/mumu_nunubb_Hmass_pt250_10TeV/`
- production (jobid range, afterok dependency -> output dir):
  - `ZH_bbbb_lhe`: 34744635-34744734, afterok:34744628 -> `output/batch/ZH_bbbb_lhe/`
  - `ZH_bbbb_whizard`: 34744735-34744842, afterok:34744629 -> `output/batch/ZH_bbbb_whizard/`
  - `vbfZ_qq_pt500_whizard`: 34744843-34744942, afterok:34744630 -> `output/batch/vbfZ_qq_pt500_whizard/`
  - `nunuqq_Zmass_pt250`: 34744943-34745042, afterok:34744632 -> `output/batch/nunuqq_Zmass_pt250/`
  - `vbfZ_qq_pt500_pythia`: 34745043-34745145, afterok:34744630 -> `output/batch/vbfZ_qq_pt500_pythia/`
  - `lnuqq_Wmass_pt250`: 34745146-34745245, afterok:34744633 -> `output/batch/lnuqq_Wmass_pt250/`
  - `nunubb_Hmass_pt250`: 34745246-34745361, afterok:34744634 -> `output/batch/nunubb_Hmass_pt250/`

## 2026-06-15 17:33:26 — submit.py production
- commit: `3da846af8cc1bf12ba4a7e2fab1210e1d70fd99a` (clean)
- params: `-n 100 -e 50`  (output base `/blue/avery/m.mazza/projects/muoncollider/output/batch`)
- production:
  - `vbfZ_qq_pt500_lhe`: 100 jobs (ids 34747550–34747662) → `output/batch/vbfZ_qq_pt500_lhe/`

## 2026-06-16 09:01:01 — submit.py production
- commit: `3f1327e0d3127d858ce1acb317edc195d8cc66c7` (clean)
- params: `-n 100 -e 50 --qos avery-b`  (output base `/blue/avery/m.mazza/projects/muoncollider/output/batch`)
- production:
  - `ZH_bbbb_whizard`: 100 jobs (ids 34813808–34814060) → `output/batch/ZH_bbbb_whizard/`

## 2026-06-16 10:03:14 — submit.py production
- commit: `9e0e572cf4a4fd3c63d79782eee548074949ec88` (clean; only the uncommitted file was this log, since committed)
- params: `-n 100 -e 50 --qos avery-b`  (output base `/blue/avery/m.mazza/projects/muoncollider/output/batch`)
- production:
  - `ZH_bbbb_whizard`: 100 jobs (ids 34818147–34818246) → `output/batch/ZH_bbbb_whizard/`

## 2026-06-16 10:10:08 — submit.py production
- commit: `70ed209511ad77a35dd874e486d87373689226f7` (clean)
- params: `-n 1 -e 50 --qos avery-b`  (output base `/blue/avery/m.mazza/projects/muoncollider/output/batch`)
- production:
  - `ZH_bbbb_lhe`: 21 jobs (ids 34818819–34818839) → `output/batch/ZH_bbbb_lhe/`

## 2026-06-16 10:10:08 — submit.py production
- commit: `70ed209511ad77a35dd874e486d87373689226f7` (clean)
- params: `-n 1 -e 50 --qos avery-b`  (output base `/blue/avery/m.mazza/projects/muoncollider/output/batch`)
- production:
  - `vbfZ_qq_pt500_whizard`: 2 jobs (ids 34818840–34818841) → `output/batch/vbfZ_qq_pt500_whizard/`

## 2026-06-16 11:46:21 — make_gridpack.py
- commit: `397790a2b4072c0ad44f7e3a0f9bad9a7e707906` (DIRTY — SHA does NOT capture the exact code)
- gridpacks:
  - `vbfW`: jobid 34823027 → `output/gridpacks/mumu_vbfW_pt500_10TeV/`
    (COMPLETED in 2m23s; wrote `vbfw.m1.vg` [W+], `vbfw.m2.vg` [W-].)

## 2026-06-16 — vbfW_qq_pt500_lhe smoke test — NO production (STOPPED, inefficient gen)
- New sample `vbfW_qq_pt500_lhe` (card `mumu_vbfW_qq_pt500_lhe_10TeV.sin`), the
  charged-current LHE analog of `vbfZ_qq_pt500_lhe`. Card + samples.conf row + README
  added, gridpack built (above) — but **NOT submitted to production.**
- Smoke (`scripts/smoke_gen.sh vbfW_qq_pt500_lhe`, 5 and 50 events): Whizard
  **actual unweighting efficiency = 0.00 %** (vs `vbfZ_qq_pt500_lhe` = 6.10 % under the
  same recipe). The W+ component (`vbfw_i1`) integrates fine (Eff ~6-9 %, ~40 min/10k
  events), but the W- component (`vbfw_i2`) has a pathological VAMP iteration (a 178 %
  iteration with 56 % error spikes the weight ceiling) → integration Eff collapses to
  0.00 and the time estimate balloons to ~5h51m/10k events. Same failure mode as the
  inclusive `lnuqq_Wmass_pt250` (0.00 %, ~8 h/50 ev) that this sample was meant to fix.
- HepMC content is physically correct (LHE_DECAY applied: W→u/d/s/c quarks → gluons,
  pions, kaons; no leptonic W decays), so the mechanics work — the blocker is purely
  unweighting efficiency, NOT a wiring bug.
- Per the submit-only-if-efficient rule, production was **not** launched. Needs a fix
  (e.g. tuning the W- integration / phase-space mapping, more `gw` warmup, or capping the
  weight) before any `submit.py -s vbfW_qq_pt500_lhe`.

## 2026-06-16 12:07:54 — make_gridpack.py
- commit: `fc17a59bb26938ca879ae5dc83c5fbb7094d7b30` (DIRTY — SHA does NOT capture the exact code)
- gridpacks:
  - `lnuqq_Wmass_pt250`: jobid 34825174 → `output/gridpacks/mumu_lnuqq_Wmass_pt250_10TeV/`
  - `vbfW`: jobid 34825175 → `output/gridpacks/mumu_vbfW_pt500_10TeV/`

## 2026-06-16 16:36:39 — submit.py production
- commit: `da6452583d5ff9c0234cb68371538f17839b7d59` (clean)
- params: `-n 100 -e 50 --qos avery-b`  (output base `/blue/avery/m.mazza/projects/muoncollider/output/batch`)
- production:
  - `lnuqq_Wmass_pt250`: 100 jobs (ids 34862645–34862744) → `output/batch/lnuqq_Wmass_pt250/`

## 2026-06-16 16:36:41 — submit.py production
- commit: `da6452583d5ff9c0234cb68371538f17839b7d59` (clean)
- params: `-n 100 -e 50 --qos avery-b`  (output base `/blue/avery/m.mazza/projects/muoncollider/output/batch`)
- production:
  - `vbfW_qq_pt500_lhe`: 100 jobs (ids 34862745–34862844) → `output/batch/vbfW_qq_pt500_lhe/`

## 2026-06-16 16:47:11 — submit.py production
- commit: `634be6f8ffe681f91cfef89505300cb93b4dc059` (clean)
- params: `--indices [2, 3, 4, 5, 6, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 94, 95, 96] -e 50 --qos avery-b`  (output base `/blue/avery/m.mazza/projects/muoncollider/output/batch`)
- production:
  - `ZH_bbbb_whizard`: 48 jobs (ids 34864082–34864129) → `output/batch/ZH_bbbb_whizard/`

## 2026-06-16 16:48:08 — submit.py production
- commit: `494ebdabe06a05670744527e01ab33e30b2bc851` (clean)
- params: `--indices [29, 43, 59, 61, 65, 66, 67, 68, 70, 71, 81, 82, 83, 85, 86, 87] -e 50 --qos avery-b`  (output base `/blue/avery/m.mazza/projects/muoncollider/output/batch`)
- production:
  - `ZH_bbbb_lhe`: 16 jobs (ids 34864185–34864200) → `output/batch/ZH_bbbb_lhe/`

## 2026-06-16 16:54:04 — make_gridpack.py
- commit: `26cd8094b542b91d75c2e8ef7d4a909a37273e57` (DIRTY — SHA does NOT capture the exact code)
- gridpacks:
  - `vbfH`: jobid 34864864 → `output/gridpacks/mumu_vbfH_pt500_10TeV/`

## 2026-06-16 16:55:17 — submit.py production
- commit: `658142c2614dd26a403eceef4e5f74cef6a4a5fa` (clean)
- params: `-n 100 -e 50 --qos avery-b --after 34864864`  (output base `/blue/avery/m.mazza/projects/muoncollider/output/batch`)
- production:
  - `vbfH_bb_pt500_lhe`: 100 jobs (ids 34864943–34865042, afterok:34864864) → `output/batch/vbfH_bb_pt500_lhe/`

## 2026-06-17 17:26:53 — submit.py production
- commit: `e8594adf57de8741756d6e84299b0ccdf260e3c8` (DIRTY — SHA does NOT capture the exact code)
- params: `-n 20 -e 50 --qos avery-b`  (output base `/blue/avery/m.mazza/projects/muoncollider/output/batch`)
- production:
  - `ZH_bbbb_pythia`: 20 jobs (ids 35011004–35011023) → `output/batch/ZH_bbbb_pythia/`

## 2026-06-17 19:03:38 — make_gridpack.py
- commit: `cb3724fde5669d27392d3e00f6ce064175dfa275` (DIRTY — SHA does NOT capture the exact code)
- gridpacks:
  - `vbfW`: jobid 35021768 → `output/gridpacks/mumu_vbfW_pt500_10TeV/`

## 2026-06-17 19:09:03 — submit.py production
- commit: `cb3724fde5669d27392d3e00f6ce064175dfa275` (DIRTY — SHA does NOT capture the exact code)
- params: `-n 100 -e 50 --qos avery-b`  (output base `/blue/avery/m.mazza/projects/muoncollider/output/batch`)
- production:
  - `vbfW_qq_pt500_lhe`: 100 jobs (ids 35022139–35022238) → `output/batch/vbfW_qq_pt500_lhe/`

## 2026-06-30 — Whizard cut-syntax bug (Pt/Eta comma vs colon): samples carry the wrong fiducial cut → flagged for regen
**No jobs submitted here — this is a bookkeeping entry.** NOTE: this bug does **not** invalidate
any study *conclusion* — the authors confirmed the findings, and the cut is a
selection/efficiency effect. Only the event *samples* carry the wrong fiducial region.

The Whizard authors confirmed a cut-syntax bug in our cards (manual §5.2.6): for `Pt` and
`Eta`, a **comma** `[a, b]` gives the observable of the *combined a+b system*, while a
**colon** `[a:b]` gives it *per particle*. Our per-particle acceptance cuts used the comma
form, so e.g. `all Pt > 250 GeV [any_q, any_Q]` cut on the qq̄-system pT (≈ Z pT) instead of
each jet's pT. Authors confirmed this shifts selection efficiency by **up to an order of
magnitude** (it does NOT cause the BR bias or the ZH colour-reconnection shoulder — those are
separate, genuine Whizard issues they are fixing). Invariant-mass (`M`) cuts and single-particle
brackets (`[Z]`,`[H]`,`[Wpm]`) were always correct. Full write-up:
`studies/generators_validation_conejets/RESULTS.md` → "Whizard author correspondence & cut-syntax bug".

- **Card fix applied** in `cards/` (34 files, production + gridpack): every `Pt`/`Eta` comma
  bracket → colon; all `M` cuts left as comma. **UNCOMMITTED in mucoll-slurm at time of writing**
  — commit before regenerating so the SHA below can be filled in.
- **Frozen buggy cards** (as sent to the authors):
  `studies/generators_validation_conejets/whizard_report_cards_buggy/` (README carries a warning).

**Tier A — samples selected with the buggy cut → regenerate for the intended fiducial region**
(the study *conclusions* still hold; this is about the acceptance, not the verdict). Two sub-cases:
- `*_pt250` samples: the cut change is *real* — it was cutting on the qq̄/system pT, so the
  intended "each jet pT > 250 GeV" boosted region was never actually applied. Regenerate.
- `ZH_bbbb_*`: the `[Z, H]` η cut was essentially *inert* (back-to-back ZH ⇒ system η ≈ 0, cut
  passes everything), so these are valid full-acceptance samples and the CR conclusion is
  unaffected. Regenerate only to impose the correct per-boson |η|<2.3 fiducial cut.

Existing output renamed with suffix `.BUGGY_CUT_20260630`:
  - batch: `nunuqq_Zmass_pt250`, `nunubb_Hmass_pt250`, `lnuqq_Wmass_pt250`,
    `ZH_bbbb_lhe`, `ZH_bbbb_pythia`, `ZH_bbbb_whizard`
  - gridpacks: `mumu_nunuqq_Zmass_pt250_10TeV`, `mumu_nunubb_Hmass_pt250_10TeV`,
    `mumu_lnuqq_Wmass_pt250_10TeV`, `mumu_ZH_bbbb_lhe_10TeV`, `mumu_ZH_bbbb_whizard_10TeV`
  - Regen order: `make_gridpack.py nunuqq_Zmass_pt250 nunubb_Hmass_pt250 lnuqq_Wmass_pt250 ZH_bbbb_lhe ZH_bbbb_whizard`
    then resubmit dependents (`nunuqq_Zmass_pt250`; `nunubb_Hmass_pt250`; `lnuqq_Wmass_pt250`;
    `ZH_bbbb_lhe`+`ZH_bbbb_pythia` share the `ZH_bbbb_lhe` gridpack; `ZH_bbbb_whizard`
    integrates inline). Sanity-check the new integrated σ (the `*_pt250` σ should drop
    ~an order of magnitude) before trusting the reruns.

**Tier B — change is only the soft `Pt>5 [tag]` cut (boson `Pt`/`η` used single-particle
brackets, never buggy): STILL VALID, NOT renamed, no regen needed.**
  - batch (kept): `vbfZ_qq_pt500_{lhe,pythia,whizard}`, `vbfW_qq_pt500_lhe`, `vbfH_bb_pt500_lhe`
  - gridpacks (kept): `mumu_vbfZ_pt500_10TeV`, `mumu_vbfW_pt500_10TeV`, `mumu_vbfH_pt500_10TeV`

**Unaffected** (no cards / cuts): `pgun`, `pythia_ZH`, `WW_qqqq_whizardNoCR`.

## 2026-06-30 21:20:28 — make_gridpack.py
- commit: `d27115704003749cbdf2d6f93c2113cd72d4144f` (clean)
- gridpacks:
  - `ZH_bbbb_lhe`: jobid 36117414 → `output/gridpacks/mumu_ZH_bbbb_lhe_10TeV/`

## 2026-06-30 21:23:06 — submit.py production
- commit: `d27115704003749cbdf2d6f93c2113cd72d4144f` (clean)
- params: `-n 100 -e 50 --qos avery-b --after 36117414`  (output base `/blue/avery/m.mazza/projects/muoncollider/output/batch`)
- production:
  - `ZH_bbbb_lhe`: 100 jobs (ids 36117482–36117581, afterok:36117414) → `output/batch/ZH_bbbb_lhe/`

## 2026-08-18 09:35:31 — submit.py production
- commit: `5c82a566fe27962343af6188c68bcda2b787e294` (clean)
- params: `-n 100 -e 50 --tag v3p1 --qos avery-b`  (output base `/blue/avery/m.mazza/projects/muoncollider/output/batch`)
- production:
  - `vbfZ_qq_pt500_lhe_v3p1`: 100 jobs (ids 39612869–39612983) → `output/batch/vbfZ_qq_pt500_lhe_v3p1/`
  - `vbfW_qq_pt500_lhe_v3p1`: 100 jobs (ids 39612984–39613086) → `output/batch/vbfW_qq_pt500_lhe_v3p1/`
  - `vbfH_bb_pt500_lhe_v3p1`: 100 jobs (ids 39613087–39613192) → `output/batch/vbfH_bb_pt500_lhe_v3p1/`

## 2026-08-18 09:35:51 — submit.py production
- commit: `5c82a566fe27962343af6188c68bcda2b787e294` (clean)
- params: `-n 100 -e 50 --tag v3p1 --qos avery-b`  (output base `/blue/avery/m.mazza/projects/muoncollider/output/batch`)
- production:
  - `ZH_bbbb_lhe_v3p1`: 100 jobs (ids 39613195–39613299) → `output/batch/ZH_bbbb_lhe_v3p1/`

## 2026-08-18 — MAIA v3.1 pre-flight for the LHE production (bookkeeping, no jobs)
**No jobs submitted here** — this records the checks made before the two `v3p1` submissions
above, and two findings worth carrying forward.

**Environment verified.** Image `mucoll-sim-ubuntu24:v3.1-amd64` (CVMFS, stack `2026-08-13`,
Whizard 3.1.5, Pythia 8.315); `mucoll-benchmarks-v3.1` at `ce72cf0` with submodules identical
to the tutorial's pinned checkout (`tutorial_aug2026/mucoll-benchmarks`). GEN was exercised
through the real `gen/whizard_lhe.sh` path for all four LHE samples — all wrote HepMC.

**Action required on every image bump: rebuild `pythia/`.** `LheToHepMC` (built 2026-06-15
against the v3.0 stack) carries spack RPATHs to hashes that do not exist in v3.1 and dies with
`libpythia8.so: cannot open shared object file`. Every LHE job would have failed at GEN.
Fixed by rerunning `bash pythia/build.sh` inside the v3.1 container (clean build).

**σ verification — v3.1 changes nothing in the matrix element.** Re-running the vbfW LHE card
with only the pre-fix comma cut restored (`Pt > 5 [lTag, nuTag]`) under v3.1 reproduces the
June value **exactly**: `5.2682077E+02 +- 3.42E-01 fb` (identical digits — same seed 1234,
same integration spec, deterministic TAO RNG). So the −29 % between the June samples and the
new ones (526.82 → 371.92 fb) is entirely the 2026-06-30 comma→colon cut fix, and is
*intended*: vbfW's tag lepton comes from photon exchange, so its pT peaks near zero and a
genuine per-particle 5 GeV cut bites hard. vbfZ/vbfH tag on W-exchange neutrinos and moved
only +0.06 % / −0.5 %; ZH reuses its (post-fix) gridpack and is bit-identical.

| sample | June (v3.0) | 2026-08 (v3.1) | Δ |
|---|---|---|---|
| `ZH_bbbb_lhe` | 0.12299007 fb | 0.12299007 fb | 0 (grid reused) |
| `vbfZ_qq_pt500_lhe` | 223.68 ± 0.30 fb | 223.82 ± 0.30 fb | +0.06 % |
| `vbfH_bb_pt500_lhe` | 20.337 ± 0.040 fb | 20.232 ± 0.039 fb | −0.5 % |
| `vbfW_qq_pt500_lhe` | 526.82 ± 0.34 fb | 371.92 ± 0.22 fb | −29 % (cut fix, verified) |

**Open: the three vbf gridpacks are stale.** The 2026-06-30 cut fix edited
`cards/gridpack/mumu_vbf{Z,W,H}_pt500_10TeV.gridpack.sin`, but only `ZH_bbbb_lhe` was
regenerated. VAMP therefore rejects the vbf grids (`parameter mismatch, discarding grid file`)
and every vbf job re-integrates inline — correct physics and correct unweighting, but ~25–385 s
of extra CPU per job and ~0.1–0.2 % σ scatter between jobs. To fix for future productions:
`python make_gridpack.py vbfZ vbfW vbfH` (24 h / 32 CPU each), then submit with `--after`.

**Note: job scratch falls back to `/tmp` on HPG.** `lib/stages.sh::setup_workdir` prefers
`/scratch/local/$SLURM_JOB_ID`, but HiPerGator does not provision per-job local scratch
(`GresTypes = gpu` only — there is no `scratch` GRES), so `mkdir` fails and every job warns
into its `.err` and uses `/tmp`. That is benign here: `/tmp` on these nodes is a 1.7 TB
node-local RAID (`/dev/md2`) at ~1 % use, with ≤10 of our jobs per node (~9 GB each), so the
shared-`/tmp` ENOSPC that once corrupted SIM output is not a risk at this scale.

## 2026-08-18 10:55:18 — make_gridpack.py
- commit: `5c82a566fe27962343af6188c68bcda2b787e294` (DIRTY — SHA does NOT capture the exact code)
- gridpacks:
  - `vbfZ`: jobid 39617072 → `output/gridpacks/mumu_vbfZ_pt500_10TeV/`
  - `vbfW`: jobid 39617073 → `output/gridpacks/mumu_vbfW_pt500_10TeV/`
  - `vbfH`: jobid 39617074 → `output/gridpacks/mumu_vbfH_pt500_10TeV/`

## 2026-08-18 11:20:59 — submit.py production
- commit: `5a476c64dc47b0436a4be459d53775045d5095c1` (DIRTY — SHA does NOT capture the exact code)
- params: `-n 100 -e 50 --tag v3p1 --qos avery-b`  (output base `/cmsuf/data/store/user/mmazza/mucoll/samples`)
- production:
  - `ZH_bbbb_lhe_v3p1`: 100 jobs (ids 39618437–39618536) → `../../../../../cmsuf/data/store/user/mmazza/mucoll/samples/ZH_bbbb_lhe_v3p1/`

## 2026-08-18 — ZH_bbbb_lhe_v3p1 first attempt CANCELLED (physics-list slowdown)
**Read the two `ZH_bbbb_lhe_v3p1` entries above together:** the 11:35 submission (ids
39618437–39618536, `--time 4-00:00:00`) **supersedes** the 09:35 one (ids 39613195–39613299,
`--time 20:00:00`), which was cancelled ~1 h in. No output was lost — `move_outputs` runs
only after RECO, so those jobs had written nothing.

**Why.** v3.1 SIM runs 4–8× slower than the June production, and ZH would not have fitted in
the 20 h limit (measured 824–1174 s/event → 11–16 h of SIM alone, before RECO). Cause is a
one-line difference in the simulation steering, not a misconfiguration on our side:

```
mucoll-benchmarks      (June): SIM.physics.list = "QGSP_BERT"
mucoll-benchmarks-v3.1 (now):  SIM.physics.list = "FTFP_BERT_HP"
```

`_HP` is high-precision neutron transport (thermal neutrons down to meV), routinely 5–10×
slower in calorimeter-heavy geometries. Measured rates, v3.1 vs June:

| sample | June (QGSP_BERT) | v3.1 (FTFP_BERT_HP) |
|---|---|---|
| vbfH | 38 s/event | 141–312 s/event |
| ZH | 236 s/event | 824–1174 s/event |

**Decision (Maria, 2026-08-18): keep the v3.1 default `FTFP_BERT_HP`** — it is the baseline
we will actually use going forward. The consequence to remember when comparing against the
June samples is that the difference includes the physics list, not only the image and the
config-package move. The 300 vbf jobs already in flight were left to finish (they fit in
10 h); only ZH needed the longer walltime. A walltime cannot be raised on a running job
(`scontrol update TimeLimit` is operator-only), which is why resubmission was the only route.

**Note:** the resubmitted ZH writes to the new default root
`/cmsuf/data/store/user/mmazza/mucoll/samples/`, while the three vbf samples of this
production still land on `/blue` (they were submitted before the default changed) and are
synced across afterwards.

## 2026-08-18 11:47:16 — submit.py production
- commit: `8bb0472a04a83e846412e957544de58959c06a6a` (clean)
- params: `--indices [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82] -e 50 --tag v3p1 --qos avery-b`  (output base `/cmsuf/data/store/user/mmazza/mucoll/samples`)
- production:
  - `ZH_bbbb_lhe_v3p1`: 83 jobs (ids 39619753–39619835) → `../../../../../cmsuf/data/store/user/mmazza/mucoll/samples/ZH_bbbb_lhe_v3p1/`

## 2026-08-18 — v3.1 DIGI/RECO silently truncated to 10 events (found + fixed mid-production)
**The first finished job of this production had 10 events in digi/reco, not 50.** gen 50 →
sim 50 → **digi 10** → reco 10. Cause, in the v3.1 config package:

```
configs/MAIAConfig/MAIAConfig/Common/steering.py:89
def build_application(args, alg_list, input_files, output_file, histo_file, evt_max=10):
```

`digi_steer.py` and `reco_steer.py` call it without `evt_max`, so `ApplicationMgr` got
`EvtMax = 10`. The 1-event pgun test that validated the v3.1 migration could not have
caught it. (Corrected 2026-08-18: this entry first said "the pre-v3.1 benchmarks set
`EvtMax = -1`, so this is new". That is wrong — upstream `mucoll-benchmarks` has had
`EvtMax = 10` throughout its k4run history. It never bit before because our `samf25`
checkout carries a local *uncommitted* edit to `-1`, dated 2026-03-09, which the clean
v3.1 checkout does not inherit.) **Fixed** in `lib/stages.sh` (commit
`8bb0472`) by passing `-n "$NEVENTS"` to both `k4run` calls — verified by re-running digi
over an existing 50-event sim file: 10 events before, 50 after.

**How it surfaced** — worth remembering as a check: RECO ran *12× faster* than June (83 s vs
~1030 s) and its output was *4.6× smaller* (105 MB vs 486 MB), the opposite of what the
slower `FTFP_BERT_HP` list predicts. A stage getting cheaper when the physics got heavier is
a red flag, not good news.

**Effect on this production:**
- `ZH_bbbb_lhe_v3p1` — 83 jobs had started pre-fix and were cancelled ~20 min in and
  resubmitted by index (they had produced nothing; SIM alone is ~13 h). 17 jobs started
  after the fix or were still pending, and were left alone. All 100 now run fixed code:
  jobs read `run_chain.sh`/`lib/stages.sh` from the repo at start time, so a pending job
  picks up a fix with no resubmission.
- `vbf{Z,W,H}_*_v3p1` — 300 jobs were already running with the old code. Their **SIM output
  is correct** (50 events); only digi/reco are truncated. Since SIM is ~1.9 h and digi+reco
  are ~10 min, these are repaired in place with `scripts/redo_digireco.sh` rather than
  regenerated. That script runs both stages in node scratch and only replaces the originals
  after verifying the event count.

## 2026-11-20 15:33:41 — submit.py production
- commit: `70e386d0385ff50c63f57c4fedc89a96231ed824` (DIRTY — SHA does NOT capture the exact code)
- params: `-n 2 -e 10 --tag smallR_smoke --qos avery-b`  (output base `/cmsuf/data/store/user/mmazza/mucoll/samples`)
- production:
  - `vbfH_bb_pt0to100_lhe_smallR_smoke`: 2 jobs (ids 52115763–52115764) → `../../../../../cmsuf/data/store/user/mmazza/mucoll/samples/vbfH_bb_pt0to100_lhe_smallR_smoke/`
  - `vbfH_bb_pt100to200_lhe_smallR_smoke`: 2 jobs (ids 52115765–52115766) → `../../../../../cmsuf/data/store/user/mmazza/mucoll/samples/vbfH_bb_pt100to200_lhe_smallR_smoke/`
  - `vbfH_bb_pt200to300_lhe_smallR_smoke`: 2 jobs (ids 52115767–52115768) → `../../../../../cmsuf/data/store/user/mmazza/mucoll/samples/vbfH_bb_pt200to300_lhe_smallR_smoke/`
  - `vbfH_bb_pt300to400_lhe_smallR_smoke`: 2 jobs (ids 52115769–52115770) → `../../../../../cmsuf/data/store/user/mmazza/mucoll/samples/vbfH_bb_pt300to400_lhe_smallR_smoke/`
  - `vbfH_bb_pt400to500_lhe_smallR_smoke`: 2 jobs (ids 52115771–52115772) → `../../../../../cmsuf/data/store/user/mmazza/mucoll/samples/vbfH_bb_pt400to500_lhe_smallR_smoke/`
  - `vbfZ_qq_pt0to100_lhe_smallR_smoke`: 2 jobs (ids 52115773–52115774) → `../../../../../cmsuf/data/store/user/mmazza/mucoll/samples/vbfZ_qq_pt0to100_lhe_smallR_smoke/`
  - `vbfZ_qq_pt100to200_lhe_smallR_smoke`: 2 jobs (ids 52115775–52115776) → `../../../../../cmsuf/data/store/user/mmazza/mucoll/samples/vbfZ_qq_pt100to200_lhe_smallR_smoke/`
  - `vbfZ_qq_pt200to300_lhe_smallR_smoke`: 2 jobs (ids 52115777–52115778) → `../../../../../cmsuf/data/store/user/mmazza/mucoll/samples/vbfZ_qq_pt200to300_lhe_smallR_smoke/`
  - `vbfZ_qq_pt300to400_lhe_smallR_smoke`: 2 jobs (ids 52115779–52115780) → `../../../../../cmsuf/data/store/user/mmazza/mucoll/samples/vbfZ_qq_pt300to400_lhe_smallR_smoke/`
  - `vbfZ_qq_pt400to500_lhe_smallR_smoke`: 2 jobs (ids 52115781–52115782) → `../../../../../cmsuf/data/store/user/mmazza/mucoll/samples/vbfZ_qq_pt400to500_lhe_smallR_smoke/`
  - `vbfW_qq_pt0to100_lhe_smallR_smoke`: 2 jobs (ids 52115783–52115784) → `../../../../../cmsuf/data/store/user/mmazza/mucoll/samples/vbfW_qq_pt0to100_lhe_smallR_smoke/`
  - `vbfW_qq_pt100to200_lhe_smallR_smoke`: 2 jobs (ids 52115785–52115786) → `../../../../../cmsuf/data/store/user/mmazza/mucoll/samples/vbfW_qq_pt100to200_lhe_smallR_smoke/`
  - `vbfW_qq_pt200to300_lhe_smallR_smoke`: 2 jobs (ids 52115787–52115788) → `../../../../../cmsuf/data/store/user/mmazza/mucoll/samples/vbfW_qq_pt200to300_lhe_smallR_smoke/`
  - `vbfW_qq_pt300to400_lhe_smallR_smoke`: 2 jobs (ids 52115789–52115790) → `../../../../../cmsuf/data/store/user/mmazza/mucoll/samples/vbfW_qq_pt300to400_lhe_smallR_smoke/`
  - `vbfW_qq_pt400to500_lhe_smallR_smoke`: 2 jobs (ids 52115791–52115792) → `../../../../../cmsuf/data/store/user/mmazza/mucoll/samples/vbfW_qq_pt400to500_lhe_smallR_smoke/`

## 2026-11-20 15:33:49 — make_gridpack.py
- commit: `70e386d0385ff50c63f57c4fedc89a96231ed824` (DIRTY — SHA does NOT capture the exact code)
- gridpacks:
  - `vbfH_pt0to100`: jobid 52115795 → `output/gridpacks/mumu_vbfH_pt0to100_10TeV/`
  - `vbfH_pt100to200`: jobid 52115796 → `output/gridpacks/mumu_vbfH_pt100to200_10TeV/`
  - `vbfH_pt200to300`: jobid 52115797 → `output/gridpacks/mumu_vbfH_pt200to300_10TeV/`
  - `vbfH_pt300to400`: jobid 52115798 → `output/gridpacks/mumu_vbfH_pt300to400_10TeV/`
  - `vbfH_pt400to500`: jobid 52115799 → `output/gridpacks/mumu_vbfH_pt400to500_10TeV/`
  - `vbfZ_pt0to100`: jobid 52115800 → `output/gridpacks/mumu_vbfZ_pt0to100_10TeV/`
  - `vbfZ_pt100to200`: jobid 52115801 → `output/gridpacks/mumu_vbfZ_pt100to200_10TeV/`
  - `vbfZ_pt200to300`: jobid 52115802 → `output/gridpacks/mumu_vbfZ_pt200to300_10TeV/`
  - `vbfZ_pt300to400`: jobid 52115803 → `output/gridpacks/mumu_vbfZ_pt300to400_10TeV/`
  - `vbfZ_pt400to500`: jobid 52115804 → `output/gridpacks/mumu_vbfZ_pt400to500_10TeV/`
  - `vbfW_pt0to100`: jobid 52115805 → `output/gridpacks/mumu_vbfW_pt0to100_10TeV/`
  - `vbfW_pt100to200`: jobid 52115806 → `output/gridpacks/mumu_vbfW_pt100to200_10TeV/`
  - `vbfW_pt200to300`: jobid 52115807 → `output/gridpacks/mumu_vbfW_pt200to300_10TeV/`
  - `vbfW_pt300to400`: jobid 52115808 → `output/gridpacks/mumu_vbfW_pt300to400_10TeV/`
  - `vbfW_pt400to500`: jobid 52115809 → `output/gridpacks/mumu_vbfW_pt400to500_10TeV/`

## 2026-11-20 16:09:03 — submit.py production
- commit: `70e386d0385ff50c63f57c4fedc89a96231ed824` (DIRTY — SHA does NOT capture the exact code)
- params: `-n 2 -e 10 --tag smallR_smoke2 --qos avery-b`  (output base `/cmsuf/data/store/user/mmazza/mucoll/samples`)
- production:
  - `vbfH_bb_pt0to100_lhe_smallR_smoke2`: 2 jobs (ids 52120263–52120264) → `../../../../../cmsuf/data/store/user/mmazza/mucoll/samples/vbfH_bb_pt0to100_lhe_smallR_smoke2/`
  - `vbfH_bb_pt100to200_lhe_smallR_smoke2`: 2 jobs (ids 52120265–52120266) → `../../../../../cmsuf/data/store/user/mmazza/mucoll/samples/vbfH_bb_pt100to200_lhe_smallR_smoke2/`
  - `vbfH_bb_pt200to300_lhe_smallR_smoke2`: 2 jobs (ids 52120267–52120268) → `../../../../../cmsuf/data/store/user/mmazza/mucoll/samples/vbfH_bb_pt200to300_lhe_smallR_smoke2/`
  - `vbfH_bb_pt300to400_lhe_smallR_smoke2`: 2 jobs (ids 52120269–52120270) → `../../../../../cmsuf/data/store/user/mmazza/mucoll/samples/vbfH_bb_pt300to400_lhe_smallR_smoke2/`
  - `vbfH_bb_pt400to500_lhe_smallR_smoke2`: 2 jobs (ids 52120271–52120272) → `../../../../../cmsuf/data/store/user/mmazza/mucoll/samples/vbfH_bb_pt400to500_lhe_smallR_smoke2/`

## 2026-11-20 16:21:33 — submit.py production
- commit: `70e386d0385ff50c63f57c4fedc89a96231ed824` (DIRTY — SHA does NOT capture the exact code)
- params: `-n 100 -e 50 --tag v3p1 --qos avery-b --after 52115800`  (output base `/cmsuf/data/store/user/mmazza/mucoll/samples`)
- production:
  - `vbfZ_qq_pt0to100_lhe_v3p1`: 100 jobs (ids 52121600–52121701, afterok:52115800) → `../../../../../cmsuf/data/store/user/mmazza/mucoll/samples/vbfZ_qq_pt0to100_lhe_v3p1/`

## 2026-11-20 16:21:39 — submit.py production
- commit: `70e386d0385ff50c63f57c4fedc89a96231ed824` (DIRTY — SHA does NOT capture the exact code)
- params: `-n 100 -e 50 --tag v3p1 --qos avery-b --after 52115801`  (output base `/cmsuf/data/store/user/mmazza/mucoll/samples`)
- production:
  - `vbfZ_qq_pt100to200_lhe_v3p1`: 100 jobs (ids 52121702–52121813, afterok:52115801) → `../../../../../cmsuf/data/store/user/mmazza/mucoll/samples/vbfZ_qq_pt100to200_lhe_v3p1/`

## 2026-11-20 16:21:48 — submit.py production
- commit: `70e386d0385ff50c63f57c4fedc89a96231ed824` (DIRTY — SHA does NOT capture the exact code)
- params: `-n 100 -e 50 --tag v3p1 --qos avery-b --after 52115802`  (output base `/cmsuf/data/store/user/mmazza/mucoll/samples`)
- production:
  - `vbfZ_qq_pt200to300_lhe_v3p1`: 100 jobs (ids 52121814–52121917, afterok:52115802) → `../../../../../cmsuf/data/store/user/mmazza/mucoll/samples/vbfZ_qq_pt200to300_lhe_v3p1/`

## 2026-11-20 16:21:57 — submit.py production
- commit: `70e386d0385ff50c63f57c4fedc89a96231ed824` (DIRTY — SHA does NOT capture the exact code)
- params: `-n 100 -e 50 --tag v3p1 --qos avery-b --after 52115803`  (output base `/cmsuf/data/store/user/mmazza/mucoll/samples`)
- production:
  - `vbfZ_qq_pt300to400_lhe_v3p1`: 100 jobs (ids 52121918–52122027, afterok:52115803) → `../../../../../cmsuf/data/store/user/mmazza/mucoll/samples/vbfZ_qq_pt300to400_lhe_v3p1/`

## 2026-11-20 16:22:05 — submit.py production
- commit: `70e386d0385ff50c63f57c4fedc89a96231ed824` (DIRTY — SHA does NOT capture the exact code)
- params: `-n 100 -e 50 --tag v3p1 --qos avery-b --after 52115804`  (output base `/cmsuf/data/store/user/mmazza/mucoll/samples`)
- production:
  - `vbfZ_qq_pt400to500_lhe_v3p1`: 100 jobs (ids 52122028–52122128, afterok:52115804) → `../../../../../cmsuf/data/store/user/mmazza/mucoll/samples/vbfZ_qq_pt400to500_lhe_v3p1/`

## 2026-11-20 16:22:14 — make_gridpack.py
- commit: `70e386d0385ff50c63f57c4fedc89a96231ed824` (DIRTY — SHA does NOT capture the exact code)
- gridpacks:
  - `vbfH_pt0to100`: jobid 52122131 → `output/gridpacks/mumu_vbfH_pt0to100_10TeV/`
  - `vbfH_pt100to200`: jobid 52122132 → `output/gridpacks/mumu_vbfH_pt100to200_10TeV/`
  - `vbfH_pt200to300`: jobid 52122133 → `output/gridpacks/mumu_vbfH_pt200to300_10TeV/`
  - `vbfH_pt300to400`: jobid 52122134 → `output/gridpacks/mumu_vbfH_pt300to400_10TeV/`
  - `vbfH_pt400to500`: jobid 52122135 → `output/gridpacks/mumu_vbfH_pt400to500_10TeV/`

## 2026-11-20 16:35:17 — submit.py production
- commit: `70e386d0385ff50c63f57c4fedc89a96231ed824` (DIRTY — SHA does NOT capture the exact code)
- params: `-n 1 -e 2 --tag v3p2_validate --qos avery`  (output base `/cmsuf/data/store/user/mmazza/mucoll/samples`)
- production:
  - `pgun_v3p2_validate`: 1 jobs (ids 52123448–52123448) → `../../../../../cmsuf/data/store/user/mmazza/mucoll/samples/pgun_v3p2_validate/`

## 2026-11-20 16:41:24 — submit.py production
- commit: `70e386d0385ff50c63f57c4fedc89a96231ed824` (DIRTY — SHA does NOT capture the exact code)
- params: `-n 100 -e 50 --tag v3p1 --qos avery-b --after 52115805`  (output base `/cmsuf/data/store/user/mmazza/mucoll/samples`)
- production:
  - `vbfW_qq_pt0to100_lhe_v3p1`: 100 jobs (ids 52124158–52124265, afterok:52115805) → `../../../../../cmsuf/data/store/user/mmazza/mucoll/samples/vbfW_qq_pt0to100_lhe_v3p1/`

## 2026-11-20 16:41:32 — submit.py production
- commit: `70e386d0385ff50c63f57c4fedc89a96231ed824` (DIRTY — SHA does NOT capture the exact code)
- params: `-n 100 -e 50 --tag v3p1 --qos avery-b --after 52115806`  (output base `/cmsuf/data/store/user/mmazza/mucoll/samples`)
- production:
  - `vbfW_qq_pt100to200_lhe_v3p1`: 100 jobs (ids 52124272–52124372, afterok:52115806) → `../../../../../cmsuf/data/store/user/mmazza/mucoll/samples/vbfW_qq_pt100to200_lhe_v3p1/`

## 2026-11-20 16:41:41 — submit.py production
- commit: `70e386d0385ff50c63f57c4fedc89a96231ed824` (DIRTY — SHA does NOT capture the exact code)
- params: `-n 100 -e 50 --tag v3p1 --qos avery-b --after 52115807`  (output base `/cmsuf/data/store/user/mmazza/mucoll/samples`)
- production:
  - `vbfW_qq_pt200to300_lhe_v3p1`: 100 jobs (ids 52124373–52124477, afterok:52115807) → `../../../../../cmsuf/data/store/user/mmazza/mucoll/samples/vbfW_qq_pt200to300_lhe_v3p1/`

## 2026-11-20 16:41:47 — submit.py production
- commit: `70e386d0385ff50c63f57c4fedc89a96231ed824` (DIRTY — SHA does NOT capture the exact code)
- params: `-n 100 -e 50 --tag v3p1 --qos avery-b --after 52115808`  (output base `/cmsuf/data/store/user/mmazza/mucoll/samples`)
- production:
  - `vbfW_qq_pt300to400_lhe_v3p1`: 100 jobs (ids 52124478–52124578, afterok:52115808) → `../../../../../cmsuf/data/store/user/mmazza/mucoll/samples/vbfW_qq_pt300to400_lhe_v3p1/`

## 2026-11-20 16:41:56 — submit.py production
- commit: `70e386d0385ff50c63f57c4fedc89a96231ed824` (DIRTY — SHA does NOT capture the exact code)
- params: `-n 100 -e 50 --tag v3p1 --qos avery-b --after 52115809`  (output base `/cmsuf/data/store/user/mmazza/mucoll/samples`)
- production:
  - `vbfW_qq_pt400to500_lhe_v3p1`: 100 jobs (ids 52124579–52124679, afterok:52115809) → `../../../../../cmsuf/data/store/user/mmazza/mucoll/samples/vbfW_qq_pt400to500_lhe_v3p1/`

## 2026-11-20 16:50:12 — submit_bib.py BIB digi+reco
- commit: `70e386d0385ff50c63f57c4fedc89a96231ed824` (DIRTY — SHA does NOT capture the exact code)
- params: `--bib 0 -e 5 --first-event 0 --events-per-job 5 --split --mem 16G --cpus 4`  (BIB `/blue/avery/share/mucol/bib/BIB_v9`, SIM `v3p1` reused)
- production:
  - `ZH_bbbb_lhe_v3p2_bib0_bench`: array 52125528 (1 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/ZH_bbbb_lhe_v3p2_bib0_bench/`
  - `vbfH_bb_pt500_lhe_v3p2_bib0_bench`: array 52125529 (1 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/vbfH_bb_pt500_lhe_v3p2_bib0_bench/`

## 2026-11-20 16:50:12 — submit_bib.py BIB digi+reco
- commit: `70e386d0385ff50c63f57c4fedc89a96231ed824` (DIRTY — SHA does NOT capture the exact code)
- params: `--bib 167 -e 5 --first-event 0 --events-per-job 5 --split --mem 32G --cpus 4`  (BIB `/blue/avery/share/mucol/bib/BIB_v9`, SIM `v3p1` reused)
- production:
  - `ZH_bbbb_lhe_v3p2_bib167_bench`: array 52125530 (1 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/ZH_bbbb_lhe_v3p2_bib167_bench/`
  - `vbfH_bb_pt500_lhe_v3p2_bib167_bench`: array 52125531 (1 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/vbfH_bb_pt500_lhe_v3p2_bib167_bench/`

## 2026-11-20 16:50:13 — submit_bib.py BIB digi+reco
- commit: `70e386d0385ff50c63f57c4fedc89a96231ed824` (DIRTY — SHA does NOT capture the exact code)
- params: `--bib 833 -e 5 --first-event 0 --events-per-job 5 --split --mem 64G --cpus 4`  (BIB `/blue/avery/share/mucol/bib/BIB_v9`, SIM `v3p1` reused)
- production:
  - `ZH_bbbb_lhe_v3p2_bib833_bench`: array 52125532 (1 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/ZH_bbbb_lhe_v3p2_bib833_bench/`
  - `vbfH_bb_pt500_lhe_v3p2_bib833_bench`: array 52125536 (1 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/vbfH_bb_pt500_lhe_v3p2_bib833_bench/`

## 2026-11-20 16:50:13 — submit_bib.py BIB digi+reco
- commit: `70e386d0385ff50c63f57c4fedc89a96231ed824` (DIRTY — SHA does NOT capture the exact code)
- params: `--bib 1666 -e 5 --first-event 0 --events-per-job 5 --split --mem 96G --cpus 4`  (BIB `/blue/avery/share/mucol/bib/BIB_v9`, SIM `v3p1` reused)
- production:
  - `ZH_bbbb_lhe_v3p2_bib1666_bench`: array 52125540 (1 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/ZH_bbbb_lhe_v3p2_bib1666_bench/`
  - `vbfH_bb_pt500_lhe_v3p2_bib1666_bench`: array 52125541 (1 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/vbfH_bb_pt500_lhe_v3p2_bib1666_bench/`

## 2026-11-20 16:50:15 — submit_bib.py BIB digi+reco
- commit: `70e386d0385ff50c63f57c4fedc89a96231ed824` (DIRTY — SHA does NOT capture the exact code)
- params: `--bib 1666 -e 5 --first-event 0 --events-per-job 5 --split --calo-coning --mem 96G --cpus 4`  (BIB `/blue/avery/share/mucol/bib/BIB_v9`, SIM `v3p1` reused)
- production:
  - `ZH_bbbb_lhe_v3p2_bib1666_cc_bench`: array 52125542 (1 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/ZH_bbbb_lhe_v3p2_bib1666_cc_bench/`
  - `vbfH_bb_pt500_lhe_v3p2_bib1666_cc_bench`: array 52125543 (1 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/vbfH_bb_pt500_lhe_v3p2_bib1666_cc_bench/`

## 2026-11-20 16:50:15 — submit_bib.py BIB digi+reco
- commit: `70e386d0385ff50c63f57c4fedc89a96231ed824` (DIRTY — SHA does NOT capture the exact code)
- params: `--bib 1666 -e 5 --first-event 0 --events-per-job 5 --split --calo-coning --tracker-coning --mem 96G --cpus 4`  (BIB `/blue/avery/share/mucol/bib/BIB_v9`, SIM `v3p1` reused)
- production:
  - `ZH_bbbb_lhe_v3p2_bib1666_cc_tc_bench`: array 52125544 (1 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/ZH_bbbb_lhe_v3p2_bib1666_cc_tc_bench/`
  - `vbfH_bb_pt500_lhe_v3p2_bib1666_cc_tc_bench`: array 52125545 (1 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/vbfH_bb_pt500_lhe_v3p2_bib1666_cc_tc_bench/`

## 2026-11-20 17:53:41 — submit_bib.py BIB digi+reco
- commit: `f6e467f056dc4b112f0030f8c5368f5bb0e78a19` (clean)
- params: `--bib 167 -e 5 --first-event 0 --events-per-job 5 --split --mem 16G --cpus 4`  (BIB `/blue/avery/share/mucol/bib/BIB_v9`, SIM `v3p1` reused)
- production:
  - `ZH_bbbb_lhe_v3p2_bib167_bench`: array 52132302 (1 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/ZH_bbbb_lhe_v3p2_bib167_bench/`
  - `vbfH_bb_pt500_lhe_v3p2_bib167_bench`: array 52132303 (1 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/vbfH_bb_pt500_lhe_v3p2_bib167_bench/`

## 2026-11-20 18:07:44 — submit.py production
- commit: `70e386d0385ff50c63f57c4fedc89a96231ed824` (DIRTY — SHA does NOT capture the exact code)
- params: `-n 100 -e 50 --tag v3p1 --qos avery-b`  (output base `/cmsuf/data/store/user/mmazza/mucoll/samples`)
- production:
  - `vbfH_bb_pt0to100_lhe_v3p1`: 100 jobs (ids 52133348–52133461) → `../../../../../cmsuf/data/store/user/mmazza/mucoll/samples/vbfH_bb_pt0to100_lhe_v3p1/`
  - `vbfH_bb_pt100to200_lhe_v3p1`: 100 jobs (ids 52133462–52133561) → `../../../../../cmsuf/data/store/user/mmazza/mucoll/samples/vbfH_bb_pt100to200_lhe_v3p1/`
  - `vbfH_bb_pt200to300_lhe_v3p1`: 100 jobs (ids 52133562–52133661) → `../../../../../cmsuf/data/store/user/mmazza/mucoll/samples/vbfH_bb_pt200to300_lhe_v3p1/`
  - `vbfH_bb_pt300to400_lhe_v3p1`: 100 jobs (ids 52133662–52133761) → `../../../../../cmsuf/data/store/user/mmazza/mucoll/samples/vbfH_bb_pt300to400_lhe_v3p1/`
  - `vbfH_bb_pt400to500_lhe_v3p1`: 100 jobs (ids 52133762–52133861) → `../../../../../cmsuf/data/store/user/mmazza/mucoll/samples/vbfH_bb_pt400to500_lhe_v3p1/`

## 2026-11-21 09:48:19 — submit_bib.py BIB digi+reco
- commit: `f6e467f056dc4b112f0030f8c5368f5bb0e78a19` (DIRTY — SHA does NOT capture the exact code)
- params: `--bib 1666 -e 5 --first-event 0 --events-per-job 5 --split --calo-coning --mem 48G --cpus 4`  (BIB `/blue/avery/share/mucol/bib/BIB_v9`, SIM `v3p1` reused)
- production:
  - `ZH_bbbb_lhe_v3p2_bib1666_cc_bench`: array 52220570 (1 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/ZH_bbbb_lhe_v3p2_bib1666_cc_bench/`
  - `vbfH_bb_pt500_lhe_v3p2_bib1666_cc_bench`: array 52220571 (1 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/vbfH_bb_pt500_lhe_v3p2_bib1666_cc_bench/`

## 2026-11-21 09:48:19 — submit_bib.py BIB digi+reco
- commit: `f6e467f056dc4b112f0030f8c5368f5bb0e78a19` (DIRTY — SHA does NOT capture the exact code)
- params: `--bib 1666 -e 5 --first-event 0 --events-per-job 5 --split --calo-coning --tracker-coning --mem 48G --cpus 4`  (BIB `/blue/avery/share/mucol/bib/BIB_v9`, SIM `v3p1` reused)
- production:
  - `ZH_bbbb_lhe_v3p2_bib1666_cc_tc_bench`: array 52220572 (1 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/ZH_bbbb_lhe_v3p2_bib1666_cc_tc_bench/`
  - `vbfH_bb_pt500_lhe_v3p2_bib1666_cc_tc_bench`: array 52220573 (1 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/vbfH_bb_pt500_lhe_v3p2_bib1666_cc_tc_bench/`

## 2026-11-21 20:56:07 — submit_bib.py BIB digi+reco
- commit: `3ec2fa37ea81941aac0e0d3a01b7aca910c1ac73` (DIRTY — SHA does NOT capture the exact code)
- params: `--bib 1666 -e 2 --first-event 0 --events-per-job 2 --calo-coning --mem 40G --cpus 4`  (BIB `/blue/avery/share/mucol/bib/BIB_v9`, SIM `v3p1` reused)
- production:
  - `ZH_bbbb_lhe_v3p2_bib1666_cc`: array 52279642 (1 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/ZH_bbbb_lhe_v3p2_bib1666_cc/`

## 2026-11-21 20:56:12 — submit_bib.py BIB digi+reco
- commit: `3ec2fa37ea81941aac0e0d3a01b7aca910c1ac73` (DIRTY — SHA does NOT capture the exact code)
- params: `--bib 1666 -e 998 --first-event 2 --events-per-job 2 --calo-coning --mem 40G --cpus 4 --throttle 50 --dependency afterok:52279642`  (BIB `/blue/avery/share/mucol/bib/BIB_v9`, SIM `v3p1` reused)
- production:
  - `ZH_bbbb_lhe_v3p2_bib1666_cc`: array 52279644 (499 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/ZH_bbbb_lhe_v3p2_bib1666_cc/`

## 2026-11-21 20:56:12 — submit_bib.py BIB digi+reco
- commit: `3ec2fa37ea81941aac0e0d3a01b7aca910c1ac73` (DIRTY — SHA does NOT capture the exact code)
- params: `--bib 0 -e 1000 --first-event 0 --events-per-job 50 --calo-coning --mem 8G --cpus 4`  (BIB `/blue/avery/share/mucol/bib/BIB_v9`, SIM `v3p1` reused)
- production:
  - `ZH_bbbb_lhe_v3p2_bib0_cc`: array 52279645 (20 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/ZH_bbbb_lhe_v3p2_bib0_cc/`

## 2026-11-22 09:32:21 — submit_bib.py BIB digi+reco
- commit: `3ec2fa37ea81941aac0e0d3a01b7aca910c1ac73` (DIRTY — SHA does NOT capture the exact code)
- params: `--bib 1666 -e 200 --first-event 800 --events-per-job 2 --calo-coning --mem 30G --cpus 4 --throttle 50`  (BIB `/blue/avery/share/mucol/bib/BIB_v9`, SIM `v3p1` reused)
- production:
  - `ZH_bbbb_lhe_v3p2_bib1666_cc`: array 52339735 (100 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/ZH_bbbb_lhe_v3p2_bib1666_cc/`

## 2026-11-22 09:53:46 — submit_bib.py BIB digi+reco
- commit: `3ec2fa37ea81941aac0e0d3a01b7aca910c1ac73` (DIRTY — SHA does NOT capture the exact code)
- params: `--bib 1666 -e 544 --first-event 256 --events-per-job 2 --calo-coning --mem 30G --cpus 2 --throttle 200`  (BIB `/blue/avery/share/mucol/bib/BIB_v9`, SIM `v3p1` reused)
- production:
  - `ZH_bbbb_lhe_v3p2_bib1666_cc`: array 52341183 (272 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/ZH_bbbb_lhe_v3p2_bib1666_cc/`

## 2026-11-22 09:55 — ZH 100 % BIB (cc): queue moves, no events duplicated
- Array 52279644 now covers only events 2..255 (tasks 0..126). Its tasks 399..498 (events
  800..999) were cancelled before starting and resubmitted on the `avery` QOS as 52339735.
  Its tasks 127..398 (events 256..799) were cancelled before starting and resubmitted with
  2 CPUs as 52341183, because only tracking is multithreaded (36 % CPU efficiency at 4 CPUs).
- Pending memory lowered 40G → 30G (peak RSS 15.9–18.5 GB on the first 59 tasks).
- A monitor job (`output/bib_debug/bib_rebalance.sh`, not in the repo) moves further pending
  tasks of 52341183 to `avery` whenever fewer than 50 of ours are there. Each move appends its
  own `submit_bib.py` entry here.
- 100 % BIB *without* coning, first event of RECO alone: ZH 23.7 h, vbfH 25.0 h (both jobs
  cancelled afterwards). With calorimeter coning the ZH production averages ~0.65 h/event.

## 2026-11-22 11:01:16 — submit_bib.py BIB digi+reco
- commit: `3df2b60c441ebb25b303b1d229452791a7a15f97` (DIRTY — SHA does NOT capture the exact code)
- params: `--bib 10 -e 1 --first-event 50 --events-per-job 1 --split --keep-digi --tagveto-coning --mem 8G --cpus 2`  (BIB `/blue/avery/share/mucol/bib/BIB_v9`, SIM `v3p1` reused)
- production:
  - `vbfW_qq_pt500_lhe_v3p2_bib10_ccnt_val`: array 52345328 (1 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/vbfW_qq_pt500_lhe_v3p2_bib10_ccnt_val/`
  - `vbfH_bb_pt500_lhe_v3p2_bib10_ccnt_val`: array 52345329 (1 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/vbfH_bb_pt500_lhe_v3p2_bib10_ccnt_val/`
  - `ZH_bbbb_lhe_v3p2_bib10_ccnt_val`: array 52345330 (1 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/ZH_bbbb_lhe_v3p2_bib10_ccnt_val/`

## 2026-11-22 11:01:17 — submit_bib.py BIB digi+reco
- commit: `3df2b60c441ebb25b303b1d229452791a7a15f97` (DIRTY — SHA does NOT capture the exact code)
- params: `--bib 10 -e 1 --first-event 53 --events-per-job 1 --split --keep-digi --tagveto-coning --mem 8G --cpus 2`  (BIB `/blue/avery/share/mucol/bib/BIB_v9`, SIM `v3p1` reused)
- production:
  - `vbfW_qq_pt500_lhe_v3p2_bib10_ccnt_val`: array 52345331 (1 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/vbfW_qq_pt500_lhe_v3p2_bib10_ccnt_val/`

## 2026-11-22 11:02:54 — submit_bib.py BIB digi+reco
- commit: `3df2b60c441ebb25b303b1d229452791a7a15f97` (DIRTY — SHA does NOT capture the exact code)
- params: `--bib 10 -e 1 --first-event 50 --events-per-job 1 --split --keep-digi --tagveto-coning --mem 8G --cpus 2`  (BIB `/blue/avery/share/mucol/bib/BIB_v9`, SIM `v3p1` reused)
- production:
  - `vbfW_qq_pt500_lhe_v3p2_bib10_ccnt_val`: array 52345504 (1 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/vbfW_qq_pt500_lhe_v3p2_bib10_ccnt_val/`
  - `vbfH_bb_pt500_lhe_v3p2_bib10_ccnt_val`: array 52345505 (1 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/vbfH_bb_pt500_lhe_v3p2_bib10_ccnt_val/`
  - `ZH_bbbb_lhe_v3p2_bib10_ccnt_val`: array 52345506 (1 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/ZH_bbbb_lhe_v3p2_bib10_ccnt_val/`

## 2026-11-22 11:02:54 — submit_bib.py BIB digi+reco
- commit: `3df2b60c441ebb25b303b1d229452791a7a15f97` (DIRTY — SHA does NOT capture the exact code)
- params: `--bib 10 -e 1 --first-event 53 --events-per-job 1 --split --keep-digi --tagveto-coning --mem 8G --cpus 2`  (BIB `/blue/avery/share/mucol/bib/BIB_v9`, SIM `v3p1` reused)
- production:
  - `vbfW_qq_pt500_lhe_v3p2_bib10_ccnt_val`: array 52345509 (1 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/vbfW_qq_pt500_lhe_v3p2_bib10_ccnt_val/`

## 2026-11-22 11:11:55 — submit_bib.py BIB digi+reco
- commit: `3df2b60c441ebb25b303b1d229452791a7a15f97` (DIRTY — SHA does NOT capture the exact code)
- params: `--bib 1666 -e 1 --first-event 100 --events-per-job 1 --tagveto-coning --mem 30G --cpus 2`  (BIB `/blue/avery/share/mucol/bib/BIB_v9`, SIM `v3p1` reused)
- production:
  - `vbfH_bb_pt500_lhe_v3p2_bib1666_ccnt_bench`: array 52346016 (1 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/vbfH_bb_pt500_lhe_v3p2_bib1666_ccnt_bench/`
  - `vbfW_qq_pt500_lhe_v3p2_bib1666_ccnt_bench`: array 52346017 (1 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/vbfW_qq_pt500_lhe_v3p2_bib1666_ccnt_bench/`
  - `vbfZ_qq_pt500_lhe_v3p2_bib1666_ccnt_bench`: array 52346018 (1 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/vbfZ_qq_pt500_lhe_v3p2_bib1666_ccnt_bench/`
  - `vbfZ_qq_pt0to100_lhe_v3p2_bib1666_ccnt_bench`: array 52346019 (1 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/vbfZ_qq_pt0to100_lhe_v3p2_bib1666_ccnt_bench/`

## 2026-11-22 11:14:51 — submit_bib.py BIB digi+reco
- commit: `3df2b60c441ebb25b303b1d229452791a7a15f97` (DIRTY — SHA does NOT capture the exact code)
- params: `--bib 1666 -e 100 --first-event 156 --events-per-job 2 --calo-coning --mem 30G --cpus 2 --throttle 200`  (BIB `/blue/avery/share/mucol/bib/BIB_v9`, SIM `v3p1` reused)
- production:
  - `ZH_bbbb_lhe_v3p2_bib1666_cc`: array 52346217 (50 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/ZH_bbbb_lhe_v3p2_bib1666_cc/`

## 2026-11-22 11:20 — ZH 100 % BIB (cc): last 4-CPU tasks moved to 2 CPUs
- Array 52279644 now covers only events 2..155 (tasks 0..76). Its tasks 77..126 (events
  156..255) were cancelled before starting — still queued after >1 h while the 2-CPU tasks
  behind them ran — and resubmitted with 2 CPUs as 52346217.
- 2-CPU tasks (52341183, first 22 done): median 50 min, max 74 min, peak RSS 18.5 GB, CPU
  efficiency 66 % (34 % at 4 CPUs); no failures.

## 2026-11-22 12:35:13 — submit_bib.py BIB digi+reco
- commit: `3df2b60c441ebb25b303b1d229452791a7a15f97` (DIRTY — SHA does NOT capture the exact code)
- params: `--bib 1666 -e 18 --first-event 782 --events-per-job 2 --calo-coning --mem 30G --cpus 2`  (BIB `/blue/avery/share/mucol/bib/BIB_v9`, SIM `v3p1` reused)
- production:
  - `ZH_bbbb_lhe_v3p2_bib1666_cc`: array 52352764 (9 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/ZH_bbbb_lhe_v3p2_bib1666_cc/`

## 2026-11-22 12:55:16 — submit_bib.py BIB digi+reco
- commit: `3df2b60c441ebb25b303b1d229452791a7a15f97` (DIRTY — SHA does NOT capture the exact code)
- params: `--bib 1666 -e 18 --first-event 764 --events-per-job 2 --calo-coning --mem 30G --cpus 2`  (BIB `/blue/avery/share/mucol/bib/BIB_v9`, SIM `v3p1` reused)
- production:
  - `ZH_bbbb_lhe_v3p2_bib1666_cc`: array 52354342 (9 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/ZH_bbbb_lhe_v3p2_bib1666_cc/`

## 2026-11-22 13:17:09 — submit_bib.py BIB digi+reco
- commit: `3df2b60c441ebb25b303b1d229452791a7a15f97` (DIRTY — SHA does NOT capture the exact code)
- params: `--bib 1666 -e 1000 --first-event 0 --events-per-job 2 --tagveto-coning --mem 24G --cpus 2 --throttle 150`  (BIB `/blue/avery/share/mucol/bib/BIB_v9`, SIM `v3p1` reused)
- production:
  - `vbfH_bb_pt500_lhe_v3p2_bib1666_ccnt`: array 52355931 (500 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/vbfH_bb_pt500_lhe_v3p2_bib1666_ccnt/`
  - `vbfW_qq_pt500_lhe_v3p2_bib1666_ccnt`: array 52355932 (500 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/vbfW_qq_pt500_lhe_v3p2_bib1666_ccnt/`
  - `vbfZ_qq_pt500_lhe_v3p2_bib1666_ccnt`: array 52355933 (500 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/vbfZ_qq_pt500_lhe_v3p2_bib1666_ccnt/`

## 2026-11-22 13:17:09 — submit_bib.py BIB digi+reco
- commit: `3df2b60c441ebb25b303b1d229452791a7a15f97` (DIRTY — SHA does NOT capture the exact code)
- params: `--bib 0 -e 1000 --first-event 0 --events-per-job 50 --tagveto-coning --mem 8G --cpus 2`  (BIB `/blue/avery/share/mucol/bib/BIB_v9`, SIM `v3p1` reused)
- production:
  - `vbfH_bb_pt500_lhe_v3p2_bib0_ccnt`: array 52355934 (20 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/vbfH_bb_pt500_lhe_v3p2_bib0_ccnt/`
  - `vbfW_qq_pt500_lhe_v3p2_bib0_ccnt`: array 52355935 (20 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/vbfW_qq_pt500_lhe_v3p2_bib0_ccnt/`
  - `vbfZ_qq_pt500_lhe_v3p2_bib0_ccnt`: array 52355936 (20 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/vbfZ_qq_pt500_lhe_v3p2_bib0_ccnt/`

## 2026-11-22 12:40 — provenance of the DIRTY entries above; ZH time limit
- The VBF pt500 `_ccnt` submissions (52355931–36) and the tag-veto `val`/`bench` jobs were
  logged as DIRTY at `3df2b60`. The code they ran (k4ext `HardProcessTagVeto`,
  `steering/*_tagveto.py`, `bib_digireco.sh --tagveto-coning`) is committed unchanged as
  `7669f2e`.
- ZH 100 % BIB arrays 52341183 and 52346217: time limit lowered 24 h → 10 h in place
  (slowest 2-event task so far 5.6 h).

## 2026-11-22 13:25:22 — submit_bib.py BIB digi+reco
- commit: `ad64fc9c6b1e48586e4257d3f02669acc19685d9` (clean)
- params: `--bib 1666 -e 16 --first-event 748 --events-per-job 2 --calo-coning --mem 30G --cpus 2`  (BIB `/blue/avery/share/mucol/bib/BIB_v9`, SIM `v3p1` reused)
- production:
  - `ZH_bbbb_lhe_v3p2_bib1666_cc`: array 52356608 (8 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/ZH_bbbb_lhe_v3p2_bib1666_cc/`

## 2026-11-22 12:50 — tag-veto output suffix renamed `_ccnt` → `_ccnotag`
- `submit_bib.py --tagveto-coning` now writes `<KEY>_v3p2_bib<N>_ccnotag[_<tag>]/`. Every
  `_ccnt` path in the entries above now lives under the `_ccnotag` name.
- Arrays 52355931–36 and the bench/val jobs were submitted with `_ccnt`: their task tables
  (`logs/bib_*_ccnt_*.tasks`, file names unchanged) were rewritten to `_ccnotag` before most
  tasks started. The tasks already running at the change read the old path, so
  `<KEY>_..._ccnt` is a symlink to `<KEY>_..._ccnotag` until they finish; then the symlinks
  are removed. Finished bench/val dirs were renamed. SLURM job and log names keep `_ccnt`.

## 2026-11-22 15:17 — VBF pt500 `_ccnotag`: array throttle 150 → 250
- 52355931–33: all pending tasks were held by `JobArrayTaskLimit` while the group used 1096 of
  3870 avery-b CPUs. Raised to 250 per sample. Each task reads ~50 GB of BIB per event from
  /blue (Lustre); ~600 tasks of ours ≈ 20 GB/s averaged — watch for slower tasks.

## 2026-11-22 18:07 — VBF pt500 `_ccnotag`: array throttle removed (250 → none)
- Pending tasks were again all `JobArrayTaskLimit`. Measured with ~820 of our jobs running:
  BIB read 63–81 MB/s per task (≈11–12 min per event's 50 GB) vs ~95–115 MB/s unloaded, i.e.
  ~7–9 % on task time. Concurrency now bounded by the group's avery-b memory (31 TB / 24 GB).

## 2026-11-22 21:22:48 — submit_bib.py BIB digi+reco
- commit: `d6464a1a3cdbab5d7dacbcd842d7dad66f61535a` (clean)
- params: `--bib 1666 -e 500 --first-event 0 --events-per-job 1 --tagveto-coning --mem 24G --cpus 2`  (BIB `/blue/avery/share/mucol/bib/BIB_v9`, SIM `v3p1` reused)
- production:
  - `vbfH_bb_pt0to100_lhe_v3p2_bib1666_ccnotag`: array 52404098 (500 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/vbfH_bb_pt0to100_lhe_v3p2_bib1666_ccnotag/`

## 2026-11-22 21:22:48 — submit_bib.py BIB digi+reco
- commit: `d6464a1a3cdbab5d7dacbcd842d7dad66f61535a` (clean)
- params: `--bib 0 -e 500 --first-event 0 --events-per-job 50 --tagveto-coning --mem 8G --cpus 2`  (BIB `/blue/avery/share/mucol/bib/BIB_v9`, SIM `v3p1` reused)
- production:
  - `vbfH_bb_pt0to100_lhe_v3p2_bib0_ccnotag`: array 52404099 (10 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/vbfH_bb_pt0to100_lhe_v3p2_bib0_ccnotag/`

## 2026-11-23 01:02:53 — submit_bib.py BIB digi+reco
- commit: `d6464a1a3cdbab5d7dacbcd842d7dad66f61535a` (clean)
- params: `--bib 1666 -e 500 --first-event 0 --events-per-job 1 --tagveto-coning --mem 24G --cpus 2`  (BIB `/blue/avery/share/mucol/bib/BIB_v9`, SIM `v3p1` reused)
- production:
  - `vbfW_qq_pt0to100_lhe_v3p2_bib1666_ccnotag`: array 52427232 (500 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/vbfW_qq_pt0to100_lhe_v3p2_bib1666_ccnotag/`

## 2026-11-23 01:02:53 — submit_bib.py BIB digi+reco
- commit: `d6464a1a3cdbab5d7dacbcd842d7dad66f61535a` (clean)
- params: `--bib 0 -e 500 --first-event 0 --events-per-job 50 --tagveto-coning --mem 8G --cpus 2`  (BIB `/blue/avery/share/mucol/bib/BIB_v9`, SIM `v3p1` reused)
- production:
  - `vbfW_qq_pt0to100_lhe_v3p2_bib0_ccnotag`: array 52427233 (10 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/vbfW_qq_pt0to100_lhe_v3p2_bib0_ccnotag/`

## 2026-11-23 04:02:57 — submit_bib.py BIB digi+reco
- commit: `d6464a1a3cdbab5d7dacbcd842d7dad66f61535a` (clean)
- params: `--bib 1666 -e 500 --first-event 0 --events-per-job 1 --tagveto-coning --mem 24G --cpus 2`  (BIB `/blue/avery/share/mucol/bib/BIB_v9`, SIM `v3p1` reused)
- production:
  - `vbfZ_qq_pt0to100_lhe_v3p2_bib1666_ccnotag`: array 52445370 (500 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/vbfZ_qq_pt0to100_lhe_v3p2_bib1666_ccnotag/`

## 2026-11-23 04:02:57 — submit_bib.py BIB digi+reco
- commit: `d6464a1a3cdbab5d7dacbcd842d7dad66f61535a` (clean)
- params: `--bib 0 -e 500 --first-event 0 --events-per-job 50 --tagveto-coning --mem 8G --cpus 2`  (BIB `/blue/avery/share/mucol/bib/BIB_v9`, SIM `v3p1` reused)
- production:
  - `vbfZ_qq_pt0to100_lhe_v3p2_bib0_ccnotag`: array 52445371 (10 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/vbfZ_qq_pt0to100_lhe_v3p2_bib0_ccnotag/`

## 2026-11-23 06:43:00 — submit_bib.py BIB digi+reco
- commit: `d6464a1a3cdbab5d7dacbcd842d7dad66f61535a` (clean)
- params: `--bib 1666 -e 500 --first-event 0 --events-per-job 2 --tagveto-coning --mem 24G --cpus 2`  (BIB `/blue/avery/share/mucol/bib/BIB_v9`, SIM `v3p1` reused)
- production:
  - `vbfH_bb_pt100to200_lhe_v3p2_bib1666_ccnotag`: array 52457530 (250 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/vbfH_bb_pt100to200_lhe_v3p2_bib1666_ccnotag/`

## 2026-11-23 06:43:01 — submit_bib.py BIB digi+reco
- commit: `d6464a1a3cdbab5d7dacbcd842d7dad66f61535a` (clean)
- params: `--bib 0 -e 500 --first-event 0 --events-per-job 50 --tagveto-coning --mem 8G --cpus 2`  (BIB `/blue/avery/share/mucol/bib/BIB_v9`, SIM `v3p1` reused)
- production:
  - `vbfH_bb_pt100to200_lhe_v3p2_bib0_ccnotag`: array 52457531 (10 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/vbfH_bb_pt100to200_lhe_v3p2_bib0_ccnotag/`

## 2026-11-23 06:43:02 — submit_bib.py BIB digi+reco
- commit: `d6464a1a3cdbab5d7dacbcd842d7dad66f61535a` (clean)
- params: `--bib 1666 -e 500 --first-event 0 --events-per-job 2 --tagveto-coning --mem 24G --cpus 2`  (BIB `/blue/avery/share/mucol/bib/BIB_v9`, SIM `v3p1` reused)
- production:
  - `vbfW_qq_pt100to200_lhe_v3p2_bib1666_ccnotag`: array 52457535 (250 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/vbfW_qq_pt100to200_lhe_v3p2_bib1666_ccnotag/`

## 2026-11-23 06:43:03 — submit_bib.py BIB digi+reco
- commit: `d6464a1a3cdbab5d7dacbcd842d7dad66f61535a` (clean)
- params: `--bib 0 -e 500 --first-event 0 --events-per-job 50 --tagveto-coning --mem 8G --cpus 2`  (BIB `/blue/avery/share/mucol/bib/BIB_v9`, SIM `v3p1` reused)
- production:
  - `vbfW_qq_pt100to200_lhe_v3p2_bib0_ccnotag`: array 52457536 (10 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/vbfW_qq_pt100to200_lhe_v3p2_bib0_ccnotag/`

## 2026-11-23 10:03:06 — submit_bib.py BIB digi+reco
- commit: `d6464a1a3cdbab5d7dacbcd842d7dad66f61535a` (clean)
- params: `--bib 1666 -e 500 --first-event 0 --events-per-job 2 --tagveto-coning --mem 24G --cpus 2`  (BIB `/blue/avery/share/mucol/bib/BIB_v9`, SIM `v3p1` reused)
- production:
  - `vbfZ_qq_pt100to200_lhe_v3p2_bib1666_ccnotag`: array 52468781 (250 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/vbfZ_qq_pt100to200_lhe_v3p2_bib1666_ccnotag/`

## 2026-11-23 10:03:06 — submit_bib.py BIB digi+reco
- commit: `d6464a1a3cdbab5d7dacbcd842d7dad66f61535a` (clean)
- params: `--bib 0 -e 500 --first-event 0 --events-per-job 50 --tagveto-coning --mem 8G --cpus 2`  (BIB `/blue/avery/share/mucol/bib/BIB_v9`, SIM `v3p1` reused)
- production:
  - `vbfZ_qq_pt100to200_lhe_v3p2_bib0_ccnotag`: array 52468783 (10 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/vbfZ_qq_pt100to200_lhe_v3p2_bib0_ccnotag/`

## 2026-11-23 10:03:07 — submit_bib.py BIB digi+reco
- commit: `d6464a1a3cdbab5d7dacbcd842d7dad66f61535a` (clean)
- params: `--bib 1666 -e 500 --first-event 0 --events-per-job 2 --tagveto-coning --mem 24G --cpus 2`  (BIB `/blue/avery/share/mucol/bib/BIB_v9`, SIM `v3p1` reused)
- production:
  - `vbfZ_qq_pt200to300_lhe_v3p2_bib1666_ccnotag`: array 52468785 (250 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/vbfZ_qq_pt200to300_lhe_v3p2_bib1666_ccnotag/`

## 2026-11-23 10:03:08 — submit_bib.py BIB digi+reco
- commit: `d6464a1a3cdbab5d7dacbcd842d7dad66f61535a` (clean)
- params: `--bib 0 -e 500 --first-event 0 --events-per-job 50 --tagveto-coning --mem 8G --cpus 2`  (BIB `/blue/avery/share/mucol/bib/BIB_v9`, SIM `v3p1` reused)
- production:
  - `vbfZ_qq_pt200to300_lhe_v3p2_bib0_ccnotag`: array 52468786 (10 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/vbfZ_qq_pt200to300_lhe_v3p2_bib0_ccnotag/`

## 2026-11-23 20:35 — 100 % BIB timeouts; resubmission plan (counts of 14:31, unchanged at submission)
- Lost to time limits (or 4 OOM at 24G): ZH 28 events, vbfH/W/Z pt500 360/226/314 of 1000, vbfH/W
  pt0to100 149/99 of 500. The 14 ZH timeouts come from the 24 h → 10 h cut of 2026-11-22, which
  was applied to running tasks too. Completed-only samples are biased in boson eta: do not use
  them until the missing events are in.
- Resubmitted below with `--missing` (1 event per job, 32G, 48 h, original seeds). The slice
  feeder was stopped; its last samples now use the same settings.

## 2026-11-23 20:33:24 — submit_bib.py BIB digi+reco
- commit: `3bbc07f0e513412b176cd3bcbd73ec08e0097795` (clean)
- params: `--bib 1666 -e 1000 --first-event 0 --events-per-job 1 --calo-coning --mem 32G --cpus 2 --missing 2`  (BIB `/blue/avery/share/mucol/bib/BIB_v9`, SIM `v3p1` reused)
- production:
  - `ZH_bbbb_lhe_v3p2_bib1666_cc`: array 52518930 (28 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/ZH_bbbb_lhe_v3p2_bib1666_cc/`

## 2026-11-23 20:36:49 — submit_bib.py BIB digi+reco
- commit: `3bbc07f0e513412b176cd3bcbd73ec08e0097795` (clean)
- params: `--bib 1666 -e 1000 --first-event 0 --events-per-job 1 --tagveto-coning --mem 32G --cpus 2 --missing 2`  (BIB `/blue/avery/share/mucol/bib/BIB_v9`, SIM `v3p1` reused)
- production:
  - `vbfH_bb_pt500_lhe_v3p2_bib1666_ccnotag`: array 52519130 (360 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/vbfH_bb_pt500_lhe_v3p2_bib1666_ccnotag/`
  - `vbfW_qq_pt500_lhe_v3p2_bib1666_ccnotag`: array 52519131 (226 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/vbfW_qq_pt500_lhe_v3p2_bib1666_ccnotag/`
  - `vbfZ_qq_pt500_lhe_v3p2_bib1666_ccnotag`: array 52519132 (314 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/vbfZ_qq_pt500_lhe_v3p2_bib1666_ccnotag/`

## 2026-11-23 20:39:07 — submit_bib.py BIB digi+reco
- commit: `3bbc07f0e513412b176cd3bcbd73ec08e0097795` (clean)
- params: `--bib 1666 -e 500 --first-event 0 --events-per-job 1 --tagveto-coning --mem 32G --cpus 2 --missing 1`  (BIB `/blue/avery/share/mucol/bib/BIB_v9`, SIM `v3p1` reused)
- production:
  - `vbfH_bb_pt0to100_lhe_v3p2_bib1666_ccnotag`: array 52519434 (149 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/vbfH_bb_pt0to100_lhe_v3p2_bib1666_ccnotag/`
  - `vbfW_qq_pt0to100_lhe_v3p2_bib1666_ccnotag`: array 52519435 (99 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/vbfW_qq_pt0to100_lhe_v3p2_bib1666_ccnotag/`

## 2026-11-23 — slice feeder restarted after the `--missing` submissions
- Remaining batches: vbfZ_qq_pt300to400, then pt400to500 (500 one-event tasks each, 48 h, 32G),
  one at a time when running+pending production tasks < 1000.

## 2026-11-24 07:02:25 — submit_bib.py BIB digi+reco
- commit: `cd8678139e03fce9828d898bbd57f573aa9e5226` (clean)
- params: `--bib 1666 -e 500 --first-event 0 --events-per-job 1 --tagveto-coning --mem 32G --cpus 2`  (BIB `/blue/avery/share/mucol/bib/BIB_v9`, SIM `v3p1` reused)
- production:
  - `vbfZ_qq_pt300to400_lhe_v3p2_bib1666_ccnotag`: array 52567163 (500 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/vbfZ_qq_pt300to400_lhe_v3p2_bib1666_ccnotag/`

## 2026-11-24 07:02:25 — submit_bib.py BIB digi+reco
- commit: `cd8678139e03fce9828d898bbd57f573aa9e5226` (clean)
- params: `--bib 0 -e 500 --first-event 0 --events-per-job 50 --tagveto-coning --mem 8G --cpus 2`  (BIB `/blue/avery/share/mucol/bib/BIB_v9`, SIM `v3p1` reused)
- production:
  - `vbfZ_qq_pt300to400_lhe_v3p2_bib0_ccnotag`: array 52567164 (10 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/vbfZ_qq_pt300to400_lhe_v3p2_bib0_ccnotag/`

## 2026-11-24 19:49 — pt500 `--missing` reruns moved to `avery`; limits lowered (in place)
- Moved avery-b → avery, waiting tasks only: 52519130_[356-359] (vbfH), 52519131_[111-225] (vbfW),
  52519132_[0-130] (vbfZ) = 250. Running cap 35 each on 52519131/52519132. The other 183 vbfZ
  (131-313) follow once fewer than 250 are on avery (job 52672032, `output/bib_debug/bib_pt500_avery_rest.sh`).
- Limits of waiting tasks: pt500 24 h / 28G; vbfH/W pt0to100 (52519434/5) 36 h / 28G. Basis: 475
  finished reruns, 99 % under 17 h, max 18.8 h, peak RSS 23.8 GB. Running tasks unchanged.

## 2026-11-25 08:22:48 — submit_bib.py BIB digi+reco
- commit: `cd8678139e03fce9828d898bbd57f573aa9e5226` (clean)
- params: `--bib 1666 -e 500 --first-event 0 --events-per-job 1 --tagveto-coning --mem 32G --cpus 2`  (BIB `/blue/avery/share/mucol/bib/BIB_v9`, SIM `v3p1` reused)
- production:
  - `vbfZ_qq_pt400to500_lhe_v3p2_bib1666_ccnotag`: array 52753919 (500 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/vbfZ_qq_pt400to500_lhe_v3p2_bib1666_ccnotag/`

## 2026-11-25 08:22:49 — submit_bib.py BIB digi+reco
- commit: `cd8678139e03fce9828d898bbd57f573aa9e5226` (clean)
- params: `--bib 0 -e 500 --first-event 0 --events-per-job 50 --tagveto-coning --mem 8G --cpus 2`  (BIB `/blue/avery/share/mucol/bib/BIB_v9`, SIM `v3p1` reused)
- production:
  - `vbfZ_qq_pt400to500_lhe_v3p2_bib0_ccnotag`: array 52753920 (10 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/vbfZ_qq_pt400to500_lhe_v3p2_bib0_ccnotag/`

## 2026-11-26 13:43:12 — submit_bib.py BIB digi+reco
- commit: `cd8678139e03fce9828d898bbd57f573aa9e5226` (DIRTY — SHA does NOT capture the exact code)
- params: `--bib 1666 -e 500 --first-event 0 --events-per-job 1 --tagveto-coning --mem 28G --cpus 2 --missing 1`  (BIB `/blue/avery/share/mucol/bib/BIB_v9`, SIM `v3p1` reused)
- production:
  - `vbfH_bb_pt0to100_lhe_v3p2_bib1666_ccnotag`: array 52932344 (6 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/vbfH_bb_pt0to100_lhe_v3p2_bib1666_ccnotag/`
  - `vbfW_qq_pt0to100_lhe_v3p2_bib1666_ccnotag`: array 52932345 (3 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/vbfW_qq_pt0to100_lhe_v3p2_bib1666_ccnotag/`
  - `vbfZ_qq_pt0to100_lhe_v3p2_bib1666_ccnotag`: array 52932346 (115 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/vbfZ_qq_pt0to100_lhe_v3p2_bib1666_ccnotag/`

## 2026-11-26 13:45:28 — submit_bib.py BIB digi+reco
- commit: `cd8678139e03fce9828d898bbd57f573aa9e5226` (DIRTY — SHA does NOT capture the exact code)
- params: `--bib 1666 -e 500 --first-event 0 --events-per-job 1 --tagveto-coning --mem 28G --cpus 2 --missing 2`  (BIB `/blue/avery/share/mucol/bib/BIB_v9`, SIM `v3p1` reused)
- production:
  - `vbfH_bb_pt100to200_lhe_v3p2_bib1666_ccnotag`: array 52932520 (234 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/vbfH_bb_pt100to200_lhe_v3p2_bib1666_ccnotag/`
  - `vbfW_qq_pt100to200_lhe_v3p2_bib1666_ccnotag`: array 52932521 (88 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/vbfW_qq_pt100to200_lhe_v3p2_bib1666_ccnotag/`
  - `vbfZ_qq_pt100to200_lhe_v3p2_bib1666_ccnotag`: array 52932522 (124 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/vbfZ_qq_pt100to200_lhe_v3p2_bib1666_ccnotag/`
  - `vbfZ_qq_pt200to300_lhe_v3p2_bib1666_ccnotag`: array 52932523 (72 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/vbfZ_qq_pt200to300_lhe_v3p2_bib1666_ccnotag/`

## 2026-12-01 19:58:38 — submit_bib.py BIB digi+reco
- commit: `30ca63a95a3be8b39462c1573863c7ef14a40e4d` (clean)
- params: `--bib 833 -e 1000 --first-event 0 --events-per-job 5 --calo-coning --mem 24G --cpus 2`  (BIB `/blue/avery/share/mucol/bib/BIB_v9`, SIM `v3p1` reused)
- production:
  - `ZH_bbbb_lhe_v3p2_bib833_cc`: array 53747271 (200 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/ZH_bbbb_lhe_v3p2_bib833_cc/`

## 2026-12-01 19:58:39 — submit_bib.py BIB digi+reco
- commit: `30ca63a95a3be8b39462c1573863c7ef14a40e4d` (clean)
- params: `--bib 833 -e 1000 --first-event 0 --events-per-job 5 --tagveto-coning --mem 24G --cpus 2`  (BIB `/blue/avery/share/mucol/bib/BIB_v9`, SIM `v3p1` reused)
- production:
  - `vbfH_bb_pt500_lhe_v3p2_bib833_ccnotag`: array 53747283 (200 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/vbfH_bb_pt500_lhe_v3p2_bib833_ccnotag/`
  - `vbfW_qq_pt500_lhe_v3p2_bib833_ccnotag`: array 53747286 (200 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/vbfW_qq_pt500_lhe_v3p2_bib833_ccnotag/`
  - `vbfZ_qq_pt500_lhe_v3p2_bib833_ccnotag`: array 53747290 (200 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/vbfZ_qq_pt500_lhe_v3p2_bib833_ccnotag/`

## 2026-12-01 19:58:41 — submit_bib.py BIB digi+reco
- commit: `30ca63a95a3be8b39462c1573863c7ef14a40e4d` (clean)
- params: `--bib 833 -e 500 --first-event 0 --events-per-job 5 --tagveto-coning --mem 24G --cpus 2`  (BIB `/blue/avery/share/mucol/bib/BIB_v9`, SIM `v3p1` reused)
- production:
  - `vbfH_bb_pt100to200_lhe_v3p2_bib833_ccnotag`: array 53747312 (100 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/vbfH_bb_pt100to200_lhe_v3p2_bib833_ccnotag/`
  - `vbfW_qq_pt100to200_lhe_v3p2_bib833_ccnotag`: array 53747313 (100 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/vbfW_qq_pt100to200_lhe_v3p2_bib833_ccnotag/`
  - `vbfZ_qq_pt100to200_lhe_v3p2_bib833_ccnotag`: array 53747314 (100 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/vbfZ_qq_pt100to200_lhe_v3p2_bib833_ccnotag/`
  - `vbfZ_qq_pt200to300_lhe_v3p2_bib833_ccnotag`: array 53747315 (100 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/vbfZ_qq_pt200to300_lhe_v3p2_bib833_ccnotag/`
  - `vbfZ_qq_pt300to400_lhe_v3p2_bib833_ccnotag`: array 53747316 (100 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/vbfZ_qq_pt300to400_lhe_v3p2_bib833_ccnotag/`
  - `vbfZ_qq_pt400to500_lhe_v3p2_bib833_ccnotag`: array 53747317 (100 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/vbfZ_qq_pt400to500_lhe_v3p2_bib833_ccnotag/`

## 2026-12-01 19:58:42 — submit_bib.py BIB digi+reco
- commit: `30ca63a95a3be8b39462c1573863c7ef14a40e4d` (clean)
- params: `--bib 833 -e 500 --first-event 0 --events-per-job 2 --tagveto-coning --mem 24G --cpus 2`  (BIB `/blue/avery/share/mucol/bib/BIB_v9`, SIM `v3p1` reused)
- production:
  - `vbfH_bb_pt0to100_lhe_v3p2_bib833_ccnotag`: array 53747328 (250 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/vbfH_bb_pt0to100_lhe_v3p2_bib833_ccnotag/`
  - `vbfW_qq_pt0to100_lhe_v3p2_bib833_ccnotag`: array 53747330 (250 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/vbfW_qq_pt0to100_lhe_v3p2_bib833_ccnotag/`
  - `vbfZ_qq_pt0to100_lhe_v3p2_bib833_ccnotag`: array 53747331 (250 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/vbfZ_qq_pt0to100_lhe_v3p2_bib833_ccnotag/`

## 2026-12-01 19:58:42 — submit_bib.py BIB digi+reco
- commit: `30ca63a95a3be8b39462c1573863c7ef14a40e4d` (clean)
- params: `--bib 167 -e 1000 --first-event 0 --events-per-job 25 --calo-coning --mem 10G --cpus 2`  (BIB `/blue/avery/share/mucol/bib/BIB_v9`, SIM `v3p1` reused)
- production:
  - `ZH_bbbb_lhe_v3p2_bib167_cc`: array 53747337 (40 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/ZH_bbbb_lhe_v3p2_bib167_cc/`

## 2026-12-01 19:58:42 — submit_bib.py BIB digi+reco
- commit: `30ca63a95a3be8b39462c1573863c7ef14a40e4d` (clean)
- params: `--bib 167 -e 1000 --first-event 0 --events-per-job 25 --tagveto-coning --mem 10G --cpus 2`  (BIB `/blue/avery/share/mucol/bib/BIB_v9`, SIM `v3p1` reused)
- production:
  - `vbfH_bb_pt500_lhe_v3p2_bib167_ccnotag`: array 53747344 (40 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/vbfH_bb_pt500_lhe_v3p2_bib167_ccnotag/`
  - `vbfW_qq_pt500_lhe_v3p2_bib167_ccnotag`: array 53747347 (40 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/vbfW_qq_pt500_lhe_v3p2_bib167_ccnotag/`
  - `vbfZ_qq_pt500_lhe_v3p2_bib167_ccnotag`: array 53747348 (40 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/vbfZ_qq_pt500_lhe_v3p2_bib167_ccnotag/`

## 2026-12-01 19:58:43 — submit_bib.py BIB digi+reco
- commit: `30ca63a95a3be8b39462c1573863c7ef14a40e4d` (clean)
- params: `--bib 167 -e 500 --first-event 0 --events-per-job 25 --tagveto-coning --mem 10G --cpus 2`  (BIB `/blue/avery/share/mucol/bib/BIB_v9`, SIM `v3p1` reused)
- production:
  - `vbfH_bb_pt0to100_lhe_v3p2_bib167_ccnotag`: array 53747352 (20 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/vbfH_bb_pt0to100_lhe_v3p2_bib167_ccnotag/`
  - `vbfW_qq_pt0to100_lhe_v3p2_bib167_ccnotag`: array 53747353 (20 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/vbfW_qq_pt0to100_lhe_v3p2_bib167_ccnotag/`
  - `vbfZ_qq_pt0to100_lhe_v3p2_bib167_ccnotag`: array 53747354 (20 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/vbfZ_qq_pt0to100_lhe_v3p2_bib167_ccnotag/`
  - `vbfH_bb_pt100to200_lhe_v3p2_bib167_ccnotag`: array 53747355 (20 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/vbfH_bb_pt100to200_lhe_v3p2_bib167_ccnotag/`
  - `vbfW_qq_pt100to200_lhe_v3p2_bib167_ccnotag`: array 53747356 (20 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/vbfW_qq_pt100to200_lhe_v3p2_bib167_ccnotag/`
  - `vbfZ_qq_pt100to200_lhe_v3p2_bib167_ccnotag`: array 53747357 (20 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/vbfZ_qq_pt100to200_lhe_v3p2_bib167_ccnotag/`
  - `vbfZ_qq_pt200to300_lhe_v3p2_bib167_ccnotag`: array 53747358 (20 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/vbfZ_qq_pt200to300_lhe_v3p2_bib167_ccnotag/`
  - `vbfZ_qq_pt300to400_lhe_v3p2_bib167_ccnotag`: array 53747359 (20 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/vbfZ_qq_pt300to400_lhe_v3p2_bib167_ccnotag/`
  - `vbfZ_qq_pt400to500_lhe_v3p2_bib167_ccnotag`: array 53747360 (20 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/vbfZ_qq_pt400to500_lhe_v3p2_bib167_ccnotag/`

## 2026-12-08 15:56:17 — submit_bib.py BIB digi+reco
- commit: `5b1115c9eed2b0158d846e6857c9ace4472cdfad` (clean)
- params: `--bib 1666 -e 1 --first-event 0 --events-per-job 1 --split --keep-digi --calo-coning --mem 40G --cpus 2 --seed-group 2`  (BIB `/blue/avery/share/mucol/bib/BIB_v9`, SIM `v3p1` reused)
- production:
  - `ZH_bbbb_lhe_v3p3_bib1666_cc`: array 54694028 (1 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/ZH_bbbb_lhe_v3p3_bib1666_cc/`

## 2026-12-08 15:56:23 — submit_bib.py BIB digi+reco
- commit: `5b1115c9eed2b0158d846e6857c9ace4472cdfad` (clean)
- params: `--bib 1666 -e 1999 --first-event 1 --events-per-job 1 --split --keep-digi --calo-coning --mem 40G --cpus 2 --seed-group 2 --throttle 200 --dependency afterok:54694028`  (BIB `/blue/avery/share/mucol/bib/BIB_v9`, SIM `v3p1` reused)
- production:
  - `ZH_bbbb_lhe_v3p3_bib1666_cc`: array 54694030 (1999 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/ZH_bbbb_lhe_v3p3_bib1666_cc/`

## 2026-12-08 15:56:23 — submit_bib.py BIB digi+reco
- commit: `5b1115c9eed2b0158d846e6857c9ace4472cdfad` (clean)
- params: `--bib 833 -e 2000 --first-event 0 --events-per-job 5 --split --keep-digi --calo-coning --mem 24G --cpus 2 --dependency afterok:54694028`  (BIB `/blue/avery/share/mucol/bib/BIB_v9`, SIM `v3p1` reused)
- production:
  - `ZH_bbbb_lhe_v3p3_bib833_cc`: array 54694031 (400 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/ZH_bbbb_lhe_v3p3_bib833_cc/`

## 2026-12-08 15:56:23 — submit_bib.py BIB digi+reco
- commit: `5b1115c9eed2b0158d846e6857c9ace4472cdfad` (clean)
- params: `--bib 167 -e 2000 --first-event 0 --events-per-job 25 --split --keep-digi --calo-coning --mem 12G --cpus 2 --dependency afterok:54694028`  (BIB `/blue/avery/share/mucol/bib/BIB_v9`, SIM `v3p1` reused)
- production:
  - `ZH_bbbb_lhe_v3p3_bib167_cc`: array 54694032 (80 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/ZH_bbbb_lhe_v3p3_bib167_cc/`

## 2026-12-08 15:56:23 — submit_bib.py BIB digi
- commit: `5b1115c9eed2b0158d846e6857c9ace4472cdfad` (clean)
- params: `--bib 0 -e 2000 --first-event 0 --events-per-job 50 --digi-only --calo-coning --mem 8G --cpus 1`  (BIB `/blue/avery/share/mucol/bib/BIB_v9`, SIM `v3p1` reused)
- production:
  - `ZH_bbbb_lhe_v3p3_bib0_cc`: array 54694033 (40 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/ZH_bbbb_lhe_v3p3_bib0_cc/`

## 2026-12-09 14:45:07 — submit_bib.py BIB digi+reco
- commit: `3624693bb8222e8629bdc618d1d308a2489e34dd` (clean)
- params: `--bib 1666 -e 1 --first-event 0 --events-per-job 1 --split --tagveto-coning --mem 40G --cpus 2 --seed-group 1`  (BIB `/blue/avery/share/mucol/bib/BIB_v9`, SIM `v3p1` reused)
- production:
  - `vbfZ_qq_pt0to100_lhe_v3p3_bib1666_ccnotag`: array 54876535 (1 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/vbfZ_qq_pt0to100_lhe_v3p3_bib1666_ccnotag/`

## 2026-12-09 14:45:14 — submit_bib.py BIB digi+reco
- commit: `3624693bb8222e8629bdc618d1d308a2489e34dd` (clean)
- params: `--bib 1666 -e 500 --first-event 0 --events-per-job 1 --split --tagveto-coning --mem 40G --cpus 2 --seed-group 1 --dependency afterok:54876535`  (BIB `/blue/avery/share/mucol/bib/BIB_v9`, SIM `v3p1` reused)
- production:
  - `vbfH_bb_pt0to100_lhe_v3p3_bib1666_ccnotag`: array 54876556 (500 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/vbfH_bb_pt0to100_lhe_v3p3_bib1666_ccnotag/`

## 2026-12-09 14:45:15 — submit_bib.py BIB digi+reco
- commit: `3624693bb8222e8629bdc618d1d308a2489e34dd` (clean)
- params: `--bib 1666 -e 500 --first-event 500 --events-per-job 1 --split --tagveto-coning --mem 40G --cpus 2 --seed-group 1 --dependency afterok:54876535`  (BIB `/blue/avery/share/mucol/bib/BIB_v9`, SIM `v3p1` reused)
- production:
  - `vbfH_bb_pt0to100_lhe_v3p3_bib1666_ccnotag`: array 54876564 (500 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/vbfH_bb_pt0to100_lhe_v3p3_bib1666_ccnotag/`

## 2026-12-09 14:45:15 — submit_bib.py BIB digi+reco
- commit: `3624693bb8222e8629bdc618d1d308a2489e34dd` (clean)
- params: `--bib 1666 -e 500 --first-event 1000 --events-per-job 1 --split --tagveto-coning --mem 40G --cpus 2 --seed-group 1 --dependency afterok:54876535`  (BIB `/blue/avery/share/mucol/bib/BIB_v9`, SIM `v3p1` reused)
- production:
  - `vbfH_bb_pt0to100_lhe_v3p3_bib1666_ccnotag`: array 54876567 (500 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/vbfH_bb_pt0to100_lhe_v3p3_bib1666_ccnotag/`

## 2026-12-09 14:45:15 — submit_bib.py BIB digi+reco
- commit: `3624693bb8222e8629bdc618d1d308a2489e34dd` (clean)
- params: `--bib 1666 -e 500 --first-event 1500 --events-per-job 1 --split --tagveto-coning --mem 40G --cpus 2 --seed-group 1 --dependency afterok:54876535`  (BIB `/blue/avery/share/mucol/bib/BIB_v9`, SIM `v3p1` reused)
- production:
  - `vbfH_bb_pt0to100_lhe_v3p3_bib1666_ccnotag`: array 54876571 (500 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/vbfH_bb_pt0to100_lhe_v3p3_bib1666_ccnotag/`

## 2026-12-09 14:55 — v3.3 VBF BIB production: plan, limits, canary on `avery`, feeder (manual)
- Samples, in submission (= priority) order: vbfH_bb/vbfW_qq/vbfZ_qq pt0to100, the same three
  pt100to200, then vbfZ_qq pt200to300, pt300to400, pt400to500, pt500 (`_lhe`). N = 2000 each,
  `--tagveto-coning` (`_ccnotag`). BIB 1666/833/167: `--split`, **no** `--keep-digi` (no
  calibration re-RECO is planned for the BIB samples). BIB 0: `--digi-only` (RECO waits for the
  cluster calibrations).
- Seeds pair with v3.2: 1666 one event per task with `--seed-group` = the v3.2 events per job
  (1: pt0to100, Z pt300to400, Z pt400to500; 2: pt100to200, Z pt200to300, Z pt500); 833 two events
  per task for pt0to100, five otherwise; 167 25; 0 50. Checked before submitting, for all 40
  sample x level: the `--dry-run` first seeds and the seed of every event of the v3.2 range
  (0-499, 0-999 for pt500) equal the v3.2 task tables. `--missing` must be given that seed group
  (2, not 1, for the seed-group-2 samples at 1666).
- Limits (`--time` does not appear in the params lines): 1666 40G / 96 h / 2 CPU; 833 24G / 48 h;
  167 12G / 24 h; 0 8G / 4 h / 1 CPU; qos avery-b. 1666 is submitted in 500-event chunks.
- Canary 54876535 (vbfZ_qq_pt0to100 event 0, 100 %) moved avery-b → avery before starting: it was
  pending on Priority behind ~2950 avery-b tasks of another group user. Stage 1 so far: vbfH_bb
  pt0to100 1666, arrays 54876556 / 54876564 / 54876567 / 54876571, all `afterok:54876535`; the
  queue cap stops the rest.
- Feeder + watcher: SLURM job `v3p3_vbf_driver` (first 54877389, qos avery, 1 CPU, 4G),
  `output/bib_debug/v3p3_vbf/driver.py` (not in the repo; plan in `plan.py`, log `driver.log`,
  status `status.md`, state `state.json`). Not a nohup process: it would die with the interactive
  job. Each instance queues its successor with `--dependency=afterany:<itself>`, so it survives its
  time limit, a crash and the end of the session. It feeds the next unit when queued jobs + unit
  <= 2900; when a sample x level drains it counts events with uproot and resubmits the missing
  ones with `--missing <seed group>` (OOM: 1.5x memory; TIMEOUT at the full 96 h: qos avery,
  7 days), at most 3 rounds, then flags it. If the canary fails it cancels the dependents and halts.
  `touch .../STOP` pauses it.
- Maintenance 2026-12-15 05:00 → 12-17 23:59 (all nodes): only inside the window where a full
  limit would overlap it, the driver sets TimeMin on pending arrays (1666 24 h, 833 12 h, 167 6 h)
  so tasks can still start with the time left; those that time out are rerun with `--missing`.
  Removed again otherwise, so backfill never shortens limits at random.

## 2026-12-10 20:15 — v3.3 VBF canary done; 100 % limits (driver)
- Canary 54876535 (vbfZ_qq_pt0to100_lhe event 0, 100 % BIB): digi 0.45 h / 23.7 GB, reco 28.87 h / 25.8 GB.
- 100 % limits 40G/96:00:00 -> 40G/96:00:00 (auto rule: canary peak RSS 25.8 GB + 14 GB (v3.2 tail excess)).
- Updated in place (pending tasks): none needed.

## 2026-12-11 01:15:34 — submit_bib.py BIB digi+reco
- commit: `f08c877311cc505e59f493ba4c8de271c37e6c00` (clean)
- params: `--bib 833 -e 2000 --first-event 0 --events-per-job 2 --split --tagveto-coning --mem 24G --cpus 2`  (BIB `/blue/avery/share/mucol/bib/BIB_v9`, SIM `v3p1` reused)
- production:
  - `vbfH_bb_pt0to100_lhe_v3p3_bib833_ccnotag`: array 55219920 (1000 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/vbfH_bb_pt0to100_lhe_v3p3_bib833_ccnotag/`

## 2026-12-11 02:55:42 — submit_bib.py BIB digi+reco
- commit: `fc9d2accabaaf934b6577d67046b4e72921b4e35` (clean)
- params: `--bib 167 -e 2000 --first-event 0 --events-per-job 25 --split --tagveto-coning --mem 12G --cpus 2`  (BIB `/blue/avery/share/mucol/bib/BIB_v9`, SIM `v3p1` reused)
- production:
  - `vbfH_bb_pt0to100_lhe_v3p3_bib167_ccnotag`: array 55228515 (80 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/vbfH_bb_pt0to100_lhe_v3p3_bib167_ccnotag/`

## 2026-12-11 03:55:49 — submit_bib.py BIB digi
- commit: `47d809360ea49a79030ba8ffe096893c403e0120` (clean)
- params: `--bib 0 -e 2000 --first-event 0 --events-per-job 50 --digi-only --tagveto-coning --mem 8G --cpus 1`  (BIB `/blue/avery/share/mucol/bib/BIB_v9`, SIM `v3p1` reused)
- production:
  - `vbfH_bb_pt0to100_lhe_v3p3_bib0_ccnotag`: array 55231973 (40 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/vbfH_bb_pt0to100_lhe_v3p3_bib0_ccnotag/`

## 2026-12-11 13:46:13 — submit_bib.py BIB digi+reco
- commit: `db58985af9682e0af6681fa05cc17de4343e69c2` (clean)
- params: `--bib 1666 -e 500 --first-event 0 --events-per-job 1 --split --tagveto-coning --mem 40G --cpus 2 --seed-group 1`  (BIB `/blue/avery/share/mucol/bib/BIB_v9`, SIM `v3p1` reused)
- production:
  - `vbfW_qq_pt0to100_lhe_v3p3_bib1666_ccnotag`: array 55273989 (500 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/vbfW_qq_pt0to100_lhe_v3p3_bib1666_ccnotag/`

## 2026-12-11 14:46:51 — submit_bib.py BIB digi
- commit: `d2a0a9a88a3bdcd8dda99f5b27eb6c4e4704aa71` (clean)
- params: `--bib 0 -e 2000 --first-event 0 --events-per-job 1 --digi-only --tagveto-coning --mem 8G --cpus 1 --missing 50`  (BIB `/blue/avery/share/mucol/bib/BIB_v9`, SIM `v3p1` reused)
- production:
  - `vbfH_bb_pt0to100_lhe_v3p3_bib0_ccnotag`: array 55289957 (50 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/vbfH_bb_pt0to100_lhe_v3p3_bib0_ccnotag/`

## 2026-12-11 14:46 — v3.3 VBF vbfH_bb_pt0to100_lhe_v3p3_bib0_ccnotag: --missing round 1 (driver)
- 50 events missing (previous states {'COMPLETED': 39, 'FAILED': 1, 'TIMEOUT_full': 0}): array 55289957, 8G / 04:00:00 / qos avery-b, seed group 50.

## 2026-12-11 16:22:17 — submit_bib.py BIB digi+reco
- commit: `f71b3f7e62ea4e682dc39de55f2ca695e9f42060` (clean)
- params: `--bib 0 -e 2000 --first-event 0 --events-per-job 50 --split --calo-coning --mem 8G --cpus 1`  (BIB `/blue/avery/share/mucol/bib/BIB_v9`, SIM `v3p1` reused)
- production:
  - `ZH_bbbb_lhe_v3p3_bib0_cc_nocalib`: array 55321337 (40 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/ZH_bbbb_lhe_v3p3_bib0_cc_nocalib/`

## 2026-12-11 16:22:18 — submit_bib.py BIB digi+reco
- commit: `f71b3f7e62ea4e682dc39de55f2ca695e9f42060` (clean)
- params: `--bib 0 -e 2000 --first-event 0 --events-per-job 50 --split --tagveto-coning --mem 8G --cpus 1`  (BIB `/blue/avery/share/mucol/bib/BIB_v9`, SIM `v3p1` reused)
- production:
  - `vbfH_bb_pt0to100_lhe_v3p3_bib0_ccnotag_nocalib`: array 55321338 (40 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/vbfH_bb_pt0to100_lhe_v3p3_bib0_ccnotag_nocalib/`
  - `vbfW_qq_pt0to100_lhe_v3p3_bib0_ccnotag_nocalib`: array 55321339 (40 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/vbfW_qq_pt0to100_lhe_v3p3_bib0_ccnotag_nocalib/`
  - `vbfZ_qq_pt0to100_lhe_v3p3_bib0_ccnotag_nocalib`: array 55321341 (40 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/vbfZ_qq_pt0to100_lhe_v3p3_bib0_ccnotag_nocalib/`
  - `vbfH_bb_pt100to200_lhe_v3p3_bib0_ccnotag_nocalib`: array 55321342 (40 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/vbfH_bb_pt100to200_lhe_v3p3_bib0_ccnotag_nocalib/`
  - `vbfW_qq_pt100to200_lhe_v3p3_bib0_ccnotag_nocalib`: array 55321343 (40 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/vbfW_qq_pt100to200_lhe_v3p3_bib0_ccnotag_nocalib/`
  - `vbfZ_qq_pt100to200_lhe_v3p3_bib0_ccnotag_nocalib`: array 55321344 (40 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/vbfZ_qq_pt100to200_lhe_v3p3_bib0_ccnotag_nocalib/`
  - `vbfZ_qq_pt200to300_lhe_v3p3_bib0_ccnotag_nocalib`: array 55321345 (40 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/vbfZ_qq_pt200to300_lhe_v3p3_bib0_ccnotag_nocalib/`
  - `vbfZ_qq_pt300to400_lhe_v3p3_bib0_ccnotag_nocalib`: array 55321346 (40 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/vbfZ_qq_pt300to400_lhe_v3p3_bib0_ccnotag_nocalib/`
  - `vbfZ_qq_pt400to500_lhe_v3p3_bib0_ccnotag_nocalib`: array 55321347 (40 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/vbfZ_qq_pt400to500_lhe_v3p3_bib0_ccnotag_nocalib/`
  - `vbfZ_qq_pt500_lhe_v3p3_bib0_ccnotag_nocalib`: array 55321348 (40 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/vbfZ_qq_pt500_lhe_v3p3_bib0_ccnotag_nocalib/`

## 2026-12-11 16:30 — v3.3 no-BIB DIGI+RECO without calibration, `_nocalib` (manual)
- Purpose: no-BIB twins for one-to-one comparison with the v3.3 BIB samples, which are
  reconstructed without the Pandora calibration. ZH + the 10 VBF samples of the v3.3 BIB
  production, 2000 events each, `--split` (the same RECO path as the BIB samples), no `--keep-digi`.
- Separate `_nocalib` output dirs, so the `--digi-only` no-BIB productions (kept for the later
  calibrated RECO) are untouched. Seeds as those (seed group 50); ZH table checked row by row.
- QOS `avery` (own 10001-job limit, free CPUs), 8G / 12 h / 1 CPU. The v3.3 VBF feeder counts
  these tasks towards its 2900 fill cap, so it pauses feeding until they drain.

## 2026-12-11 16:37:56 — submit_bib.py BIB digi
- commit: `1811093d9bc2c5c240102384fa253ae90e06826e` (clean)
- params: `--bib 0 -e 2000 --first-event 0 --events-per-job 50 --digi-only --tagveto-coning --mem 8G --cpus 1`  (BIB `/blue/avery/share/mucol/bib/BIB_v9`, SIM `v3p1` reused)
- production:
  - `vbfW_qq_pt0to100_lhe_v3p3_bib0_ccnotag`: array 55323403 (40 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/vbfW_qq_pt0to100_lhe_v3p3_bib0_ccnotag/`
  - `vbfZ_qq_pt0to100_lhe_v3p3_bib0_ccnotag`: array 55323404 (40 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/vbfZ_qq_pt0to100_lhe_v3p3_bib0_ccnotag/`
  - `vbfH_bb_pt100to200_lhe_v3p3_bib0_ccnotag`: array 55323405 (40 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/vbfH_bb_pt100to200_lhe_v3p3_bib0_ccnotag/`
  - `vbfW_qq_pt100to200_lhe_v3p3_bib0_ccnotag`: array 55323406 (40 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/vbfW_qq_pt100to200_lhe_v3p3_bib0_ccnotag/`
  - `vbfZ_qq_pt100to200_lhe_v3p3_bib0_ccnotag`: array 55323407 (40 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/vbfZ_qq_pt100to200_lhe_v3p3_bib0_ccnotag/`
  - `vbfZ_qq_pt200to300_lhe_v3p3_bib0_ccnotag`: array 55323408 (40 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/vbfZ_qq_pt200to300_lhe_v3p3_bib0_ccnotag/`
  - `vbfZ_qq_pt300to400_lhe_v3p3_bib0_ccnotag`: array 55323409 (40 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/vbfZ_qq_pt300to400_lhe_v3p3_bib0_ccnotag/`
  - `vbfZ_qq_pt400to500_lhe_v3p3_bib0_ccnotag`: array 55323410 (40 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/vbfZ_qq_pt400to500_lhe_v3p3_bib0_ccnotag/`
  - `vbfZ_qq_pt500_lhe_v3p3_bib0_ccnotag`: array 55323411 (40 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/vbfZ_qq_pt500_lhe_v3p3_bib0_ccnotag/`

## 2026-12-11 16:45 — v3.3 VBF no-BIB `--digi-only` moved off the avery-b feed onto `avery` (manual)
- The no-BIB digi-only units (input of the calibrated no-BIB RECO) were last in the feeder's strict
  avery-b order, i.e. weeks away. They take ~1 min per 50 events, so they now run on QOS `avery`.
- Feeder driver 54877595 stopped with SIGUSR1 (successor 54881036 held meanwhile); the 9 remaining
  units submitted by hand above (arrays 55323403–55323411, same flags and limits as the feeder:
  `--bib 0 --events-per-job 50 --tagveto-coning --digi-only`, 8G / 4 h / 1 CPU) and recorded in the
  feeder's `state.json` (backup `state.json.bak_20261211_bib0avery`); successor released, started
  as 54881036 and treats them as submitted.
- vbfH_bb_pt0to100 no-BIB `--missing` round 1 (array 55289957, 50 one-event tasks, pending): QOS
  avery-b → avery in place.
- driver.py: `--missing` reruns of the no-BIB label now always go to `avery`.

## 2026-12-11 16:50 — v3.3 VBF no-BIB `--digi-only` cancelled; no-BIB dropped from the feeder (manual)
- User decision: the calibrated no-BIB sample will be made as DIGI+RECO in one go (separate
  production), so the no-BIB `--digi-only` inputs are no longer needed.
- Cancelled: arrays 55323403–55323411 (9 VBF samples) and the vbfH_bb_pt0to100 rerun 55289957.
  Digi files already written (ZH complete, vbfH_bb_pt0to100 39/40, a few of the cancelled arrays) are
  left on disk, not deleted.
- Feeder: `plan.LEVELS = (1666, 833, 167)`; its level-0 units moved to `state["dropped"]`; restarted
  as driver 55323683. It no longer feeds, recovers or validates no-BIB. Backups `plan.py.bak_20261211`,
  `driver.py.bak_20261211`, `state.json.bak_20261211_drop_bib0`.
- Unchanged: the uncalibrated no-BIB DIGI+RECO `_nocalib` (55321337–55321348).

## 2026-12-11 17:00 — v3.3 no-BIB digi-only outputs deleted (manual)
- Deleted (user decision, 215 GB, digi only, no RECO): `ZH_bbbb_lhe_v3p3_bib0_cc/` and the 8 VBF
  `*_v3p3_bib0_ccnotag/` dirs. The calibrated no-BIB sample will re-run DIGI from SIM with the same
  seeds, which reproduces them. Task tables and logs in `logs/` are kept as provenance.

## 2026-12-11 17:27:36 — submit_bib.py BIB digi+reco
- commit: `a5686d74e054422e535eb5974aae317bbd9704ce` (clean)
- params: `--bib 0 -e 2000 --first-event 0 --events-per-job 50 --split --calo-coning --pandora-calib /blue/avery/m.mazza/projects/muoncollider/mucoll-slurm-v3.3/calibration/v3.3_pandoraClusters_extended --mem 8G --cpus 1`  (BIB `/blue/avery/share/mucol/bib/BIB_v9`, SIM `v3p1` reused)
- production:
  - `ZH_bbbb_lhe_v3p3_bib0_cc_calib`: array 55327792 (40 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/ZH_bbbb_lhe_v3p3_bib0_cc_calib/`

## 2026-12-11 17:27:36 — submit_bib.py BIB digi+reco
- commit: `a5686d74e054422e535eb5974aae317bbd9704ce` (clean)
- params: `--bib 0 -e 2000 --first-event 0 --events-per-job 50 --split --tagveto-coning --pandora-calib /blue/avery/m.mazza/projects/muoncollider/mucoll-slurm-v3.3/calibration/v3.3_pandoraClusters_extended --mem 8G --cpus 1`  (BIB `/blue/avery/share/mucol/bib/BIB_v9`, SIM `v3p1` reused)
- production:
  - `vbfH_bb_pt0to100_lhe_v3p3_bib0_ccnotag_calib`: array 55327793 (40 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/vbfH_bb_pt0to100_lhe_v3p3_bib0_ccnotag_calib/`
  - `vbfW_qq_pt0to100_lhe_v3p3_bib0_ccnotag_calib`: array 55327794 (40 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/vbfW_qq_pt0to100_lhe_v3p3_bib0_ccnotag_calib/`
  - `vbfZ_qq_pt0to100_lhe_v3p3_bib0_ccnotag_calib`: array 55327795 (40 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/vbfZ_qq_pt0to100_lhe_v3p3_bib0_ccnotag_calib/`
  - `vbfH_bb_pt100to200_lhe_v3p3_bib0_ccnotag_calib`: array 55327796 (40 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/vbfH_bb_pt100to200_lhe_v3p3_bib0_ccnotag_calib/`
  - `vbfW_qq_pt100to200_lhe_v3p3_bib0_ccnotag_calib`: array 55327797 (40 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/vbfW_qq_pt100to200_lhe_v3p3_bib0_ccnotag_calib/`
  - `vbfZ_qq_pt100to200_lhe_v3p3_bib0_ccnotag_calib`: array 55327798 (40 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/vbfZ_qq_pt100to200_lhe_v3p3_bib0_ccnotag_calib/`
  - `vbfZ_qq_pt200to300_lhe_v3p3_bib0_ccnotag_calib`: array 55327799 (40 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/vbfZ_qq_pt200to300_lhe_v3p3_bib0_ccnotag_calib/`
  - `vbfZ_qq_pt300to400_lhe_v3p3_bib0_ccnotag_calib`: array 55327800 (40 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/vbfZ_qq_pt300to400_lhe_v3p3_bib0_ccnotag_calib/`
  - `vbfZ_qq_pt400to500_lhe_v3p3_bib0_ccnotag_calib`: array 55327801 (40 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/vbfZ_qq_pt400to500_lhe_v3p3_bib0_ccnotag_calib/`
  - `vbfZ_qq_pt500_lhe_v3p3_bib0_ccnotag_calib`: array 55327802 (40 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/vbfZ_qq_pt500_lhe_v3p3_bib0_ccnotag_calib/`

## 2026-12-11 17:45 — v3.3 no-BIB DIGI+RECO with the Pandora calibration, `_calib` (manual)
- Purpose: the calibrated twin of `_nocalib` (55321337–55321348). ZH + the same 10 VBF samples,
  2000 events each, identical settings (`--bib 0 --events-per-job 50 --split`, no `--keep-digi`),
  so the two differ only by the calibration in RECO.
- Calibration: G. Penn's v3.3 Pandora-cluster tables, `extended_to_beamline` variant, committed in
  `calibration/v3.3_pandoraClusters_extended/` (`a5686d7`; source and sha256 in its README).
  `--pandora-calib` passes them to `--pandoraCalibration` and adds
  `--PandoraPFANew.MinCleanHitEnergy 1e9`. MAIAConfig sets ECal→had 1.38, HCal→had 1.25 and
  soft compensation off, and adds the two plugins to a temporary copy of the XML. No shared file
  in `mucoll-benchmarks-v3.3/` was changed.
- Seeds: all 11 task tables (440 rows: sim file, entry, seed) are identical to `_nocalib`'s,
  except for the output dir.
- Smoke test, 1 event each (ZH event 0 `--calo-coning`, vbfZ_qq_pt500 event 0
  `--tagveto-coning`), jobs 55327239/55327240 → `/cmsuf/.../mucoll/smoke_v3p3/E_calib_{ZH,vbfZpt500}/`:
  - the four "loaded"/"Read … theta-energy calibration" lines and the constants
    (1.38 / 1.25 / 0.0 / MinCleanHitEnergy 1e9) are in the log; no ERROR lines;
  - DIGI is the same as in `_nocalib`: every calorimeter Rec-hit collection, `AllTracks` and
    MCParticles are bit-identical on event 0;
  - Pandora changed. ZH clusters 177 → 181 and ΣE 8648 → 8125 GeV, PFO ΣE 3249 → 3565 GeV.
    vbfZ clusters 60 → 60 and ΣE 3003 → 2913 GeV, PFO ΣE 1294 → 1331 GeV;
  - cost: ZH RECO 121 s and 2.1 GB for 1 event.
- QOS `avery`, 8G / 4 h / 1 CPU (the `_nocalib` tail: ZH 49 min, VBF 8 min, 2.9 GB).

## 2026-12-11 — `_calib` validated (manual)
- 55327792–55327802: 440/440 tasks COMPLETED. Every log has both Pandora "Read … theta-energy
  calibration" lines.
- ERROR lines: only `Failed to extract a track` (5017 NOT_INITIALIZED + 34 INVALID_PARAMETER) and
  `Unknown exception processing muon hit` (42). The counts are identical to `_nocalib`'s, sample by
  sample. Tracking runs before Pandora, on the same DIGI. No other ERROR lines, and no `.err`
  output beyond the usual scratch WARN.
- uproot, paired file by file with `_nocalib` (event number, MCParticles count, ΣE of each
  calorimeter Rec-hit collection, `AllTracks` count):

| sample | events | unreadable | DIGI = `_nocalib` | clusters c/n | ΣE_cl c/n | median ΣE_cl c/n | ΣE_PFO c/n | events with ΣE_cl changed |
|---|---|---|---|---|---|---|---|---|
| ZH_bbbb_lhe `_cc` | 2000 | 0 | 2000/2000 | 1.007 | 0.971 | 0.968 | 1.054 | 100% |
| vbfH_bb_pt0to100 | 2000 | 0 | 2000/2000 | 1.009 | 1.239 | 1.301 | 1.152 | 100% |
| vbfW_qq_pt0to100 | 2000 | 0 | 2000/2000 | 1.009 | 1.194 | 1.262 | 1.129 | 100% |
| vbfZ_qq_pt0to100 | 2000 | 0 | 2000/2000 | 1.009 | 1.205 | 1.280 | 1.136 | 100% |
| vbfH_bb_pt100to200 | 2000 | 0 | 2000/2000 | 1.008 | 1.141 | 1.212 | 1.099 | 100% |
| vbfW_qq_pt100to200 | 2000 | 0 | 2000/2000 | 1.007 | 1.107 | 1.164 | 1.080 | 100% |
| vbfZ_qq_pt100to200 | 2000 | 0 | 2000/2000 | 1.009 | 1.109 | 1.168 | 1.080 | 100% |
| vbfZ_qq_pt200to300 | 2000 | 0 | 2000/2000 | 1.010 | 1.076 | 1.121 | 1.062 | 100% |
| vbfZ_qq_pt300to400 | 2000 | 0 | 2000/2000 | 1.009 | 1.066 | 1.102 | 1.062 | 100% |
| vbfZ_qq_pt400to500 | 2000 | 0 | 2000/2000 | 1.008 | 1.058 | 1.081 | 1.063 | 100% |
| vbfZ_qq_pt500 | 2000 | 0 | 2000/2000 | 1.008 | 1.029 | 1.042 | 1.054 | 100% |

- The calibration is on in every event. Cluster energy rises at low boson pT (+20–30%) and falls to
  −3% at ZH; the cluster count goes up by ~1%. This is a production check, not a closure test.

## 2026-12-11 19:36:34 — submit_bib.py BIB digi+reco
- commit: `14e4f1301a0317930083f80096effc5eb653c366` (clean)
- params: `--bib 0 -e 2000 --first-event 0 --events-per-job 50 --split --tagveto-coning --mem 8G --cpus 1`  (BIB `/blue/avery/share/mucol/bib/BIB_v9`, SIM `v3p1` reused)
- production:
  - `vbfH_bb_pt500_lhe_v3p3_bib0_ccnotag_nocalib`: array 55345300 (40 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/vbfH_bb_pt500_lhe_v3p3_bib0_ccnotag_nocalib/`
  - `vbfW_qq_pt500_lhe_v3p3_bib0_ccnotag_nocalib`: array 55345301 (40 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/vbfW_qq_pt500_lhe_v3p3_bib0_ccnotag_nocalib/`

## 2026-12-11 19:36:35 — submit_bib.py BIB digi+reco
- commit: `14e4f1301a0317930083f80096effc5eb653c366` (clean)
- params: `--bib 0 -e 2000 --first-event 0 --events-per-job 50 --split --tagveto-coning --pandora-calib /blue/avery/m.mazza/projects/muoncollider/mucoll-slurm-v3.3/calibration/v3.3_pandoraClusters_extended --mem 8G --cpus 1`  (BIB `/blue/avery/share/mucol/bib/BIB_v9`, SIM `v3p1` reused)
- production:
  - `vbfH_bb_pt500_lhe_v3p3_bib0_ccnotag_calib`: array 55345302 (40 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/vbfH_bb_pt500_lhe_v3p3_bib0_ccnotag_calib/`
  - `vbfW_qq_pt500_lhe_v3p3_bib0_ccnotag_calib`: array 55345303 (40 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/vbfW_qq_pt500_lhe_v3p3_bib0_ccnotag_calib/`

## 2026-12-11 — v3.3 no-BIB vbfH_bb_pt500 / vbfW_qq_pt500, `_nocalib` + `_calib` (manual)
- Added to complete the VBF pT > 500 GeV set. vbfZ_qq_pt500 already has both twins, from
  55321348 and 55327802. These two samples had no v3.3 output of any kind before this.
- Same settings as the other VBF twins: `--tagveto-coning --bib 0 -e 2000 --events-per-job 50
  --split`, QOS `avery`, 8G / 4 h / 1 CPU. `_calib` adds
  `--pandora-calib calibration/v3.3_pandoraClusters_extended`.
- The `_calib` and `_nocalib` task tables are identical except for the output dir (40 rows each,
  seed group 50).
- No separate smoke test: the code is unchanged since `a5686d7`, and both paths had just run
  440/440 tasks cleanly, including vbfZ_qq_pt500 `--tagveto-coning`.

## 2026-12-11 19:55:42 — submit_bib.py BIB digi+reco
- commit: `734fe5fac4d8a888e9639bc9e2835a9d669c34b6` (clean)
- params: `--bib 0 -e 2000 --first-event 0 --events-per-job 50 --split --tagveto-coning --mem 8G --cpus 1`  (BIB `/blue/avery/share/mucol/bib/BIB_v9`, SIM `v3p1` reused)
- production:
  - `vbfH_bb_pt200to300_lhe_v3p3_bib0_ccnotag_nocalib`: array 55346598 (40 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/vbfH_bb_pt200to300_lhe_v3p3_bib0_ccnotag_nocalib/`
  - `vbfH_bb_pt300to400_lhe_v3p3_bib0_ccnotag_nocalib`: array 55346599 (40 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/vbfH_bb_pt300to400_lhe_v3p3_bib0_ccnotag_nocalib/`
  - `vbfH_bb_pt400to500_lhe_v3p3_bib0_ccnotag_nocalib`: array 55346600 (40 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/vbfH_bb_pt400to500_lhe_v3p3_bib0_ccnotag_nocalib/`
  - `vbfW_qq_pt200to300_lhe_v3p3_bib0_ccnotag_nocalib`: array 55346601 (40 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/vbfW_qq_pt200to300_lhe_v3p3_bib0_ccnotag_nocalib/`
  - `vbfW_qq_pt300to400_lhe_v3p3_bib0_ccnotag_nocalib`: array 55346602 (40 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/vbfW_qq_pt300to400_lhe_v3p3_bib0_ccnotag_nocalib/`
  - `vbfW_qq_pt400to500_lhe_v3p3_bib0_ccnotag_nocalib`: array 55346603 (40 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/vbfW_qq_pt400to500_lhe_v3p3_bib0_ccnotag_nocalib/`

## 2026-12-11 19:55:44 — submit_bib.py BIB digi+reco
- commit: `734fe5fac4d8a888e9639bc9e2835a9d669c34b6` (clean)
- params: `--bib 0 -e 2000 --first-event 0 --events-per-job 50 --split --tagveto-coning --pandora-calib /blue/avery/m.mazza/projects/muoncollider/mucoll-slurm-v3.3/calibration/v3.3_pandoraClusters_extended --mem 8G --cpus 1`  (BIB `/blue/avery/share/mucol/bib/BIB_v9`, SIM `v3p1` reused)
- production:
  - `vbfH_bb_pt200to300_lhe_v3p3_bib0_ccnotag_calib`: array 55346666 (40 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/vbfH_bb_pt200to300_lhe_v3p3_bib0_ccnotag_calib/`
  - `vbfH_bb_pt300to400_lhe_v3p3_bib0_ccnotag_calib`: array 55346667 (40 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/vbfH_bb_pt300to400_lhe_v3p3_bib0_ccnotag_calib/`
  - `vbfH_bb_pt400to500_lhe_v3p3_bib0_ccnotag_calib`: array 55346668 (40 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/vbfH_bb_pt400to500_lhe_v3p3_bib0_ccnotag_calib/`
  - `vbfW_qq_pt200to300_lhe_v3p3_bib0_ccnotag_calib`: array 55346669 (40 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/vbfW_qq_pt200to300_lhe_v3p3_bib0_ccnotag_calib/`
  - `vbfW_qq_pt300to400_lhe_v3p3_bib0_ccnotag_calib`: array 55346670 (40 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/vbfW_qq_pt300to400_lhe_v3p3_bib0_ccnotag_calib/`
  - `vbfW_qq_pt400to500_lhe_v3p3_bib0_ccnotag_calib`: array 55346671 (40 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/vbfW_qq_pt400to500_lhe_v3p3_bib0_ccnotag_calib/`

## 2026-12-11 — v3.3 no-BIB vbfH_bb / vbfW_qq pt200to300, pt300to400, pt400to500: `_nocalib` + `_calib` (manual)
- These six samples had no v3.3 output. With them, every `*_lhe_v3p1` SIM sample
  (ZH + VBF H/W/Z, all pT bins) has both no-BIB twins, submitted or done.
- Same settings as the other VBF twins: `--tagveto-coning --bib 0 -e 2000 --events-per-job 50
  --split`, QOS `avery`, 8G / 4 h / 1 CPU. `_calib` adds
  `--pandora-calib calibration/v3.3_pandoraClusters_extended`. Each sample's `_calib` and
  `_nocalib` task tables are identical except for the output dir (40 rows, seed group 50).

## 2026-12-11 — vbfH_bb / vbfW_qq pt500 `_nocalib` + `_calib` validated (manual)
- 55345300–55345303: 160/160 tasks COMPLETED, 40 reco files per sample, and every `_calib` log has
  both Pandora "Read … theta-energy calibration" lines.
- ERROR lines are only the known Pandora kinds, identical calib vs nocalib: vbfH 346
  `Failed to extract a track` (NOT_INITIALIZED) + 7 `Unknown exception processing muon hit`; vbfW 168
  `Failed to extract a track`. No `.err` output beyond the usual scratch WARN.
- uproot, paired file by file with `_nocalib`:

| sample | events | unreadable | DIGI = `_nocalib` | clusters c/n | ΣE_cl c/n | median ΣE_cl c/n | ΣE_PFO c/n | events with ΣE_cl changed |
|---|---|---|---|---|---|---|---|---|
| vbfH_bb_pt500 | 2000 | 0 | 2000/2000 | 1.011 | 1.044 | 1.057 | 1.067 | 100 % |
| vbfW_qq_pt500 | 2000 | 0 | 2000/2000 | 1.006 | 1.029 | 1.039 | 1.049 | 100 % |

## 2026-12-12 00:10:17 — submit_bib.py BIB digi+reco
- commit: `6a10d7d4a86b3a008a6465a6dceb803dff589bd5` (clean)
- params: `--bib 1666 -e 500 --first-event 500 --events-per-job 1 --split --tagveto-coning --mem 40G --cpus 2 --seed-group 1`  (BIB `/blue/avery/share/mucol/bib/BIB_v9`, SIM `v3p1` reused)
- production:
  - `vbfW_qq_pt0to100_lhe_v3p3_bib1666_ccnotag`: array 55366832 (500 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/vbfW_qq_pt0to100_lhe_v3p3_bib1666_ccnotag/`

## 2026-12-12 08:11:19 — submit_bib.py BIB digi+reco
- commit: `a81cb65269d244beaae4dac6a06d4b5c1b5cfc01` (clean)
- params: `--bib 1666 -e 500 --first-event 1000 --events-per-job 1 --split --tagveto-coning --mem 40G --cpus 2 --seed-group 1`  (BIB `/blue/avery/share/mucol/bib/BIB_v9`, SIM `v3p1` reused)
- production:
  - `vbfW_qq_pt0to100_lhe_v3p3_bib1666_ccnotag`: array 55413078 (500 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/vbfW_qq_pt0to100_lhe_v3p3_bib1666_ccnotag/`

## 2026-12-12 11:35 — v3.3 VBF BIB production: scope cut + lower memory (manual)
- Driver 55323683 stopped (SIGUSR1, successor 55324726 held), `plan.py`/`driver.py`/`state.json` edited
  (backups `*.bak_20261212` in `output/bib_debug/v3p3_vbf/`), successor released.
- Scope (user): vbfW_qq and vbfZ_qq at **100 % BIB only** for now; their 10 % / 50 % units had not been
  submitted, so nothing was cancelled. vbfH_bb keeps 1666 / 833 / 167.
- vbfZ_qq pt200to300 / 300to400 / 400to500 / pt500: **1000 events** (first 1000 seeds of the
  2000-event plan, 2 × 500-event units); vbfZ pt0to100 and pt100to200 stay at 2000.
- Memory: 1666 40G → **32G** (MaxRSS over 984 finished tasks: p50 22.9, p99 32.5, max 39.6 GB;
  OOM reruns go to 48G); 833 24G → **16G** (max 12.9 GB over 142 tasks). Updated in place on the
  pending tasks of 55273989, 55366832, 55413078 (32G) and 55219920 (16G); 54876571 had no pending tasks left.
- Plan now 36 units (was 60).

## 2026-12-12 14:28:56 — submit_bib.py BIB digi+reco
- commit: `7f947cac3bdc92adb5069c508c39561243d6f9ae` (clean)
- params: `--bib 1666 -e 500 --first-event 1500 --events-per-job 1 --split --tagveto-coning --mem 32G --cpus 2 --seed-group 1`  (BIB `/blue/avery/share/mucol/bib/BIB_v9`, SIM `v3p1` reused)
- production:
  - `vbfW_qq_pt0to100_lhe_v3p3_bib1666_ccnotag`: array 55441445 (500 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/vbfW_qq_pt0to100_lhe_v3p3_bib1666_ccnotag/`

## 2026-12-12 17:19:08 — submit_bib.py BIB digi+reco
- commit: `c6722d9abd6fb4b29baffdca74f429779e054b3f` (clean)
- params: `--bib 1666 -e 499 --first-event 1 --events-per-job 1 --split --tagveto-coning --mem 32G --cpus 2 --seed-group 1`  (BIB `/blue/avery/share/mucol/bib/BIB_v9`, SIM `v3p1` reused)
- production:
  - `vbfZ_qq_pt0to100_lhe_v3p3_bib1666_ccnotag`: array 55459332 (499 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/vbfZ_qq_pt0to100_lhe_v3p3_bib1666_ccnotag/`

## 2026-12-13 00:29:34 — submit_bib.py BIB digi+reco
- commit: `73af48355642935f9cdd0f5b6500d085d745203c` (clean)
- params: `--bib 1666 -e 500 --first-event 500 --events-per-job 1 --split --tagveto-coning --mem 32G --cpus 2 --seed-group 1`  (BIB `/blue/avery/share/mucol/bib/BIB_v9`, SIM `v3p1` reused)
- production:
  - `vbfZ_qq_pt0to100_lhe_v3p3_bib1666_ccnotag`: array 55504232 (500 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/vbfZ_qq_pt0to100_lhe_v3p3_bib1666_ccnotag/`

## 2026-12-13 07:50:00 — submit_bib.py BIB digi+reco
- commit: `f6724bb4b029fa90a307f75c8bbcaf3a65db4cbf` (clean)
- params: `--bib 1666 -e 500 --first-event 1000 --events-per-job 1 --split --tagveto-coning --mem 32G --cpus 2 --seed-group 1`  (BIB `/blue/avery/share/mucol/bib/BIB_v9`, SIM `v3p1` reused)
- production:
  - `vbfZ_qq_pt0to100_lhe_v3p3_bib1666_ccnotag`: array 55536481 (500 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/vbfZ_qq_pt0to100_lhe_v3p3_bib1666_ccnotag/`

## 2026-12-13 — vbfH_bb / vbfW_qq pt200to300, pt300to400, pt400to500 `_nocalib` + `_calib` validated (manual)
- 55346598–55346603 (`_nocalib`) and 55346666–55346671 (`_calib`): 480/480 tasks COMPLETED, 40 reco
  files per sample, and every `_calib` log has both Pandora "Read … theta-energy calibration" lines.
- ERROR lines are only the known Pandora kinds, identical calib vs nocalib in every sample
  (`Failed to extract a track` / `Unknown exception processing muon hit`): vbfH pt200to300 542/3,
  pt300to400 456/3, pt400to500 376/4; vbfW pt200to300 351/1, pt300to400 278/3, pt400to500 232/0.
  No `.err` output beyond the usual scratch WARN.
- uproot, paired file by file with `_nocalib`:

| sample | events | unreadable | DIGI = `_nocalib` | clusters c/n | ΣE_cl c/n | median ΣE_cl c/n | ΣE_PFO c/n | events with ΣE_cl changed |
|---|---|---|---|---|---|---|---|---|
| vbfH_bb_pt200to300 | 2000 | 0 | 2000/2000 | 1.009 | 1.097 | 1.153 | 1.076 | 100 % |
| vbfH_bb_pt300to400 | 2000 | 0 | 2000/2000 | 1.009 | 1.077 | 1.123 | 1.069 | 100 % |
| vbfH_bb_pt400to500 | 2000 | 0 | 2000/2000 | 1.010 | 1.072 | 1.104 | 1.071 | 100 % |
| vbfW_qq_pt200to300 | 2000 | 0 | 2000/2000 | 1.008 | 1.080 | 1.130 | 1.063 | 100 % |
| vbfW_qq_pt300to400 | 2000 | 0 | 2000/2000 | 1.008 | 1.064 | 1.096 | 1.061 | 100 % |
| vbfW_qq_pt400to500 | 2000 | 0 | 2000/2000 | 1.009 | 1.056 | 1.080 | 1.060 | 100 % |

- With these, all 19 v3.3 no-BIB samples (ZH + VBF H/W/Z, every pT bin) have validated `_nocalib`
  and `_calib` twins, 2000 events each.

## 2026-12-13 14:30:22 — submit_bib.py BIB digi+reco
- commit: `cc10dbbc1b34b7fa718b1445f94d4c63d227ec41` (clean)
- params: `--bib 1666 -e 500 --first-event 1500 --events-per-job 1 --split --tagveto-coning --mem 32G --cpus 2 --seed-group 1`  (BIB `/blue/avery/share/mucol/bib/BIB_v9`, SIM `v3p1` reused)
- production:
  - `vbfZ_qq_pt0to100_lhe_v3p3_bib1666_ccnotag`: array 55571720 (500 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/vbfZ_qq_pt0to100_lhe_v3p3_bib1666_ccnotag/`

## 2026-12-13 21:20:42 — submit_bib.py BIB digi+reco
- commit: `d7f96a36d9efc7caee63b58bc521f7a70d812e19` (clean)
- params: `--bib 1666 -e 500 --first-event 0 --events-per-job 1 --split --tagveto-coning --mem 32G --cpus 2 --seed-group 2`  (BIB `/blue/avery/share/mucol/bib/BIB_v9`, SIM `v3p1` reused)
- production:
  - `vbfH_bb_pt100to200_lhe_v3p3_bib1666_ccnotag`: array 55618132 (500 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/vbfH_bb_pt100to200_lhe_v3p3_bib1666_ccnotag/`

## 2026-12-14 04:01:02 — submit_bib.py BIB digi+reco
- commit: `279017556a6d3980aca166012fb45bd1e37bacf7` (clean)
- params: `--bib 1666 -e 500 --first-event 500 --events-per-job 1 --split --tagveto-coning --mem 32G --cpus 2 --seed-group 2`  (BIB `/blue/avery/share/mucol/bib/BIB_v9`, SIM `v3p1` reused)
- production:
  - `vbfH_bb_pt100to200_lhe_v3p3_bib1666_ccnotag`: array 55646691 (500 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/vbfH_bb_pt100to200_lhe_v3p3_bib1666_ccnotag/`

## 2026-12-14 08:22:22 — submit_bib.py BIB digi+reco
- commit: `caca258ee1f5172eb43ad476ddcc73b34275ac87` (clean)
- params: `--bib 1666 -e 2000 --first-event 0 --events-per-job 1 --split --tagveto-coning --mem 48G --cpus 2 --missing 1`  (BIB `/blue/avery/share/mucol/bib/BIB_v9`, SIM `v3p1` reused)
- production:
  - `vbfH_bb_pt0to100_lhe_v3p3_bib1666_ccnotag`: array 55662563 (29 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/vbfH_bb_pt0to100_lhe_v3p3_bib1666_ccnotag/`

## 2026-12-14 08:22 — v3.3 VBF vbfH_bb_pt0to100_lhe_v3p3_bib1666_ccnotag: --missing round 1 (driver)
- 29 events missing (previous states {'COMPLETED': 1971, 'FAILED': 27, 'OUT_OF_MEMORY': 2, 'TIMEOUT_full': 0}): array 55662563, 48G / 96:00:00 / qos avery-b, seed group 1.

## 2026-12-14 09:17:52 — submit_bib.py BIB digi+reco
- commit: `2a92cb20babef756c2034d695b28fdae54336b3a` (clean)
- params: `--bib 833 -e 2000 --first-event 0 --events-per-job 1 --split --tagveto-coning --mem 16G --cpus 2 --missing 2`  (BIB `/blue/avery/share/mucol/bib/BIB_v9`, SIM `v3p1` reused)
- production:
  - `vbfH_bb_pt0to100_lhe_v3p3_bib833_ccnotag`: array 55670878 (4 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/vbfH_bb_pt0to100_lhe_v3p3_bib833_ccnotag/`

## 2026-12-14 09:17 — v3.3 VBF vbfH_bb_pt0to100_lhe_v3p3_bib833_ccnotag: --missing round 1 (driver)
- 4 events missing (previous states {'COMPLETED': 998, 'FAILED': 2, 'TIMEOUT_full': 0}): array 55670878, 16G / 48:00:00 / qos avery-b, seed group 2.

## 2026-12-14 13:31:14 — submit_bib.py BIB digi+reco
- commit: `54f9bf1aaf96f24495466ab6abf535b5cb966e03` (clean)
- params: `--bib 1666 -e 500 --first-event 1000 --events-per-job 1 --split --tagveto-coning --mem 32G --cpus 2 --seed-group 2`  (BIB `/blue/avery/share/mucol/bib/BIB_v9`, SIM `v3p1` reused)
- production:
  - `vbfH_bb_pt100to200_lhe_v3p3_bib1666_ccnotag`: array 55703328 (500 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/vbfH_bb_pt100to200_lhe_v3p3_bib1666_ccnotag/`

## 2026-12-18 01:58:27 — submit_bib.py BIB digi+reco
- commit: `65f7711f4a82423b3da1694f6d78f115d1496e77` (clean)
- params: `--bib 1666 -e 500 --first-event 1500 --events-per-job 1 --split --tagveto-coning --mem 32G --cpus 2 --seed-group 2`  (BIB `/blue/avery/share/mucol/bib/BIB_v9`, SIM `v3p1` reused)
- production:
  - `vbfH_bb_pt100to200_lhe_v3p3_bib1666_ccnotag`: array 55855681 (500 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/vbfH_bb_pt100to200_lhe_v3p3_bib1666_ccnotag/`

## 2026-12-18 07:48:42 — submit_bib.py BIB digi+reco
- commit: `f957d5fb11c397ca044a13e1afe4e9d96eeb765b` (clean)
- params: `--bib 833 -e 2000 --first-event 0 --events-per-job 5 --split --tagveto-coning --mem 16G --cpus 2`  (BIB `/blue/avery/share/mucol/bib/BIB_v9`, SIM `v3p1` reused)
- production:
  - `vbfH_bb_pt100to200_lhe_v3p3_bib833_ccnotag`: array 55874474 (400 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/vbfH_bb_pt100to200_lhe_v3p3_bib833_ccnotag/`

## 2026-12-18 08:48:46 — submit_bib.py BIB digi+reco
- commit: `e57e20f1a4361aadae93c249181034d2748f2684` (clean)
- params: `--bib 167 -e 2000 --first-event 0 --events-per-job 25 --split --tagveto-coning --mem 12G --cpus 2`  (BIB `/blue/avery/share/mucol/bib/BIB_v9`, SIM `v3p1` reused)
- production:
  - `vbfH_bb_pt100to200_lhe_v3p3_bib167_ccnotag`: array 55877141 (80 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/vbfH_bb_pt100to200_lhe_v3p3_bib167_ccnotag/`

## 2026-12-18 16:09:10 — submit_bib.py BIB digi+reco
- commit: `73fa1a604ee535df74f181ebb963be07640507d6` (clean)
- params: `--bib 1666 -e 500 --first-event 0 --events-per-job 1 --split --tagveto-coning --mem 32G --cpus 2 --seed-group 2`  (BIB `/blue/avery/share/mucol/bib/BIB_v9`, SIM `v3p1` reused)
- production:
  - `vbfW_qq_pt100to200_lhe_v3p3_bib1666_ccnotag`: array 55919754 (500 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/vbfW_qq_pt100to200_lhe_v3p3_bib1666_ccnotag/`

## 2026-12-18 23:21:34 — submit_bib.py BIB digi+reco
- commit: `e84837a61b84b4b74bdd2f461344f989a5faca96` (clean)
- params: `--bib 1666 -e 500 --first-event 500 --events-per-job 1 --split --tagveto-coning --mem 32G --cpus 2 --seed-group 2`  (BIB `/blue/avery/share/mucol/bib/BIB_v9`, SIM `v3p1` reused)
- production:
  - `vbfW_qq_pt100to200_lhe_v3p3_bib1666_ccnotag`: array 55971383 (500 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/vbfW_qq_pt100to200_lhe_v3p3_bib1666_ccnotag/`

## 2026-12-19 06:51:59 — submit_bib.py BIB digi+reco
- commit: `58ae367f64d80d5b1b0e0fa9cb43d5f401f116a0` (clean)
- params: `--bib 1666 -e 500 --first-event 1000 --events-per-job 1 --split --tagveto-coning --mem 32G --cpus 2 --seed-group 2`  (BIB `/blue/avery/share/mucol/bib/BIB_v9`, SIM `v3p1` reused)
- production:
  - `vbfW_qq_pt100to200_lhe_v3p3_bib1666_ccnotag`: array 56017217 (500 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/vbfW_qq_pt100to200_lhe_v3p3_bib1666_ccnotag/`

## 2026-12-19 12:09:15 — submit_bib.py BIB digi+reco
- commit: `39ce1ee5506506037a358330d3b4e6bd72a84a28` (clean)
- params: `--bib 1666 -e 2000 --first-event 0 --events-per-job 1 --split --tagveto-coning --mem 48G --cpus 2 --missing 1`  (BIB `/blue/avery/share/mucol/bib/BIB_v9`, SIM `v3p1` reused)
- production:
  - `vbfZ_qq_pt0to100_lhe_v3p3_bib1666_ccnotag`: array 56040029 (47 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/vbfZ_qq_pt0to100_lhe_v3p3_bib1666_ccnotag/`

## 2026-12-19 12:09 — v3.3 VBF vbfZ_qq_pt0to100_lhe_v3p3_bib1666_ccnotag: --missing round 1 (driver)
- 47 events missing (previous states {'COMPLETED': 1953, 'OUT_OF_MEMORY': 37, 'TIMEOUT': 8, 'FAILED': 2, 'TIMEOUT_full': 0}): array 56040029, 48G / 96:00:00 / qos avery-b, seed group 1.

## 2026-12-19 23:49:50 — submit_bib.py BIB digi+reco
- commit: `a5e006faea3e706a0287ce10437ca0827cfff0d4` (clean)
- params: `--bib 1666 -e 500 --first-event 1500 --events-per-job 1 --split --tagveto-coning --mem 32G --cpus 2 --seed-group 2`  (BIB `/blue/avery/share/mucol/bib/BIB_v9`, SIM `v3p1` reused)
- production:
  - `vbfW_qq_pt100to200_lhe_v3p3_bib1666_ccnotag`: array 56100306 (500 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/vbfW_qq_pt100to200_lhe_v3p3_bib1666_ccnotag/`

## 2026-12-20 05:06:58 — submit_bib.py BIB digi+reco
- commit: `ed97175ffe2b86d22175947f255713411a824b02` (clean)
- params: `--bib 1666 -e 2000 --first-event 0 --events-per-job 1 --split --tagveto-coning --mem 48G --cpus 2 --missing 1`  (BIB `/blue/avery/share/mucol/bib/BIB_v9`, SIM `v3p1` reused)
- production:
  - `vbfW_qq_pt0to100_lhe_v3p3_bib1666_ccnotag`: array 56129088 (27 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/vbfW_qq_pt0to100_lhe_v3p3_bib1666_ccnotag/`

## 2026-12-20 05:06 — v3.3 VBF vbfW_qq_pt0to100_lhe_v3p3_bib1666_ccnotag: --missing round 1 (driver)
- 27 events missing (previous states {'COMPLETED': 1973, 'OUT_OF_MEMORY': 23, 'TIMEOUT': 1, 'NODE_FAIL': 3, 'TIMEOUT_full': 0}): array 56129088, 48G / 96:00:00 / qos avery-b, seed group 1.

## 2026-12-20 08:37:23 — submit_bib.py BIB digi+reco
- commit: `aa29ede09a577b478a7441ed4b76556737b57167` (clean)
- params: `--bib 1666 -e 500 --first-event 0 --events-per-job 1 --split --tagveto-coning --mem 32G --cpus 2 --seed-group 2`  (BIB `/blue/avery/share/mucol/bib/BIB_v9`, SIM `v3p1` reused)
- production:
  - `vbfZ_qq_pt100to200_lhe_v3p3_bib1666_ccnotag`: array 56139167 (500 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/vbfZ_qq_pt100to200_lhe_v3p3_bib1666_ccnotag/`

## 2026-12-20 11:57:38 — submit_bib.py BIB digi+reco
- commit: `abbbe7e50d6f13cf66bf405961a7a3bd27af4d91` (clean)
- params: `--bib 1666 -e 500 --first-event 500 --events-per-job 1 --split --tagveto-coning --mem 32G --cpus 2 --seed-group 2`  (BIB `/blue/avery/share/mucol/bib/BIB_v9`, SIM `v3p1` reused)
- production:
  - `vbfZ_qq_pt100to200_lhe_v3p3_bib1666_ccnotag`: array 56151217 (500 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/vbfZ_qq_pt100to200_lhe_v3p3_bib1666_ccnotag/`

## 2026-12-20 20:43:41 — submit_bib.py BIB digi+reco
- commit: `1e3d91c22d0dd94dba82e8158ee42e4bc19d1610` (clean)
- params: `--bib 1666 -e 500 --first-event 1000 --events-per-job 1 --split --tagveto-coning --mem 32G --cpus 2 --seed-group 2`  (BIB `/blue/avery/share/mucol/bib/BIB_v9`, SIM `v3p1` reused)
- production:
  - `vbfZ_qq_pt100to200_lhe_v3p3_bib1666_ccnotag`: array 56185646 (500 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/vbfZ_qq_pt100to200_lhe_v3p3_bib1666_ccnotag/`

## 2026-12-21 08:24:32 — submit_bib.py BIB digi+reco
- commit: `5982e5a09f7ed5fabdd0175b3c3d00835fc1e06c` (clean)
- params: `--bib 1666 -e 500 --first-event 1500 --events-per-job 1 --split --tagveto-coning --mem 32G --cpus 2 --seed-group 2`  (BIB `/blue/avery/share/mucol/bib/BIB_v9`, SIM `v3p1` reused)
- production:
  - `vbfZ_qq_pt100to200_lhe_v3p3_bib1666_ccnotag`: array 56223032 (500 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/vbfZ_qq_pt100to200_lhe_v3p3_bib1666_ccnotag/`

## 2026-12-21 09:43:50 — submit_bib.py BIB digi+reco
- commit: `fa080bf57a99d1833fa23c129cf3682b56953a37` (clean)
- params: `--bib 1666 -e 2000 --first-event 0 --events-per-job 1 --split --tagveto-coning --mem 48G --cpus 2 --missing 2`  (BIB `/blue/avery/share/mucol/bib/BIB_v9`, SIM `v3p1` reused)
- production:
  - `vbfH_bb_pt100to200_lhe_v3p3_bib1666_ccnotag`: array 56226905 (19 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/vbfH_bb_pt100to200_lhe_v3p3_bib1666_ccnotag/`

## 2026-12-21 09:43 — v3.3 VBF vbfH_bb_pt100to200_lhe_v3p3_bib1666_ccnotag: --missing round 1 (driver)
- 19 events missing (previous states {'COMPLETED': 1981, 'NODE_FAIL': 3, 'OUT_OF_MEMORY': 16, 'TIMEOUT_full': 0}): array 56226905, 48G / 96:00:00 / qos avery-b, seed group 2.

## 2026-12-21 17:45:39 — submit_bib.py BIB digi+reco
- commit: `8eb800c118ed8dc3731acedf3dfafed2ca771cc5` (clean)
- params: `--bib 1666 -e 500 --first-event 0 --events-per-job 1 --split --tagveto-coning --mem 32G --cpus 2 --seed-group 2`  (BIB `/blue/avery/share/mucol/bib/BIB_v9`, SIM `v3p1` reused)
- production:
  - `vbfZ_qq_pt200to300_lhe_v3p3_bib1666_ccnotag`: array 56262644 (500 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/vbfZ_qq_pt200to300_lhe_v3p3_bib1666_ccnotag/`

## 2026-12-22 04:56:25 — submit_bib.py BIB digi+reco
- commit: `9407bbaea73f25588fd3d56f0f207594887d0ae6` (clean)
- params: `--bib 1666 -e 500 --first-event 500 --events-per-job 1 --split --tagveto-coning --mem 32G --cpus 2 --seed-group 2`  (BIB `/blue/avery/share/mucol/bib/BIB_v9`, SIM `v3p1` reused)
- production:
  - `vbfZ_qq_pt200to300_lhe_v3p3_bib1666_ccnotag`: array 56325924 (500 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/vbfZ_qq_pt200to300_lhe_v3p3_bib1666_ccnotag/`

## 2026-12-22 10:56:52 — submit_bib.py BIB digi+reco
- commit: `01ab6ec5a156f8172787c311ec6c33202f1a65e5` (clean)
- params: `--bib 1666 -e 500 --first-event 0 --events-per-job 1 --split --tagveto-coning --mem 32G --cpus 2 --seed-group 1`  (BIB `/blue/avery/share/mucol/bib/BIB_v9`, SIM `v3p1` reused)
- production:
  - `vbfZ_qq_pt300to400_lhe_v3p3_bib1666_ccnotag`: array 56393302 (500 tasks) → `/cmsuf/data/store/user/mmazza/mucoll/samples/vbfZ_qq_pt300to400_lhe_v3p3_bib1666_ccnotag/`
