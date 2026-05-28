#!/bin/bash



for dir in TPC TPC_TOF TPC_TOF_TRD ; do
  for pair in kaon,321 pion,211 proton,2212 ; do
    part=${pair%,*};
    pdg=${pair#*,};
    echo "Part: ${part} pdg: ${pdg}"
    mv "${dir}/simple_model_${part}.onnx" "${dir}/simple_model_${pdg}.onnx"
    mv "${dir}/simple_model_${part}.pt" "${dir}/simple_model_${pdg}.pt"
    mv "${dir}/simple_model_anti${part}.onnx" "${dir}/simple_model_0${pdg}.onnx"
    mv "${dir}/simple_model_anti${part}.pt" "${dir}/simple_model_0${pdg}.pt"
  done
done
