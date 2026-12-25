%% script_demo_FAVAR_speed
% Demo: how much faster the fast method (FAVAR) is than the ordinary method
% (AVAR), from the timings saved in the Data folder.
%
% DRAFT, not yet seen by Sean.
%
% It measures nothing itself: the full speed study takes very long. The
% timings were saved by script_AVAR_SpeedOfFAVARalgorithms.
%
% How to run: first run script_demo_FAVAR from the repo root (it puts this
% repo's folders on the path), then choose this demo from its menu, or type:
%       script_demo_FAVAR_speed
% To open it at a chosen panel, set demoStartPanel first:
%       demoStartPanel = 4; script_demo_FAVAR_speed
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
secondsPerStep = 2;    % how long each panel shows while playing

%% Check that this repo is set up
if ~exist('FAVAR_Speed.mat','file') || ~exist('fcn_FAVAR_demoPanels','file')
	error('Run script_demo_FAVAR first, from the repo root: it puts this repo''s folders on the path.');
end

%% The goal, and the panel to start at
if exist('demoMenuChoice','var')
	demoLabel = sprintf('Demo %s', demoMenuChoice);
	clear demoMenuChoice
else
	demoLabel = 'Demo';
end
goalText = sprintf('%s: how much faster FAVAR is than the ordinary method', demoLabel);
if exist('demoStartPanel','var')
	startPanel = demoStartPanel;
	clear demoStartPanel
else
	startPanel = 1;
end

%% The work: every result the panels show, computed first
% The saved timings: seconds per call, for each data length
savedRegular = load('FAVAR_Speed.mat');
savedIrregular = load('FAVARI_Speed.mat');
regular = savedRegular.FAVAR;
irregular = savedIrregular.FAVARI;

sceneData.Lengths = regular.dataLength;
sceneData.OrdinaryTime = regular.std;
sceneData.FastTime = regular.fast;
sceneData.TimesFaster = regular.std./regular.fast;
sceneData.IrregularLengths = irregular.dataLength;
sceneData.IrregularTimesFaster = irregular.std./(irregular.fast + irregular.preProc);

%% The panels: one per step of the story
drawStage = @(stage) @(demoAxes, stepIndex) fcn_INTERNAL_drawScene(demoAxes, sceneData, stage);
panels = [ ...
	fcn_INTERNAL_makePanel({'Panel 1 (goal): compare how long the two methods take as the data gets longer'}, ...
	1, secondsPerStep, drawStage(1)); ...
	fcn_INTERNAL_makePanel({sprintf('Panel 2: the ordinary method: %.1f s for %.0f samples (saved timings)', ...
	sceneData.OrdinaryTime(end), sceneData.Lengths(end))}, 1, secondsPerStep, drawStage(2)); ...
	fcn_INTERNAL_makePanel({sprintf('Panel 3: FAVAR: %.3f s for the same data', sceneData.FastTime(end))}, ...
	1, secondsPerStep, drawStage(3)); ...
	fcn_INTERNAL_makePanel({sprintf('Panel 4: FAVAR is %.0f times faster at %.0f samples; the gain levels off past about 1000 samples', ...
	sceneData.TimesFaster(end), sceneData.Lengths(end))}, 1, secondsPerStep, drawStage(4)); ...
	fcn_INTERNAL_makePanel({sprintf('Panel 5: for irregular samples, %.0f times faster at %.0f samples, sorting included', ...
	sceneData.IrregularTimesFaster(end), sceneData.IrregularLengths(end))}, 1, secondsPerStep, drawStage(5)); ...
	fcn_INTERNAL_makePanel({sprintf('Panel 6 (summary): FAVAR saves the most time on long data: %.0f times faster at %.0f samples.', ...
	sceneData.TimesFaster(end), sceneData.Lengths(end)); ...
	'Notice: these are saved timings; on another computer the numbers will differ.'; ...
	['Press the ' char(215) ' button (or q) to end the demo; the arrow keys step back and forward through it.']}, ...
	1, secondsPerStep, drawStage(5))];

%% Play the panels
fcn_FAVAR_demoPanels(panels, Goal=goalText, FigureTag='script_demo_FAVAR_speed', StartPanel=startPanel);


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
% Draws one stage from scratch: 1 the goal, 2 the ordinary method's time,
% 3 the fast method's time, 4 how many times faster, 5 also for irregular
% samples
stepLines = {};
grid(demoAxes,'on');
set(demoAxes, 'XScale', 'log', 'YScale', 'log');
xlabel(demoAxes,'data length (samples)');
xlim(demoAxes, [4 4e5]);
if stage <= 3
	ylabel(demoAxes,'time per call (s)');
	ylim(demoAxes, [1e-6 1e2]);
	if stage >= 2
		plot(demoAxes, sceneData.Lengths, sceneData.OrdinaryTime, '.-', 'Color', [0.5 0.5 0.5], 'LineWidth', 2, 'MarkerSize', 16, ...
			'DisplayName', 'AVAR, ordinary method');
	end
	if 3 == stage
		plot(demoAxes, sceneData.Lengths, sceneData.FastTime, '.-', 'Color', [0.8 0.2 0.1], 'LineWidth', 2, 'MarkerSize', 16, ...
			'DisplayName', 'FAVAR, fast method');
	end
	if stage >= 2
		legend(demoAxes);
	end
	return;
end
ylabel(demoAxes,'times faster');
ylim(demoAxes, [0.1 1e4]);
plot(demoAxes, [4 4e5], [1 1], '--', 'Color', [0.3 0.3 0.3], 'DisplayName', 'Equal speed');
plot(demoAxes, sceneData.Lengths, sceneData.TimesFaster, '.-', 'Color', [0.8 0.2 0.1], 'LineWidth', 2, 'MarkerSize', 16, ...
	'DisplayName', 'Regular samples: AVAR time / FAVAR time');
if stage >= 5
	plot(demoAxes, sceneData.IrregularLengths, sceneData.IrregularTimesFaster, '.-', 'Color', [0.2 0.4 0.8], 'LineWidth', 2, ...
		'MarkerSize', 16, 'DisplayName', 'Irregular samples, sorting included');
end
legend(demoAxes);
end % Ends fcn_INTERNAL_drawScene
