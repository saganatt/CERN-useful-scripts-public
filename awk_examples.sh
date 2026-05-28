#!/bin/bash

# Print O2Physics logs without the [task time] line starts
awk '{for(i=3; i<=NF; i++){printf "%s ", $i}{printf "\n"}}' o2_selected.txt > o2_selected_awk.txt

# Print words from 6th on from lines containing "2-prong", split lines with newline
awk '$2 == "2-prong" {for(i=6; i<=NF; i++){printf "%s ", $i}{printf "\n"}}' o2_selected_awk.txt

# Print words from 6th on from lines containing "2-prong" and split lines with newline, otherwise print full lines
awk '{if($2 == "2-prong"){for(i=6; i<=NF; i++){printf "%s ", $i}{printf "\n"}}else print}' ali_selected.txt
