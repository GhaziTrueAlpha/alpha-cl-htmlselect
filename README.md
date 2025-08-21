# Selector HTML Extractor

> Analysts scraping public catalogs need structured records from messy HTML without pulling in a browser or fragile regexes. This dependency-free SBCL tool parses HTML into a DOM, matches CSS-like selectors with combinators, attribute operators, and positional or text pseudo-classes, and projects each matched row into JSON, NDJSON, or CSV.

**Stack:** Common Lisp

**Status:** v0.10.0 development checkpoint (2025-08-21)

## Recent checkpoints
- v0.5.0 (2020-02-11): capture implement selector matching, field projection, JSON/CSV output, and catalog fixture implementation...
- v0.6.0 (2020-03-12): implement selector matching, field projection, JSON/CSV output, and catalog fixture
- v0.7.0 (2023-10-01): add attribute selector operators and positional pseudo-classes
- v0.8.0 (2024-09-05): add SBCL regression script covering selectors, entities, CSV quoting, and errors
- v0.9.0 (2025-08-10): add messy HTML edge fixture with uppercase tags, boolean attrs, and implicit closes
- v0.10.0 (2025-08-21): review add :not and :contains pseudo-classes plus NDJSON output and limit validation implementation notes...

## Next milestone
- v0.11.0: add :not and :contains pseudo-classes plus NDJSON output and limit validation
