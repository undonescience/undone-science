# Phase 2: sources and candidates

Goal: 10–20 raw candidates, each recorded from its **primary source** (the
paper, the deposit, the dataset page), not from a summary of it.

## Before searching: what the project already has

So you do not duplicate work, list:

- `problems/` and `proposals/` in the clone;
- open and closed pull requests with the `proposal` label;
- issues with the `suggestion` label, including those marked `not-taken`, which
  say why (`undone suggestions` lists the ready ones);
- the "Already screened" table in `screening.md`.

## Topic mode: find sources for this topic

The standing sources below are a start, not a limit. For a topic, look for the
places where its data and its open questions live:

1. **Where the field deposits data and code.** Ask: which repository do papers
   in this area cite in their data-availability statements? Search a handful of
   recent papers on the topic and read those statements. Common ones: Harvard
   Dataverse, Zenodo, OSF, Dryad, Figshare, discipline repositories (GBIF for
   biodiversity, PANGAEA for earth and environmental science, ICPSR for social
   science, which has restrictive terms; check each licence).
2. **Where the field keeps its open questions.** "Future work" and
   "limitations" sections of recent papers; review articles; replication
   calls; issues labelled "help wanted" in the research software the community
   uses.
3. **Who would use the result.** Citizen-science projects (Ibercivis,
   Zooniverse, SciStarter, EU-Citizen.Science, and the project's own forums),
   public bodies publishing open data (national statistics offices,
   data.europa.eu, datos.gob.es, meteorological services), associations. Their
   forums and reports often say what they wish someone would compute.
4. **Data papers**: articles whose only purpose is to describe a dataset
   (*Scientific Data*, *Data in Brief*, *ZooKeys* and *Biodiversity Data
   Journal* data papers, *Earth System Science Data*). They state the licence,
   the coverage and the known limits, which saves most of the screening.
5. **Aggregators with an API.** For ecology and biodiversity, GBIF lists
   monitoring and sampling-event datasets with their licence
   (`https://api.gbif.org/v1/dataset/search?q=<species or topic>`). For any field,
   OpenAlex and Crossref find papers, and Zenodo and Dataverse have search APIs.
6. **Replication registries**, to find results that were never reproduced and to
   learn which ones already were: ReScience C, the FORRT Replication Database,
   the Institute for Replication.

Write every new source you found useful into `notes.md`, with one line on what
it holds. If a source is good, mention it in the final report: the human may
want to tell the maintainers about it.

### When the web pushes back

- Many publisher and repository pages block automated reading (bot checks,
  403 errors, captchas). Try the repository's API first: Dataverse
  (`/api/datasets/:persistentId/?persistentId=doi:<doi>` gives the licence and the
  file list), GBIF, Zenodo, OpenAlex. Direct download links often work when the
  landing page does not.
- Keep a list of the pages you could not read and why. Give it to the human at
  Stop 1: they can open them in their own browser in a minute.
- A search engine may refuse a harmless query by mistake. Rephrase it once,
  then move on and note it. Never present something you could not read as
  checked.

## Surprise mode: standing sources

- **Dataverse replication packages that fail to run.** Trisovic, Lau, Pasquier
  and Crosas (2022, *Scientific Data* 9:60, doi:10.1038/s41597-022-01143-6)
  re-executed the R code of thousands of Harvard Dataverse packages; their run
  log (doi:10.7910/DVN/UZLXSZ) records which failed and how. A package whose
  code fails for a fixable reason, with deposited results at full precision, is
  a strong reproduction candidate. Two of the project's first problems came from
  here.
- **ReScience C** (rescience.github.io) and its issue tracker: reproductions
  people asked for or abandoned.
- **Citizen-science data portals** with clear open licences, for analysis
  problems.
- **Research software issue trackers**, for build problems with a precise
  specification.

## What to record per candidate

In `notes.md`, one block each:

```
### <short name>
- Primary source: <link, DOI>
- Kind: reproduce | analyse | build
- What exactly would be solved: <one sentence>
- Who would use it: <who, and where they talk in public>
- Data: <where, size, licence as stated on the page>
- Code: <language, dependencies, does it run?>
- First impression: <one line>
```

When you have 10–20, or the sources run dry, go to `screening.md`. If they ran
dry with fewer than five, tell the human and ask whether to widen the topic.
