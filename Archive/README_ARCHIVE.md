# README_ARCHIVE.md

Old code, kept for the record. This folder is not on the MATLAB path (it is not in `ProjectFolders` of `script_demo_FAVAR.m`): do not add it, since these files would hide the library's newer ones.

## Functions_before_AVAR_2026_12_25

FAVAR's own copies of eight functions, as they were in release FAVAR_2026_12_25. Since 2026-12-25 FAVAR uses the versions of the [AllanVarianceClassLibrary](https://github.com/ivsg-psu/FeatureExtraction_AllanVariance_AllanVarianceClassLibrary) repo, release AVAR_2026_12_25, which the main script installs.

These copies have known errors: a list of intervals that starts at 4, or that has a gap, gives wrong numbers with no message.
