% script_test_fcn_AVAR_favar.m
% This script tests the function: fcn_AVAR_favar
%
% It checks that the fast algorithm (FAVAR) gives the same numbers as the
% ordinary one (AVAR), and that both give a value known by hand.
%
% This script was written on 2026_12_24, drafted with Claude for Sean Brennan
% Questions or comments? sbrennan@psu.edu

% REVISION HISTORY:
%
% 2026_12_24 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_AVAR_favar
%   % * First version
%
% 2026_12_25 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_AVAR_favar
%   % * The function now comes from AllanVarianceClassLibrary, release
%   %   AVAR_2026_12_25: BUG case 90001 switched on, 90002 added
%   % * BUG cases 90003 and 90004 added, for AVAR_2026_12_25b

% TO-DO:
% - (fill in items here)

%% Set up the workspace
close all

%% Code demos start here
%% DEMO case 10001: Allan variance of a straight ramp, known by hand
% For the data 1, 2, 3, ... the means of two neighboring windows of length m
% always differ by m, so the Allan variance is exactly 0.5*m^2.
data = (1:17)';                              % 2^4 + 1 points, one per sample
list_of_correlation_intervals = [1; 2; 4];   % window lengths, in samples

allan_variance = fcn_AVAR_favar(data, list_of_correlation_intervals);

assert(isequal(size(allan_variance), [3 1]));
assert(max(abs(allan_variance - [0.5; 2; 8])) < 1e-12);
fprintf(1,'Case 10001 passed\n');

%% Basic tests start here
%% TEST case 20001: FAVAR matches AVAR on random walk plus white noise
rng(1);                                      % same random numbers every run
number_of_time_steps = 2^10 + 1;
data = cumsum(0.003*randn(number_of_time_steps,1)) + 0.14*randn(number_of_time_steps,1);
list_of_correlation_intervals = 2.^(0:8)';

allan_variance_fast     = fcn_AVAR_favar(data, list_of_correlation_intervals);
allan_variance_ordinary = fcn_AVAR_avar(data, list_of_correlation_intervals);

assert(isequal(size(allan_variance_fast), size(list_of_correlation_intervals)));
assert(all(allan_variance_ordinary > 0));
assert(max(abs(allan_variance_fast./allan_variance_ordinary - 1)) < 1e-9);
fprintf(1,'Case 20001 passed\n');

%% TEST case 20002: the ordinary algorithm also gives the hand value
% Without this, both algorithms could be wrong in the same way.
data = (1:17)';
allan_variance_ordinary = fcn_AVAR_avar(data, [1; 2; 4]);

assert(max(abs(allan_variance_ordinary - [0.5; 2; 8])) < 1e-12);
fprintf(1,'Case 20002 passed\n');

%% TEST case 20003: constant data has zero Allan variance
allan_variance = fcn_AVAR_favar(3*ones(33,1), [1; 2; 4; 8]);

assert(all(allan_variance == 0));
fprintf(1,'Case 20003 passed\n');

%% TEST case 20004: a list that starts at 2 still matches AVAR
rng(2);
data = randn(2^8 + 1,1);
list_of_correlation_intervals = [2; 4; 8];

allan_variance_fast     = fcn_AVAR_favar(data, list_of_correlation_intervals);
allan_variance_ordinary = fcn_AVAR_avar(data, list_of_correlation_intervals);

assert(max(abs(allan_variance_fast./allan_variance_ordinary - 1)) < 1e-9);
fprintf(1,'Case 20004 passed\n');

%% Fast mode tests start here
% None here: fast mode (figure number -1) belongs to the library's tests.

%% BUG cases start here
%% BUG case 90001: a list that starts at 4 gave wrong values, no message
% The function builds each window mean from the one half as long. When the
% list started at 4, the means of length 2 were never made. It failed on
% 2026_12_24 (largest relative error 1.15) and is fixed in
% AllanVarianceClassLibrary, release AVAR_2026_12_25.
if 1==1
    rng(3);
    data = randn(2^8 + 1,1);
    list_of_correlation_intervals = [4; 8; 16];

    allan_variance_fast     = fcn_AVAR_favar(data, list_of_correlation_intervals);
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
        allan_variance = fcn_AVAR_favar(data, [1; 2; 8; 16]);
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
    allan_variance = fcn_AVAR_favar(data, [1; 2]);
    assert(isequal(size(allan_variance), [2 1]));
    assert(max(abs(allan_variance - [0.5; 2])) < 1e-12);
    fprintf(1,'Case 90003 passed\n');
end

%% BUG case 90004: an interval too long for the data gives NaN
% With 17 samples, 8 is the longest interval that fits. Until
% AVAR_2026_12_25b, 16 gave 0, which could be taken for a real result.
if 1==1
    data = (1:17)';
    list_of_correlation_intervals = [1; 2; 4; 8; 16];
    allan_variance_fast     = fcn_AVAR_favar(data, list_of_correlation_intervals);
    allan_variance_ordinary = fcn_AVAR_avar(data, list_of_correlation_intervals);
    assert(max(abs(allan_variance_fast(1:4) - [0.5; 2; 8; 32])) < 1e-12);
    assert(isnan(allan_variance_fast(5)));
    assert(isnan(allan_variance_ordinary(5)));
    fprintf(1,'Case 90004 passed\n');
end

%% Fail conditions
if 1==0
    % None here: wrong inputs belong to the library's tests.
end

%% Functions follow
% None.
