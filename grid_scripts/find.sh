#!/bin/bash

path="/alice/data/2011/LHC11a/"
pass="pass2"

exec 6>&1
exec 6<runlist.txt
while read -u 6 run
do
    # standard find command on the grid:
    # -x pp - creating XML list with label "pp"
    # -"$path/000$run/ESDs/$pass" <- where to look for data
    # - create list for AliESDs.root files
    # - output name should be: pp.7TeV.LHC11a.$pass.$run.esds.xml

    alien_find -x pp $path/000$run/ESDs/$pass AliESDs.root > pp.7TeV.LHC11a.$pass.$run.esds.xml

done