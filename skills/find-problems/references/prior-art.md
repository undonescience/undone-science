# Phase 4: prior art

For each survivor, establish that the work is not already done, and write down
where you looked. This becomes `prior_art.not_solved_evidence` in
problem.yaml, which reviewers check.

## Where to look

Do all of these; budget about 30 minutes per candidate.

1. **Citations of the original.** Use a citation index (OpenAlex, Semantic
   Scholar, Google Scholar, Crossref "cited by"). Read the titles of every
   citing work if there are fewer than about 200; otherwise filter by
   "replication", "reproduction", "reanalysis", "comment", "erratum".
2. **Replication registries**: ReScience C (published articles and open
   submissions in its tracker), the FORRT Replication Database, the Institute
   for Replication's published reports.
3. **The deposit itself**: newer versions, comments, linked datasets, errata.
4. **Code platforms**: GitHub and GitLab searches for the paper's title, its DOI
   and its main dataset name. A finished reproduction is often a repository
   with no paper.
5. **This project**: problems, proposals, suggestions, and their closed
   versions.
6. **For build problems**: package indexes (PyPI, CRAN, conda-forge) and the
   community's own forum. Someone may have built half of it.
7. **Official bodies in the field**: health, environment or statistics
   agencies often publish risk maps, indicators or reports that answer part of
   the question without being papers.

## How to judge what you find

- **Done**: a reproduction or tool that answers the same question, publicly
  available. Drop the candidate, or narrow it to what is genuinely left and say
  so explicitly.
- **In progress**: a public claim of ongoing work (an open review, a "working on
  it" issue). Drop it, or ask the human whether to contact the people involved
  first. Never compete silently.
- **Partial**: someone tried and stopped. Often a good sign: read why they
  stopped; it is your best risk estimate.
- **Nothing found**: write the exact queries and places.

## Record

In `notes.md`, per candidate:

```
Prior art (<date>):
- Searched: <index> "<query>" -> <n> results, <what you read>
- Searched: ...
- Found: <link> - <done | in progress | partial | unrelated>, <one line>
- Conclusion: not found by this search | partial: <what is left> | done
```

Phrase the conclusion as "not found by this search", never "does not exist".
If a key source could not be opened (see `sources.md`, "When the web pushes
back"), say that its content is unknown, not that it lacks what you looked for.
