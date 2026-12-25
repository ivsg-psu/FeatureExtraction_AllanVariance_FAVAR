# Review: FAVAR's unattended work of 2026-12-25

*For Sean Brennan, written by Claude. One page with everything to look at: the template change list, the four draft demos, the check of the saved results, and the switch to the library's functions. Sections 1 to 3 were done before the switch, with FAVAR's own copies.*

## Review now

1. The four draft demos: run `script_demo_FAVAR` and watch them (section 2).
2. The README's new parts: installing through the main script, the folders, the demo list.
3. The one open point in section 1: the old scripts.
4. Section 4: FAVAR now uses the library's functions.

## 1. Template v1.10: what changed

The current release was read from the Templates repo on 2026-12-25 (v1.10, bootstrap v1.8).

| # | File | Change | Why | Strength |
|---|---|---|---|---|
| C1 | `script_demo_FAVAR.m` | new main demo: FAVAR's settings, the menu, the bootstrap block | FAVAR had no script to run first | MUST 6 |
| C2 | `Installer/fcn_DebugTools_autoInstallRepos.m` | new, byte for byte the template's copy | MUST 6; needed once a library is listed | MUST 6 |
| C3 | `Functions/fcn_FAVAR_demoPanels.m`, `_demoMenu.m`, `_demoIcon.m` and their tests | copied from the template, only code names changed | template v1.6 to v1.10 | template step |
| C4 | `DemoScripts/` | four draft demos | template v1.4 | template step |
| C5 | `Documents/Documentation_FAVAR_DemoExplanation_*.md` | one explanation per demo | template v1.6 | template step |
| C6 | `.gitignore` | the demo menu's memory file | template v1.4 | template step |
| C7 | `README.md` | the main script, dependencies, folders, demos | the old steps used `addpath` by hand | README checklist |
| C8 | `Data/README_DATA.md` | filled in; it was an empty template | a reader could not tell what the files are | README checklist |
| C9 | `Images/README_IMAGES.md` | new; the thesis figures are named as an exception | template v1.6 | template step |

**Not changed, on purpose**
- `script_AVAR_SpeedOfFAVARalgorithms_DUP.m`: an odd copy whose "ordinary AVAR" timing measures something else. It looks like a trial and could be removed; that is Sean's decision.
- The older scripts still start with `clear all`, `close all` and `clc`. They are a record of finished work.

**Checked:** the bootstrap block and the installer are identical to the template's. The main demo ran to its end, hidden, with the menu answered in advance: all four demos played.

## 2. The four draft demos

Each has an explanation file and a picture of its last panel. Claude has seen them only as pictures; Sean has not seen them yet.

### 2.1 FAVAR gives the same Allan variance as the ordinary method
![The ordinary curve with the FAVAR points on it](../Images/DemoExplanation_accuracy_lastPanel.png)

Largest relative difference: 3e-15. Details: [accuracy](Documentation_FAVAR_DemoExplanation_accuracy.md).

### 2.2 How much faster FAVAR is
![Times faster against data length, for regular and irregular samples](../Images/DemoExplanation_speed_lastPanel.png)

Drawn from the saved timings: 794 times faster at 262,145 samples. The gain levels off past about 1000 samples. Details: [speed](Documentation_FAVAR_DemoExplanation_speed.md).

### 2.3 Samples taken at irregular times
![The AVAR-I curve with the FAVAR-I points on it](../Images/DemoExplanation_irregular_lastPanel.png)

Largest relative difference: 1e-15. Details: [irregular](Documentation_FAVAR_DemoExplanation_irregular.md).

### 2.4 Follow a change in the noise with a sliding window
![The Allan variance over time, falling after the noise gets weaker](../Images/DemoExplanation_slidingWindow_lastPanel.png)

Details: [slidingWindow](Documentation_FAVAR_DemoExplanation_slidingWindow.md).

## 3. Do the saved figures and numbers match the code?

Yes, wherever it was checked. The figures were opened hidden and their curves compared with the saved data and with today's code. Nothing was overwritten.

| Saved result | Compared with | Largest difference |
|---|---|---|
| `avarSpeed.fig`, `favarVSavar.fig` | `FAVAR_Speed.mat` | 0 |
| `favarIvsAvarI.fig`, both curves | `FAVARI_Speed.mat` | 0 |
| `dfavarVSfavar.fig`, both curves | `DFAVAR_Speed.mat`, `DFAVARI_Speed.mat` | 0 |
| `favar_rsSignal.fig` | the signal made again with the same random seed | 0 |
| `favar_isSignal.fig` | the irregular signal, made again the same way | 0 |
| `favar_WNandRW.fig`, FAVAR curve | `fcn_AVAR_favar` today | 1e-16 of the largest value |
| `favarI_WNandRW.fig`, FAVAR-I curve | `fcn_AVAR_favarI` today | 9e-17 of the largest value |
| `DFAVAR_data.mat`, 257,856 windows | D-FAVAR against FAVAR, both saved | 1.3e-12, relative |
| `DFAVARI_data.mat`, 257,856 windows | D-FAVAR-I against FAVAR-I, both saved | 1.3e-12, relative |
| `DFAVAR_data.mat`, 6 windows | FAVAR today | 8e-16, relative |

**Not checked**
- The ordinary AVAR and AVAR-I curves were not computed again: at 2^18 to 2^19 samples that takes very long. The error curves saved in the same figures show them agreeing with the fast curves to about 6e-14.
- The timings themselves: the speed study was not repeated, since its code has not changed.
- `is2rsData.fig` was opened but not compared.
- The `.eps` files, among them the four sliding-window figures, which have no `.fig`.
- For `favarI_WNandRW.fig`, the samples were sorted with a faster equivalent of `fcn_AVAR_irregular2regularWeightedData`; the two gave identical results on the first 2000 samples.

## 4. The library's functions in place of FAVAR's copies

Sean approved the download at 12:56 AM on 2026-12-25. The standard installer then installed AVAR_2026_12_25 (84 MB on disk) and DebugTools_2026_12_24 (11 MB) in 23 s.

| Function | What happened |
|---|---|
| `avar`, `avarI`, `favar`, `favarI`, `dFavar`, `dFavarI`, `irregular2regularWeightedData`, `checkInputsToFunctions` | now from the library; FAVAR's copies are in `Archive/`, off the path |
| `generateWhiteNoise`, `generateRandomWalk`, `generateIrregularWhiteNoise`, `generateIrregularRandomWalk`, `plotCompareAvar2`, `plotDAVAR`, `plotDAVARrelError` | not in the library under these names; they stay in FAVAR |

**Checked, hidden, with the library installed**
- Each of the 8 functions is found once, in the library's folder.
- All 8 test scripts of the functions pass, with the four earlier failing cases switched on, and two new cases: a list with a gap is refused.
- `fcn_AVAR_favar` gives results identical to the old copy, bit for bit, for five data lengths from 17 to 262,145 samples.
- The FAVAR-I comparison script runs to its end (with 2^10+1 samples).
- The main demo runs to its end, with all four demos.
- Too-short data now gives the explanation, not "Assertion failed" (B002).

**The speed study was not repeated.** The library adds input checks to every call. A short measurement shows what they cost (median time per call, 15 to 375 calls each, on a computer that was busy with other work, so rough):

| Window or data length | FAVAR, old copy | FAVAR, library | D-FAVAR, old copy | D-FAVAR, library |
|---|---|---|---|---|
| 17 | 0.004 ms | 0.027 ms | 0.006 ms | 0.029 ms |
| 257 | 0.011 ms | 0.036 ms | 0.013 ms | 0.040 ms |
| 4,097 | 0.099 ms | 0.132 ms | 0.025 ms | 0.049 ms |
| 65,537 | 3.42 ms | 3.42 ms | 0.12 ms | 0.31 ms |
| 262,145 | 114 ms | 108 ms | 0.90 ms | 2.15 ms |

- **FAVAR:** the saved speed figures still hold for long data; for very short data the checks dominate.
- **D-FAVAR:** the checks look at the whole window at every sample, so at the longest window a call takes about 2.4 times as long as before. It is still about 50 times faster than FAVAR there; with the old copies it was about 127 times. So `dfavarVSfavar.fig` describes the method, not the library's default speed.
- The library's functions skip the checks when -1 is given as the last input. That was read in the code, not timed.

**The library's second release, AVAR_2026_12_25b,** fixes what was still wrong. FAVAR's tests have a case for each point; all five cases fail on AVAR_2026_12_25 and pass on AVAR_2026_12_25b:

| Point | AVAR_2026_12_25 | AVAR_2026_12_25b | Test case |
|---|---|---|---|
| An interval too long for the data | 0, no message | NaN | favar 90004 |
| Data cut to fit | the list of intervals is replaced too | the list is kept | favar and favarI 90003 |
| Correlation times that do not increase | accepted | refused | favarI 90004 |
| Correct inputs for irregular samples | two DebugTools warnings | none | favarI 90005 |

The new release was tested from its files in the shared requests folder, with the 8 test scripts and three demos (the speed demo only draws saved numbers). It is **not installed yet**: Sean's yes to a download named the first release. The next run of `script_demo_FAVAR` installs it. The timings above were made with AVAR_2026_12_25.

**Found on the way:** `fcn_AVAR_avarI` and `fcn_AVAR_irregular2regularWeightedData` make DebugTools print two warnings about input-type names, also in the demo of irregular samples. The results were right. Sent to the library as REQ_FAVAR_W011, and fixed in AVAR_2026_12_25b.

## Open questions

(none)

## Change log

- 2026-12-25, Claude: first write.
