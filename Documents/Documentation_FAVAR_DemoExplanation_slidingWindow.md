# Demo: follow a change in the noise with a sliding window

*DRAFT, not yet seen by Sean. Script `DemoScripts/script_demo_FAVAR_slidingWindow.m`; it shows `fcn_AVAR_dFavar`. Demo 4 in the menu of `script_demo_FAVAR`.*

## How to run it

After `script_demo_FAVAR` has run once (it sets the path), type:
```
script_demo_FAVAR_slidingWindow
```
To open it at the animation, panel 3:
```
demoStartPanel = 3; script_demo_FAVAR_slidingWindow
```

## Panel by panel

| Panel | What it shows | What to notice |
|---|---|---|
| 1 of 6 | The goal: see when the noise changes, as data comes in | An empty plot of signal against time |
| 2 of 6 | The setup: noise that gets weaker at 12 s | The dashed line marks the change |
| 3 of 6 (an animation) | A window of 257 samples sliding along the signal | The number in the text falls while the window crosses the line |
| 4 of 6 | The Allan variance over time, for averages of 1, 4 and 16 samples | All three fall after the change |
| 5 of 6 | The same, computed again from scratch at some moments (circles) | The circles lie on the lines |
| 6 of 6 | The summary | The fall takes as long as the window: about 5 s |

## The idea

When the window moves by one sample, one sample leaves and one arrives. D-FAVAR changes the last result by just those two effects, where FAVAR would compute the whole window again.

`fcn_AVAR_dFavar` remembers its last result, so clear it before new data. The first call gets one window; each later call gets one sample more, so that it still sees the sample that leaves:

```matlab
clear fcn_AVAR_dFavar
variance = fcn_AVAR_dFavar(data(1:257), listOfIntervals);   % the first window
variance = fcn_AVAR_dFavar(data(1:258), listOfIntervals);   % moved by one sample
variance = fcn_AVAR_dFavar(data(2:259), listOfIntervals);   % moved by one more
```

## The last panel

![The last panel: three lines of Allan variance over time falling after the change in noise, with circles from FAVAR on them](../Images/DemoExplanation_slidingWindow_lastPanel.png)

## Try this

- Set `windowLength` to `2^6 + 1`: the fall is quicker, and the lines are less steady.
- Swap `strongNoise` and `weakNoise`: the lines rise instead.

## Where it is tested

`Functions/script_test_fcn_AVAR_dFavar.m`, case 20001.
