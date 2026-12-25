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
%
% 2026_12_25 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_AVAR_favarI
%   % * The function now comes from AllanVarianceClassLibrary, release
%   %   AVAR_2026_12_25: BUG case 90001 switched on, 90002 added
%   % * BUG cases 90003 to 90005 added, for AVAR_2026_12_25b

% TO-DO:
% - (fill in items here)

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
% None here: fast mode (figure number -1) belongs to the library's tests.

%% BUG cases start here
%% BUG case 90001: a list that starts at 4 gave wrong values, no message
% Same cause as in fcn_AVAR_favar: the means of length 2 were never made.
% It failed on 2026_12_24 (largest relative error 1.14) and is fixed in
% AllanVarianceClassLibrary, release AVAR_2026_12_25.
if 1==1
    rng(3);
    data    = randn(2^8 + 1,1);
    weights = ones(size(data));
    list_of_correlation_intervals = [4; 8; 16];

    allan_variance_fast     = fcn_AVAR_favarI(data, weights, list_of_correlation_intervals);
    allan_variance_ordinary = fcn_AVAR_avar(data, list_of_correlation_intervals);
    largest_relative_error  = max(abs(allan_variance_fast./allan_variance_ordinary - 1));
    assert(largest_relative_error < 1e-9);
    fprintf(1,'Case 90001 passed\n');
end

%% BUG case 90002: a list with a gap is refused
% Until AVAR_2026_12_25, a list such as 1, 2, 8 gave wrong values with no
% message. Now the function prints what is wrong and gives no result.
if 1==1
    data = randn(2^8 + 1,1);
    flag_was_refused = false;
    try
        allan_variance = fcn_AVAR_favarI(data, ones(size(data)), [1; 2; 8; 16]);
    catch
        flag_was_refused = true;
    end
    assert(flag_was_refused);
    fprintf(1,'Case 90002 passed\n');
end

%% BUG case 90003: the list is kept when the data is cut to fit
% 20 samples are cut to 17. Until AVAR_2026_12_25b, the function then also
% replaced the list of intervals by its own, longer one.
if 1==1
    data = (1:20)';
    allan_variance = fcn_AVAR_favarI(data, ones(20,1), [1; 2]);
    assert(isequal(size(allan_variance), [2 1]));
    assert(max(abs(allan_variance - [0.5; 2])) < 1e-12);
    fprintf(1,'Case 90003 passed\n');
end

%% BUG case 90004: AVAR-I refuses correlation times that do not increase
% Until AVAR_2026_12_25b, fcn_AVAR_avarI accepted a list such as 2 s, 1 s.
if 1==1
    data = (1:17)';
    time_stamps = (0:16)';                   % one sample per second [s]
    flag_was_refused = false;
    try
        allan_variance = fcn_AVAR_avarI(data, time_stamps, [2; 1], 1, 0, 16);
    catch
        flag_was_refused = true;
    end
    assert(flag_was_refused);
    fprintf(1,'Case 90004 passed\n');
end

%% BUG case 90005: correct inputs give no warning
% With AVAR_2026_12_25, DebugTools warned about the names of input types,
% although the inputs and the results were right.
if 1==1
    data = (1:17)';
    time_stamps = (0:16)';                   % one sample per second [s]
    clear fcn_DebugTools_checkInputsToFunctions % it warns only once per session, so let it forget
    lastwarn('');                            % forget any earlier warning
    [interval_means, interval_weights] = fcn_AVAR_irregular2regularWeightedData(data, time_stamps, 1, 0, 16);
    allan_variance = fcn_AVAR_avarI(data, time_stamps, [1; 2], 1, 0, 16);
    assert(isempty(lastwarn));
    assert(isequal(interval_means, data) && all(interval_weights == 1));
    assert(max(abs(allan_variance - [0.5; 2])) < 1e-12);
    fprintf(1,'Case 90005 passed\n');
end

%% Fail conditions
if 1==0
    % None here: wrong inputs belong to the library's tests.
end

%% Functions follow
% None.
