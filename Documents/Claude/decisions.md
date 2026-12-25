# Decisions: FAVAR
<!-- Kit v0.9. Append-only: add entries at the bottom; never edit an old one. To change a decision, add a new entry that says "supersedes D###". Decisions in the words of the person who made them. -->

## Entry format

```
## D### · YYYY-MM-DD HH:MM ET · <who decided>
<What was decided.>  ← <Q-ID or S-ID it answers, if any>
Why: <reason>
Affects: <W-IDs, files, skills>
```

---

## D001 · 2026-12-24 · Sean Brennan (sbrennan@psu.edu)
Set up this repo from Claude_BrennanStarterKit with profiles core, matlab.
Why: uniform behavior across projects.
Affects: CLAUDE.md, .claude/, Documents/Claude/.

*D002 to D006: Sean clicked these answers in the Kit's chat (Kit Q322, Q323, Q324); the Kit's session relayed them here at 11:22 PM. The wording is the relay's, not Sean's own words.*

## D002 · 2026-12-24 23:22 ET · Sean Brennan (relayed by the Kit)
Goals G1 and G2 are accepted.
Affects: work_queue.md, Goals.

## D003 · 2026-12-24 23:22 ET · Sean Brennan (relayed by the Kit)
README: write a new one from the code, for Sean to review.  ← Q001
Affects: W001, README.md.

## D004 · 2026-12-24 23:22 ET · Sean Brennan (relayed by the Kit)
First work: a small failing test for each suspected bug, and a test that FAVAR matches the ordinary AVAR; fix only what a test confirms, on a claude/ branch.
Affects: W004, W006.

## D005 · 2026-12-24 23:22 ET · Sean Brennan (relayed by the Kit)
The home of the shared `fcn_AVAR_` functions is AllanVarianceClassLibrary: a shared function is not fixed here; what a test confirms goes there as a request.
Affects: W003, W007, every `fcn_AVAR_` file here.

## D006 · 2026-12-24 23:22 ET · Sean Brennan (relayed by the Kit)
The two 51 MB data files stay in git, as an approved exception.  ← Q003
Affects: W005, style_exceptions.md.

## D007 · 2026-12-25 00:04 ET · Sean Brennan (clicked in this repo's chat)
"(A) After the fixes": the first FAVAR release waits until AllanVarianceClassLibrary has released its fixes and Claude has brought them here and tested them.  ← Q004
Why: the first release then has none of the known errors (B001, B002).
Affects: W002, W007.

## D008 · 2026-12-25 00:11 ET · Sean Brennan (in this repo's chat); supersedes D007
"Please prep for release, include that prep into next merge, then merge and release" and, asked whether to wait for the fixes: "Sean asked FAVAR to prep a merge and release, per Kit's suggestion above".  ← Q005
Claude's reading: release now. The Kit's suggestion was to prepare the first release before the library's fixes, keep the four BUG cases switched off, and say so in the notes.
Affects: W002, W007.

## D009 · 2026-12-25 00:11 ET · Sean Brennan (clicked in this repo's chat)
"(B) Keep them in": the release download includes the two 51 MB data files.  ← Q006
Affects: W002.

## D010 · 2026-12-25 00:56 ET · Sean Brennan (clicked in this repo's chat)
"Yes, download both": Claude may run the IVSG installer to download AVAR_2026_12_25 and DebugTools.
Affects: W007, Utilities/.
