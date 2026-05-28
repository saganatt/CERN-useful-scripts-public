#!/bin/bash

if [[ $# -ne 1 ]] ; then
    echo "You need to put the authors txt file as an input" >&2
    exit 2
fi

INFILE="$1"
SPECIAL_CHARS="†‡§∥¶*" # other characters that can appear in superscript

# Remove all superscript characters
sed -i "s/[0-9${SPECIAL_CHARS}]\+//g" ${INFILE}
# Remove duplicate commas
sed -i 's/,\+/,/g' ${INFILE}
# Remove any potential empty or whitespace lines
sed -i '/^[[:space:]]*$/d' ${INFILE}

# Count the number of authors assumed to be equal to the number of remaining commas
COUNT=$(cat ${INFILE} | tr -cd , | wc -c)

# Check if there is a comma after last author
# If not, then we need to add 1 for this last author
if [[ $(tail -c 2 ${INFILE}) != "," ]] ; then
  COUNT=$((COUNT+1))
fi

echo "Authors count: ${COUNT}"
