<!--
DECIDED 2026-12-04 (nothing sent yet). Send only after the problem is verified
and the 14-day challenge window has closed.
  1. Public notice (the minimum GOVERNANCE.md asks for): an issue in
     undonescience/undone-science with the text below.
  2. Also: a message to the article's author, through the Dataverse contact
     button (doi:10.7910/DVN/PIV1KX) or their institutional page. No contact
     details have been searched yet.
Fill in where it was actually sent, then link it from verification.notices.

2026-12-17: the maintainer emailed the author an early heads-up about the
published article (not the resolution notice). Items 1 and 2 are still to do.
-->

# Notice: running the Mauerer (2019) replication package with current mlogit

Undone Science (<https://github.com/undonescience/undone-science>) has made a
compatibility update of the R script in the Harvard Dataverse replication
package for Mauerer (2019), "The Neglected Role and Variability of Party
Intercepts in the Spatial Valence Approach" (Political Analysis;
doi:10.7910/DVN/PIV1KX), so that it runs with current versions of R and of the
`mlogit` package. The original package is correct for the software it
documents (R 3.5.1); it did not run in the R 4.0 environment of Trisovic et
al.'s (2022) large-scale re-execution study (doi:10.1038/s41597-022-01143-6).

- Problem and solution:
  `problems/reproduce-mauerer-2019-party-intercepts/`
  (<https://github.com/undonescience/undone-science/tree/main/problems/reproduce-mauerer-2019-party-intercepts>)
- Licence: Apache-2.0 (code), CC BY 4.0 (documentation); the deposited data
  and original script keep their CC0-1.0 licence
- DOI: *(fill in once the Zenodo deposit exists)*

The updated script regenerates the deposited `Table1.txt` (largest relative
difference 1.7 × 10⁻¹⁴) in a pinned, offline R 4.4.2 environment. The comparison
is with that file, not with the table printed in the article. With current
packages the original script fails silently: `mlogit` 1.1 (May 2020, after the
deposit) renamed the coefficient labels, so the script's lookups return `NA`
without any error. Run as documented (R 3.5.1, with the packages on CRAN on
the deposit date), the original script needs no change besides the working
directory and reproduces the deposited table. Every change made to the original script is documented, with its reason, in
`CHANGES.md`.

We would welcome the author's and the journal's view on whether anything here
is wrong, and on whether the deposited file matches Table 1 as published.

Questions or corrections: open an issue on the repository, or write to
undonescience@proton.me.
