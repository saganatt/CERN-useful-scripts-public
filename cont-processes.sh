#!/bin/bash

procs=`ps -ef | grep mkabus | grep analysis | grep -v "hfcorrelations" | awk '{print $2}'`

for p in $procs ; do
  echo $p
  kill -SIGCONT $p
done
