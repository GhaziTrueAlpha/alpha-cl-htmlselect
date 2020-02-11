# Selector HTML Extractor

> Analysts scraping public catalogs need structured records from messy HTML without pulling in a browser or fragile regexes. This dependency-free SBCL tool parses HTML into a DOM, matches CSS-like selectors with combinators, attribute operators, and positional or text pseudo-classes, and projects each matched row into JSON, NDJSON, or CSV.

**Stack:** Common Lisp

**Status:** v0.5.0 development checkpoint (2020-02-11)

## Recent checkpoints
- v0.1.0 (2020-01-19): bootstrap htmlselect SBCL entry point, option parser, and file reader
- v0.2.0 (2020-01-21): prepare add tolerant HTML tokenizer, DOM tree builder, implicit closing, and entity decoding...
- v0.3.0 (2020-01-25): review add tolerant HTML tokenizer, DOM tree builder, implicit closing, and entity decoding implementation...
- v0.4.0 (2020-02-02): add tolerant HTML tokenizer, DOM tree builder, implicit closing, and entity decoding
- v0.5.0 (2020-02-11): capture implement selector matching, field projection, JSON/CSV output, and catalog fixture implementation...

## Next milestone
- v0.6.0: implement selector matching, field projection, JSON/CSV output, and catalog fixture
