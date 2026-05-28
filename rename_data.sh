#!/bin/bash

MAIN_DIR="/mnt/temp/dsekihat/data/tpcml/data_20210212"

for SIDE in "A" "C" ; do
    find $MAIN_DIR -name "*zeroDIDCAvg${SIDE}Side.npy" -print0 | \
        sed -ze "p;s/zeroDIDCAvg${SIDE}Side/numMeanZeroDIDC${SIDE}/" | xargs -0 -n2 mv 2>/dev/null
    find $MAIN_DIR -name "*zeroDIDCRnd${SIDE}.npy" -print0 | \
        sed -ze "p;s/zeroDIDCRnd${SIDE}/numRandomZeroDIDC${SIDE}/" | xargs -0 -n2 mv 2>/dev/null
    find $MAIN_DIR -name "*oneDIDCAvg${SIDE}Side.npy" -print0 | \
        sed -ze "p;s/oneDIDCAvg${SIDE}Side/vecMeanOneDIDC${SIDE}/" | xargs -0 -n2 mv 2>/dev/null
    find $MAIN_DIR -name "*oneDIDCRnd${SIDE}.npy" -print0 | \
        sed -ze "p;s/oneDIDCRnd${SIDE}/vecRandomOneDIDC${SIDE}/" | xargs -0 -n2 mv 2>/dev/null
done
