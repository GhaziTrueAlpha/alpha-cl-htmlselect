# Selector HTML Extractor

Analysts scraping public catalogs need structured records from messy HTML without pulling in a browser or fragile regexes. This dependency-free SBCL tool parses HTML into a DOM, matches CSS-like selectors with combinators, attribute operators, and positional or text pseudo-classes, and projects each matched row into JSON, NDJSON, or CSV.

**Stack:** Common Lisp  
**Edition:** Public  
**Maintainer:** Alpha Insiders

## Features
- Tolerant HTML parser with comments, void elements, implicit closing for paragraphs and table cells, raw script/style skipping, and named, decimal, or hex entity decoding
- Selector engine supporting compound tag, id, class, attribute operators, descendant, child, comma groups, :first-child, :last-child, :nth-child, :not, and :contains
- Row projection with --field name=selector|text or attr:name, plus JSON, CSV, and NDJSON output and --limit
- Helpful error messages and nonzero exit codes for malformed selectors, bad options, or missing inputs

## Quick start
```bash
Run with sbcl --script src/htmlselect.lisp samples/catalog.html --row "#catalog > article.card" --field name=h2.title|text --field href=a.detail|attr:href --field sku=[data-sku]|attr:data-sku --format json.
```

## Project layout
- `CHANGELOG.md`
- `LICENSE`
- `README.md`
- `VERSION`
- `docs/DEVLOG.md`
- `samples/catalog.html`
- `src/htmlselect.lisp`
- `tests/check.sh`
- `tests/edge.html`
- `tests/hardened.html`

## Versioning
This repository follows a versioned commit timeline: each commit in the history records a concrete milestone, starting from 0.1.0 up to v1.0.0. See `CHANGELOG.md` for the full release timeline.

## License
MIT © 2026 Alpha Insiders
