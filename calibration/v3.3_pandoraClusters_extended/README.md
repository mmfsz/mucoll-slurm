# Pandora theta-energy calibration, v3.3 Pandora clusters (extended to the beam line)

Gregory Penn's tables for MuColl v3.3 / MAIA_v0, trained on single photons (EM) and single
charged pions (hadronic), Pandora's own clustering, no BIB. Copied 2026-12-11 from
`ap23.uc.osg-htc.org:/scratch/gregorypenn/maia-v3.3/condor/calibration_samples/calibration_v3.3_pandoraClusters/extended_to_beamline/`
(the variant its `USING_THE_TABLES.md` recommends: the outermost θ bins are applied down to 0° and
up to 180°; the scale factors are those of the 10°–170° files).

| file | sha256 |
|---|---|
| `ecal_theta_energy_calib.json` | `73a87d7eb7add4c616e6b1abf56ab4e30b6f9c1ec6a6abd7544125440d0a5350` |
| `hadronic_theta_energy_calib.json` | `6031d42c3a8013588491570512e507e207c5312054f900714729b343a47ca1da` |

Used by `scripts/bib_digireco.sh --pandora-calib <this dir>` (and `submit_bib.py --pandora-calib`),
which adds to RECO:

```
--pandoraCalibration <dir>/ecal_theta_energy_calib.json,<dir>/hadronic_theta_energy_calib.json
--PandoraPFANew.MinCleanHitEnergy 1e9
```

MAIAConfig (`fe88da9`, `Common/pandora_calibration.py`) then sets the constants the tables were
trained with (ECal→had 1.38, HCal→had 1.25, software compensation off) and adds the
`PhotonEMNonLinearity` / `HadronicThetaEnergyBinned` plugins to a temporary copy of the Pandora
settings XML. `MinCleanHitEnergy 1e9` turns off cluster hit cleaning, which the hadronic table
requires (MAIAConfig does not set it). Without the option RECO is the v3.3 default.
Do not edit these files: retrain and add a new directory instead.
