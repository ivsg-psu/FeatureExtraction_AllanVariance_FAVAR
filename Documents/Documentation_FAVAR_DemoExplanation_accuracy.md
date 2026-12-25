# Demo: FAVAR gives the same Allan variance as the ordinary method

*DRAFT, not yet seen by Sean. Script `DemoScripts/script_demo_FAVAR_accuracy.m`; it shows `fcn_AVAR_favar` and `fcn_AVAR_avar`. Demo 1 in the menu of `script_demo_FAVAR`.*

## How to run it

After `script_demo_FAVAR` has run once (it sets the path), type:
```
script_demo_FAVAR_accuracy
```
To open it at panel 4:
```
demoStartPanel = 4; script_demo_FAVAR_accuracy
```

## Panel by panel

| Panel | What it shows | What to notice |
|---|---|---|
| 1 of 6 | The goal: the same Allan variance in two ways | An empty plot of signal against time |
| 2 of 6 | The setup: a test signal of 4097 samples | Fast noise on top of a slow wander |
| 3 of 6 | The ordinary method's curve | It falls while white noise dominates, and rises where the random walk does |
| 4 of 6 | FAVAR's points | They land on the curve |
| 5 of 6 | The lowest point, and the largest relative difference | About 3e-15: only rounding |
| 6 of 6 | The summary | The lowest point, near 1.3 s, is the averaging time with the steadiest mean |

## The idea

The average of 4 samples is the average of two averages of 2 samples. FAVAR uses this: it builds each window length from the one half as long, where the ordinary method adds up the raw samples again every time.

```matlab
listOfIntervals = 2.^(0:10)';                              % 1, 2, 4, ... samples
fastVariance = fcn_AVAR_favar(data, listOfIntervals);      % the fast method
ordinaryVariance = fcn_AVAR_avar(data, listOfIntervals);   % the ordinary method
```

## The last panel

![The last panel: the ordinary method's curve, the FAVAR points on it, and a star at the lowest Allan variance](../Images/DemoExplanation_accuracy_lastPanel.png)

## Try this

- Set `randomWalkCoefficient` to 0.002: the curve keeps falling for longer.
- Change the number after `'Seed'`: the curve moves a little, and the two methods still agree.

## Where it is tested

`Functions/script_test_fcn_AVAR_favar.m`, cases 20001 and 20002.
