%% script_demo_FAVAR_irregular
% Demo: the Allan variance of samples taken at irregular times, by the
% ordinary method (AVAR-I) and the fast method (FAVAR-I).
%
% DRAFT, not yet seen by Sean.
%
% How to run: first run script_demo_FAVAR from the repo root (it puts this
% repo's folders on the path), then choose this demo from its menu, or type:
%       script_demo_FAVAR_irregular
% To open it at a chosen panel, set demoStartPanel first:
%       demoStartPanel = 3; script_demo_FAVAR_irregular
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
secondsPerStep = 2;          % how long each panel shows while playing
samplingInterval = 0.02;     % width of each regular time interval [s]
numSamples = 2^9 + 1;        % the fast method needs a power of 2, plus 1
zoomTime = 0.3;              % how much of the signal the close-up shows [s]

%% Check that this repo is set up
if ~exist('fcn_AVAR_favarI','file') || ~exist('fcn_FAVAR_demoPanels','file')
	error('Run script_demo_FAVAR first, from the repo root: it puts this repo''s folders on the path.');
end

%% The goal, and the panel to start at
if exist('demoMenuChoice','var')
	demoLabel = sprintf('Demo %s', demoMenuChoice);
	clear demoMenuChoice
else
	demoLabel = 'Demo';
end
goalText = sprintf('%s: the Allan variance of samples taken at irregular times', demoLabel);
if exist('demoStartPanel','var')
	startPanel = demoStartPanel;
	clear demoStartPanel
else
	startPanel = 1;
end

%% The work: every result the panels show, computed first
% Samples at random times. A random stream of its own gives the same signal
% every run and leaves the user's random numbers alone
noiseStream = RandStream('mt19937ar', 'Seed', 1);
endTime = (numSamples-1)*samplingInterval;
sampleTimes = endTime*sort(rand(noiseStream, numSamples, 1));
sampleValues = 0.14*randn(noiseStream, numSamples, 1) + cumsum(0.003*randn(noiseStream, numSamples, 1));

% Sort the samples into regular time intervals: the mean of each interval,
% and its weight (how many samples it holds)
[intervalMeans, intervalWeights] = fcn_AVAR_irregular2regularWeightedData( ...
	sampleValues, sampleTimes, samplingInterval, 0, endTime);

% Both methods, for windows of 1, 2, 4, ... intervals
listOfIntervals = 2.^(0:7)';
correlationTimes = listOfIntervals*samplingInterval;
ordinaryVariance = fcn_AVAR_avarI(sampleValues, sampleTimes, correlationTimes, samplingInterval, 0, endTime);
fastVariance = fcn_AVAR_favarI(intervalMeans, intervalWeights, listOfIntervals);
largestDifference = max(abs(fastVariance./ordinaryVariance - 1));

% What the drawing function needs, in one structure
sceneData.SampleTimes = sampleTimes;
sceneData.SampleValues = sampleValues;
sceneData.SamplingInterval = samplingInterval;
sceneData.ZoomTime = zoomTime;
sceneData.IntervalMeans = intervalMeans;
sceneData.IntervalWeights = intervalWeights;
sceneData.CorrelationTimes = correlationTimes;
sceneData.OrdinaryVariance = ordinaryVariance;
sceneData.FastVariance = fastVariance;
sceneData.LargestDifference = largestDifference;

%% The panels: one per step of the story
drawStage = @(stage) @(demoAxes, stepIndex) fcn_INTERNAL_drawScene(demoAxes, sceneData, stage);
panels = [ ...
	fcn_INTERNAL_makePanel({'Panel 1 (goal): find the Allan variance when the samples are not evenly spaced in time'}, ...
	1, secondsPerStep, drawStage(1)); ...
	fcn_INTERNAL_makePanel({sprintf('Panel 2 (setup): %.0f samples at random times; this is a close-up of the first %.1f s', numSamples, zoomTime)}, ...
	1, secondsPerStep, drawStage(2)); ...
	fcn_INTERNAL_makePanel({sprintf('Panel 3: sort them into intervals of %.2f s: the mean of each, and how many samples it holds', samplingInterval)}, ...
	1, secondsPerStep, drawStage(3)); ...
	fcn_INTERNAL_makePanel({'Panel 4: the ordinary method, AVAR-I, works on the samples themselves'}, ...
	1, secondsPerStep, drawStage(4)); ...
	fcn_INTERNAL_makePanel({sprintf('Panel 5: FAVAR-I works on the interval means and weights, and agrees to %.0e', largestDifference)}, ...
	1, secondsPerStep, drawStage(5)); ...
	fcn_INTERNAL_makePanel({'Panel 6 (summary): sort the samples into intervals first; then the fast method gives the same result.'; ...
	sprintf('Notice: %.0f of the %.0f intervals hold no sample; their weight of 0 leaves them out.', sum(0==intervalWeights), numel(intervalWeights)); ...
	['Press the ' char(215) ' button (or q) to end the demo; the arrow keys step back and forward through it.']}, ...
	1, secondsPerStep, drawStage(5))];

%% Play the panels
fcn_FAVAR_demoPanels(panels, Goal=goalText, FigureTag='script_demo_FAVAR_irregular', StartPanel=startPanel);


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
function stepLines = fcn_INTERNAL_drawScene(demoAxes, sceneData, stage)
% Draws one stage from scratch: 1 the goal, 2 the samples, 3 the regular
% intervals with their means and weights, 4 the ordinary curve, 5 the fast
% points on it
stepLines = {};
grid(demoAxes,'on');
if stage <= 3
	xlim(demoAxes, [0 sceneData.ZoomTime]);
	ylim(demoAxes, [-0.5 0.5]);
	xlabel(demoAxes,'time (s)');
	ylabel(demoAxes,'signal (unit)');
	if 3 == stage
		edges = 0:sceneData.SamplingInterval:sceneData.ZoomTime;
		plot(demoAxes, reshape([edges; edges; nan(size(edges))],1,[]), repmat([-0.5 0.5 NaN],1,numel(edges)), '-', ...
			'Color', [0.4 0.7 0.4], 'DisplayName', 'Edges of the regular intervals');
	end
	if stage >= 2
		plot(demoAxes, sceneData.SampleTimes, sceneData.SampleValues, '.', 'Color', [0.2 0.4 0.8], 'MarkerSize', 16, ...
			'DisplayName', 'Samples at irregular times');
	end
	if 3 == stage
		numShown = numel(edges) - 1;
		centers = edges(1:numShown)' + sceneData.SamplingInterval/2;
		weightsShown = sceneData.IntervalWeights(1:numShown);
		hasSamples = weightsShown > 0;
		meansShown = sceneData.IntervalMeans(1:numShown);
		plot(demoAxes, centers(hasSamples), meansShown(hasSamples), '_', 'Color', [0.8 0.2 0.1], 'MarkerSize', 18, 'LineWidth', 3, ...
			'DisplayName', 'Mean of each interval');
		text(demoAxes, centers, 0.45*ones(numShown,1), compose('%d', weightsShown), 'HorizontalAlignment', 'center', 'FontWeight', 'bold');
		text(demoAxes, centers(1), 0.39, 'samples in each interval', 'FontSize', 9);
	end
	if stage >= 2
		legend(demoAxes);
	end
	return;
end
set(demoAxes, 'XScale', 'log', 'YScale', 'log');
xlim(demoAxes, sceneData.CorrelationTimes([1 end])'.*[0.6 1.6]);
ylim(demoAxes, [min(sceneData.OrdinaryVariance)/2, 2*max(sceneData.OrdinaryVariance)]);
xlabel(demoAxes,'correlation time (s)');
ylabel(demoAxes,'Allan variance (unit^2)');
plot(demoAxes, sceneData.CorrelationTimes, sceneData.OrdinaryVariance, '-', 'Color', [0.5 0.5 0.5], 'LineWidth', 4, ...
	'DisplayName', 'AVAR-I, ordinary method');
if stage >= 5
	plot(demoAxes, sceneData.CorrelationTimes, sceneData.FastVariance, 'o', 'MarkerSize', 9, 'LineWidth', 2, ...
		'Color', [0.8 0.2 0.1], 'DisplayName', 'FAVAR-I, fast method');
	text(demoAxes, 0.98, 0.96, sprintf('largest relative difference: %.0e', sceneData.LargestDifference), 'Units', 'normalized', ...
		'HorizontalAlignment', 'right', 'VerticalAlignment', 'top', 'BackgroundColor', 'w', 'EdgeColor', 'k');
end
legend(demoAxes);
end % Ends fcn_INTERNAL_drawScene
