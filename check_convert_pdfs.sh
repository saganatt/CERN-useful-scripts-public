#!/bin/bash

source ~/.bash_aliases

if test ! -e "${1}.png" ; then
  pdftopng ${1}
fi
