#!/bin/bash
exec 6>&1
exec 6<ListToMerge.txt
while read -u 6 path
do
    #execute merge.C macro with: 
    # - first argument - we change each time to our output directory
    # - second argument - the name of the output files
    # - third argiment - the name of the *.root files on the grid we would like to merge
  root -l -q 'merge.C("/alice/cern.ch/user/m/majanik/2011/DEtaDPhi/PID/Proton.Test1/Results.Test1/'$path'","'$path'.root","AnalysisResults.root")';
done
