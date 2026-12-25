# Work queue: FAVAR   (updated 2026-12-24)
Next IDs: Q004 · S001 · W008 · D007 · T001 · B003 · L001 · R001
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
*As of: 2026-12-24 23:26*
*One card per open W- or T-item, ranked in the user's order (#1 first). Status is Now, Waiting, Paused, Blocked or Someday; Next by is the user's first name, Claude, or a repo. Fields and rules: skill session-handoff, cards.md.*

### #1 The README describes FAVAR
*The old README belonged to BreakDataIntoLaps. A new one, written from the code, is on the branch with the new tests; its example was run and its picture comes from that run.*
- **Status:** Waiting
- **Goal:** G1
- **What:** Sean reviews the new README and merges the branch.
- **Why:** Until the merge, a visitor on GitHub is still told to clone another repo.
- **How:** One pull request holds the kit files, the README and the four test scripts.
- **Then:** Claude asks about the first release.
- **Next by:** Sean
- **Next:** Review and merge branch `claude/2026-12-24-kit-add`.
- **Sean's part:** Light: read the README, then merge.
- **Duration:** Sean 10 min
- **Can start:** now
- **Waits on:** Sean's review
- **As of:** 2026-12-24 23:26
- **ID:** W001

### #2 The library has a first GitHub release
*There is none, so an installer that lists this repo stops. The plan is to release after the README and one FAVAR against AVAR test; both exist now, unmerged. Sean has not been asked yet.*
- **Status:** Waiting
- **Goal:** G1
- **What:** Publish a full release (not a pre-release).
- **Why:** Without one, the installer of any repo that lists this library stops.
- **How:** Claude prepares the release name and notes; Sean makes the release on GitHub.
- **Then:** Other repos can list this one as a dependency.
- **Next by:** Claude
- **Next:** After the merge, ask Sean Q002 with the release notes ready.
- **Sean's part:** Light: answer Q002, then paste the notes into GitHub.
- **Duration:** Claude 5 min, Sean 5 min
- **Can start:** after the merge of W001
- **Waits on:** the merge of W001
- **As of:** 2026-12-24 23:26
- **ID:** W002

### #3 The shared functions' confirmed errors are fixed in their home library
*Tests confirmed three errors in functions that belong to AllanVarianceClassLibrary (B001, B002). The request REQ_FAVAR_W007 was sent; it also asks for the missing plotting function.*
- **Status:** Blocked
- **Goal:** G2
- **What:** Get a release of AllanVarianceClassLibrary with the fixes.
- **Why:** A wrong interval list gives wrong numbers with no message.
- **How:** Sent as a request, since shared functions are not fixed here (D005).
- **Then:** Claude brings the fixed functions here and switches on the four BUG cases.
- **Next by:** AllanVarianceClassLibrary
- **Next:** Answer the request with a receipt.
- **Sean's part:** Unattended: nothing here; the library's release is made in its own session.
- **Duration:** Claude 10 min, after the library's release
- **Can start:** when the library has released the fixes
- **Waits on:** AllanVarianceClassLibrary: REQ_FAVAR_W007
- **As of:** 2026-12-24 23:26
- **ID:** W007

### #4 The FAVAR-I comparison script runs to its end
*`script_compare_fcn_AVAR_favarI_with_fcn_AVAR_avarI_v2.m` line 52 calls `fcn_AVAR_plotNoiseSignal`. MATLAB confirms that this function is not in this repo.*
- **Status:** Blocked
- **Goal:** G2
- **What:** Add the function, or drop the call.
- **Why:** The script cannot draw its comparison plot, which comes after the missing call.
- **How:** The request REQ_FAVAR_W007 asks whether the library has the function.
- **Then:** Claude makes the change on a branch.
- **Next by:** AllanVarianceClassLibrary
- **Next:** Say whether it has the function.
- **Sean's part:** Light: review the branch.
- **Duration:** Claude 5 min, Sean 2 min
- **Can start:** when the library has answered
- **Waits on:** AllanVarianceClassLibrary: REQ_FAVAR_W007
- **As of:** 2026-12-24 23:26
- **ID:** W003

## Waiting on the user
*Only what is still undecided or untested; answered items come off as soon as they are read. A BUG answer closes the test and the fix becomes a card.*
### Questions
*Self-contained: files, items, options (recommended first), what each leads to.*
- **Q002** (to be asked after the merge) When should FAVAR get its first GitHub release? It has none, so installers that list it stop (W002). (A) After the README is replaced and one FAVAR against AVAR test passes. (B) Now, as the code stands, so installers work at once. (C) No release: no other repo is meant to install FAVAR.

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
- 2026-12-24 W004 Tests that fail when a fast algorithm gives a wrong number: four new scripts, all passing (see git log). Left open: the script names in the function headers, since the functions belong to AllanVarianceClassLibrary.
- 2026-12-24 W005 The two 51 MB data files stay in git, recorded in `style_exceptions.md` (D006).
- 2026-12-24 W006 FAVAR-I's message mismatch: confirmed by test, now B002 and part of W007.
- 2026-12-24 First session's setup (skill bc-setup): `CLAUDE.md` filled in from the code, kit files committed (c61ac51).
- 2026-12-24 Project set up from Claude_BrennanStarterKit (core, matlab).
