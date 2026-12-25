# Work queue: FAVAR   (updated 2026-12-24)
Next IDs: Q004 · S001 · W007 · D002 · T001 · B001 · L001 · R001
<!-- Kit v0.9. The kit's startup hook shows Claude this file from the top down to the Item notes, Finished or Done section, each line cut at about 260 characters: keep the important parts near the top, and every card shown (the start-up text ends with "cut for length" when it is not; long sections go below Item notes). The priorities are cards: skill session-handoff and its cards.md (template, fields, rules; Kit W084). Claude updates the ID ledger in the same edit that assigns an ID. -->

## Goals
*Two to five goals: what will be true, for whom, and what shows it is reached. Every card names one. Claude drafts them marked (draft); the user confirms.*
- **G1 (draft) Another IVSG repo can install and use the FAVAR functions as a library.** Done when: the README describes this repo and a full GitHub release exists.
- **G2 (draft) The fast algorithms are shown to give the same numbers as the ordinary ones.** Done when: a test that fails on a mismatch passes for FAVAR, FAVAR-I, D-FAVAR and D-FAVAR-I.

## Names
*Names a cold reader (who knows the user's projects but not this session) would not know.*
- **FAVAR, FAVAR-I**: fast Allan variance, for regularly and for irregularly sampled data.
- **D-FAVAR, D-FAVAR-I**: the same over a sliding window, updated one sample at a time.
- **AVAR, AVAR-I**: the ordinary, slow algorithms, used here as the reference.
- **RepoCensus**: the project that surveys the IVSG repos; it wrote this repo's `dependencies.json`.

## Priorities
*As of: 2026-12-24 23:18*
*One card per open W- or T-item, ranked in the user's order (#1 first). Status is Now, Waiting, Paused, Blocked or Someday; Next by is the user's first name, Claude, or a repo. Fields and rules: skill session-handoff, cards.md.*

### #1 The README describes FAVAR
*The README is a copy of the one for BreakDataIntoLaps, a different library: title, purpose, install steps, function list, pictures and contact link. Nothing in it is about Allan variance.*
- **Status:** Waiting
- **Goal:** G1
- **What:** Replace the README's content with a description of this repo.
- **Why:** A visitor is told to clone another repo and run `script_demo_Laps`, which is not here.
- **How:** Write it from the function headers and `CLAUDE.md`, keeping the IVSG layout.
- **Then:** Sean reviews the branch and merges it.
- **Next by:** Sean
- **Next:** Answer Q001 (what the README should be based on).
- **Sean's part:** Light: answer Q001, then read the new README.
- **Duration:** Claude 5 min, Sean 10 min
- **Can start:** when Q001 is answered
- **Waits on:** Q001
- **As of:** 2026-12-24 23:18
- **ID:** W001

### #2 The library has a first GitHub release
*RepoCensus reported no release, and `gh release list` returned an empty list on 2026-12-24. An installer that lists this repo asks GitHub for the newest release and stops.*
- **Status:** Waiting
- **Goal:** G1
- **What:** Publish a full release (not a pre-release).
- **Why:** Without one, the installer of any repo that lists this library stops.
- **How:** Claude prepares the release name and notes; Sean makes the release on GitHub.
- **Then:** Other repos can list this one as a dependency.
- **Next by:** Sean
- **Next:** Answer Q002 (release now, or after the README and the tests).
- **Sean's part:** Light: answer Q002, then paste the notes into GitHub.
- **Duration:** Claude 5 min, Sean 5 min
- **Can start:** when Q002 is answered
- **Waits on:** Q002
- **As of:** 2026-12-24 23:18
- **ID:** W002

### #3 The FAVAR-I comparison script runs to its end
*`script_compare_fcn_AVAR_favarI_with_fcn_AVAR_avarI_v2.m` line 52 calls `fcn_AVAR_plotNoiseSignal`, which is not in this repo. Found by reading; the script was not run.*
- **Status:** Now
- **Goal:** G2
- **What:** Find where that function belongs, then add it or drop the call.
- **Why:** On a computer with only this repo, the script should stop at line 52, after the long calculation and before the comparison plot.
- **How:** The small test that settles it: `which fcn_AVAR_plotNoiseSignal` with only `Functions/` on the path. AllanVarianceClassLibrary may hold the function (a guess from the name prefix).
- **Then:** If it lives in another library, `dependencies.json` is wrong too, and RepoCensus gets a request.
- **Next by:** Claude
- **Next:** Run the `which` test.
- **Sean's part:** Unattended: nothing until the result is known.
- **Duration:** Claude 5 min
- **Can start:** now
- **As of:** 2026-12-24 23:18
- **ID:** W003

### #4 A test fails when a fast algorithm gives a wrong number
*The four test scripts cover only the noise generators, and none of them asserts anything. The function headers name nine test and comparison scripts that are not here under those names; one exists with `_v2` added.*
- **Status:** Now
- **Goal:** G2
- **What:** Tests with assertions that compare FAVAR with AVAR, FAVAR-I with AVAR-I, D-FAVAR with FAVAR, and D-FAVAR-I with FAVAR-I.
- **Why:** Today the agreement can only be judged by eye from plots, and a change to the core functions could break them unseen.
- **How:** Short noise signals (such as 2^10 + 1 samples) and a relative tolerance; also a case with intervals that do not double.
- **Then:** Correct the script names in the function headers.
- **Next by:** Claude
- **Next:** Write the FAVAR against AVAR test first.
- **Sean's part:** Light: review the branch.
- **Duration:** Claude 15 min, Sean 10 min
- **Can start:** now
- **As of:** 2026-12-24 23:18
- **ID:** W004

### #5 The two 51 MB data files are kept in an agreed place
*`Data/DFAVAR_data.mat` (51.3 MB) and `Data/DFAVARI_data.mat` (50.8 MB) are tracked in git, over the kit's 20 MB limit and in the range where GitHub warns.*
- **Status:** Waiting
- **Goal:** G1
- **What:** Keep them as a recorded exception, or move them to `LargeData/`.
- **Why:** Every clone downloads them, and the plotting script needs them unless it recomputes them.
- **How:** As Q003 is answered. Moving them does not shrink the git history.
- **Then:** Claude records the answer in `style_exceptions.md` or `decisions.md`.
- **Next by:** Sean
- **Next:** Answer Q003.
- **Sean's part:** Light: answer Q003.
- **Duration:** Claude 5 min, Sean 2 min
- **Can start:** when Q003 is answered
- **Waits on:** Q003
- **As of:** 2026-12-24 23:18
- **ID:** W005

### #6 FAVAR-I's input check reports the real problem when it is switched on
*The check in `fcn_AVAR_favarI.m` line 69 expects the message "N >= 5", but `fcn_AVAR_checkInputsToFunctions.m` line 229 says "N >= 3". The check is off by default (line 39). Found by reading.*
- **Status:** Someday
- **Goal:** G2
- **What:** Make the two messages, and the limit itself, agree.
- **Why:** With the check on, bad data would give "Assertion failed" instead of the explanation.
- **How:** The small test that settles it: set `flag_check_inputs = 1` in a scratch copy and pass 2 samples.
- **Then:** Becomes a bug item once the test shows it.
- **Next by:** Claude
- **Next:** Run that test together with the work on the tests above.
- **Sean's part:** Unattended: only the review of the branch.
- **Duration:** Claude 5 min
- **Can start:** someday
- **As of:** 2026-12-24 23:18
- **ID:** W006

## Waiting on the user
*Only what is still undecided or untested; answered items come off as soon as they are read. A BUG answer closes the test and the fix becomes a card.*
### Questions
*Self-contained: files, items, options (recommended first), what each leads to.*
- **Q001** What should the new FAVAR README be based on? Today's README is a copy of the BreakDataIntoLaps one (W001). (A) Claude writes it from the function headers and Sean reviews it. (B) Sean or Satya Prasad supplies the text, such as from the thesis chapter. (C) Only a short correct README now, the full one later.
- **Q002** When should FAVAR get its first GitHub release? It has none, so installers that list it stop (W002). (A) After the README is replaced and one FAVAR against AVAR test passes. (B) Now, as the code stands, so installers work at once. (C) No release: no other repo is meant to install FAVAR.
- **Q003** Where should FAVAR's two 51 MB files, `Data/DFAVAR_data.mat` and `Data/DFAVARI_data.mat`, be kept? The kit's limit is 20 MB (W005). (A) Leave them in git as a recorded exception; the plotting script keeps working after a clone. (B) Move them to `LargeData/`, not committed; the plotting script then needs a copy or a long recompute.

### Tests to run
*T-step ranges and the design file they are in.*
- none

## Bugs (open)
*Full B-items are kept here until closed (skill debugging).*
- none

## Rules learned (to place into the kit)
*`L### (<who>, YYYY-MM-DD HH:MM) "<their words>" → proposed layer: global / skill / project`*
- none

## Item notes
*Longer records of cards, by ID, when a card would grow too long.*

## Finished (newest first)
- 2026-12-24 First session's setup (skill bc-setup): `CLAUDE.md` filled in from the code, kit files committed (see git log).
- 2026-12-24 Project set up from Claude_BrennanStarterKit (core, matlab).
