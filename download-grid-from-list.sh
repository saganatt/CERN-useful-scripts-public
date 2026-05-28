#!/bin/bash

filename=$1
local_dir=$2

while IFS= read -r line; do
  yes | ~/Run3Analysisvalidation/exec/download_from_grid.sh "$line" "$local_dir/$line" AO2D.root
done < ${filename}
