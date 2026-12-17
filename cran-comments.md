## Submission

This is a new submission of `scimapR` (version 0.5.0).

scimapR is a toolkit for bibliometric and scientometric analysis with
embedding-based research cluster discovery, reproducible corpus
certificates, equity auditing and retrieval-grounded conversational
exploration. It is designed as a complement to the existing 'bibliometrix'
package (Aria & Cuccurullo, 2017, <doi:10.1016/j.joi.2017.08.007>), with
which it shares no source code. For bibliographic formats also handled by
bibliometrix (Web of Science, Scopus, Cochrane, Lens, Dimensions), scimapR
ships parsers written from the public format specifications and offers an
optional `engine = "bibliometrix"` argument. The DESCRIPTION, README,
inst/CITATION and a dedicated vignette credit Aria & Cuccurullo's work.

## Test environments

* Local: Ubuntu 26.04.1 LTS, x86_64, R 4.6.2 (2026-10-29),
  checked 17 December 2026. Full `R CMD build` and
  `R CMD check --as-cran` on the source tarball, including live
  `\donttest{}` examples, tests, rebuilt vignettes and PDF/HTML manuals.
  All suggested packages required by the check were installed.

## R CMD check results

0 errors | 0 warnings | 1 note

* checking CRAN incoming feasibility ... NOTE
  New submission

The test suite passes 5,541 assertions, with 20 expected skips and no
failures or warnings. The HTTP timeout regression uses a local delayed
server; 162 focused HTTP, retry and fetch assertions also pass.

## Notes for CRAN

* Web APIs: the package can query OpenAlex, Crossref, Semantic Scholar,
  PubMed, arXiv, bioRxiv, ORCID, Overton, Unpaywall, OpenCitations, ROR
  and Altmetric. Examples that use a web service are in `\donttest{}`,
  run only when `curl::has_internet()` is true, request at most a few
  records and wrap the request in `try()`, so an unavailable or
  rate-limited service does not fail the check. HTTP attempts default to
  a 30-second timeout, configurable with `scimapR.request_timeout`; explicit
  request deadlines are preserved. Those that need an API key
  or a contact e-mail address (Altmetric, Overton, Unpaywall, a chat
  provider) also run only when the key or address is set in its environment
  variable. The two examples that need Python with a downloaded embedding
  model are in `\dontrun{}` with a comment saying why. Tests use recorded
  responses or mocks and skip any live request on CRAN, and the vignettes
  work on bundled synthetic data.
* Offline examples use bundled example files
  (`sm_example_files()`), the `sm_example_corpus()` generator or small
  files written to `tempdir()`.
* Python-dependent embedding functions degrade gracefully when
  'reticulate' or 'sentence-transformers' are unavailable; LLM-dependent
  functions error informatively when 'ellmer' is unavailable; all
  functions using packages from Suggests check them with
  `requireNamespace()`.
* README.md and the vignettes carry CRAN badges linking to
  <https://CRAN.R-project.org/package=scimapR>, which returns 404 until the
  package has been accepted.
