#!/bin/bash

IN_DIR=/home/mkabus/tests/data

train=266
dataset=LHC15o
o2-analysis-qa-pid-ml --aod-file ${IN_DIR}/train_${train}_${dataset}_AO2D_001.root -b |
  o2-analysis-timestamp -b | o2-analysis-trackextension -b | o2-analysis-trackselection -b | o2-analysis-multiplicity-table -b |
  o2-analysis-fdd-converter -b |
  o2-analysis-pid-tof-base -b | o2-analysis-pid-tof-beta -b | o2-analysis-pid-tof-full -b | o2-analysis-pid-tpc-full -b
