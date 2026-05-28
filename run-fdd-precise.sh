#!/bin/bash

source "${HOME}/Run3Analysisvalidation/exec/utilities.sh"

WORKDIR="${HOME}/MachineLearningHEP/machine_learning_hep/"
DATABASE="${WORKDIR}/data/data_run3/database_ml_parameters_LcToPKPi_multiclass_fdd"
DATABASE_EXT="${DATABASE}.yml"
RESDIR_PATTERN="results-0711-crosssec-prompt-dd_"

FD_12=(0.00 0.21 0.24 0.27 0.30 0.33 0.35 0.37 0.39 0.41 0.44 0.46 0.48 0.50 0.52 0.54 0.56 0.58)
FD_23=(0.00 0.20 0.22 0.24 0.26 0.28 0.30 0.32 0.34 0.36 0.38 0.40 0.42 0.44 0.46 0.48 0.50 0.52)
FD_34=(0.00 0.26 0.28 0.30 0.32 0.34 0.36 0.38 0.40 0.42 0.44 0.46 0.48 0.50 0.52 0.55 0.58 0.60)
FD_45=(0.00 0.17 0.19 0.21 0.23 0.25 0.27 0.29 0.31 0.33 0.35 0.38 0.40 0.43 0.47 0.50 0.54 0.58)
FD_56=(0.00 0.10 0.12 0.14 0.16 0.18 0.21 0.24 0.26 0.28 0.30 0.33 0.36 0.39 0.42 0.45 0.50 0.52)
FD_68=(0.00 0.15 0.17 0.19 0.21 0.23 0.25 0.27 0.29 0.31 0.33 0.36 0.39 0.41 0.43 0.46 0.49 0.52)
FD_812=(0.00 0.08 0.11 0.14 0.16 0.18 0.20 0.22 0.25 0.28 0.30 0.33 0.35 0.38 0.41 0.43 0.46 0.49)
FD_1216=(0.00 0.17 0.19 0.23 0.26 0.28 0.30 0.34 0.37 0.39 0.43 0.45 0.47 0.49 0.51 0.54 0.57 0.59)
FD_1624=(0.00 0.09 0.11 0.13 0.15 0.17 0.19 0.21 0.23 0.25 0.27 0.30 0.32 0.34 0.37 0.39 0.41 0.44)

BKG_1216=0.60
BKG_1624=0.60

for i in "${!FD_12[@]}" ; do
  fd12=${FD_12[i]}
  fd23=${FD_23[i]}
  fd34=${FD_34[i]}
  fd45=${FD_45[i]}
  fd56=${FD_56[i]}
  fd68=${FD_68[i]}
  fd812=${FD_812[i]}
  fd1216=${FD_1216[i]}
  fd1624=${FD_1624[i]}
  echo "${i} fd ${fd12} ${fd23} ${fd34} ${fd45} ${fd56} ${fd68} ${fd812} ${fd1216} ${fd1624}"
  
  CUR_DB="${DATABASE}_edit_fdprecise_${fd12}_${fd23}_${fd34}_${fd45}_${fd56}_${fd68}_${fd812}_${fd1216}_${fd1624}.yml"
  cp "${DATABASE_EXT}" "${CUR_DB}" || ErrExit "Could not copy database"

  case `grep -F "%fd46%" "${CUR_DB}" >/dev/null; echo $?` in
    0)
      # code if found
      fd24=${fd34}
      fd46=${fd56}
      fd1224=${fd1624}
      sed -i "s/%fd24%/${fd24}/g" "${CUR_DB}" || ErrExit "Could not edit database"
      sed -i "s/%fd46%/${fd46}/g" "${CUR_DB}" || ErrExit "Could not edit database"
      sed -i "s/%fd1224%/${fd1224}/g" "${CUR_DB}" || ErrExit "Could not edit database"
      RESDIR="${RESDIR_PATTERN}bkg_${BKG_1216}_${BKG_1624}_fd_${fd12}_${fd24}_${fd46}_${fd68}_${fd812}_${fd1224}"
      LOGFILE="logfile_fdprecise_bkg_${BKG_1216}_${BKG_1624}_fd_${fd12}_${fd24}_${fd46}_${fd68}_${fd812}_${fd1224}.log"
      DEBUGFILE="debug_fdprecise_bkg_${BKG_1216}_${BKG_1624}_fd_${fd12}_${fd24}_${fd46}_${fd68}_${fd812}_${fd1224}.txt"
      ;;
    1)
      # code if not found
      RESDIR="${RESDIR_PATTERN}bkg_${BKG_1216}_${BKG_1624}_fd_${fd12}_${fd23}_${fd34}_${fd45}_${fd56}_${fd68}_${fd812}_${fd1216}_${fd1624}"
      LOGFILE="logfile_fdprecise_bkg_${BKG_1216}_${BKG_1624}_fd_${fd12}_${fd23}_${fd34}_${fd45}_${fd56}_${fd68}_${fd812}_${fd1216}_${fd1624}.log"
      DEBUGFILE="debug_fdprecise_bkg_${BKG_1216}_${BKG_1624}_fd_${fd12}_${fd23}_${fd34}_${fd45}_${fd56}_${fd68}_${fd812}_${fd1216}_${fd1624}.txt"
      ;;
    *)
      # code if an error occurred
      ErrExit "Grep failed"
      ;;
 esac

  RESPATH="/data8/majak/MLHEP/${RESDIR}/"
  rm -rf "${RESPATH}"

  sed -i "s/%resdir%/${RESDIR}/g" "${CUR_DB}" || ErrExit "Could not edit database"
  sed -i "s/%bkg1216%/${BKG_1216}/g" "${CUR_DB}" || ErrExit "Could not edit database"
  sed -i "s/%bkg1624%/${BKG_1624}/g" "${CUR_DB}" || ErrExit "Could not edit database"
  sed -i "s/%fd12%/${fd12}/g" "${CUR_DB}" || ErrExit "Could not edit database"
  sed -i "s/%fd23%/${fd23}/g" "${CUR_DB}" || ErrExit "Could not edit database"
  sed -i "s/%fd34%/${fd34}/g" "${CUR_DB}" || ErrExit "Could not edit database"
  sed -i "s/%fd45%/${fd45}/g" "${CUR_DB}" || ErrExit "Could not edit database"
  sed -i "s/%fd56%/${fd56}/g" "${CUR_DB}" || ErrExit "Could not edit database"
  sed -i "s/%fd68%/${fd68}/g" "${CUR_DB}" || ErrExit "Could not edit database"
  sed -i "s/%fd812%/${fd812}/g" "${CUR_DB}" || ErrExit "Could not edit database"
  sed -i "s/%fd1216%/${fd1216}/g" "${CUR_DB}" || ErrExit "Could not edit database"
  sed -i "s/%fd1624%/${fd1624}/g" "${CUR_DB}" || ErrExit "Could not edit database"
  
  mlhep --log-file ${LOGFILE} \
      -a Run3analysis \
      --run-config submission/analyzer.yml \
      --database-analysis ${CUR_DB} \
      --delete \
     > ${DEBUGFILE} 2>&1 || ErrExit "Analysis failed"

  break
done
