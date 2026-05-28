#!/bin/bash

ARCH=ubuntu2204_x86-64
DIST_PATH=$ALIBUILD_WORK_DIR/TARS/$ARCH/dist

for MODULE_PATH in $ALIBUILD_WORK_DIR/TARS/$ARCH/*; do
  [ -e "$MODULE_PATH" ] || continue
  MODULE=$(basename $MODULE_PATH)
  if [ "$MODULE" != "dist*" ] && [ "$MODULE" != "store" ]; then
    for VERSION in `ls $MODULE_PATH | grep -oP "(?<=$MODULE\-)([\d\.\-[:alnum:]])+(?=\.$ARCH.tar.gz)"`; do
     UBUNTU_DIR=$ALIBUILD_WORK_DIR/$ARCH/$MODULE/$VERSION
     if [ ! -d "$UBUNTU_DIR" ]; then
       TAR_PATH=$MODULE_PATH/$MODULE-$VERSION.$ARCH.tar.gz
       echo "Module $MODULE version $VERSION not present in sw/$ARCH, removing..."
       rm -rf `readlink -f $TAR_PATH` # TODO: Check if it works, if yes, remove the readlinks section below
       rm -rf $TAR_PATH
       rm -rf $DIST_PATH/$MODULE/$MODULE-$VERSION/
       rm -rf $DIST_PATH-runtime/$MODULE/$VERSION/
       rm -rf $DIST_PATH-direct/$MODULE/$VERSION/
     fi
    done
  fi
done

echo "Cleaning TARS/ finished"

# Cleaning for broken readlink
# TODO: Wrong module name? All store/ files cleaned :-(
# for MODULE_PATH in $ALIBUILD_WORK_DIR/TARS/$ARCH/store/*/*/*; do
#   [ -e "$MODULE_PATH" ] || continue
#   echo "Module path: $MODULE_PATH"
#   TAR_NAME=$(basename $MODULE_PATH)
#   echo "Tar name: $TAR_NAME"
#   MODULE=$(grep -oP "(?<=)([:alnum:])+(?=\-)" $TAR_NAME)
#   echo "Module: $MODULE"
#   if [ ! -f "$ALIBUILD_WORK_DIR/TARS/$ARCH/$MODULE/$TAR_NAME" ]; then
#     echo "File $ALIBUILD_WORK_DIR/TARS/$ARCH/$MODULE/$TAR_NAME does not exist"
#     # rm -rf $MODULE_PATH
#   fi
# done
# 
# echo "Cleaning readlinks finished"
