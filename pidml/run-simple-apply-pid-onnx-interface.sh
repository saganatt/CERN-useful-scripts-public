#!/bin/bash

IN_DIR=/home/mkabus/tests/data
config_file="simple-apply-config.json"

o2-analysis-timestamp --configuration json://$config_file -b |
  o2-analysis-trackextension --configuration json://$config_file -b |
  o2-analysis-trackselection --configuration json://$config_file -b |
  o2-analysis-multiplicity-table --configuration json://$config_file -b |
  o2-analysis-fdd-converter --configuration json://$config_file -b |
  o2-analysis-pid-tof-base --configuration json://$config_file -b |
  o2-analysis-pid-tof-beta --configuration json://$config_file -b |
  o2-analysis-pid-tof-full --configuration json://$config_file -b |
  o2-analysis-pid-tpc-full --configuration json://$config_file -b |
  o2-analysis-simple-apply-pid-onnx-interface --configuration json://$config_file -b

#train=320
#dataset=LHC15o
#run=245345
#o2-analysis-simple-apply-pid-onnx-model --aod-file ${IN_DIR}/train_${train}_${dataset}_${run}_AO2D_001.root -b |
#  o2-analysis-timestamp -b | o2-analysis-trackextension -b | o2-analysis-trackselection -b | o2-analysis-multiplicity-table -b |
#  #o2-analysis-fdd-converter -b |
#  o2-analysis-pid-tof-base -b | o2-analysis-pid-tof-beta -b | o2-analysis-pid-tof-full -b | o2-analysis-pid-tpc-full -b
