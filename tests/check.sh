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
run samples/catalog.html --row 'article.card:not(.featured)' --field "sku=[data-sku]|attr:data-sku" > "$BUILD/not.json"
grep -q '^\[{"sku":"B-200"},{"sku":"C-300"}\]$' "$BUILD/not.json"
run samples/catalog.html --row 'article:contains("Amp & Node")' --field "sku=[data-sku]|attr:data-sku" > "$BUILD/contains.json"
grep -q '^\[{"sku":"A-100"}\]$' "$BUILD/contains.json"
run samples/catalog.html --row 'article.card' --field "sku=[data-sku]|attr:data-sku" --format ndjson --limit 2 > "$BUILD/two.ndjson"
printf '%s\n%s\n' '{"sku":"A-100"}' '{"sku":"B-200"}' > "$BUILD/two.expected"
cmp "$BUILD/two.expected" "$BUILD/two.ndjson"
run samples/catalog.html --row '#specs tr:nth-child(odd)' --field "label=td:nth-child(2)|text" --format csv > "$BUILD/odd.csv"
printf 'label\nAlpha\n' > "$BUILD/odd.expected"
cmp "$BUILD/odd.expected" "$BUILD/odd.csv"
run tests/edge.html --row "div.box > ul > li:nth-child(even)" --field "item=*|text" > "$BUILD/even.json"
grep -q '^\[{"item":"Two"}\]$' "$BUILD/even.json"
run samples/catalog.html --row 'article[data-sku="NOPE"]' --field "x=h2.title|text" > "$BUILD/empty.json"
grep -q '^\[\]$' "$BUILD/empty.json"
run tests/edge.html --row "div.box" --field "key=[data-key]|attr:data-key" --field "label=span.label|text" --field "note=p[data-note]|attr:data-note" > "$BUILD/edge.json"
printf '%s\n' '[{"key":"up-1","label":"Alpha Beta","note":"single & quoted"},{"key":"up-2","label":"Delta","note":""}]' > "$BUILD/edge.expected"
cmp "$BUILD/edge.expected" "$BUILD/edge.json"
run tests/hardened.html --row "div.item" --field "code=[data-code]|attr:data-code" --field "name=span.name|text" --field "inputval=input|attr:value" > "$BUILD/hard.json"
printf '%s\n' '[{"code":"one","name":"Bare Slash","inputval":"bare"},{"code":"three","name":"Spaced Close","inputval":""},{"code":"four","name":"After Script","inputval":""}]' > "$BUILD/hard.expected"
cmp "$BUILD/hard.expected" "$BUILD/hard.json"
if run samples/catalog.html --row 'article' --field "x=h2|text" --field "x=h2|text" > "$BUILD/dupfield.txt" 2>&1; then exit 1; fi
grep -q 'duplicate field name' "$BUILD/dupfield.txt"
if run samples/catalog.html --row 'article' --field "x=h2|text" --limit 0 > "$BUILD/limit0.txt" 2>&1; then exit 1; fi
grep -q 'positive integer' "$BUILD/limit0.txt"
if run samples/catalog.html --row 'article[' --field "x=h2|text" > "$BUILD/bad.txt" 2>&1; then exit 1; fi
grep -q '^error:' "$BUILD/bad.txt"
if run samples/catalog.html --row 'article.card' --field "x=h2|bogus" > "$BUILD/badmode.txt" 2>&1; then exit 1; fi
grep -q '^error:' "$BUILD/badmode.txt"
echo "htmlselect 1.0 checks passed"
