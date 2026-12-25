# FeatureExtraction_AllanVariance_FAVAR

<p align="center">
  <img src="./Images/favar_algorithm.svg" alt="FAVAR algorithm: each level averages pairs of values from the level above" width="800">
</p>

FAVAR ("Fast Allan Variance") is a set of MATLAB functions that compute the Allan variance of a signal much faster than the ordinary method, with the same result. It also handles data sampled at irregular times, and data that arrives one sample at a time.

## Table of Contents

1. [About the Project](#about-the-project)
2. [Getting Started](#getting-started)
3. [Repo Structure](#repo-structure)
4. [Functions](#functions)
5. [Usage](#usage)
6. [Known Limits](#known-limits)
7. [License](#license)
8. [Release Versions](#release-versions)
9. [Contact](#contact)

## About the Project

Allan variance shows how much the average of a signal changes from one stretch of time to the next, for short stretches and for long ones. It is used to tell apart the kinds of noise in a sensor: white noise makes the curve fall as the stretches get longer, and a random walk makes it rise.

The ordinary method computes every average again from the raw data, which is slow for long data sets. FAVAR computes the averages of 2 samples from pairs of samples, the averages of 4 from pairs of those, and so on, so each step reuses the one before.

| Method | Data | Function |
|---|---|---|
| AVAR | regular samples, ordinary method | `fcn_AVAR_avar` |
| FAVAR | regular samples, fast method | `fcn_AVAR_favar` |
| AVAR-I | irregular samples, ordinary method | `fcn_AVAR_avarI` |
| FAVAR-I | irregular samples, fast method | `fcn_AVAR_favarI` |
| D-FAVAR | a window sliding along regular samples | `fcn_AVAR_dFavar` |
| D-FAVAR-I | a window sliding along irregular samples | `fcn_AVAR_dFavarI` |

## Getting Started

1. You need MATLAB and the Statistics and Machine Learning Toolbox (the noise functions use it). The code was last tested in R2025b.
2. Clone the repo:

   ```sh
   git clone https://github.com/ivsg-psu/FeatureExtraction_AllanVariance_FAVAR
   ```

3. In MATLAB, open the repo's folder and run the main script:

   ```matlab
   script_demo_FAVAR
   ```

   The first run downloads the libraries listed under Dependencies (about 100 MB on disk) into the `Utilities` folder, so it needs an internet connection. Every run puts the folders on the MATLAB path, for this session, and opens a menu of short demos. Click a demo or type its number; press q to close the menu.

4. Confirm that it works:

   ```matlab
   script_test_fcn_AVAR_favar
   ```

   It prints a "passed" line for each case and stops at an error if one fails.

### Dependencies

- [AllanVarianceClassLibrary](https://github.com/ivsg-psu/FeatureExtraction_AllanVariance_AllanVarianceClassLibrary), listed in `dependencies.json`. It holds the Allan variance functions themselves. Release AVAR_2026_12_25 or newer is needed: older ones have errors.
- [DebugTools](https://github.com/ivsg-psu/Errata_Tutorials_DebugTools), which the installer always adds. The library uses it to check inputs.

## Repo Structure

- `script_demo_FAVAR.m`: the main script. Run it first.
- `DemoScripts/`: the demos in its menu.
- `Functions/`: the functions that make and plot test signals, the test scripts, and the scripts that made the figures.
- `Data/`: saved results that the plotting script and the speed demo load, described in `Data/README_DATA.md`. Two of these files are about 51 MB each.
- `Images/`: the thesis figures, as MATLAB `.fig` files and `.eps` files, and the pictures used in the documents.
- `Documents/`: an explanation of each demo, and working notes and records.
- `Installer/`: the standard IVSG installer, a copy from DebugTools.
- `Utilities/`: made by the installer; holds the libraries. Not part of the repo.
- `Archive/`: old copies of functions that now come from the library. Do not add it to the path.

## Functions

### Core functions

These come from the AllanVarianceClassLibrary:

- `fcn_AVAR_favar`: Allan variance of regular samples, by the fast method.
- `fcn_AVAR_favarI`: the same for irregular samples that were first sorted into regular time intervals with weights.
- `fcn_AVAR_dFavar`, `fcn_AVAR_dFavarI`: update the Allan variance as a window slides along the data by one sample.
- `fcn_AVAR_avar`, `fcn_AVAR_avarI`: the ordinary methods, used as the reference. `fcn_AVAR_avarI` was coded by Hossein Haeri and follows [this paper](https://ieeexplore.ieee.org/abstract/document/9268459), which its header asks users to cite.

### Supporting functions

- `fcn_AVAR_irregular2regularWeightedData` (from the library): sorts irregular samples into regular time intervals. It returns the mean and the number of samples (the weight) of each interval.
- `fcn_AVAR_generateWhiteNoise`, `fcn_AVAR_generateRandomWalk`: make regularly sampled test signals.
- `fcn_AVAR_generateIrregularWhiteNoise`, `fcn_AVAR_generateIrregularRandomWalk`: make irregularly sampled test signals.
- `fcn_AVAR_plotCompareAvar2`, `fcn_AVAR_plotDAVAR`, `fcn_AVAR_plotDAVARrelError`: plot the results.
- `fcn_AVAR_checkInputsToFunctions` (from the library): checks inputs for the other functions.
- `fcn_FAVAR_demoPanels`, `fcn_FAVAR_demoMenu`, `fcn_FAVAR_demoIcon`: play the demos. They are copies from the IVSG template.

Type `help fcn_AVAR_favar` (or any other name) to see a function's inputs and outputs.

### Scripts

- `script_test_fcn_AVAR_...`: the test scripts. The ones for the four fast functions check the numbers; the ones for the noise functions only run them and plot.
- `script_AVAR_plotsForFAVAR`: makes the figures of the "Fast Allan Variance" chapter of Satya Prasad's thesis. Run it from the `Functions` folder.
- `script_AVAR_SpeedOfFAVARalgorithms`: measures the speed of each method. It takes a long time, and it saves its results as `.mat` files in the current folder.

### Demos

These are drafts. Each plays as a series of panels with a short explanation:

| Demo | Explanation |
|---|---|
| FAVAR gives the same Allan variance as the ordinary method | [accuracy](Documents/Documentation_FAVAR_DemoExplanation_accuracy.md) |
| How much faster FAVAR is | [speed](Documents/Documentation_FAVAR_DemoExplanation_speed.md) |
| The Allan variance of samples taken at irregular times | [irregular](Documents/Documentation_FAVAR_DemoExplanation_irregular.md) |
| Follow a change in the noise with a sliding window | [slidingWindow](Documents/Documentation_FAVAR_DemoExplanation_slidingWindow.md) |

## Usage

This example makes a test signal, computes its Allan variance and plots it:

```matlab
sampling_frequency   = 50;                       % [Hz]
number_of_time_steps = 2^14 + 1;                 % must be a power of 2, plus 1
random_walk = fcn_AVAR_generateRandomWalk(0.02, sampling_frequency, number_of_time_steps);
white_noise = fcn_AVAR_generateWhiteNoise(0.0004, sampling_frequency, number_of_time_steps);
data        = random_walk + white_noise;

list_of_correlation_intervals = 2.^(0:12)';      % 1, 2, 4, ... samples
allan_variance = fcn_AVAR_favar(data, list_of_correlation_intervals);

figure;
loglog(list_of_correlation_intervals/sampling_frequency, allan_variance, '.-');
xlabel('Correlation time [s]'); ylabel('Allan variance [unit^2]'); grid on;
```

<p align="center">
  <img src="./Images/favar_example.png" alt="Allan variance of the example signal: it falls, reaches a minimum near 2 s, then rises" width="600">
</p>

White noise dominates on the left, where the curve falls; the random walk dominates on the right, where it rises. In one run of this example, the ordinary method took 0.26 s and FAVAR 0.002 s, and the results differed by less than 1 part in 10^13. The noise is random, so each run looks a little different.

**Intervals and times.** A correlation *interval* is a number of samples; a correlation *time* is that number divided by the sampling frequency, in seconds. `fcn_AVAR_avarI` takes times; the other methods take intervals.

**Sliding window.** `fcn_AVAR_dFavar` remembers its last result between calls. Type `clear fcn_AVAR_dFavar` before starting on new data. The first call takes one window of 2^p + 1 samples; every later call takes one sample more, the window plus the sample that just left it. The demo case in `script_test_fcn_AVAR_dFavar` shows this. `fcn_AVAR_dFavarI` works the same way.

## Known Limits

- **Data length:** the fast methods need 2^p + 1 samples. `fcn_AVAR_favar` and `fcn_AVAR_favarI` cut other data to fit, and then also replace your list of intervals; the warning names only the data.
- **List of intervals:** each must be twice the one before, such as 1, 2, 4, 8. The list may start at any power of 2. A list with a gap is refused with a message.
- **Longest interval:** use at most (N - 1)/2 for N samples. For a longer one, `fcn_AVAR_favar` and `fcn_AVAR_avar` give 0 with no message, and `fcn_AVAR_favarI` gives NaN. The 0 is not a result.
- **Speed:** the library checks its inputs at every call, which adds about 0.03 ms for short data. For `fcn_AVAR_dFavar` with long windows it can more than double the time of a call, which is still far less than computing the window again. The saved timings were made before these checks were added.
- **Warnings about a "type text":** the functions for irregular samples may print two such warnings from DebugTools. They do not affect the results.

Errors in the core functions are fixed in the AllanVarianceClassLibrary repo.

## License

Distributed under the MIT License. See `LICENSE` for more information.

## Release Versions

- `FAVAR_2026_12_25b`: correct results for lists of intervals that start above 2; lists with a gap are refused. The core functions come from AllanVarianceClassLibrary, installed by the new main script `script_demo_FAVAR`, which also has four draft demos.
- `FAVAR_2026_12_25`: first release. The six Allan variance functions, their supporting functions, and tests of the four fast ones. Do not use it with a list of intervals that starts above 2 or has a gap: it gives wrong numbers with no message.

## Contact

Sean Brennan - sbrennan@psu.edu

Most of the functions were written by Satya Prasad.

Project link: <https://github.com/ivsg-psu/FeatureExtraction_AllanVariance_FAVAR>
