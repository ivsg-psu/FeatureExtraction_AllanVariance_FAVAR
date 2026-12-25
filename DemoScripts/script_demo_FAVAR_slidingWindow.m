%% script_demo_FAVAR_slidingWindow
% Demo: follow a change in the noise with a window that slides along the
% data, updating the Allan variance one sample at a time (D-FAVAR).
%
% DRAFT, not yet seen by Sean.
%
% How to run: first run script_demo_FAVAR from the repo root (it puts this
% repo's folders on the path), then choose this demo from its menu, or type:
%       script_demo_FAVAR_slidingWindow
% To open it at a chosen panel, set demoStartPanel first:
%       demoStartPanel = 3; script_demo_FAVAR_slidingWindow
%
% This script was written on 2026_12_25 by S. Brennan (drafted with Claude)
% Questions or comments? sbrennan@psu.edu
%
% IVSG template: demo script v2.1 (2026-12-22)

% REVISION HISTORY:
%
% 2026_12_25 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - First write of the script

% TO-DO:
%
% 2026_12_25 by Sean Brennan, sbrennan@psu.edu
% - (fill in items here)


%% Settings for this demo
secondsPerStep = 2;        % how long each still panel shows while playing
secondsPerFrame = 0.25;    % how long each frame of the sliding window shows
samplingFrequency = 50;    % [Hz]
windowLength = 2^8 + 1;    % samples in the sliding window: a power of 2, plus 1
numSamples = 1200;         % samples in the whole signal
changeSample = 600;        % the noise gets weaker after this sample
strongNoise = 0.14;        % standard deviation of the noise before the change
weakNoise = 0.05;          % and after it
frameStride = 40;          % the window moves this many samples per frame

%% Check that this repo is set up
if ~exist('fcn_AVAR_dFavar','file') || ~exist('fcn_FAVAR_demoPanels','file')
	error('Run script_demo_FAVAR first, from the repo root: it puts this repo''s folders on the path.');
end

%% The goal, and the panel to start at
if exist('demoMenuChoice','var')
	demoLabel = sprintf('Demo %s', demoMenuChoice);
	clear demoMenuChoice
else
	demoLabel = 'Demo';
end
goalText = sprintf('%s: follow a change in the noise with a sliding window', demoLabel);
if exist('demoStartPanel','var')
	startPanel = demoStartPanel;
	clear demoStartPanel
else
	startPanel = 1;
end

%% The work: every result the panels show, computed first
% White noise that gets weaker halfway. A random stream of its own gives
% the same signal every run and leaves the user's random numbers alone
noiseStream = RandStream('mt19937ar', 'Seed', 1);
noiseSize = [strongNoise*ones(changeSample,1); weakNoise*ones(numSamples-changeSample,1)];
data = noiseSize.*randn(noiseStream, numSamples, 1);

% The Allan variance of every window, updated one sample at a time. The
% function remembers its last result, so it is cleared first. The first
% call gets one window; each later call gets one sample more, so that it
% still sees the sample that leaves.
listOfIntervals = 2.^(0:4)';
windowEnds = (windowLength:numSamples)';
updatedVariance = zeros(numel(windowEnds), numel(listOfIntervals));
recomputedVariance = zeros(size(updatedVariance));
clear fcn_AVAR_dFavar
updatedVariance(1,:) = fcn_AVAR_dFavar(data(1:windowLength), listOfIntervals)';
recomputedVariance(1,:) = fcn_AVAR_favar(data(1:windowLength), listOfIntervals)';
for ith_window = 2:numel(windowEnds)
	lastSample = windowEnds(ith_window);
	updatedVariance(ith_window,:) = fcn_AVAR_dFavar(data(lastSample-windowLength:lastSample), listOfIntervals)';
	recomputedVariance(ith_window,:) = fcn_AVAR_favar(data(lastSample-windowLength+1:lastSample), listOfIntervals)';
end
clear fcn_AVAR_dFavar
largestDifference = max(abs(updatedVariance./recomputedVariance - 1), [], 'all');

% The frames of the sliding window: which window each frame shows
frameWindows = unique([1:frameStride:numel(windowEnds), numel(windowEnds)]);

% What the drawing function needs, in one structure
sceneData.TimeValues = (0:numSamples-1)'/samplingFrequency;
sceneData.Data = data;
sceneData.ChangeTime = changeSample/samplingFrequency;
sceneData.WindowDuration = (windowLength-1)/samplingFrequency;
sceneData.WindowEndTimes = (windowEnds-1)/samplingFrequency;
sceneData.UpdatedVariance = updatedVariance;
sceneData.RecomputedVariance = recomputedVariance;
sceneData.ListOfIntervals = listOfIntervals;
sceneData.FrameWindows = frameWindows;

%% The panels: one per step of the story
drawStage = @(stage) @(demoAxes, stepIndex) fcn_INTERNAL_drawScene(demoAxes, sceneData, stage, stepIndex);
panels = [ ...
	fcn_INTERNAL_makePanel({'Panel 1 (goal): see when the noise in a signal changes, as the data comes in'}, ...
	1, secondsPerStep, drawStage(1)); ...
	fcn_INTERNAL_makePanel({sprintf('Panel 2 (setup): the noise gets weaker at t = %.0f s: standard deviation %.2f, then %.2f', ...
	sceneData.ChangeTime, strongNoise, weakNoise)}, 1, secondsPerStep, drawStage(2)); ...
	fcn_INTERNAL_makePanel({sprintf('Panel 3: a window of %.0f samples slides along; each new sample updates the Allan variance', windowLength)}, ...
	numel(frameWindows), secondsPerFrame, drawStage(3)); ...
	fcn_INTERNAL_makePanel({'Panel 4: the Allan variance falls while the window crosses the change, for short and long averages'}, ...
	1, secondsPerStep, drawStage(4)); ...
	fcn_INTERNAL_makePanel({sprintf('Panel 5: computing every window again with FAVAR gives the same numbers, to %.0e', largestDifference)}, ...
	1, secondsPerStep, drawStage(5)); ...
	fcn_INTERNAL_makePanel({'Panel 6 (summary): D-FAVAR follows a change in the noise, one cheap update per sample.'; ...
	sprintf('Notice: the fall takes %.1f s, the length of the window: a shorter window reacts faster, but is less steady.', sceneData.WindowDuration); ...
	['Press the ' char(215) ' button (or q) to end the demo; the arrow keys step back and forward through it.']}, ...
	1, secondsPerStep, drawStage(5))];

%% Play the panels
fcn_FAVAR_demoPanels(panels, Goal=goalText, FigureTag='script_demo_FAVAR_slidingWindow', StartPanel=startPanel);


%% Functions follow

%% fcn_INTERNAL_makePanel
function panel = fcn_INTERNAL_makePanel(lines, numSteps, secondsPerStep, drawFunction)
% One panel, with the fields fcn_FAVAR_demoPanels reads
panel.Lines = lines;
panel.Nsteps = numSteps;
panel.Seconds = secondsPerStep;
panel.DrawFcn = drawFunction;
end % Ends fcn_INTERNAL_makePanel

%% fcn_INTERNAL_drawScene
function stepLines = fcn_INTERNAL_drawScene(demoAxes, sceneData, stage, stepIndex)
% Draws one stage from scratch: 1 the goal, 2 the signal, 3 the window
% sliding along it (stepIndex is the frame), 4 the Allan variance over
% time, 5 the same with the recomputed values on top
stepLines = {};
grid(demoAxes,'on');
xlim(demoAxes, sceneData.TimeValues([1 end])');
xlabel(demoAxes,'time (s)');
if stage <= 3
	ylabel(demoAxes,'signal (unit)');
	ylim(demoAxes, [-0.6 0.6]);
	if 3 == stage
		thisWindow = sceneData.FrameWindows(stepIndex);
		endTime = sceneData.WindowEndTimes(thisWindow);
		startTime = endTime - sceneData.WindowDuration;
		patch(demoAxes, [startTime endTime endTime startTime], [-0.6 -0.6 0.6 0.6], [1 0.8 0.4], 'FaceAlpha', 0.4, 'EdgeColor', 'none');
		stepLines = {sprintf('Window from %.1f to %.1f s: Allan variance at 1 sample = %.4f unit^2', ...
			startTime, endTime, sceneData.UpdatedVariance(thisWindow,1))};
	end
	if stage >= 2
		plot(demoAxes, sceneData.TimeValues, sceneData.Data, '-', 'Color', [0.2 0.4 0.8]);
		plot(demoAxes, sceneData.ChangeTime*[1 1], [-0.6 0.6], '--k', 'LineWidth', 1.5);
		text(demoAxes, sceneData.ChangeTime, 0.55, ' the noise gets weaker here');
	end
	return;
end
set(demoAxes, 'YScale', 'log');
ylim(demoAxes, [1e-4 5e-2]);
ylabel(demoAxes,'Allan variance (unit^2)');
shownColumns = [1 3 5];
lineColors = [0.8 0.2 0.1; 0.2 0.4 0.8; 0.2 0.6 0.3];
for ith_shown = 1:3
	column = shownColumns(ith_shown);
	plot(demoAxes, sceneData.WindowEndTimes, sceneData.UpdatedVariance(:,column), '-', 'Color', lineColors(ith_shown,:), 'LineWidth', 2.5, ...
		'DisplayName', sprintf('D-FAVAR, averages of %.0f', sceneData.ListOfIntervals(column)));
end
if stage >= 5
	shownWindows = sceneData.FrameWindows;
	plot(demoAxes, sceneData.WindowEndTimes(shownWindows), sceneData.RecomputedVariance(shownWindows,shownColumns(1)), 'ko', ...
		'MarkerSize', 7, 'LineWidth', 1.5, 'DisplayName', 'FAVAR, computed again');
	plot(demoAxes, sceneData.WindowEndTimes(shownWindows), sceneData.RecomputedVariance(shownWindows,shownColumns(2:3)), 'ko', ...
		'MarkerSize', 7, 'LineWidth', 1.5, 'HandleVisibility', 'off');
end
plot(demoAxes, sceneData.ChangeTime*[1 1], ylim(demoAxes), '--k', 'LineWidth', 1.5, 'DisplayName', 'The noise gets weaker');
legend(demoAxes);
end % Ends fcn_INTERNAL_drawScene
