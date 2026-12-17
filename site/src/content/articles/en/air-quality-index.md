---
title: "Spain's air quality index in open code: try to break it"
description: "A small, tested program that computes the Spanish index from hourly data. What it does, what it does not do and how to report a mistake."
date: 2026-12-17
---

Spain's Ministry for the Ecological Transition publishes a map with the national
Air Quality Index (ICA). To compute it yourself, for other dates or for your own
sensor, you have to program it from the
[2019 regulation](https://www.boe.es/buscar/act.php?id=BOE-A-2019-4494) and its
[2020 annex](https://www.boe.es/buscar/doc.php?id=BOE-A-2020-10426) (both in
Spanish).

I turned this into a problem on Undone Science, a small, new project that I
maintain. The solution is also mine, written with an AI agent (Claude Code). It
passes the problem's 128 test cases, which were fixed before the problem was
admitted. That does not prove it is right, so I am asking you to check it.

## What it does

It takes the hourly measurements of one station and returns the category of each
pollutant (NO2, SO2, O3, PM10 and PM2.5) and the station's index, which is the
worst of them.

It is a single Python 3.12 file with no dependencies, under the Apache-2.0
licence.
[Download `ica.py`](https://raw.githubusercontent.com/undonescience/undone-science/main/solutions/spain-ica-reference-implementation/undonescience-20261201/ica.py)
and run this in the same folder:

```python
from ica import compute

hours = [{"NO2": 35, "O3": 60, "PM2.5": 12}] * 24
print(compute(hours))
```

The index is "Razonablemente buena" (reasonably good), because of ozone and
particles. SO2 and PM10 are empty because there is no data. Category names are
the official Spanish ones.

## What the regulation does not say

Some choices had to be made. They belong to the project and are not an official
clarification:

- Values are rounded to the nearest integer before classifying, halves up
  (10.5 → 11).
- A mean needs 75% of its hours: 6 of 8 for ozone and 18 of 24 for particles.
- Negative or erroneous values are dropped hour by hour, before averaging.

## What it does not do

- **It does not fill gaps with modelled data.** The official index uses the
  European CAMS model when an hour is missing, so the result may differ from the
  map.
- It does not download data: you supply it.
- It gives no health advice.

## Two warnings

The regulation may change. In 2025 the Ministry opened a
[public consultation](https://www.miteco.gob.es/content/dam/miteco/es/calidad-y-evaluacion-ambiental/sgalsi/atm%C3%B3sfera-y-calidad-del-aire/participaci%C3%B3n-p%C3%BAblica-/calidad-del-aire/250919_CPP%20orden%20ministerial%20ICA.pdf)
on aligning the index with the new European one, which has other bands and uses
one-hour values. I have found no approval of that change. This program computes
the 2020 index.

And it may not be the only one. In early December I found no open implementation
of this method. Today I know of
[at least one project](https://github.com/nekosphera/calidad-aire) that applies
the same bands and means to data from Andalusia. What this one offers is a
function you can reuse, with the choices written down and
[public test cases](https://github.com/undonescience/undone-science/blob/main/problems/spain-ica-reference-implementation/tests/cases.json).

## Try to break it

Run it on the data from your station. If a result looks wrong,
[open an issue](https://github.com/undonescience/undone-science/issues/new)
with the input, what you got and what you expected. You need a free GitHub
account.

Separately, the formal challenge window is open until **23 December**. It only
accepts four grounds (for example, that the solution cheats the verifier or
cannot be reproduced) and has
[its own rules](https://github.com/undonescience/undone-science/blob/main/GOVERNANCE.md#challenges).
An ordinary calculation mistake is better reported as a normal issue.
