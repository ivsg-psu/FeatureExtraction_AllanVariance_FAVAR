# Demo: how much faster FAVAR is

*DRAFT, not yet seen by Sean. Script `DemoScripts/script_demo_FAVAR_speed.m`; it draws the timings saved in `Data/FAVAR_Speed.mat` and `Data/FAVARI_Speed.mat`. Demo 2 in the menu of `script_demo_FAVAR`.*

## How to run it

After `script_demo_FAVAR` has run once (it sets the path), type:
```
script_demo_FAVAR_speed
```
To open it at panel 4:
```
demoStartPanel = 4; script_demo_FAVAR_speed
```

## Panel by panel

| Panel | What it shows | What to notice |
|---|---|---|
| 1 of 6 | The goal: time against data length | Both axes are logarithmic |
| 2 of 6 | The ordinary method's time | It reaches tens of seconds per call |
| 3 of 6 | FAVAR's time | Far below, at every length |
| 4 of 6 | How many times faster FAVAR is | The gain grows, then levels off past about 1000 samples |
| 5 of 6 | The same for irregular samples, with the time to sort them | A smaller gain, still growing slowly; below 1 for the shortest data |
| 6 of 6 | The summary | These are saved timings; another computer gives other numbers |

## The idea

The ordinary method averages the raw samples again for each window length, so long windows cost the most. FAVAR's work per window length hardly depends on the length of the window.

The demo measures nothing itself, because the full study takes very long. The timings were saved by `script_AVAR_SpeedOfFAVARalgorithms`, and match the saved figures `Images/favarVSavar.fig` and `Images/favarIvsAvarI.fig` exactly (checked 2026-12-25).

## The last panel

![The last panel: how many times faster FAVAR is, for regular and for irregular samples, against the data length](../Images/DemoExplanation_speed_lastPanel.png)

## Try this

- Time one call of each on your computer, with the example in the README: put `tic` before the call and `toc` after it.

## Where it is tested

It shows saved numbers, so there is nothing to test but the two methods' agreement: `Functions/script_test_fcn_AVAR_favar.m`.
