% script_test_fcn_AVAR_dFavarI.m
% This script tests the function: fcn_AVAR_dFavarI
%
% It checks that updating the Allan variance of irregularly sampled data one
% sample at a time (D-FAVAR-I) gives the same numbers as computing it again
% for every window (FAVAR-I).
%
% This script was written on 2026_12_24, drafted with Claude for Sean Brennan
% Questions or comments? sbrennan@psu.edu

% REVISION HISTORY:
%
% 2026_12_24 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_AVAR_dFavarI
%   % * First version
%
% 2026_12_25 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_AVAR_dFavarI
%   % * The function now comes from AllanVarianceClassLibrary, release
%   %   AVAR_2026_12_25: BUG case 90001 switched on

% TO-DO:
% - (fill in items here)

%% Set up the workspace
close all

%% Code demos start here
%% DEMO case 10001: slide a window along a straight ramp
% With one point per sampling interval, every window of a ramp has the same
% Allan variance, 0.5*m^2.
signal       = (1:20)';                      % mean value in each sampling interval
weights      = ones(20,1);                   % number of points in each interval
horizon_size = 17;                           % window length, 2^4 + 1 samples
list_of_correlation_intervals = [1; 2; 4];   % window lengths of the means, in samples

clear fcn_AVAR_dFavarI                       % forget any earlier data set
% The first call gets one full window:
dynamic_allan_variance = fcn_AVAR_dFavarI(signal(1:horizon_size), weights(1:horizon_size), list_of_correlation_intervals);
% Each later call gets one sample more, so it still sees the one that leaves:
dynamic_allan_variance = fcn_AVAR_dFavarI(signal(1:horizon_size+1), weights(1:horizon_size+1), list_of_correlation_intervals);

assert(isequal(size(dynamic_allan_variance), [3 1]));
assert(max(abs(dynamic_allan_variance - [0.5; 2; 8])) < 1e-12);
fprintf(1,'Case 10001 passed\n');

%% Basic tests start here
%% TEST case 20001: D-FAVAR-I matches FAVAR-I in every window
rng(1);                                      % same random numbers every run
horizon_size         = 2^6 + 1;
number_of_time_steps = horizon_size + 200;
weights = randi([0 3], number_of_time_steps, 1);    % 0 to 3 points per interval
signal  = cumsum(0.003*randn(number_of_time_steps,1)) + 0.14*randn(number_of_time_steps,1);
signal(weights == 0) = 0;                    % an empty interval holds the value 0
list_of_correlation_intervals = 2.^(0:4)';

clear fcn_AVAR_dFavarI
fcn_AVAR_dFavarI(signal(1:horizon_size), weights(1:horizon_size), list_of_correlation_intervals);
largest_relative_error = 0;
for last_index = horizon_size+1:number_of_time_steps
    longer_window = last_index-horizon_size:last_index;
    window        = last_index-horizon_size+1:last_index;
    updated    = fcn_AVAR_dFavarI(signal(longer_window), weights(longer_window), list_of_correlation_intervals);
    recomputed = fcn_AVAR_favarI(signal(window), weights(window), list_of_correlation_intervals);
    largest_relative_error = max(largest_relative_error, max(abs(updated./recomputed - 1)));
end
assert(largest_relative_error < 1e-9);
fprintf(1,'Case 20001 passed\n');

%% Fast mode tests start here
% None here: fast mode (figure number -1) belongs to the library's tests.

%% BUG cases start here
%% BUG case 90001: a list that does not start at 1 stopped the second call
% The variables that hold the window means were first set in the step for
% interval 1, so without that step they did not exist. It failed on
% 2026_12_24 ("Unrecognized function or variable 'sub_weight_front'") and is
% fixed in AllanVarianceClassLibrary, release AVAR_2026_12_25.
if 1==1
    rng(3);
    signal  = randn(18,1);
    weights = ones(18,1);
    list_of_correlation_intervals = [2; 4];

    clear fcn_AVAR_dFavarI
    fcn_AVAR_dFavarI(signal(1:17), weights(1:17), list_of_correlation_intervals);
    updated    = fcn_AVAR_dFavarI(signal, weights, list_of_correlation_intervals);
    recomputed = fcn_AVAR_avar(signal(2:end), list_of_correlation_intervals);
    assert(max(abs(updated./recomputed - 1)) < 1e-9);
    fprintf(1,'Case 90001 passed\n');
end

%% Fail conditions
if 1==0
    % None here: wrong inputs belong to the library's tests.
end

%% Functions follow
% None.
