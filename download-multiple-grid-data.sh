#!/bin/bash

ONEATTIME=0
MIXED=0


if [ ${MIXED} -eq 1 ] ; then
  for run in 285013 285106 285125 285200 285222 285396 ; do
    mkdir -p ${run}
  done

  # One by one -- very slow
  if [ ${ONEATTIME} -eq 1 ] ; then
    for run in 285013 285106 285125 285200 285222 285396 ; do
      for number in {004..006} ; do
        mkdir -p ${run}/${ind}
        ~/Run3Analysisvalidation/exec/download_from_grid.sh /alice/sim/2018/LHC18g4/${run}/PWGZZ/Run3_Conversion/246_20211216-1707/AOD/${number} ${run}/${number}/ AO2D.root
        mv ${run}/${number}/AO2D.root ${run}/AO2D_${number}.root && rm -rf ${run}/${number}
      done
    done
  else
    # All files together -- they will get same path as on alien, need to clean the directories
    ~/Run3Analysisvalidation/exec/download_from_grid.sh file_list_mixed.txt .
    for run in 285013 285106 285125 285200 285222 285396 ; do
      for number in {004..006} ; do
        mv alice/sim/2018/LHC18g4/${run}/PWGZZ/Run3_Conversion/399_20220921-2248/AOD/${number}/AO2D.root ${run}/AO2D_${number}.root
      done
    done
  fi

else
  run=285064
  mkdir -p ${run}
  ~/Run3Analysisvalidation/exec/download_from_grid.sh file_list_${run}.txt .
  for number in {001..010} ; do
    mv alice/sim/2018/LHC18g4/${run}/PWGZZ/Run3_Conversion/399_20220921-2248/AOD/${number}/AO2D.root ${run}/AO2D_${number}.root
  done
fi
