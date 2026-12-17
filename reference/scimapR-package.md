# scimapR: Reproducible, Question-Driven, Embedding-Aware Science Mapping

A comprehensive toolkit for bibliometric and scientometric analysis,
designed as a complement to the foundational 'bibliometrix' package
(Aria & Cuccurullo, 2017,
[doi:10.1016/j.joi.2017.08.007](https://doi.org/10.1016/j.joi.2017.08.007)
). Provides unified ingestion from major bibliographic sources including
'OpenAlex', 'Crossref', 'Semantic Scholar', 'PubMed', 'arXiv',
'bioRxiv', 'ORCID', 'Overton', 'Unpaywall', 'Scopus', and 'Web of
Science' exports; classical science mapping (co-citation, bibliographic
coupling, co-authorship, co-word networks); modern citation indicators
(CD index, Relative Citation Ratio, field-normalised scores, Uzzi
novelty); embedding-based research cluster discovery; structured
research-question objects with optional LLM-grounded screening; author
trajectory analysis; equity and representation auditing with explicit
confidence and method reporting; reproducible-by-construction corpus
certificates enabling exact re-derivation of a corpus;
retrieval-grounded conversational corpus exploration; and a
comprehensive 'shiny' application with publication-ready figure and
table export. Output is fully 'tidyverse'-compatible with 'tibble'-based
corpora, 'viridis'-themed 'ggplot2' visualisations, and 'tidygraph'
network objects.

## Request timeouts

Native API requests have a 30-second limit per attempt. Set
`options(scimapR.request_timeout = 60)` to change the default in
seconds; the value must be positive and finite. Explicit request limits
are retained. Timeouts follow the existing bounded retry and
partial-result error handling. This is a per-attempt limit, not a time
limit for an entire paginated fetch.

## See also

Useful links:

- <https://github.com/CTTIR/scimapR>

- <https://cttir.github.io/scimapR/>

- Report bugs at <https://github.com/CTTIR/scimapR/issues>

## Author

**Maintainer**: R. Heller <raban.heller@uni-ulm.de>
([ORCID](https://orcid.org/0000-0001-8006-9742)) (affiliation: Ulm
University) \[copyright holder\]

Authors:

- R. Heller <raban.heller@uni-ulm.de>
  ([ORCID](https://orcid.org/0000-0001-8006-9742)) (affiliation: Ulm
  University) \[copyright holder\]
