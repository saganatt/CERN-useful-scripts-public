#!/bin/bash

LOCAL_PATH="/home/mkabus/PIDML/models_train_399_run_285064_all_detectors"
TEST_SERVER="http://ccdb-test.cern.ch:8080"
MAIN_SERVER="http://alice-ccdb.cern.ch"
SERVER=$MAIN_SERVER
RUN=285064
BASE_URL_PATH="Users/m/mkabus/PIDML"

#VALIDITY=$(($(date +%s%N)/1000000)) # miliseconds since Unix epoch till now
#VALIDITY_DURATION=86400000 # 24h
#VALIDITY_END=$((VALIDITY + VALIDITY_DURATION))
#SOREOR="${VALIDITY}/${VALIDITY_END}"

MACRO="/home/mkabus/CERN-useful-scripts/christian-ccdb-string.C"
SOREORRES=$(root -l -q "${MACRO}(${RUN})")
SOREOR=$(echo $SOREORRES | awk '{print $NF}')

KEYS=" --cert /home/mkabus/.globus/usercert.pem --key /home/mkabus/.globus/userkey.pem -k "

for SUBDIR in "TPC" "TPC_TOF" "TPC_TOF_TRD" ; do
  URL_PATH="${BASE_URL_PATH}/${SUBDIR}"
  for FILEPATH in ${LOCAL_PATH}/${SUBDIR}/*.onnx ; do
    FILENAME=$(echo "$FILEPATH" | sed -r "s/.+\/(.+)\..+/\1/")
    UPLOAD_PATH="${SERVER}/${URL_PATH}/${FILENAME}/${SOREOR}"
    curl -L -F "blob=@${FILEPATH}" ${UPLOAD_PATH} ${KEYS} &&
      echo "Uploaded ONNX file: ${FILEPATH} to path: ${UPLOAD_PATH}" ||
      break
  done
  for FILEPATH in ${LOCAL_PATH}/${SUBDIR}/*.json ; do
    FILENAME=$(echo "$FILEPATH" | sed -r "s/.+\/(.+)\..+/\1/")
    UPLOAD_PATH="${SERVER}/${URL_PATH}/${FILENAME}/${SOREOR}"
    curl -L -F "blob=@${FILEPATH}" ${UPLOAD_PATH} ${KEYS} &&
      echo "Uploaded config file: ${FILEPATH} to path: ${UPLOAD_PATH}" ||
      break
  done
done

# Standard way with ROOT files
#o2-ccdb-upload -f All/simple_model_211.root --key temp --path /Users/m/mkabus/pidml/onnx_models/All --meta "Description=Sample PID ML ONNX model;Person=mkabus;Uploader=mkabus"
#o2-ccdb-upload -f All/columns_for_training.root --key temp --path /Users/m/mkabus/pidml/onnx_models/All --meta "Description=Input track properties for the PID ML ONNX model;Person=mkabus;Uploader=mkabus"
#o2-ccdb-upload -f train_208_mc_with_beta_and_sigmas_scaling_params.root --key temp --path /Users/m/mkabus/pidml/onnx_models/ --meta "Description=Scaling parameters for the PID ML ONNX model;Person=mkabus;Uploader=mkabus"

# Download
# o2-ccdb-downloadccdbfile --host ${SERVER} -p ${URL_PATH} -o columns_for_training.json --no-preserve-path
