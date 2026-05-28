#!/bin/bash

cd machine_learning_hep
rm -rf /data2/mkabus/MLHEP/results-multi-binarized/ml*
python do_entire_analysis.py -r submission/default_complete.yml -d data/data_run3/database_ml_parameters_LcToPKPi_multiclass.yml && exit 0 || exit 1 
