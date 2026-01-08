# Selector HTML Extractor

> Analysts scraping public catalogs need structured records from messy HTML without pulling in a browser or fragile regexes. This dependency-free SBCL tool parses HTML into a DOM, matches CSS-like selectors with combinators, attribute operators, and positional or text pseudo-classes, and projects each matched row into JSON, NDJSON, or CSV.

**Stack:** Common Lisp

**Status:** v0.14.0 development checkpoint (2026-01-08)

## Recent checkpoints
- v0.9.0 (2025-08-10): add messy HTML edge fixture with uppercase tags, boolean attrs, and implicit closes
- v0.10.0 (2025-08-21): review add :not and :contains pseudo-classes plus NDJSON output and limit validation implementation notes...
- v0.11.0 (2025-09-19): add :not and :contains pseudo-classes plus NDJSON output and limit validation
- v0.12.0 (2025-09-25): polish extend SBCL checks for :not, :contains, NDJSON streaming, and limit validation implementation notes...
- v0.13.0 (2026-01-02): extend SBCL checks for :not, :contains, NDJSON streaming, and limit validation
- v0.14.0 (2026-01-08): outline harden tokenizer for unquoted self-closing values, spaced close tags, and duplicate attrs...

## Next milestone
- v0.15.0: harden tokenizer for unquoted self-closing values, spaced close tags, and duplicate attrs
