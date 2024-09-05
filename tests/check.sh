#!/bin/sh
set -eu
ROOT=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
BUILD=$(mktemp -d)
trap 'rm -rf "$BUILD"' EXIT
cd "$ROOT"
run() { sbcl --script src/htmlselect.lisp "$@"; }
run samples/catalog.html --row "#catalog > article.card" --field "name=h2.title|text" --field "href=a.detail|attr:href" --field "sku=[data-sku]|attr:data-sku" > "$BUILD/basic.json"
printf '%s\n' '[{"name":"Amp & Node Kit","href":"/p/a-100?ref=catalog","sku":"A-100"},{"name":"Cable & Timer","href":"/p/b-200","sku":"B-200"},{"name":"Cable Ties","href":"/p/c-300?ref=clearance","sku":"C-300"}]' > "$BUILD/basic.expected"
cmp "$BUILD/basic.expected" "$BUILD/basic.json"
run samples/catalog.html --row 'article[data-sku="B-200"]' --field "name=h2.title|text" --field "note=p.note|text" --format csv > "$BUILD/b.csv"
printf 'name,note\nCable & Timer,"Compact timer, ""v2"" <fast>"\n' > "$BUILD/b.expected"
cmp "$BUILD/b.expected" "$BUILD/b.csv"
run samples/catalog.html --row '#catalog > article.card[data-price$=".50"]' --field "sku=[data-sku]|attr:data-sku" --format csv > "$BUILD/price.csv"
printf 'sku\nA-100\nC-300\n' > "$BUILD/price.expected"
cmp "$BUILD/price.expected" "$BUILD/price.csv"
run samples/catalog.html --row 'article.card[data-sku^="B-"]' --field "name=h2.title|text" > "$BUILD/prefix.json"
grep -q '"name":"Cable & Timer"' "$BUILD/prefix.json"
[ "$(grep -o '"name"' "$BUILD/prefix.json" | wc -l)" -eq 1 ]
run samples/catalog.html --row 'article.card[class~="featured"]' --field "sku=[data-sku]|attr:data-sku" > "$BUILD/word.json"
grep -q '^\[{"sku":"A-100"}\]$' "$BUILD/word.json"
run samples/catalog.html --row 'article.card' --field "clear=a.detail[href*=\"clearance\"]|attr:href" > "$BUILD/star.json"
grep -q '^\[{"clear":""},{"clear":""},{"clear":"/p/c-300?ref=clearance"}\]$' "$BUILD/star.json"
run samples/catalog.html --row '#specs tr:nth-child(2)' --field "second=td:nth-child(2)|text" > "$BUILD/nth.json"
grep -q '^\[{"second":"Beta"}\]$' "$BUILD/nth.json"
run samples/catalog.html --row '#specs tr:last-child' --field "second=td:last-child|text" > "$BUILD/last.json"
grep -q '^\[{"second":"Beta"}\]$' "$BUILD/last.json"
run samples/catalog.html --row 'article.card' --field "firsttag=span.tag:nth-child(3)|text" > "$BUILD/third.json"
grep -q '^\[{"firsttag":"sale"},{"firsttag":"new"},{"firsttag":"clearance"}\]$' "$BUILD/third.json"
run samples/catalog.html --row 'article[data-sku="C-300"]' --field "note=div.note|text" > "$BUILD/note.json"
grep -q 'Unclosed paragraph one Paragraph two' "$BUILD/note.json"
if run samples/catalog.html --row 'article[' --field "x=h2|text" > "$BUILD/bad.txt" 2>&1; then exit 1; fi
grep -q '^error:' "$BUILD/bad.txt"
if run samples/catalog.html --row 'article.card' --field "x=h2|bogus" > "$BUILD/badmode.txt" 2>&1; then exit 1; fi
grep -q '^error:' "$BUILD/badmode.txt"
echo "htmlselect baseline checks passed"
