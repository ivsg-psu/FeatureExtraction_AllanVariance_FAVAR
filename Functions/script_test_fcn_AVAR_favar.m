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

% TO-DO:
% - Turn on BUG case 90001 when a fixed fcn_AVAR_favar arrives from
%   AllanVarianceClassLibrary, the home of this function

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
% None: this function has no fast mode.

%% BUG cases start here
%% BUG case 90001: a list that starts at 4 gives wrong values, no message
% The function builds each window mean from the one half as long. When the
% list starts at 4, the means of length 2 were never made.
% Switched off because it fails today (2026_12_24: largest relative error
% 1.15). The fix belongs to AllanVarianceClassLibrary.
if 1==0
    rng(3);
    data = randn(2^8 + 1,1);
    list_of_correlation_intervals = [4; 8; 16];

    allan_variance_fast     = fcn_AVAR_favar(data, list_of_correlation_intervals);
    allan_variance_ordinary = fcn_AVAR_avar(data, list_of_correlation_intervals);
    largest_relative_error  = max(abs(allan_variance_fast./allan_variance_ordinary - 1));
    assert(largest_relative_error < 1e-9);
end

%% Fail conditions
if 1==0
    % None yet: the function does not check its inputs.
end

%% Functions follow
% None.
