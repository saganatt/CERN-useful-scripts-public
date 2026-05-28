#!/bin/bash

config_file="producer-config-run2.json"

SINGLE_RUN=1
DO_DATA=0

IN_DIR=/home/mkabus/tests/data
OUT_DIR=/home/mkabus/tests/pidml
INPUT_FILES=${OUT_DIR}/input_files.txt
MC_INPUT_FILES=${OUT_DIR}/mc_input_files.txt

#rm ${FILES_TO_MERGE}
rm ${INPUT_FILES}
rm ${MC_INPUT_FILES}

if [ ${SINGLE_RUN} -eq 1 ] ; then
  # MC tracks
  train=399
  dataset=LHC18g4
  run=285064
  for number in {001..010}; do
    echo ${IN_DIR}/${dataset}/train_${train}/${run}/AO2D_${number}.root >> ${MC_INPUT_FILES}
  done
  MC_OUT_FILE=train_${train}_dataset_${dataset}_run_${run}_pidtracksmc_globaltracks

  if [ ${DO_DATA} -eq 1 ] ; then
    # Data tracks
    train=267
    dataset=LHC18b
    run=285064
    for number in {001..010}; do
      echo ${IN_DIR}/${dataset}/train_${train}/${run}/AO2D_${number}.root >> ${INPUT_FILES}
    done
    OUT_FILE=train_${train}_dataset_${dataset}_run_${run}_${number}_pidtracksdata_globaltracks
  fi

else
  # MC tracks
  train=399
  dataset=LHC18g4
  for run in 285013 285064 285106 285125 285200 285222 285396 ; do
    for number in {004..006} ; do
      echo ${IN_DIR}/${dataset}/train_${train}/${run}/AO2D_${number}.root >> ${MC_INPUT_FILES}
    done
  done
  MC_OUT_FILE=train_${train}_dataset_${dataset}_pidtracksmc_globaltracks

  if [ ${DO_DATA} -eq 1 ] ; then
    echo "WARNING: No real data available yet for multiple runs"
  fi
fi

o2-analysis-timestamp --configuration json://$config_file -b |
  o2-analysis-multiplicity-table --configuration json://$config_file -b |
  o2-analysis-trackextension --configuration json://$config_file -b |
  o2-analysis-trackselection --configuration json://$config_file -b |
  o2-analysis-pid-tof-base --configuration json://$config_file -b |
  o2-analysis-pid-tof-beta --configuration json://$config_file -b |
  o2-analysis-pid-tof-full --configuration json://$config_file -b |
  o2-analysis-pid-tpc-base --configuration json://$config_file -b |
  o2-analysis-pid-tpc-full --configuration json://$config_file -b |
  o2-analysis-collision-converter --configuration json://$config_file -b |
  o2-analysis-mc-converter --configuration json://$config_file -b |
  o2-analysis-fdd-converter --configuration json://$config_file -b |
  o2-analysis-zdc-converter --configuration json://$config_file -b |
  o2-analysis-pid-ml-producer-mc --aod-file @${MC_INPUT_FILES} --configuration json://$config_file -b \
    --aod-writer-keep AOD/PIDTRACKSMCML/0:::${MC_OUT_FILE}
  outname=${OUT_DIR}/train_${train}_dataset_${dataset}_run_${run}_MC_AnalysisResults.root
  mv AnalysisResults.root ${outname}

if [ ${DO_DATA} -eq 1 ] ; then
  o2-analysis-timestamp --configuration json://$config_file -b |
    o2-analysis-multiplicity-table --configuration json://$config_file -b |
    o2-analysis-trackextension --configuration json://$config_file -b |
    o2-analysis-trackselection --configuration json://$config_file -b |
    o2-analysis-pid-tof-base --configuration json://$config_file -b |
    o2-analysis-pid-tof-beta --configuration json://$config_file -b |
    o2-analysis-pid-tof-full --configuration json://$config_file -b |
    o2-analysis-pid-tpc-base --configuration json://$config_file -b |
    o2-analysis-pid-tpc-full  --configuration json://$config_file-b |
    o2-analysis-collision-converter --configuration json://$config_file -b |
  o2-analysis-zdc-converter --configuration json://$config_file -b |
    o2-analysis-pid-ml-producer-data --aod-file @${INPUT_FILES} --configuration json://$config_file -b \
      --aod-writer-keep AOD/PIDTRACKSDATAML/0:::${OUT_DIR}/${OUT_FILE}
  outname=${OUT_DIR}/train_${train}_dataset_${dataset}_run_${run}_data_AnalysisResults.root
  mv AnalysisResults.root ${outname}
fi
