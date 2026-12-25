# FAVAR   (project code FAVAR)
<!-- Kit v0.9 (DRAFT), roles per KIT-D029. Made from Claude_BrennanStarterKit profiles: core, matlab on 2026-12-24. Fill in every <...>; delete sections that don't apply. Keep under ~100 lines: this file loads in every session in this repo. -->

**Owner: Sean Brennan (sbrennan@psu.edu)**   <!-- The repo owner (KIT-D029): reviews and merges into main (in branch mode Claude makes its own claude/ branches, KIT-D053; in owner-commits mode the owner makes them), approves exceptions, deletions and copies between repos. Skills say "the repo owner" and mean this person. -->

**Session marker: ⚡ FAVAR**   <!-- One icon per project, from the list in the kit README; no two projects share one (KIT-D022). Every message starts with it, then the time. A second session on this project at the same time adds its role: ⚡ FAVAR·UI. -->

**This file and `Documents/Claude/` are this project's rules and record.** Nothing else holds project rules (no copies in a Claude app project, no stray how-we-work files). If another document disagrees with this one, say so to the user.

## Never open   <!-- KIT-D042. Files and folders Claude must never read, search, copy or check, even when asked indirectly. Each line here ALSO gets deny rules in .claude/settings.json, so Claude Code enforces it: "Read(/<path>)", "Edit(/<path>)" and "Bash(*<distinctive part of the name>*)" (a single leading / means "from the repo root"; use /<folder>/** for a whole folder). Never "//C:/...": with the colon it matches nothing (sandbox test 2026-12-07). The Read rule stops Claude's file tools and cat; only the Bash rule stops Windows type and Get-Content; the rule in the global CLAUDE.md covers everything else (scripts, MATLAB, wildcard names). Delete this section only if the repo has no such files. -->
- (none: Sean Brennan, 2026-12-24)

## Git
- GitHub: ivsg-psu/FeatureExtraction_AllanVariance_FAVAR
- **Git mode: branch mode**   <!-- "branch mode" (default: Claude commits and pushes only claude/… branches; the repo owner merges into main) or "owner commits" (opt-out: Claude never commits). The two modes differ in .claude/settings.json. To switch modes, the repo owner runs the kit's update_repo_kit.ps1 -GitMode branch (or owner): it changes this line and the settings together, keeping the repo's own rules. Details: skill git-workflow. -->
- File sizes: under 20 MB may be committed; over 20 MB goes to `LargeData/` (never committed) unless the repo owner approves an exception, recorded in `Documents/Claude/style_exceptions.md` (KIT-D030). (GitHub warns at 50 MB and refuses 100 MB.) No `LargeData/` folder yet. Two tracked files are over the limit: `Data/DFAVAR_data.mat` and `Data/DFAVARI_data.mat`, about 51 MB each, approved as exceptions (D006).

## Purpose
MATLAB functions that compute Allan variance quickly (FAVAR, "Fast Allan Variance"): a recursive method for data whose length is a power of 2 plus 1, with versions for irregularly sampled data and for a sliding window, plus the ordinary slow versions to compare against (from Functions/fcn_AVAR_favar.m:4, fcn_AVAR_favarI.m:5, fcn_AVAR_dFavar.m:4, fcn_AVAR_avar.m:4).
The plotting script makes the figures of the "Fast Allan Variance" chapter of Satya Prasad's thesis (from Functions/script_AVAR_plotsForFAVAR.m:3).
**State:** `README.md` was rewritten from the code on 2026-12-24. First release: `FAVAR_2026_12_25` (`gh release list`, 2026-12-25), with the errors B001 and B002. The second, `FAVAR_2026_12_25b`, is prepared: it uses the library's fixed functions (W007). The repo follows IVSG template v1.10 (from script_demo_FAVAR.m); its four demos are drafts (W009).
**Shared functions are not fixed here:** the home of every `fcn_AVAR_` function is AllanVarianceClassLibrary; a confirmed error goes there as a request (D005).

## Start here
- State: `Documents/Claude/handoff.md`, `work_queue.md`, `decisions.md` (the kit's start-up hook, installed on each computer, shows Claude the top of the handoff and the open work at session start).
- Paths on this computer (where this repo is, Claude's work folder `Project_FAVAR`, git, MATLAB version): `CLAUDE.local.md`, one per computer, not committed. If it is missing, ask the user and create it from the kit's template.
- Design and reference docs: `Documents/Documentation_FAVAR_<topic>.md`.
- Using the Claude app instead of Claude Code: paste `Documents/Claude/claude_app_project_instructions.md` into the app project's instructions.

## Commands
The older scripts start with `clear all`, `close all`, `clc`, so never in the user's own MATLAB. The plotting and timing scripts have not been run by Claude; the comparison script was run only as a copy with 2^10+1 samples (its own 2^18+1 take very long).
- Demo: `script_demo_FAVAR` (sets the path, opens the menu). Hidden: set `MATLABFLAG_FAVAR_DEMO_MENU_RESPONSES` to `1|2|3|4|q` first (about 1 minute).
- Thesis figures: `script_AVAR_plotsForFAVAR`, run with `Functions/` as the current folder, since it adds `../Data` to the path (from Functions/script_AVAR_plotsForFAVAR.m:14).
- Full test suite: no runner in the repo; run the 11 `Functions/script_test_fcn_*.m` one by one. Three (`fcn_FAVAR_demo*`) test the demo tools copied from the template. The four for `favar`, `favarI`, `dFavar`, `dFavarI` check numbers; the four `generate*` ones only run and plot. Run `script_demo_FAVAR` first: the tests need the library in `Utilities/` on the path.
- Timing figures: `script_AVAR_SpeedOfFAVARalgorithms`, a long run that writes files (see Gotchas) (from Functions/script_AVAR_SpeedOfFAVARalgorithms.m:24).
- Rebuild: `script_AVAR_plotsForFAVAR` with `flag_data = false` recomputes the two `*_data.mat` files instead of loading them (from Functions/script_AVAR_plotsForFAVAR.m:16, :285, :342).

## Layout (only what differs from the profile's standard)
- `Archive/`: FAVAR's old copies of 8 library functions. Never on the path: they would hide the library's. Source notes in this file such as "from Functions/fcn_AVAR_favar.m:4" mean these copies.
- `Utilities/`: the installed libraries, git-ignored. Never edit them here.
- `Functions/`: 7 `fcn_AVAR_*` functions that the library does not have (4 `generate*`, 3 `plot*`), 3 `fcn_FAVAR_demo*` tools (copies from the template: never edit them here), 11 test scripts, 1 comparison script, 1 plotting script, 2 timing scripts (from the file list).
- `Data/`: saved results, described in `Data/README_DATA.md`.
- `Images/`: thesis figures as `.eps`, `.fig` and one `.svg`, plus the pictures of the README and the demo explanations (rules: `Images/README_IMAGES.md`).

## Single sources ("one list in one place")
- Input types and their error messages: the library's `fcn_AVAR_checkInputsToFunctions.m`. The functions here repeat its message text in `assert(strcmp(ME.message, ...))`, so a newer library release can break them: run the tests after each one (from Functions/fcn_AVAR_generateWhiteNoise.m:56-79).   <!-- Other files point to the list instead of copying it (example: "what never goes to the student repo: README.md, 'What stays in this repo'"). -->

## Conventions for this repo
- Units: time in s, sampling frequency in Hz, white-noise power spectral density in unit^2 s, random-walk coefficient in unit/sqrt(s), where "unit" is whatever the signal is measured in (from Functions/script_AVAR_plotsForFAVAR.m:19-21). No spatial axes.
- Correlation **interval** = a number of samples; correlation **time** = interval / sampling frequency, in s. `favar`, `favarI`, `dFavar`, `dFavarI` and `avar` take intervals; `avarI` takes times (from Functions/script_AVAR_plotsForFAVAR.m:163-164; fcn_AVAR_avarI.m:20).
- Names end in `I` for irregularly sampled data (from Functions/fcn_AVAR_favarI.m:5).
- The library's function prefix is `fcn_AVAR_`; `fcn_FAVAR_` is only for the demo tools (from the file list).

## Related repos
- Change requests to any repo go to the shared folder `%USERPROFILE%\Desktop\Claude\Requests\<that repo>\`, never into that repo (skill `change-requests`, KIT-D052).   <!-- kit line: update_repo_kit.ps1 keeps it current -->
- AllanVarianceClassLibrary: the home of the shared `fcn_AVAR_` functions (D005), used through its release, AVAR_2026_12_25b or newer (repo from dependencies.json).
- DebugTools: installed with it; the library's functions call it, FAVAR's own do not (from a search of Functions/).
- MAFilter, FIRandIIRfilters: not mentioned in the code (from a search of Functions/).

## Glossary
- AVAR: Allan variance by the ordinary algorithm (from Functions/fcn_AVAR_avar.m:4).
- FAVAR: the fast, recursive algorithm (from Functions/fcn_AVAR_favar.m:4).
- AVAR-I, FAVAR-I: the same for irregularly sampled data; FAVAR-I needs the data first turned into weighted regular data by `fcn_AVAR_irregular2regularWeightedData` (from Functions/script_AVAR_plotsForFAVAR.m:249-257).
- DAVAR: dynamic Allan variance, over a window that slides along the data. D-FAVAR and D-FAVAR-I update it one sample at a time (from Functions/fcn_AVAR_dFavar.m:4, fcn_AVAR_dFavarI.m:4).
- Horizon size: the length of that window, 2^p + 1 samples (from Functions/script_AVAR_plotsForFAVAR.m:268).

## Gotchas
- **Running the timing scripts writes files into the current folder**: `FAVAR_Speed.mat`, `FAVARI_Speed.mat`, `DFAVAR_Speed.mat`, `DFAVARI_Speed.mat`. From `Data/` they overwrite the tracked files; from `Functions/` they leave copies that MATLAB then loads instead of the ones in `Data/` (from Functions/script_AVAR_SpeedOfFAVARalgorithms.m:65, :160, :240, :342; the `_DUP` script the same at :161, :241, :343).
- `script_AVAR_plotsForFAVAR` writes `DFAVAR_data.mat` and `DFAVARI_data.mat` the same way, only with `flag_data = false` (from its lines 16, 302, 368).
- `script_AVAR_SpeedOfFAVARalgorithms_DUP` is not a plain copy: its "standard AVAR" timing measures a mean-square calculation instead, and its first save is commented out (from its lines 55-66).
- `dFavar` and `dFavarI` keep their state between calls: `clear` the function before each new data set. The first call takes 2^p + 1 samples, later calls one more (the sample that leaves the window) (from Functions/fcn_AVAR_dFavar.m:33; script_AVAR_plotsForFAVAR.m:291-300).
- Interval lists: each twice the one before, starting at any power of 2; a list with a gap prints a message and then stops, since no output is set (test case 90002).
- An interval longer than (N - 1)/2 gives NaN, and `favar` and `favarI` cut data of another length but keep the list of intervals: both only from AVAR_2026_12_25b on (test cases 90003 and 90004). With the older release those cases fail: run `script_demo_FAVAR` to install the newest.
- The library has test scripts with the same names as four here (`script_test_fcn_AVAR_favar` and so on). The main demo puts FAVAR's folders in front, so FAVAR's run; a path set by hand can run the library's without a sign of it (seen 2026-12-25).
- The noise functions use `normrnd`, which needs the Statistics and Machine Learning Toolbox (from Functions/fcn_AVAR_generateWhiteNoise.m:110; MATLAB's own dependency report, 2026-12-24).
