% script_test_fcn_AVAR_favarI.m
% This script tests the function: fcn_AVAR_favarI
%
% It checks that the fast algorithm for irregularly sampled data (FAVAR-I)
% gives the same numbers as the ordinary one (AVAR-I).
%
% This script was written on 2026_12_24, drafted with Claude for Sean Brennan
% Questions or comments? sbrennan@psu.edu

% REVISION HISTORY:
%
% 2026_12_24 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_AVAR_favarI
%   % * First version

% TO-DO:
% - Turn on BUG case 90001 when a fixed fcn_AVAR_favarI arrives from
%   AllanVarianceClassLibrary, the home of this function

%% Set up the workspace
close all

%% Code demos start here
%% DEMO case 10001: Allan variance of a straight ramp, known by hand
% With one point in every sampling interval, the weights are all 1 and the
% answer is the same as for regular data: 0.5*m^2 for a window of m samples.
data    = (1:17)';                           % mean value in each sampling interval
weights = ones(17,1);                        % number of points in each interval
list_of_correlation_intervals = [1; 2; 4];   % window lengths, in samples

[allan_variance, total_weights] = fcn_AVAR_favarI(data, weights, list_of_correlation_intervals);

assert(isequal(size(allan_variance), [3 1]));
% Each window holds m points, so each of the 17-2*m window pairs weighs m*m:
assert(isequal(total_weights, list_of_correlation_intervals.^2.*(17 - 2*list_of_correlation_intervals)));
assert(max(abs(allan_variance - [0.5; 2; 8])) < 1e-12);
fprintf(1,'Case 10001 passed\n');

%% Basic tests start here
%% TEST case 20001: FAVAR-I matches AVAR-I on irregularly sampled noise
rng(1);                                      % same random numbers every run
sampling_interval    = 0.02;                 % [s]
number_of_time_steps = 2^8 + 1;
max_time             = (number_of_time_steps - 1)*sampling_interval;
time_stamps          = max_time*sort(rand(number_of_time_steps,1));
raw_data             = cumsum(0.003*randn(number_of_time_steps,1)) + 0.14*randn(number_of_time_steps,1);
list_of_correlation_intervals = 2.^(0:6)';

[data, weights] = fcn_AVAR_irregular2regularWeightedData(raw_data, time_stamps, ...
    sampling_interval, 0, max_time);
allan_variance_fast     = fcn_AVAR_favarI(data, weights, list_of_correlation_intervals);
allan_variance_ordinary = fcn_AVAR_avarI(raw_data, time_stamps, ...
    list_of_correlation_intervals*sampling_interval, sampling_interval, 0, max_time);

assert(any(weights == 0));                   % some intervals hold no data at all
assert(max(abs(allan_variance_fast./allan_variance_ordinary - 1)) < 1e-9);
fprintf(1,'Case 20001 passed\n');

%% TEST case 20002: with equal weights, FAVAR-I matches FAVAR
rng(2);
data = randn(2^8 + 1,1);
list_of_correlation_intervals = 2.^(0:6)';

allan_variance_irregular = fcn_AVAR_favarI(data, ones(size(data)), list_of_correlation_intervals);
allan_variance_regular   = fcn_AVAR_favar(data, list_of_correlation_intervals);

assert(max(abs(allan_variance_irregular./allan_variance_regular - 1)) < 1e-9);
fprintf(1,'Case 20002 passed\n');

%% Fast mode tests start here
% None: this function has no fast mode.

%% BUG cases start here
%% BUG case 90001: a list that starts at 4 gives wrong values, no message
% Same cause as in fcn_AVAR_favar: the means of length 2 were never made.
% Switched off because it fails today (2026_12_24: largest relative error
% 1.14). The fix belongs to AllanVarianceClassLibrary.
if 1==0
    rng(3);
    data    = randn(2^8 + 1,1);
    weights = ones(size(data));
    list_of_correlation_intervals = [4; 8; 16];

    allan_variance_fast     = fcn_AVAR_favarI(data, weights, list_of_correlation_intervals);
    allan_variance_ordinary = fcn_AVAR_avar(data, list_of_correlation_intervals);
    largest_relative_error  = max(abs(allan_variance_fast./allan_variance_ordinary - 1));
    assert(largest_relative_error < 1e-9);
end

%% Fail conditions
if 1==0
    % None yet: the function's input checks are switched off inside it.
end

%% Functions follow
% None.
