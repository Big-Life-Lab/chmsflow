## Test environments

- Local macOS (Apple Silicon), R 4.4.2
- GitHub Actions:
  - macOS-latest, R-release
  - windows-latest, R-release
  - ubuntu-latest, R-devel
  - ubuntu-latest, R-release
  - ubuntu-latest, R-oldrel-1

## R CMD check results

0 errors | 0 warnings | 0 notes on the GitHub Actions matrix
(Status: OK on macOS-latest, windows-latest, and ubuntu-latest for
R-devel / R-release / R-oldrel-1).

## Changes since 0.1.0

Patch release with bug fixes and documentation improvements:

- Fixed `variableStart` and `databaseStart` errors in CSV metadata worksheets.
- Fixed incorrect column name references, stale row indices, and dead links in vignettes.
- Improved bundled dummy data to produce realistic analysis walkthrough results.
- Removed DT from Suggests (no longer used in vignettes).
- See NEWS.md for full details.

## Downstream dependencies

There are no reverse dependencies.
