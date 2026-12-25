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

3. In MATLAB, go to the repo's folder and put the functions on the path:

   ```matlab
   addpath(fullfile(pwd,'Functions'))
   ```

4. Confirm that it works:

   ```matlab
   script_test_fcn_AVAR_favar
   ```

   It prints a "passed" line for each case and stops at an error if one fails.

There is no installer, and no other library is needed.

## Repo Structure

- `Functions/`: all functions, their test scripts, and the scripts that made the figures.
- `Data/`: saved results that the plotting script loads. Two of these files are about 51 MB each.
- `Images/`: the figures, as MATLAB `.fig` files and `.eps` files.
- `Documents/`: working notes and records.

## Functions

### Core functions

- `fcn_AVAR_favar`: Allan variance of regular samples, by the fast method.
- `fcn_AVAR_favarI`: the same for irregular samples that were first sorted into regular time intervals with weights.
- `fcn_AVAR_dFavar`, `fcn_AVAR_dFavarI`: update the Allan variance as a window slides along the data by one sample.
- `fcn_AVAR_avar`, `fcn_AVAR_avarI`: the ordinary methods, used as the reference. `fcn_AVAR_avarI` was coded by Hossein Haeri and follows [this paper](https://ieeexplore.ieee.org/abstract/document/9268459), which its header asks users to cite.

### Supporting functions

- `fcn_AVAR_irregular2regularWeightedData`: sorts irregular samples into regular time intervals. It returns the mean and the number of samples (the weight) of each interval.
- `fcn_AVAR_generateWhiteNoise`, `fcn_AVAR_generateRandomWalk`: make regularly sampled test signals.
- `fcn_AVAR_generateIrregularWhiteNoise`, `fcn_AVAR_generateIrregularRandomWalk`: make irregularly sampled test signals.
- `fcn_AVAR_plotCompareAvar2`, `fcn_AVAR_plotDAVAR`, `fcn_AVAR_plotDAVARrelError`: plot the results.
- `fcn_AVAR_checkInputsToFunctions`: checks inputs for the other functions.

Type `help fcn_AVAR_favar` (or any other name) to see a function's inputs and outputs.

### Scripts

- `script_test_fcn_AVAR_...`: the test scripts. The ones for the four fast functions check the numbers; the ones for the noise functions only run them and plot.
- `script_AVAR_plotsForFAVAR`: makes the figures of the "Fast Allan Variance" chapter of Satya Prasad's thesis. Run it from the `Functions` folder.
- `script_AVAR_SpeedOfFAVARalgorithms`: measures the speed of each method. It takes a long time, and it saves its results as `.mat` files in the current folder.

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

- **Data length:** the fast methods need 2^p + 1 samples. `fcn_AVAR_favar` does not check this. `fcn_AVAR_favarI` cuts the data to fit, and then also replaces the list of intervals, with only a warning.
- **List of intervals:** use 1, 2, 4, 8, ... without gaps, starting at 1. Tested on 2026-12-24: a list that starts at 4 gives wrong numbers from `fcn_AVAR_favar` and `fcn_AVAR_favarI` with no message, and a list that does not start at 1 stops `fcn_AVAR_dFavar` and `fcn_AVAR_dFavarI` with an error.

These functions are shared with the AllanVarianceClassLibrary repo, where fixes to them are made.

## License

Distributed under the MIT License. See `LICENSE` for more information.

## Release Versions

- `FAVAR_2026_12_25`: first release. The six Allan variance functions, their supporting functions, and tests of the four fast ones. It still has the errors with incomplete lists of intervals described under [Known Limits](#known-limits); the fixes are planned for the next release.

## Contact

Sean Brennan - sbrennan@psu.edu

Most of the functions were written by Satya Prasad.

Project link: <https://github.com/ivsg-psu/FeatureExtraction_AllanVariance_FAVAR>
