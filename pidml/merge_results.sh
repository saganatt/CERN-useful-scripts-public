#!/bin/bash

OUT_DIR=/home/mkabus/tests/pidml
FILES_TO_MERGE=${OUT_DIR}/results_to_merge.txt
FILEOUT=${OUT_DIR}/AnalysisResults_merged.root

# rm $FILES_TO_MERGE

# MC tracks
# train=246
# dataset=LHC18g4
# run=285064
# for number in {001..010} ; do
#     outname=${OUT_DIR}/train_${train}_dataset_${dataset}_run_${run}_${number}_MC_AnalysisResults.root
#     echo ${outname} >> $FILES_TO_MERGE
# done
# 
# # Real tracks
# train=267
# dataset=LHC18b
# run=285064
# for number in {001..010}; do
#     outname=${OUT_DIR}/train_${train}_dataset_${dataset}_run_${run}_${number}_real_AnalysisResults.root
#     echo ${outname} >> $FILES_TO_MERGE
# done

hadd -f $FILEOUT @"$FILES_TO_MERGE" > hadd_debug.txt 2>&1
