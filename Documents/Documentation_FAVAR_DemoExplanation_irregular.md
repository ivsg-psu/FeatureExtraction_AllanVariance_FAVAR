# Demo: the Allan variance of samples taken at irregular times

*DRAFT, not yet seen by Sean. Script `DemoScripts/script_demo_FAVAR_irregular.m`; it shows `fcn_AVAR_irregular2regularWeightedData`, `fcn_AVAR_favarI` and `fcn_AVAR_avarI`. Demo 3 in the menu of `script_demo_FAVAR`.*

## How to run it

After `script_demo_FAVAR` has run once (it sets the path), type:
```
script_demo_FAVAR_irregular
```
To open it at panel 3:
```
demoStartPanel = 3; script_demo_FAVAR_irregular
```

## Panel by panel

| Panel | What it shows | What to notice |
|---|---|---|
| 1 of 6 | The goal: samples that are not evenly spaced | An empty plot of signal against time |
| 2 of 6 | A close-up of the first 0.3 s of samples | The gaps between samples differ |
| 3 of 6 | The samples sorted into intervals of 0.02 s | Each interval has a mean and a count; some are empty |
| 4 of 6 | The ordinary method's curve | It works on the samples themselves |
| 5 of 6 | FAVAR-I's points | It works on the means and counts, and lands on the curve |
| 6 of 6 | The summary | 196 of the 513 intervals are empty, and their weight of 0 leaves them out |

## The idea

FAVAR needs evenly spaced data. So the samples are first sorted into regular time intervals. Each interval keeps its mean and its weight: how many samples it holds. FAVAR-I then combines means by their weights.

```matlab
[intervalMeans, intervalWeights] = fcn_AVAR_irregular2regularWeightedData( ...
    sampleValues, sampleTimes, samplingInterval, 0, endTime);
fastVariance = fcn_AVAR_favarI(intervalMeans, intervalWeights, listOfIntervals);
```

## The last panel

![The last panel: the AVAR-I curve with the FAVAR-I points on it](../Images/DemoExplanation_irregular_lastPanel.png)

## Try this

- Set `samplingInterval` to 0.05: the samples spread over a longer time, and the close-up shows fewer of them.
- Set `zoomTime` to 1 to see more of the signal in panels 2 and 3.

## Where it is tested

`Functions/script_test_fcn_AVAR_favarI.m`, case 20001.
