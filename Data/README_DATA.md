# README_DATA.md
Last update:  2026-12-25 by S. Brennan (drafted with Claude)

IVSG template: README_DATA v1.0 (2026-11-29)

## Description

Saved results of the "Fast Allan Variance" chapter of Satya Prasad's thesis. They are kept because making them again takes very long.

| File | What it holds | Made by | Used by |
|---|---|---|---|
| `FAVAR_Speed.mat` | seconds per call of AVAR (`std`) and FAVAR (`fast`), for 17 data lengths | `script_AVAR_SpeedOfFAVARalgorithms` | the plotting script, the speed demo |
| `FAVARI_Speed.mat` | the same for AVAR-I and FAVAR-I, 16 data lengths, and the time to sort the samples (`preProc`) | the same script | the plotting script, the speed demo |
| `DFAVAR_Speed.mat` | FAVAR (`std`) against D-FAVAR (`fast`), for 17 window lengths | the same script | the plotting script |
| `DFAVARI_Speed.mat` | FAVAR-I (`std`) against D-FAVAR-I (`fast`), for 17 window lengths | the same script | the plotting script |
| `DFAVAR_data.mat` (51 MB) | the Allan variance of 257,856 windows, 17 interval lengths each, by D-FAVAR and by FAVAR | `script_AVAR_plotsForFAVAR` with `flag_data = false` | the plotting script |
| `DFAVARI_data.mat` (51 MB) | the same by D-FAVAR-I and FAVAR-I | the same script | the plotting script |

The plotting script is `Functions/script_AVAR_plotsForFAVAR.m`. Not recorded: when and on which computer the timings were made.

`answersSoFar_FAVAR_demo.mat` appears here once the demo menu has been used. It remembers which demos were shown, and git ignores it.

## Checked

On 2026-12-25 these files were compared with the saved figures and with today's code: `Documents/Documentation_FAVAR_Review_2026-12-25.md`.

## Do not overwrite

The two scripts save into MATLAB's current folder. Run from this folder, they would replace these files.
