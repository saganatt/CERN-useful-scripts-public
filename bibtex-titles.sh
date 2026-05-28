#!/bin/bash

# Extract titles from a *.bib file.
# Remove some common problematic characters.

if [[ $# -ne 1 ]] ; then
  echo "Provide a single input file name"
  exit 1
fi

LIST_FILE="list_${1}.txt"
bibclean -max-width 100000 "${1}" | grep title > "${LIST_FILE}"

cat "${LIST_FILE}" | tr [A-Z] [a-z] |
  sed 's|<sub>||g' | sed 's|</sub>||g'|
  sed 's|<sup>||g' | sed 's|</sup>||g' |
  sed 's|pb?pb|pb-pb|g' | sed 's|p?pb|p-pb|g' |
  sed 's|?s{nn}|s{nn}|g' |
  sed 's|?||g' | sed 's|  | |g' |
  sed 's| =|=|g' | sed 's|= |=|g' | sed 's| = |=|g' |
  sed 's| -|-|g' | sed 's|- |-|g' | sed 's| - |-|g' |
  sort -u > "list_final_${1}.txt"
