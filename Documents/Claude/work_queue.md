# Work queue: FAVAR   (updated 2026-12-25)
Next IDs: Q005 · S001 · W008 · D007 · T001 · B003 · L001 · R001
<!-- Kit v0.9. The kit's startup hook shows Claude this file from the top down to the Item notes, Finished or Done section, each line cut at about 260 characters: keep the important parts near the top, and every card shown (the start-up text ends with "cut for length" when it is not; long sections go below Item notes). The priorities are cards: skill session-handoff and its cards.md (template, fields, rules; Kit W084). Claude updates the ID ledger in the same edit that assigns an ID. -->

## Goals
*Two to five goals: what will be true, for whom, and what shows it is reached. Every card names one. Claude drafts them marked (draft); the user confirms. Both accepted 2026-12-24 (D002).*
- **G1 Another IVSG repo can install and use the FAVAR functions as a library.** Done when: the README describes this repo and a full GitHub release exists.
- **G2 The fast algorithms are shown to give the same numbers as the ordinary ones.** Done when: a test that fails on a mismatch passes for FAVAR, FAVAR-I, D-FAVAR and D-FAVAR-I.

## Names
*Names a cold reader (who knows the user's projects but not this session) would not know.*
- **FAVAR, FAVAR-I**: fast Allan variance, for regularly and for irregularly sampled data.
- **D-FAVAR, D-FAVAR-I**: the same over a sliding window, updated one sample at a time.
- **AVAR, AVAR-I**: the ordinary, slow algorithms, used here as the reference.
- **Interval list**: the averaging lengths, in samples, that the caller asks for: 1, 2, 4, ...

## Priorities
*As of: 2026-12-25 00:01*
*One card per open W- or T-item, ranked in the user's order (#1 first). Status is Now, Waiting, Paused, Blocked or Someday; Next by is the user's first name, Claude, or a repo. Fields and rules: skill session-handoff, cards.md.*

### #1 The library has a first GitHub release
*There is none, so an installer that lists this repo stops. The README and the FAVAR against AVAR tests are merged. The code still gives wrong numbers for some interval lists (B001); the library's fix is written but not released.*
- **Status:** Waiting
- **Goal:** G1
- **What:** Publish a full release (not a pre-release).
- **Why:** Without one, the installer of any repo that lists this library stops.
- **How:** Claude prepares the release name and notes; Sean makes the release on GitHub.
- **Then:** Other repos can list this one as a dependency.
- **Next by:** Sean
- **Next:** Answer Q004 (release after the library's fixes, or now).
- **Sean's part:** Light: answer Q004, then paste the notes into GitHub.
- **Duration:** Claude 5 min, Sean 5 min
- **Can start:** when Q004 is answered
- **Waits on:** Q004
- **As of:** 2026-12-25 00:01
- **ID:** W002

### #2 The shared functions' confirmed errors are fixed in their home library
*Tests confirmed three errors in functions that belong to AllanVarianceClassLibrary (B001, B002). The library took the request as its W008: all three are fixed and tested there on a branch, not merged and not released.*
- **Status:** Blocked
- **Goal:** G2
- **What:** Get a release of AllanVarianceClassLibrary with the fixes.
- **Why:** A wrong interval list gives wrong numbers with no message.
- **How:** Sent as a request, since shared functions are not fixed here (D005).
- **Then:** Claude brings the fixed functions here and switches on the four BUG cases.
- **Next by:** AllanVarianceClassLibrary
- **Next:** Release the fixes, then add Done to the receipt.
- **Sean's part:** Light: merge and release in the library's own session.
- **Duration:** Claude 10 min, after the library's release
- **Can start:** when the library has released the fixes
- **Waits on:** AllanVarianceClassLibrary: REQ_FAVAR_W007 (Taken 2026-12-24 23:38)
- **As of:** 2026-12-25 00:01
- **ID:** W007

## Waiting on the user
*Only what is still undecided or untested; answered items come off as soon as they are read. A BUG answer closes the test and the fix becomes a card.*
### Questions
*Self-contained: files, items, options (recommended first), what each leads to.*
- **Q004** (replaces Q002, which was never put to Sean) When should FAVAR get its first GitHub release? It has none, so installers that list it stop (W002). (A) After AllanVarianceClassLibrary releases its fixes and Claude brings them here: the first release then has no known wrong numbers. (B) Now, with the interval-list error named in the notes; a second release follows with the fixes. (C) No release: no other repo is meant to install FAVAR.

### Tests to run
*T-step ranges and the design file they are in.*
- none

## Bugs (open)
*Full B-items are kept here until closed (skill debugging).*
- **B001 Interval lists that skip the first steps fail** (found by Claude, confirmed by test 2026-12-24). Symptom: a list starting at 4 gives wrong values with no message (`fcn_AVAR_favar` 115 % off, `fcn_AVAR_favarI` 114 %); a list not starting at 1 stops `fcn_AVAR_dFavar` and `fcn_AVAR_dFavarI` with "Unrecognized function or variable". Expected: right values, or a clear message. Repro: BUG case 90001 in each of the four test scripts. Status: with AllanVarianceClassLibrary (W007).
- **B002 FAVAR-I's input check hides its own explanation** (found by Claude, confirmed by test 2026-12-24). Symptom: with the check switched on (it is off), short data gives "Assertion failed.". Expected: the explanation. Cause: `fcn_AVAR_favarI.m:69` expects "N >= 5", `fcn_AVAR_checkInputsToFunctions.m:229` says "N >= 3". Status: with AllanVarianceClassLibrary (W007).

## Rules learned (to place into the kit)
*`L### (<who>, YYYY-MM-DD HH:MM) "<their words>" → proposed layer: global / skill / project`*
- none

## Item notes
*Longer records of cards, by ID, when a card would grow too long.*

## Finished (newest first)
- 2026-12-25 W003 The FAVAR-I comparison script runs to its end: it draws the noise plot itself, since the library removed `fcn_AVAR_plotNoiseSignal`. Checked with a copy of 2^10+1 samples (see git log).
- 2026-12-24 W001 The README describes FAVAR: reviewed and merged by Sean (2aaeb95, pull request 1).
- 2026-12-24 W004 Tests that fail when a fast algorithm gives a wrong number: four new scripts, all passing (see git log). Left open: the script names in the function headers, since the functions belong to AllanVarianceClassLibrary.
- 2026-12-24 W005 The two 51 MB data files stay in git, recorded in `style_exceptions.md` (D006).
- 2026-12-24 W006 FAVAR-I's message mismatch: confirmed by test, now B002 and part of W007.
- 2026-12-24 First session's setup (skill bc-setup): `CLAUDE.md` filled in from the code, kit files committed (c61ac51).
- 2026-12-24 Project set up from Claude_BrennanStarterKit (core, matlab).
