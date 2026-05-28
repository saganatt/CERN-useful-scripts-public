#!/bin/bash

mkdir "$1"
mv ~/Run3Analysisvalidation/codeHF/AnalysisResults_O2.root "$1"
mv ~/Run3Analysisvalidation/codeHF/output_o2/ "$1"
mv ~/Run3Analysisvalidation/codeHF/log_o2.log "$1"
#mv ~/Run3Analysisvalidation/codeHF/list_o2.txt "$1"
mv ~/Run3Analysisvalidation/codeHF/debug_dl.txt "$1"
#cp ~/Run3Analysisvalidation/codeHF/dpl-config_run3.json "$1"
