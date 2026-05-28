#!/bin/bash

PDFS=("CovMatrix_CutVarLc_pp13TeV_LHC24d3.pdf" "Distr_CutVarLc_pp13TeV_LHC24d3.pdf" "Eff_CutVarLc_pp13TeV_LHC24d3.pdf" "Frac_CutVarLc_pp13TeV_LHC24d3.pdf")

for i in "${!PDFS[@]}" ; do
  pdf=${PDFS[i]} 
  ind=1
  for bin in 1-2 2-3 3-4 4-5 5-6 6-8 8-12 ; do
    pdf_new=`echo ${pdf} | sed "s/.pdf/_${bin}.pdf/"`
    echo "${ind} ${bin} ${pdf} ${pdf_new}"
    qpdf --empty --pages ${pdf} ${ind}-${ind} -- ${pdf_new}
    ind=$((ind + 1))
  done
done
