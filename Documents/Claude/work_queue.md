# Work queue: FAVAR   (updated 2026-12-25)
Next IDs: Q007 · S001 · W012 · D011 · T001 · B003 · L001 · R001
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
*As of: 2026-12-25 01:00*
*One card per open W- or T-item, ranked in the user's order (#1 first). Status is Now, Waiting, Paused, Blocked or Someday; Next by is the user's first name, Claude, or a repo. Fields and rules: skill session-handoff, cards.md.*

### #1 FAVAR uses the library's fixed functions in place of its own copies
*Done on the branch: the library's release AVAR_2026_12_25 is installed and used, the eight old copies are in Archive/, and the four earlier failing cases pass. The second release's notes are written.*
- **Status:** Waiting
- **Goal:** G2
- **What:** Sean merges the branch, then publishes the second release, FAVAR_2026_12_25b.
- **Why:** The first release gives wrong numbers with no message for lists that start at 4.
- **How:** `Documents/Documentation_FAVAR_Review_2026-12-25.md`, section 4. Merge message and release notes: the last message in this repo's chat.
- **Then:** Claude checks both on GitHub and closes B001 and B002.
- **Next by:** Sean
- **Next:** Merge, then release. Holds until Sean is back (unattended rules, 2026-12-25).
- **Sean's part:** Light: one merge, one release.
- **Duration:** Sean 10 min
- **Can start:** now
- **Waits on:** Sean's merge and release
- **As of:** 2026-12-25 01:00
- **ID:** W007

### #2 The repo follows IVSG template v1.10
*Asked by Sean on 2026-12-25 for all ten new repos. Done on the branch (f03a02d): main script, installer, demo folder, demo tools with passing tests, README. The change list is on the review page.*
- **Status:** Waiting
- **Goal:** G1
- **What:** Sean reviews the branch.
- **Why:** Every IVSG repo opens and installs the same way.
- **How:** `Documents/Documentation_FAVAR_Review_2026-12-25.md`, section 1.
- **Then:** One merge, together with W007.
- **Next by:** Sean
- **Next:** Read the review page.
- **Sean's part:** Light: review the branch.
- **Duration:** Sean 10 min
- **Can start:** now
- **Waits on:** Sean's review
- **As of:** 2026-12-25 00:52
- **ID:** W008

### #3 Four short draft demos show what FAVAR does
*FAVAR against AVAR in accuracy and in speed, irregular samples, and the sliding window; from small or saved data, each under a minute. Written and run hidden; Sean has not seen them.*
- **Status:** Waiting
- **Goal:** G1
- **What:** Sean watches the four drafts and says what to change.
- **Why:** A new user sees in minutes what the functions are for.
- **How:** Run `script_demo_FAVAR`; pictures are on the review page, section 2.
- **Then:** Claude makes the changes and takes off the "draft" marks.
- **Next by:** Sean
- **Next:** Watch the demos: pace, wording, order.
- **Sean's part:** Light: watch the four demos.
- **Duration:** Claude 10 min, Sean 15 min
- **Can start:** now
- **Waits on:** Sean's look
- **As of:** 2026-12-25 00:52
- **ID:** W009

### #4 The library's next release brings its remaining fixes
*AVAR_2026_12_25 prints two warnings about input-type names (request W011), gives 0 for an interval too long for the data, and replaces the interval list when it trims data. The last two are fixed in the library, not released.*
- **Status:** Blocked
- **Goal:** G1
- **What:** A later library release with those fixes.
- **Why:** A 0 can be taken for a real result, and the warnings for an error in one's own data.
- **How:** The warnings were sent as request REQ_FAVAR_W011; the library's session named the other two itself.
- **Then:** The next install brings the fixes by itself; Claude runs the tests and the demos, and corrects the README's Known Limits.
- **Next by:** AllanVarianceClassLibrary
- **Next:** Answer the request with a receipt.
- **Sean's part:** Unattended: nothing here.
- **Duration:** Claude 5 min, after the library's release
- **Can start:** when the library has released the fix
- **Waits on:** AllanVarianceClassLibrary: REQ_FAVAR_W011
- **As of:** 2026-12-25 01:00
- **ID:** W011

## Set aside for Sean
*Steps that would prompt or need Sean's decision, collected during the unattended work of 2026-12-25.*
- **An odd old script:** `Functions/script_AVAR_SpeedOfFAVARalgorithms_DUP.m` looks like a trial copy (its "ordinary AVAR" timing measures something else). Keep or remove?

## Waiting on the user
*Only what is still undecided or untested; answered items come off as soon as they are read. A BUG answer closes the test and the fix becomes a card.*
### Questions
*Self-contained: files, items, options (recommended first), what each leads to.*
- none

### Tests to run
*T-step ranges and the design file they are in.*
- none

## Bugs (open)
*Full B-items are kept here until closed (skill debugging).*
- **B001 Interval lists that skip the first steps fail** (found by Claude, confirmed by test 2026-12-24). Symptom: a list starting at 4 gives wrong values with no message (`fcn_AVAR_favar` 115 % off, `fcn_AVAR_favarI` 114 %); a list not starting at 1 stops `fcn_AVAR_dFavar` and `fcn_AVAR_dFavarI` with "Unrecognized function or variable". Expected: right values, or a clear message. Repro: BUG case 90001 in each of the four test scripts. Status: fixed on the branch by using AVAR_2026_12_25; all four cases pass, and a list with a gap is refused (case 90002). Closes with the merge of W007.
- **B002 FAVAR-I's input check hides its own explanation** (found by Claude, confirmed by test 2026-12-24). Symptom: with the check switched on (it is off), short data gives "Assertion failed.". Expected: the explanation. Cause: `fcn_AVAR_favarI.m:69` expects "N >= 5", `fcn_AVAR_checkInputsToFunctions.m:229` says "N >= 3". Status: fixed on the branch by using AVAR_2026_12_25 (2 samples now print the explanation). Closes with the merge of W007.

## Rules learned (to place into the kit)
*`L### (<who>, YYYY-MM-DD HH:MM) "<their words>" → proposed layer: global / skill / project`*
- none

## Item notes
*Longer records of cards, by ID, when a card would grow too long.*

## Finished (newest first)
- 2026-12-25 W010 The saved figures and numbers match today's code, wherever checked: the review page, section 3 (f03a02d).
- 2026-12-25 W002 The library has a first GitHub release: FAVAR_2026_12_25, published by Sean from `main` (4e8c57b, pull request 2); a full release, marked Latest. Not tested: installing it through another repo's installer.
- 2026-12-25 W003 The FAVAR-I comparison script runs to its end: it draws the noise plot itself, since the library removed `fcn_AVAR_plotNoiseSignal`. Checked with a copy of 2^10+1 samples (see git log).
- 2026-12-24 W001 The README describes FAVAR: reviewed and merged by Sean (2aaeb95, pull request 1).
- 2026-12-24 W004 Tests that fail when a fast algorithm gives a wrong number: four new scripts, all passing (see git log). Left open: the script names in the function headers, since the functions belong to AllanVarianceClassLibrary.
- 2026-12-24 W005 The two 51 MB data files stay in git, recorded in `style_exceptions.md` (D006).
- 2026-12-24 W006 FAVAR-I's message mismatch: confirmed by test, now B002 and part of W007.
- 2026-12-24 First session's setup (skill bc-setup): `CLAUDE.md` filled in from the code, kit files committed (c61ac51).
- 2026-12-24 Project set up from Claude_BrennanStarterKit (core, matlab).
