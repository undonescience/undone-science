<!--
DECIDED 2026-12-04 (nothing sent yet). Send only after the problem is verified
and the 14-day challenge window has closed.
  1. Public notice (the minimum GOVERNANCE.md asks for): an issue in
     undonescience/undone-science with the text below.
  2. Also: a message to the article's author, through the Dataverse contact
     button (doi:10.7910/DVN/8DWAZW) or their institutional page; ask for their
     view on the log-normal fit that does not converge. No contact details have
     been searched yet.
Fill in where it was actually sent, then link it from verification.notices.
-->

# Notice: a working replication package for Fatke's power-law note of caution

Undone Science (<https://github.com/undonescience/undone-science>) has made
the Harvard Dataverse replication package for Fatke's "How to assess power
law behavior... a note of caution" (Political Analysis;
doi:10.7910/DVN/8DWAZW) run again, offline, in a pinned R 4.4.2 environment.

- Problem and solution:
  `problems/reproduce-fatke-2019-power-law-budgets/`
  (<https://github.com/undonescience/undone-science/tree/main/problems/reproduce-fatke-2019-power-law-budgets>)
- Licence: Apache-2.0 (code), CC BY 4.0 (documentation); the deposited data
  and original script keep their CC0-1.0 licence
- DOI: *(fill in once the Zenodo deposit exists)*

The deposited `table1.csv` is regenerated identically, character for character,
including the bootstrap standard errors and p values from parallel simulations.
The deposited `table2.csv` is regenerated identically except the log-normal comparison for Outlays and
Domestic. That fit does not converge, so the third decimal of those values is
not stable from one run to another; no conclusion changes. Every change made to the
script is documented, with its reason, in `CHANGES.md`. The comparison is with
the deposited files, not with the tables printed in the article.

We would welcome the author's view on the log-normal fit, on whether anything
here is wrong, and on whether the deposited files match the published tables.

Questions or corrections: open an issue on the repository, or write to
undonescience@proton.me.
