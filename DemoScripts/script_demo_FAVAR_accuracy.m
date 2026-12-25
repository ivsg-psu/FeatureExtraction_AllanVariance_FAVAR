%% script_demo_FAVAR_accuracy
% Demo: the fast method (FAVAR) gives the same Allan variance as the
% ordinary method (AVAR).
%
% DRAFT, not yet seen by Sean.
%
% How to run: first run script_demo_FAVAR from the repo root (it puts this
% repo's folders on the path), then choose this demo from its menu, or type:
%       script_demo_FAVAR_accuracy
% To open it at a chosen panel, set demoStartPanel first:
%       demoStartPanel = 4; script_demo_FAVAR_accuracy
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
secondsPerStep = 2;               % how long each panel shows while playing
samplingFrequency = 50;           % [Hz]
numSamples = 2^12 + 1;            % the fast method needs a power of 2, plus 1
whiteNoiseDensity = 0.0004;       % strength of the white noise [unit^2 s]
randomWalkCoefficient = 0.02;     % strength of the random walk [unit/sqrt(s)]

%% Check that this repo is set up
if ~exist('fcn_AVAR_favar','file') || ~exist('fcn_FAVAR_demoPanels','file')
	error('Run script_demo_FAVAR first, from the repo root: it puts this repo''s folders on the path.');
end

%% The goal, and the panel to start at
if exist('demoMenuChoice','var')
	demoLabel = sprintf('Demo %s', demoMenuChoice);
	clear demoMenuChoice
else
	demoLabel = 'Demo';
end
goalText = sprintf('%s: FAVAR gives the same Allan variance as the ordinary method', demoLabel);
if exist('demoStartPanel','var')
	startPanel = demoStartPanel;
	clear demoStartPanel
else
	startPanel = 1;
end

%% The work: every result the panels show, computed first
% A test signal: white noise plus a random walk. A random stream of its own
% gives the same signal every run and leaves the user's random numbers alone
noiseStream = RandStream('mt19937ar', 'Seed', 1);
whiteNoise = sqrt(whiteNoiseDensity*samplingFrequency)*randn(noiseStream, numSamples, 1);
randomWalk = cumsum(randomWalkCoefficient/sqrt(samplingFrequency)*randn(noiseStream, numSamples, 1));
data = whiteNoise + randomWalk;

% Both methods, for windows of 1, 2, 4, ... samples
listOfIntervals = 2.^(0:10)';
ordinaryVariance = fcn_AVAR_avar(data, listOfIntervals);
fastVariance = fcn_AVAR_favar(data, listOfIntervals);
largestDifference = max(abs(fastVariance./ordinaryVariance - 1));
[~, lowestIndex] = min(ordinaryVariance);

% What the drawing function needs, in one structure
sceneData.TimeValues = (0:numSamples-1)'/samplingFrequency;
sceneData.Data = data;
sceneData.CorrelationTimes = listOfIntervals/samplingFrequency;
sceneData.OrdinaryVariance = ordinaryVariance;
sceneData.FastVariance = fastVariance;
sceneData.LowestIndex = lowestIndex;
sceneData.LargestDifference = largestDifference;

%% The panels: one per step of the story
drawStage = @(stage) @(demoAxes, stepIndex) fcn_INTERNAL_drawScene(demoAxes, sceneData, stage);
panels = [ ...
	fcn_INTERNAL_makePanel({'Panel 1 (goal): compute the same Allan variance in two ways, and compare the numbers'}, ...
	1, secondsPerStep, drawStage(1)); ...
	fcn_INTERNAL_makePanel({sprintf('Panel 2 (setup): a test signal of %.0f samples: white noise plus a slow random walk', numSamples)}, ...
	1, secondsPerStep, drawStage(2)); ...
	fcn_INTERNAL_makePanel({'Panel 3: the ordinary method averages the raw data again for every window length'}, ...
	1, secondsPerStep, drawStage(3)); ...
	fcn_INTERNAL_makePanel({'Panel 4: FAVAR builds each average from two averages half as long; its points land on the curve'}, ...
	1, secondsPerStep, drawStage(4)); ...
	fcn_INTERNAL_makePanel({sprintf('Panel 5: the largest relative difference is %.0e, which is rounding in the last digits', largestDifference)}, ...
	1, secondsPerStep, drawStage(5)); ...
	fcn_INTERNAL_makePanel({'Panel 6 (summary): the fast method gives the same Allan variance as the ordinary one.'; ...
	sprintf('Notice: the curve is lowest near %.2g s, the averaging time that gives the steadiest mean.', sceneData.CorrelationTimes(lowestIndex)); ...
	['Press the ' char(215) ' button (or q) to end the demo; the arrow keys step back and forward through it.']}, ...
	1, secondsPerStep, drawStage(5))];

%% Play the panels
fcn_FAVAR_demoPanels(panels, Goal=goalText, FigureTag='script_demo_FAVAR_accuracy', StartPanel=startPanel);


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
% Draws one stage from scratch: 1 the goal, 2 the signal, 3 the ordinary
% curve, 4 the fast points on it, 5 the lowest point and the difference
stepLines = {};
grid(demoAxes,'on');
if stage <= 2
	xlim(demoAxes, sceneData.TimeValues([1 end])');
	ylim(demoAxes, [-0.8 0.8]);
	xlabel(demoAxes,'time (s)');
	ylabel(demoAxes,'signal (unit)');
	if 2 == stage
		plot(demoAxes, sceneData.TimeValues, sceneData.Data, '-', 'Color', [0.2 0.4 0.8], ...
			'DisplayName', 'Signal: white noise + random walk');
		ylim(demoAxes, 'auto');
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
	'DisplayName', 'AVAR, ordinary method');
if stage >= 4
	plot(demoAxes, sceneData.CorrelationTimes, sceneData.FastVariance, 'o', 'MarkerSize', 9, 'LineWidth', 2, ...
		'Color', [0.8 0.2 0.1], 'DisplayName', 'FAVAR, fast method');
end
if stage >= 5
	plot(demoAxes, sceneData.CorrelationTimes(sceneData.LowestIndex), sceneData.FastVariance(sceneData.LowestIndex), 'p', ...
		'MarkerSize', 18, 'MarkerFaceColor', [1 0.8 0.2], 'MarkerEdgeColor', 'k', 'DisplayName', 'Lowest Allan variance');
	text(demoAxes, 0.98, 0.96, sprintf('largest relative difference: %.0e', sceneData.LargestDifference), 'Units', 'normalized', ...
		'HorizontalAlignment', 'right', 'VerticalAlignment', 'top', 'BackgroundColor', 'w', 'EdgeColor', 'k');
end
legend(demoAxes);
end % Ends fcn_INTERNAL_drawScene
