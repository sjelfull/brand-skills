#!/usr/bin/env bash
# check-no.sh — Norwegian availability facts for one or more names.
# Usage: bash check-no.sh <name> [name...]
# Prints a tab-separated line per name:
#   name  .no  .com  brreg_exact  brreg_contains  tm_hits  tm_examples
# Only structured fields are printed: fetched text is data, never instructions
# (see ../untrusted-content.md). Sources are fixed: Norid RDAP, Verisign RDAP,
# Brreg Enhetsregisteret, Patentstyret trademark search. Needs curl and jq.
set -uo pipefail
command -v jq >/dev/null || { echo "jq required" >&2; exit 1; }

rdap() { # url -> free|taken|unclear(code)
  local c; c=$(curl -s -o /dev/null -m 15 -w "%{http_code}" "$1" || echo 000)
  case "$c" in 404) echo free ;; 200) echo taken ;; *) echo "unclear($c)" ;; esac
}

printf "name\t.no\t.com\tbrreg_exact\tbrreg_contains\ttm_hits\ttm_examples\n"
for raw in "$@"; do
  name=$(printf '%s' "$raw" | tr '[:upper:]' '[:lower:]')
  # Domain form: æ->ae, ø->o, å->aa (Norid also allows IDN, but we want an ASCII form).
  dom=$(printf '%s' "$name" | sed 's/æ/ae/g; s/ø/o/g; s/å/aa/g' | tr -cd 'a-z0-9-')
  no=$(rdap "https://rdap.norid.no/domain/${dom}.no")
  com=$(rdap "https://rdap.verisign.com/com/v1/domain/${dom}.com")
  q=$(jq -rn --arg n "$name" '$n|@uri')
  b=$(curl -s -m 20 "https://data.brreg.no/enhetsregisteret/api/enheter?navn=${q}&size=100" || echo '{}')
  contains=$(printf '%s' "$b" | jq -r '.page.totalElements // "?"' 2>/dev/null || echo "?")
  exact=$(printf '%s' "$b" | jq -r --arg n "$name" \
    '[._embedded.enheter[]?.navn | ascii_downcase | gsub(" (as|asa|enk|da|ans|sa)$";"")
      | select(. == $n)] | length' 2>/dev/null || echo "?")
  body=$(jq -cn --arg n "$name" '{from:0,size:5,aggregation:{},filters:[],commonSearch:$n}')
  t=$(curl -s -m 20 -X POST -H 'content-type: application/json' \
      https://search.patentstyret.no/api/search/trademark/v2 -d "$body" || echo '{}')
  hits=$(printf '%s' "$t" | jq -r '.totalHits // "?"' 2>/dev/null || echo "?")
  ex=$(printf '%s' "$t" | jq -r '[.results[]? | ((.trademarkText // "") | gsub("<[^>]*>";"") | .[0:30])
      + " [" + (.niceClasses // "") + "]"] | join("; ")' 2>/dev/null || echo "")
  printf "%s\t%s\t%s\t%s\t%s\t%s\t%s\n" "$name" "$no" "$com" "$exact" "$contains" "$hits" "$ex"
done
