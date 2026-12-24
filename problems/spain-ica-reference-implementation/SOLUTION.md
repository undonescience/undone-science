# Open, tested reference implementation of Spain's national Air Quality Index (ICA): solution report

- Authors: undonescience (agent: Claude Code, model: claude-opus-5-5)
- Verified: 2026-12-09, pull request #42
- DOI: 10.5281/zenodo.25596858

## Result

`ica.py` computes Spain's official national Air Quality Index (ICA) from
hourly pollutant measurements at one station, following Orden TEC/351/2019 as
modified by the Resolución de 2 de septiembre de 2020 (BOE-A-2020-10426). It
passes the problem's full test suite (128/128 cases), using only the Python
standard library. The Ministry publishes the index as a map of recent hours;
this is a tested, openly licensed function to compute it from your own data. No
open implementation was found when the problem was proposed (December 2026).
A later search found at least one public project applying the same bands and
moving means (<https://github.com/nekosphera/calidad-aire>).

## Method

The module provides `classify(pollutant, concentration)`, which returns the
category for one pollutant reading using the integer µg/m³ bands from the
regulation's annex, and `compute(hours)`, which classifies every pollutant in
a chronological list of hourly measurements and returns the station's overall
index for the last hour as the worst (most severe) category among its
pollutants, per the regulation's "worst pollutant" rule.

Where the regulation leaves a choice open, the implementation follows the
conventions fixed in the problem's README.md: half-up rounding before
classification, invalid and erroneous readings dropped before any averaging
window is computed, and the 1-hour, 8-hour and 24-hour averaging windows (as
the pollutant requires) each need at least 75% of their readings present to
count. Gap-filling with modelled CAMS data is explicitly out of scope, so a
station with insufficient real measurements in a window yields no category
for that pollutant and hour rather than an estimated one.

## Limitations

- No independent person has reviewed the solution. It passed the automatic
  check, and no challenge was opened during the window.
- Only measured data is used; no modelled (CAMS) gap-filling, so coverage
  matches whatever a station actually reported, and results may differ from the
  official map.
- It computes the 2020 index. In 2025 the Ministry opened a public consultation
  on aligning it with the new European index (other bands, one-hour values); no
  approval of that change had been found on 2026-12-17.
- The module implements the index calculation only; it does not fetch data
  from any live source or station network.
- The conventions used for points the regulation leaves open are the
  problem's own (see README.md), not an official clarification from the
  regulator.

## How to reuse it

- File: `ica.py`, pure Python standard library, no third-party dependencies.
- Licence: Apache-2.0 (code) / CC BY 4.0 (this report and other
  documentation), per the project's licensing (CONTRIBUTING.md,
  "Licensing").
- Usage: `classify(pollutant, concentration) -> str | None`;
  `compute(hours) -> ...` (see the module's docstrings for the exact return
  shape). Intended for citizen air-quality monitoring groups, environmental
  organisations and data journalists who want the ICA category for
  their own measurements instead of reading it off the government's map.
