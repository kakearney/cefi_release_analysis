#!/bin/csh -fx
#FRE scheduler-options
#SBATCH --chdir=/gpfs/f6/ira-cefi/scratch/Liz.Drenkard/fre/cefi/NEP/2025_07/NEP10k_202507_physics_bgc/ncrc6.intel23-repro/stdout/run
#SBATCH --output=/gpfs/f6/ira-cefi/scratch/Liz.Drenkard/fre/cefi/NEP/2025_07/NEP10k_202507_physics_bgc/ncrc6.intel23-repro/stdout/run/%x.o%j
#SBATCH --job-name=NEP10k_202507_physics_bgc
#SBATCH --comment=fre/bronx-23
#SBATCH --time=720
#SBATCH --qos=normal
#SBATCH --partition=batch
#SBATCH --mail-user=Liz.Drenkard@noaa.gov
#SBATCH --mail-type=fail
#SBATCH --export=NONE
#SBATCH --clusters=c6
#SBATCH --nodes=11
#SBATCH --account=ira-cefi

#===============================================================================
# The script created at 2025-08-14T09:11:03 via:
# /ncrc/home2/fms/local/opt/fre-commands/bronx-23/bin/frerun --archive --cluster=c6 --combine-history --free --ncores=1 --overwrite --platform=ncrc6.intel23 --qos=normal --target=repro --transfer --walltime=240 --xmlfile=/autofs/ncrc-svm1_home2/Liz.Drenkard/xml/mom6_regional/NEP_physics_cobalt4P_prod_cefi_202507.xml NEP10k_202507_physics_bgc
#===============================================================================

set -r echoOn = $?echo
set -r runtimeBeg = `date "+%s"`

if ( $echoOn ) unset echo
echo '<NOTE> : ====== FRE RUNSCRIPT ======'
echo "<NOTE> : Starting at $HOST on `date`"
if ( $echoOn ) set echo

unalias *

if ( $echoOn ) unset echo
set -r modulesHomeDir = $MODULESHOME
source $modulesHomeDir/init/tcsh
if ( $echoOn ) set echo

if ( $?SLURM_JOB_ID ) then
   tty -s
   if ($status) then
      set -r FRE_JOBID = $SLURM_JOB_NAME:t.o$SLURM_JOB_ID
      set -r batch
   else
      set -r FRE_JOBID = $0:t.o`date +%s`
   endif
else
   set -r FRE_JOBID = $0:t.o`date +%s`
endif

if ( $echoOn ) unset echo
echo "################################################################################"
echo "# $FRE_JOBID"
echo "################################################################################"
if ( $echoOn ) set echo

################################################################################
#---------------- global constants and variables, set by frerun ----------------
################################################################################

set -r freCommandsModuleFilesDir = /ncrc/home2/fms/local/modulefiles
set -r freCommandsVersion = bronx-23

set -r project = ira-cefi
set -r projectRemote = 'cefi'

set -r platform = ncrc6.intel23
set -r target = repro
set -r name = NEP10k_202507_physics_bgc
set -r rtsxml = /autofs/ncrc-svm1_home2/Liz.Drenkard/xml/mom6_regional/NEP_physics_cobalt4P_prod_cefi_202507.xml
set -r stdoutDir = /gpfs/f6/ira-cefi/scratch/Liz.Drenkard/fre/cefi/NEP/2025_07/NEP10k_202507_physics_bgc/ncrc6.intel23-repro/stdout/run
set -r stdoutTmpDir = /gpfs/f6/ira-cefi/scratch/Liz.Drenkard/fre/cefi/NEP/2025_07/NEP10k_202507_physics_bgc/ncrc6.intel23-repro/stdout/run
set -r stateDir = /gpfs/f6/ira-cefi/scratch/Liz.Drenkard/fre/cefi/NEP/2025_07/NEP10k_202507_physics_bgc/ncrc6.intel23-repro/state/run
set -r workDir = /gpfs/f6/ira-cefi/scratch/Liz.Drenkard/work/$FRE_JOBID
set -r ptmpDir = /gpfs/f6/ira-cefi/scratch/Liz.Drenkard/volatile/fre/cefi/NEP/2025_07/NEP10k_202507_physics_bgc/ptmp
set -r archiveDir = /gpfs/f6/ira-cefi/scratch/Liz.Drenkard/fre/cefi/NEP/2025_07/NEP10k_202507_physics_bgc/ncrc6.intel23-repro/archive
set -r scriptName = /gpfs/f6/ira-cefi/scratch/Liz.Drenkard/fre/cefi/NEP/2025_07/NEP10k_202507_physics_bgc/ncrc6.intel23-repro/scripts/run/NEP10k_202507_physics_bgc
set -r executable = /gpfs/f6/ira-cefi/scratch/Liz.Drenkard/fre/cefi/NEP/2025_07/MOM6_SIS2_GENERIC_4P_compile_symm/ncrc6.intel23-repro/exec/fms_MOM6_SIS2_GENERIC_4P_compile_symm.x
set -r segmentsPerSimulation = 33
set segmentsPerPPCall = 1
set -r segmentsPerJob = 1
set -r monthslist = ( 12 )
set -r dayslist = ( 0 )
set -r hourslist = ( 0 )
set -r timeStampOptions = ( -f digital )
set -r baseDate = '1993 1 1 0 0 0'
set -r mailMode = fail
set -r mailList = Liz.Drenkard@noaa.gov
set -r includeDir = 
set -r includeDirRemote = 
set -r ardiffTmpdir = /gpfs/f6/ira-cefi/scratch/Liz.Drenkard/tmp

set -r platformRemote = 'gfdl.ncrc6-intel23'
set -r stdoutDirRemote = '/home/$USER/fre/cefi/NEP/2025_07/NEP10k_202507_physics_bgc/gfdl.ncrc6-intel23-repro/stdout'
set -r stmpDirRemote = '/work/$USER'
set -r archiveDirRemote = '/archive/$USER/fre/cefi/NEP/2025_07/NEP10k_202507_physics_bgc/gfdl.ncrc6-intel23-repro'
set -r envRemote = '#+Platform+environment+defaults+from+/ncrc/home2/fms/local/opt/fre-commands/bronx-23/site/gfdl/env.defaults:source+\$MODULESHOME/init/csh:module+use+-a+/home/fms/local/modulefiles:module+purge:module+load+fre/bronx-23:module+load+git:setenv+NC_BLKSZ+64K:set+ncksopt+=+"--no-abc+-h+-F+--header_pad+32768":set+ncrcatopt+=+"-h+-O+-t+2+--header_pad+32768":#+Platform+environment+overrides+from+XML:source+\$MODULESHOME/init/csh:module+use+-a+/home/fms/local/modulefiles:module+purge:module+load+fre/bronx-23:module+load+git:setenv+FREVERSION+fre/bronx-23+:setenv+NBROOT+/nbhome/\$USER/fre/cefi/NEP/2025_07/\NEP10k_202507_physics_bgc:'
set -r freCommandsVersionRemote = 'bronx-23'

set -r outputStagerSaveCluster = es
set -r outputStagerSavePartition = dtn_f5_f6
set -r outputStagerSaveCoreSpec = 01
set -r outputStagerSaveRuntimeAscii = 8:00:00
set -r outputStagerSaveRuntimeRestart = 8:00:00
set -r outputStagerSaveRuntimeHistory = 8:00:00
set -r outputStagerSaveRetries = 4

set -r outputStagerXferCluster = es
set -r outputStagerXferPartition = dtn_f5_f6
set -r outputStagerXferQos = ppan
set -r outputStagerXferCoreSpec = 01
set -r outputStagerXferRuntimeAscii = 16:00:00
set -r outputStagerXferRuntimeRestart = 16:00:00
set -r outputStagerXferRuntimeHistory = 16:00:00
set -r outputStagerXferRetries = 6

set -r outputStagerConstraint = f6

set -r workDirCleanerPartition = eslogin_c6
set -r workDirCleanerCoreSpec = 01
set -r workDirCleanerRuntime = 8:00

set -r finisherPartition = dtn_f5_f6
set -r finisherCoreSpec = 01
set -r finisherRuntime = 8:00

set -r ppStarterCluster = gfdl
set -r ppStarterPartition = stage
set -r ppStarterCoreSpec = 01
set -r ppStarterCombineOffLargeOffConstraint = 
set -r ppStarterCombineOffLargeOffRuntime = 12:00:00
set -r ppStarterCombineOffLargeOnConstraint = bigvftmp
set -r ppStarterCombineOffLargeOnRuntime = 16:00:00
set -r ppStarterCombineOnLargeOffConstraint = 
set -r ppStarterCombineOnLargeOffRuntime = 6:00:00
set -r ppStarterCombineOnLargeOnConstraint = 
set -r ppStarterCombineOnLargeOnRuntime = 16:00:00
set -r ppStarterHistorySizeThreshold = 40960

set -r flagRunTypeProduction
set -r flagCheckSumOff
set -r flagWorkDirCleanOn
set -r flagOutputTypeOverwrite
set -r flagOutputFormat64Bit
set -r flagOutputStagingTypeChained
set -r flagOutputCacheHistoryOff
set -r flagOutputCombineHistoryOn
set -r flagOutputCompressAsciiOff
set -r flagOutputCompressRestartOff
set -r flagOutputCompressHistoryOff
set -r flagOutputArchiveOn
set -r flagOutputPostProcessOn
set -r flagOutputXferOn
set -r flagOutputCheckOff
set -r flagVerbosityOff
set -r flagOutputFillGridOn
set -r flagUseContainerOff
set -r flagOutputCheckHistoryVarsOn

set outputDir = /gpfs/f6/ira-cefi/scratch/Liz.Drenkard/fre/cefi/NEP/2025_07/NEP10k_202507_physics_bgc/ncrc6.intel23-repro/archive
set gridSpec = /gpfs/f6/ira-cefi/world-shared/NEP_input/grid/nep_grid_75z.tar
set initCond = ''

  set -r npes = 2036
  set -r atm_ranks = 
  set -r tot_atm_ranks = 0
  set -r atm_threads = 1
  set -r atm_layout = 
  set -r atm_io_layout = 
  set -r atm_mask_table = 
  set -r atm_hyperthread = .true.
  set -r scheduler_atm_threads = 
  set -r atm_nxblocks = 1
  set -r atm_nyblocks = 1
  set -r ocn_ranks = 2036
  set -r tot_ocn_ranks = 2036
  set -r ocn_threads = 1
  set -r ocn_layout = 32,80
  set -r ocn_io_layout = 1,1
  set -r ocn_mask_table = mask_table.524.32x80
  set -r ocn_hyperthread = .false.
  set -r scheduler_ocn_threads = 1
  set -r lnd_ranks = 
  set -r tot_lnd_ranks = 
  set -r lnd_threads = 
  set -r lnd_layout = 
  set -r lnd_io_layout = 
  set -r lnd_mask_table = 
  set -r lnd_hyperthread = .false.
  set -r scheduler_lnd_threads = 
  set -r ice_ranks = 
  set -r tot_ice_ranks = 
  set -r ice_threads = 
  set -r ice_layout = 32,80
  set -r ice_io_layout = 1,1
  set -r ice_mask_table = mask_table.524.32x80
  set -r ice_hyperthread = .false.
  set -r scheduler_ice_threads = 

alias runCommand time `which srun` --ntasks=$tot_ocn_ranks --cpus-per-task=$scheduler_ocn_threads --export=ALL ./$executable:t

set -r mppnccombineOptsRestart = '-h 65536 -m'
set -r mppnccombineOptsHistory = '-h 65536 -m'

set -r FreCommandsSrcDir = /gpfs/f6/ira-cefi/scratch/Liz.Drenkard/fre/cefi/NEP/2025_07/MOM6_SIS2_GENERIC_4P_compile_symm/src
set -r FreCommandsBldDir = /gpfs/f6/ira-cefi/scratch/Liz.Drenkard/fre/cefi/NEP/2025_07/MOM6_SIS2_GENERIC_4P_compile_symm/ncrc6.intel23-repro/exec

################################################################################
#------------------------ global constants and aliases -------------------------
################################################################################

if ( -d $freCommandsModuleFilesDir && -r $freCommandsModuleFilesDir ) then
   module use $freCommandsModuleFilesDir
else
   if ( $echoOn ) unset echo
   echo "*ERROR*: The 'fre' modulefiles directory '$freCommandsModuleFilesDir' doesn't exist or not readable"
   if ( $echoOn ) set echo
   exit 1
endif

if ( $echoOn ) unset echo

# Platform environment defaults from /ncrc/home2/fms/local/opt/fre-commands/bronx-23/site/ncrc6/env.defaults.intel-classic
module unload cray-netcdf cray-hdf5 fre
module unload PrgEnv-pgi PrgEnv-intel PrgEnv-gnu PrgEnv-cray
module load PrgEnv-intel/8.6.0
module unload intel intel-classic intel-oneapi
module load intel-classic/2023.2.0
module load fre/bronx-23
module load cray-hdf5/1.14.3.5
module load cray-netcdf/4.9.0.17
module load libyaml/0.2.5

# default cray-libsci is not compatible with intel-classic
module swap cray-libsci/24.11.0

setenv KMP_STACKSIZE 512m
setenv NC_BLKSZ 1M
setenv F_UFMTENDIAN big

# Platform environment overrides from XML

      module unload cray-libsci
      module unload darshan-runtime
      module load git
      set fyear=`echo $baseDate | cut -c1-4`
    
module list
if ( $echoOn ) set echo

set freCommandsModuleFile = $freCommandsModuleFilesDir/fre/$freCommandsVersion
if ( -f $freCommandsModuleFile && -r $freCommandsModuleFile ) then
   if ( $echoOn ) unset echo
   module unload fre
   module use $freCommandsModuleFilesDir
   module load fre/$freCommandsVersion
   if ( $echoOn ) set echo
else
   if ( $echoOn ) unset echo
   echo "*ERROR*: The 'fre' modulefile '$freCommandsModuleFile' doesn't exist or not readable"
   if ( $echoOn ) set echo
   exit 1
endif
unset freCommandsModuleFile

set -r architecture = 'x86_64'

set machine = `uname -m`

if ( $machine != $architecture ) then
   if ( $echoOn ) unset echo
   echo "*ERROR*: The script '$scriptName' is intended for the machine architecture '$architecture'"
   if ( $echoOn ) set echo
   exit 1
endif

unset machine

set -r work = $workDir

set -r hsmDir = $workDir/hsm

set -r tmpOutputDir = $workDir/output.stager

set -r checkPointDir = /usw/gfdl/checkpoint

set -r envFile = /tmp/shell.variables.$FRE_JOBID
set -r envFileDelay = 2

set -r patternGrepAscii = '\<out\>|\<results\>|\<log\>|\<timestats\>|\<stats\>|\<velocity_truncations\>'
set -r patternGrepRestart = '\<res\>|\<nc\>|\.input.\tgz$|\.ww3$'
set -r patternGrepRestartNextDrop = '\<res\>'
set -r patternGrepRestartNextMove = '\<res\>|\<nc\>|\.ww3$'
set -r patternGrepHistory = '\<nc\>|\.ww3$'
set -r patternGrepRegion = '^rregion'

set -r patternSedHome = 's/^\/(autofs|ncrc)\/.+\/'$USER'\//\/home\/'$USER'\/ncrc\//'
set -r patternSedFXX = 's|^/gpfs/f[0-9][0-9]?/[^/]+/scratch/'$USER'/|/home/'$USER'/ncrc/|'

set -r patternSedSCRATCH = "$patternSedFXX"
set -r patternSedDEV = "$patternSedFXX"
set -r patternSedCTMP = "$patternSedSCRATCH"
set -r patternSedCPERM = "$patternSedDEV"

set -r archExt = 'tar'

set -r submitOptionsCommon = ( --mail-type=$mailMode --mail-user=$mailList --comment=fre/$freCommandsVersion )
set -r submitOptionsOutputStagerSave = ( $submitOptionsCommon --chdir=$stdoutDir --output=$stdoutDir/%x.o%j --clusters=$outputStagerSaveCluster --partition=$outputStagerSavePartition --constraint=$outputStagerConstraint )
set -r submitOptionsOutputStagerXfer = ( $submitOptionsCommon --chdir=$stdoutDir --output=$stdoutDir/%x.o%j --clusters=$outputStagerXferCluster --partition=$outputStagerXferPartition --constraint=$outputStagerConstraint --qos=$outputStagerXferQos )
set -r submitOptionsWorkDirCleaner =   ( $submitOptionsCommon --chdir=$stdoutDir --output=$stdoutDir/%x.o%j --clusters=$outputStagerSaveCluster --partition=$workDirCleanerPartition )
set -r submitOptionsFinisher =         ( $submitOptionsCommon --chdir=$stdoutDir --output=$stdoutDir/%x.o%j --partition=$finisherPartition )
set -r submitOptionsPPStarter =        ( $submitOptionsCommon --clusters=$ppStarterCluster --partition=$ppStarterPartition )

set -r outputStagingType = `set -r | grep '^flagOutputStagingType' | sed 's/flagOutputStagingType//'`

alias expandVariables `which expand_variables` --verbose
alias findModuleInfo `which find_module_info` --verbose
alias findXIncludes `which find_xincludes` --verbose
alias finisher `which batch_copy.csh`
alias prepareDir `which prepare_dir.csh`
alias timeStamp `which time_stamp.csh` $timeStampOptions
alias workDirCleaner `which batch_rmdir.csh`
alias adjust_dry_mass_tool `which adjust_dry_mass.csh`

set -r workDirCleaner = `alias workDirCleaner`
set -r finisher = `alias finisher`

alias submit `which batch.scheduler.submit` --verbose
alias outputStager `which output.stager`

set -r outputStager = `alias outputStager`
@ outputStagerErrors = 0

################################################################################
#---------------------------------- finisher -----------------------------------
################################################################################

if ( $?batch && ! $?FRE_STAGE && ( "$stdoutDir" != "$stdoutTmpDir" ) ) then
   set finisherOptions = ( $submitOptionsFinisher --job-name=$FRE_JOBID.finisher)
   set finisherOptions = ( $finisherOptions --time=$finisherRuntime --mincpus=$finisherCoreSpec )
   set finisherOptions = ( $finisherOptions --export=src=$stdoutTmpDir/$FRE_JOBID,dstDir=$stdoutDir )
   set finisherOptions = ( $finisherOptions --dependency=afterany:$SLURM_JOB_ID )

   set finisherResult = `submit -O "$finisherOptions" $finisher`

   if ( $status == 0 ) then
      if ( $echoOn ) unset echo
      echo "<NOTE> : The finisher job '$finisherResult' has been submitted successfully"
      if ( $echoOn ) set echo
   else
      if ( $echoOn ) unset echo
      echo "WARNING: Can't submit the finisher job"
      if ( $echoOn ) set echo
   endif

   unset finisherResult
   unset finisherOptions
endif

################################################################################
#--------------------------------- environment ---------------------------------
################################################################################

set hsmInfo = ( `findModuleInfo 'hsm'` )

if ( $status == 0 ) then
   set -r hsmModuleFilesDir = $hsmInfo[1]
   set -r hsmVersion = $hsmInfo[3]
   if ( $echoOn ) unset echo
   echo "<NOTE> : Using the 'hsm' modulefiles directory '$hsmModuleFilesDir' and version '$hsmVersion'..."
   if ( $echoOn ) set echo
else
   if ( $echoOn ) unset echo
   echo "*ERROR*: The script '$scriptName' must load an 'hsm' module"
   if ( $echoOn ) set echo
   exit 1
endif

unset hsmInfo

if ( $?flagVerbosityOn ) then
   set hsm_verbose = "--verbose"
else
   set hsm_verbose = "--quiet"
endif

alias hsmget `which hsmget` ${hsm_verbose} --time --workroot=$hsmDir --ptmproot=$ptmpDir --archroot=//
alias hsmput `which hsmput` ${hsm_verbose} --time --workroot=$tmpOutputDir --ptmproot=$ptmpDir --archroot=//

limit stacksize unlimited
limit coredumpsize unlimited
limit

if ( $#dayslist != $segmentsPerJob || $#monthslist != $segmentsPerJob || $#hourslist != $segmentsPerJob ) then
   if ( $echoOn ) unset echo
   echo "*ERROR*: dayslist, monthslist and hourslist lengths must be equal to a number of segments per job"
   if ( $echoOn ) set echo
   exit 1
endif

set gcpInfo = ( `findModuleInfo 'gcp'` )

if ( $status == 0 ) then
   set -r xferToolModuleFilesDir = $gcpInfo[1]
   set -r xferToolVersion = $gcpInfo[3]
   if ( $echoOn ) unset echo
   echo "<NOTE> : Using the 'gcp' modulefiles directory '$xferToolModuleFilesDir' and version '$xferToolVersion'..."
   if ( $echoOn ) set echo
else
   if ( $echoOn ) unset echo
   echo "*ERROR*: The script '$scriptName' must load a 'gcp' module"
   if ( $echoOn ) set echo
   exit 1
endif

unset gcpInfo

set xmlFiles = ( `findXIncludes $rtsxml` )

if ( $status == 0 ) then
   if ( $echoOn ) unset echo
   echo "<NOTE> : All the needed pieces of the XML file have been found"
   if ( $echoOn ) set echo
else
   if ( $echoOn ) unset echo
   echo "*ERROR*: Can't find all the needed pieces of the XML file"
   if ( $echoOn ) set echo
   exit 1
endif

  # NiNaC not loaded when script created

################################################################################
#----------------------------- global variables --------------------------------
################################################################################

set continueFlag = 1

set submitOptionsProject = ( --account=$project )
set submitOptionsProjectPP = ( --account=$projectRemote )

set combineList = ( )
set saveJobIds = ( )
set argFiles = ( )

@ currentSeg = 1
@ irun = 1

################################################################################
#--------------------------- before the main loop ------------------------------
################################################################################



if ( $?flagRunTypeProduction ) then
   prepareDir $stateDir
   if ( $status != 0 ) then
      if ( $echoOn ) unset echo
      echo "*ERROR*: Unable to setup the state directory '$stateDir'"
      if ( $echoOn ) set echo
      exit 1
   endif
   set reload_file = $stateDir/reload_commands

   if ( -f $reload_file ) then
      if ( -r $reload_file ) then
         source $reload_file
         if ( $#argFiles > 0 ) then
            if ( `echo $argFiles | tr ' ' "\n" | grep --count "^$FRE_JOBID"` != $#argFiles ) then
               set saveJobIds = ( )
               set argFiles = ( )
            endif
         endif
      else
         if ( $echoOn ) unset echo
         echo "*ERROR*: The reload file '$reload_file' is not readable"
         if ( $echoOn ) set echo
         exit 1
      endif
   endif

   set queue_file = $stateDir/queue_commands

   if ( -f $queue_file ) then
      if ( -r $queue_file ) then
         source $queue_file
      else
         if ( $echoOn ) unset echo
         echo "*ERROR*: The queue file '$queue_file' is not readable"
         if ( $echoOn ) set echo
         exit 1
      endif
   else
      touch $queue_file
      if ( $status == 0 ) then
         if ( $echoOn ) unset echo
         echo "<NOTE> : Writing queue information to the queue file '$queue_file' at `date +%s`"
         if ( $echoOn ) set echo
         echo "set continueFlag = $continueFlag" >> $queue_file
         chmod 644 $queue_file
      else
         if ( $echoOn ) unset echo
         echo "*ERROR*: The queue file '$queue_file' can't be saved"
         if ( $echoOn ) set echo
         exit 1
      endif
   endif

   if ( ! $continueFlag ) then
      if ( $echoOn ) unset echo
      echo "<NOTE> : Stopping execution"
      if ( $echoOn ) set echo
      exit 0
   endif
endif

if ( $?fyear ) then
   #remove leading zeros, fyear as integer
   set fyearint = `echo $fyear | sed 's/^0*//'`
   if ( ${fyearint} > 0 ) then
      @ fyearm1 = ${fyearint} - 1
      set fyearm1 = `printf "%04d" $fyearm1`
   else
      set fyearm1 = '0000'
   endif
   @ fyearp1 = ${fyearint} + 1
   set fyearp1 = `printf "%04d" $fyearp1`
   @ fyearp2 = ${fyearint} + 2
   set fyearp2 = `printf "%04d" $fyearp2`
endif

if ( $?ireload ) then
   # Using old way to calculate currentSeg
   # Get best guess --- may not be correct if user changed number of segments
   # per job after job started --- frerun -e does not update state file
   @ currentSeg = ( $ireload - 1 ) * $segmentsPerJob + $irun
endif

if ( -e $workDir ) then
   if ( -d $workDir ) then
      if ( -r $workDir ) then
         if ( -w $workDir ) then
            ls -1 --directory --file-type $workDir/* | grep --fixed-strings --invert-match $tmpOutputDir | xargs rm --force --recursive
            prepareDir $workDir/INPUT 'clean'     || exit 1
            prepareDir $workDir/RESTART 'clean'   || exit 1
         else
            if ( $echoOn ) unset echo
            echo "*ERROR*: The directory '$workDir' exists, but is not writable"
            if ( $echoOn ) set echo
            exit 1
         endif
      else
         if ( $echoOn ) unset echo
         echo "*ERROR*: The directory '$workDir' exists, but is not readable"
         if ( $echoOn ) set echo
         exit 1
      endif
   else
      if ( $echoOn ) unset echo
      echo "*ERROR*: The pathname '$workDir' exists, but is not a directory"
      if ( $echoOn ) set echo
      exit 1
   endif
else
   prepareDir $workDir         || exit 1
   prepareDir $workDir/INPUT   || exit 1
   prepareDir $workDir/RESTART || exit 1
endif

cd $workDir

set dataFilesNotOK = ( )

  hsmget gpfs/f6/ira-cefi/world-shared/NEP_input/diags/diag_dz.nc && \
  if (! -d $workDir/INPUT/) mkdir -p $workDir/INPUT/ && \
  ln -f $hsmDir/gpfs/f6/ira-cefi/world-shared/NEP_input/diags/diag_dz.nc $workDir/INPUT/.
  if ( $status != 0 ) then
    set dataFilesNotOK = ( $dataFilesNotOK /gpfs/f6/ira-cefi/world-shared/NEP_input/diags/diag_dz.nc )
  endif

  hsmget gpfs/f6/ira-cefi/world-shared/NEP_input/mask_tables/mask_table.524.32x80 && \
  if (! -d $workDir/INPUT/) mkdir -p $workDir/INPUT/ && \
  ln -f $hsmDir/gpfs/f6/ira-cefi/world-shared/NEP_input/mask_tables/mask_table.524.32x80 $workDir/INPUT/.
  if ( $status != 0 ) then
    set dataFilesNotOK = ( $dataFilesNotOK /gpfs/f6/ira-cefi/world-shared/NEP_input/mask_tables/mask_table.524.32x80 )
  endif

  hsmget gpfs/f6/ira-cefi/scratch/Liz.Drenkard/mom6_configs/NEP/NEP_10km_prod/MOM_input && \
  if (! -d $workDir/INPUT/) mkdir -p $workDir/INPUT/ && \
  ln -f $hsmDir/gpfs/f6/ira-cefi/scratch/Liz.Drenkard/mom6_configs/NEP/NEP_10km_prod/MOM_input $workDir/INPUT/.
  if ( $status != 0 ) then
    set dataFilesNotOK = ( $dataFilesNotOK /gpfs/f6/ira-cefi/scratch/Liz.Drenkard/mom6_configs/NEP/NEP_10km_prod/MOM_input )
  endif

  hsmget gpfs/f6/ira-cefi/world-shared/NEP_input/inits/glorys/nep_10km_init_1993-01-01_glorys.nc && \
  if (! -d $workDir/INPUT/) mkdir -p $workDir/INPUT/ && \
  ln -f $hsmDir/gpfs/f6/ira-cefi/world-shared/NEP_input/inits/glorys/nep_10km_init_1993-01-01_glorys.nc $workDir/INPUT/.
  if ( $status != 0 ) then
    set dataFilesNotOK = ( $dataFilesNotOK /gpfs/f6/ira-cefi/world-shared/NEP_input/inits/glorys/nep_10km_init_1993-01-01_glorys.nc )
  endif

  hsmget gpfs/f6/ira-cefi/world-shared/NEP_input/spinup/NEP_COBALT_spinup_92-93_new_relax_ts_2003_restart.nc && \
  if (! -d $workDir/INPUT/) mkdir -p $workDir/INPUT/ && \
  ln -f $hsmDir/gpfs/f6/ira-cefi/world-shared/NEP_input/spinup/NEP_COBALT_spinup_92-93_new_relax_ts_2003_restart.nc $workDir/INPUT/.
  if ( $status != 0 ) then
    set dataFilesNotOK = ( $dataFilesNotOK /gpfs/f6/ira-cefi/world-shared/NEP_input/spinup/NEP_COBALT_spinup_92-93_new_relax_ts_2003_restart.nc )
  endif

  hsmget gpfs/f6/ira-cefi/world-shared/NEP_input/inits/bgc/bgc_ics_75z.nc && \
  if (! -d $workDir/INPUT/) mkdir -p $workDir/INPUT/ && \
  ln -f $hsmDir/gpfs/f6/ira-cefi/world-shared/NEP_input/inits/bgc/bgc_ics_75z.nc $workDir/INPUT/.
  if ( $status != 0 ) then
    set dataFilesNotOK = ( $dataFilesNotOK /gpfs/f6/ira-cefi/world-shared/NEP_input/inits/bgc/bgc_ics_75z.nc )
  endif

  hsmget gpfs/f6/ira-cefi/world-shared/NEP_input/spinup/NEP_COBALT_spinup_2003.nc && \
  if (! -d $workDir/INPUT/) mkdir -p $workDir/INPUT/ && \
  ln -f $hsmDir/gpfs/f6/ira-cefi/world-shared/NEP_input/spinup/NEP_COBALT_spinup_2003.nc $workDir/INPUT/.
  if ( $status != 0 ) then
    set dataFilesNotOK = ( $dataFilesNotOK /gpfs/f6/ira-cefi/world-shared/NEP_input/spinup/NEP_COBALT_spinup_2003.nc )
  endif

  hsmget gpfs/f6/ira-cefi/world-shared/NEP_input/obcs/bgc/bgc_esper.nc && \
  if (! -d $workDir/INPUT/) mkdir -p $workDir/INPUT/ && \
  ln -f $hsmDir/gpfs/f6/ira-cefi/world-shared/NEP_input/obcs/bgc/bgc_esper.nc $workDir/INPUT/.
  if ( $status != 0 ) then
    set dataFilesNotOK = ( $dataFilesNotOK /gpfs/f6/ira-cefi/world-shared/NEP_input/obcs/bgc/bgc_esper.nc )
  endif

  hsmget gpfs/f6/ira-cefi/world-shared/NEP_input/obcs/bgc/bgc_woa.nc && \
  if (! -d $workDir/INPUT/) mkdir -p $workDir/INPUT/ && \
  ln -f $hsmDir/gpfs/f6/ira-cefi/world-shared/NEP_input/obcs/bgc/bgc_woa.nc $workDir/INPUT/.
  if ( $status != 0 ) then
    set dataFilesNotOK = ( $dataFilesNotOK /gpfs/f6/ira-cefi/world-shared/NEP_input/obcs/bgc/bgc_woa.nc )
  endif

  hsmget gpfs/f6/ira-cefi/world-shared/NEP_input/obcs/bgc/bgc_cobalt.nc && \
  if (! -d $workDir/INPUT/) mkdir -p $workDir/INPUT/ && \
  ln -f $hsmDir/gpfs/f6/ira-cefi/world-shared/NEP_input/obcs/bgc/bgc_cobalt.nc $workDir/INPUT/.
  if ( $status != 0 ) then
    set dataFilesNotOK = ( $dataFilesNotOK /gpfs/f6/ira-cefi/world-shared/NEP_input/obcs/bgc/bgc_cobalt.nc )
  endif

  hsmget gpfs/f6/ira-cefi/world-shared/NEP_input/obcs/glorys/nep_10km_glorys_obcs_${fyear}.nc && \
  if (! -d $workDir/INPUT/) mkdir -p $workDir/INPUT/ && \
  ln -f $hsmDir/gpfs/f6/ira-cefi/world-shared/NEP_input/obcs/glorys/nep_10km_glorys_obcs_${fyear}.nc $workDir/INPUT/.
  if ( $status != 0 ) then
    set dataFilesNotOK = ( $dataFilesNotOK /gpfs/f6/ira-cefi/world-shared/NEP_input/obcs/glorys/nep_10km_glorys_obcs_${fyear}.nc )
  endif

  hsmget gpfs/f6/ira-cefi/world-shared/NEP_input/tides/tu_001.nc && \
  if (! -d $workDir/INPUT/) mkdir -p $workDir/INPUT/ && \
  ln -f $hsmDir/gpfs/f6/ira-cefi/world-shared/NEP_input/tides/tu_001.nc $workDir/INPUT/.
  if ( $status != 0 ) then
    set dataFilesNotOK = ( $dataFilesNotOK /gpfs/f6/ira-cefi/world-shared/NEP_input/tides/tu_001.nc )
  endif

  hsmget gpfs/f6/ira-cefi/world-shared/NEP_input/tides/tu_002.nc && \
  if (! -d $workDir/INPUT/) mkdir -p $workDir/INPUT/ && \
  ln -f $hsmDir/gpfs/f6/ira-cefi/world-shared/NEP_input/tides/tu_002.nc $workDir/INPUT/.
  if ( $status != 0 ) then
    set dataFilesNotOK = ( $dataFilesNotOK /gpfs/f6/ira-cefi/world-shared/NEP_input/tides/tu_002.nc )
  endif

  hsmget gpfs/f6/ira-cefi/world-shared/NEP_input/tides/tu_003.nc && \
  if (! -d $workDir/INPUT/) mkdir -p $workDir/INPUT/ && \
  ln -f $hsmDir/gpfs/f6/ira-cefi/world-shared/NEP_input/tides/tu_003.nc $workDir/INPUT/.
  if ( $status != 0 ) then
    set dataFilesNotOK = ( $dataFilesNotOK /gpfs/f6/ira-cefi/world-shared/NEP_input/tides/tu_003.nc )
  endif

  hsmget gpfs/f6/ira-cefi/world-shared/NEP_input/tides/tu_004.nc && \
  if (! -d $workDir/INPUT/) mkdir -p $workDir/INPUT/ && \
  ln -f $hsmDir/gpfs/f6/ira-cefi/world-shared/NEP_input/tides/tu_004.nc $workDir/INPUT/.
  if ( $status != 0 ) then
    set dataFilesNotOK = ( $dataFilesNotOK /gpfs/f6/ira-cefi/world-shared/NEP_input/tides/tu_004.nc )
  endif

  hsmget gpfs/f6/ira-cefi/world-shared/NEP_input/tides/tz_001.nc && \
  if (! -d $workDir/INPUT/) mkdir -p $workDir/INPUT/ && \
  ln -f $hsmDir/gpfs/f6/ira-cefi/world-shared/NEP_input/tides/tz_001.nc $workDir/INPUT/.
  if ( $status != 0 ) then
    set dataFilesNotOK = ( $dataFilesNotOK /gpfs/f6/ira-cefi/world-shared/NEP_input/tides/tz_001.nc )
  endif

  hsmget gpfs/f6/ira-cefi/world-shared/NEP_input/tides/tz_002.nc && \
  if (! -d $workDir/INPUT/) mkdir -p $workDir/INPUT/ && \
  ln -f $hsmDir/gpfs/f6/ira-cefi/world-shared/NEP_input/tides/tz_002.nc $workDir/INPUT/.
  if ( $status != 0 ) then
    set dataFilesNotOK = ( $dataFilesNotOK /gpfs/f6/ira-cefi/world-shared/NEP_input/tides/tz_002.nc )
  endif

  hsmget gpfs/f6/ira-cefi/world-shared/NEP_input/tides/tz_003.nc && \
  if (! -d $workDir/INPUT/) mkdir -p $workDir/INPUT/ && \
  ln -f $hsmDir/gpfs/f6/ira-cefi/world-shared/NEP_input/tides/tz_003.nc $workDir/INPUT/.
  if ( $status != 0 ) then
    set dataFilesNotOK = ( $dataFilesNotOK /gpfs/f6/ira-cefi/world-shared/NEP_input/tides/tz_003.nc )
  endif

  hsmget gpfs/f6/ira-cefi/world-shared/NEP_input/tides/tz_004.nc && \
  if (! -d $workDir/INPUT/) mkdir -p $workDir/INPUT/ && \
  ln -f $hsmDir/gpfs/f6/ira-cefi/world-shared/NEP_input/tides/tz_004.nc $workDir/INPUT/.
  if ( $status != 0 ) then
    set dataFilesNotOK = ( $dataFilesNotOK /gpfs/f6/ira-cefi/world-shared/NEP_input/tides/tz_004.nc )
  endif

  hsmget gpfs/f6/ira-cefi/world-shared/NEP_input/sponge/nep_10km_damp_2dy_dist_fillnn_gaussmooth_sig_20gc.nc && \
  if (! -d $workDir/INPUT/) mkdir -p $workDir/INPUT/ && \
  ln -f $hsmDir/gpfs/f6/ira-cefi/world-shared/NEP_input/sponge/nep_10km_damp_2dy_dist_fillnn_gaussmooth_sig_20gc.nc $workDir/INPUT/.
  if ( $status != 0 ) then
    set dataFilesNotOK = ( $dataFilesNotOK /gpfs/f6/ira-cefi/world-shared/NEP_input/sponge/nep_10km_damp_2dy_dist_fillnn_gaussmooth_sig_20gc.nc )
  endif

  hsmget gpfs/f6/ira-cefi/world-shared/NEP_input/sponge/clims/glorys_monthly_NEP_sponge_${fyear}_clim.nc && \
  if (! -d $workDir/INPUT/) mkdir -p $workDir/INPUT/ && \
  ln -f $hsmDir/gpfs/f6/ira-cefi/world-shared/NEP_input/sponge/clims/glorys_monthly_NEP_sponge_${fyear}_clim.nc $workDir/INPUT/.
  if ( $status != 0 ) then
    set dataFilesNotOK = ( $dataFilesNotOK /gpfs/f6/ira-cefi/world-shared/NEP_input/sponge/clims/glorys_monthly_NEP_sponge_${fyear}_clim.nc )
  endif

  hsmget gpfs/f6/ira-cefi/world-shared/NEP_input/../NEP_era5/ERA5_msl_${fyear}_padded.nc && \
  if (! -d $workDir/INPUT/) mkdir -p $workDir/INPUT/ && \
  ln -f $hsmDir/gpfs/f6/ira-cefi/world-shared/NEP_input/../NEP_era5/ERA5_msl_${fyear}_padded.nc $workDir/INPUT/.
  if ( $status != 0 ) then
    set dataFilesNotOK = ( $dataFilesNotOK /gpfs/f6/ira-cefi/world-shared/NEP_input/../NEP_era5/ERA5_msl_${fyear}_padded.nc )
  endif

  hsmget gpfs/f6/ira-cefi/world-shared/NEP_input/../NEP_era5/ERA5_t2m_${fyear}_padded.nc && \
  if (! -d $workDir/INPUT/) mkdir -p $workDir/INPUT/ && \
  ln -f $hsmDir/gpfs/f6/ira-cefi/world-shared/NEP_input/../NEP_era5/ERA5_t2m_${fyear}_padded.nc $workDir/INPUT/.
  if ( $status != 0 ) then
    set dataFilesNotOK = ( $dataFilesNotOK /gpfs/f6/ira-cefi/world-shared/NEP_input/../NEP_era5/ERA5_t2m_${fyear}_padded.nc )
  endif

  hsmget gpfs/f6/ira-cefi/world-shared/NEP_input/../NEP_era5/ERA5_sphum_${fyear}_padded.nc && \
  if (! -d $workDir/INPUT/) mkdir -p $workDir/INPUT/ && \
  ln -f $hsmDir/gpfs/f6/ira-cefi/world-shared/NEP_input/../NEP_era5/ERA5_sphum_${fyear}_padded.nc $workDir/INPUT/.
  if ( $status != 0 ) then
    set dataFilesNotOK = ( $dataFilesNotOK /gpfs/f6/ira-cefi/world-shared/NEP_input/../NEP_era5/ERA5_sphum_${fyear}_padded.nc )
  endif

  hsmget gpfs/f6/ira-cefi/world-shared/NEP_input/../NEP_era5/ERA5_strd_${fyear}_padded.nc && \
  if (! -d $workDir/INPUT/) mkdir -p $workDir/INPUT/ && \
  ln -f $hsmDir/gpfs/f6/ira-cefi/world-shared/NEP_input/../NEP_era5/ERA5_strd_${fyear}_padded.nc $workDir/INPUT/.
  if ( $status != 0 ) then
    set dataFilesNotOK = ( $dataFilesNotOK /gpfs/f6/ira-cefi/world-shared/NEP_input/../NEP_era5/ERA5_strd_${fyear}_padded.nc )
  endif

  hsmget gpfs/f6/ira-cefi/world-shared/NEP_input/../NEP_era5/ERA5_ssrd_${fyear}_padded.nc && \
  if (! -d $workDir/INPUT/) mkdir -p $workDir/INPUT/ && \
  ln -f $hsmDir/gpfs/f6/ira-cefi/world-shared/NEP_input/../NEP_era5/ERA5_ssrd_${fyear}_padded.nc $workDir/INPUT/.
  if ( $status != 0 ) then
    set dataFilesNotOK = ( $dataFilesNotOK /gpfs/f6/ira-cefi/world-shared/NEP_input/../NEP_era5/ERA5_ssrd_${fyear}_padded.nc )
  endif

  hsmget gpfs/f6/ira-cefi/world-shared/NEP_input/../NEP_era5/ERA5_lp_${fyear}_padded.nc && \
  if (! -d $workDir/INPUT/) mkdir -p $workDir/INPUT/ && \
  ln -f $hsmDir/gpfs/f6/ira-cefi/world-shared/NEP_input/../NEP_era5/ERA5_lp_${fyear}_padded.nc $workDir/INPUT/.
  if ( $status != 0 ) then
    set dataFilesNotOK = ( $dataFilesNotOK /gpfs/f6/ira-cefi/world-shared/NEP_input/../NEP_era5/ERA5_lp_${fyear}_padded.nc )
  endif

  hsmget gpfs/f6/ira-cefi/world-shared/NEP_input/../NEP_era5/ERA5_sf_${fyear}_padded.nc && \
  if (! -d $workDir/INPUT/) mkdir -p $workDir/INPUT/ && \
  ln -f $hsmDir/gpfs/f6/ira-cefi/world-shared/NEP_input/../NEP_era5/ERA5_sf_${fyear}_padded.nc $workDir/INPUT/.
  if ( $status != 0 ) then
    set dataFilesNotOK = ( $dataFilesNotOK /gpfs/f6/ira-cefi/world-shared/NEP_input/../NEP_era5/ERA5_sf_${fyear}_padded.nc )
  endif

  hsmget gpfs/f6/ira-cefi/world-shared/NEP_input/../NEP_era5/ERA5_u10_${fyear}_padded.nc && \
  if (! -d $workDir/INPUT/) mkdir -p $workDir/INPUT/ && \
  ln -f $hsmDir/gpfs/f6/ira-cefi/world-shared/NEP_input/../NEP_era5/ERA5_u10_${fyear}_padded.nc $workDir/INPUT/.
  if ( $status != 0 ) then
    set dataFilesNotOK = ( $dataFilesNotOK /gpfs/f6/ira-cefi/world-shared/NEP_input/../NEP_era5/ERA5_u10_${fyear}_padded.nc )
  endif

  hsmget gpfs/f6/ira-cefi/world-shared/NEP_input/../NEP_era5/ERA5_v10_${fyear}_padded.nc && \
  if (! -d $workDir/INPUT/) mkdir -p $workDir/INPUT/ && \
  ln -f $hsmDir/gpfs/f6/ira-cefi/world-shared/NEP_input/../NEP_era5/ERA5_v10_${fyear}_padded.nc $workDir/INPUT/.
  if ( $status != 0 ) then
    set dataFilesNotOK = ( $dataFilesNotOK /gpfs/f6/ira-cefi/world-shared/NEP_input/../NEP_era5/ERA5_v10_${fyear}_padded.nc )
  endif

  hsmget gpfs/f6/ira-cefi/world-shared/NEP_input/runoff/glofas_v4/glofas_v4_hill_dis_runoff_${fyear}.nc && \
  if (! -d $workDir/INPUT/) mkdir -p $workDir/INPUT/ && \
  ln -f $hsmDir/gpfs/f6/ira-cefi/world-shared/NEP_input/runoff/glofas_v4/glofas_v4_hill_dis_runoff_${fyear}.nc $workDir/INPUT/.
  if ( $status != 0 ) then
    set dataFilesNotOK = ( $dataFilesNotOK /gpfs/f6/ira-cefi/world-shared/NEP_input/runoff/glofas_v4/glofas_v4_hill_dis_runoff_${fyear}.nc )
  endif

  hsmget gpfs/f6/ira-cefi/world-shared/NEP_input/opacity/seawifs-clim-1997-2010.nep.nc && \
  if (! -d $workDir/INPUT/) mkdir -p $workDir/INPUT/ && \
  ln -f $hsmDir/gpfs/f6/ira-cefi/world-shared/NEP_input/opacity/seawifs-clim-1997-2010.nep.nc $workDir/INPUT/.
  if ( $status != 0 ) then
    set dataFilesNotOK = ( $dataFilesNotOK /gpfs/f6/ira-cefi/world-shared/NEP_input/opacity/seawifs-clim-1997-2010.nep.nc )
  endif

  hsmget gpfs/f6/ira-cefi/world-shared/global/esm4_deposition/esm4_drydust_climo_1993-2014.nc && \
  if (! -d $workDir/INPUT/) mkdir -p $workDir/INPUT/ && \
  ln -f $hsmDir/gpfs/f6/ira-cefi/world-shared/global/esm4_deposition/esm4_drydust_climo_1993-2014.nc $workDir/INPUT/.
  if ( $status != 0 ) then
    set dataFilesNotOK = ( $dataFilesNotOK /gpfs/f6/ira-cefi/world-shared/global/esm4_deposition/esm4_drydust_climo_1993-2014.nc )
  endif

  hsmget gpfs/f6/ira-cefi/world-shared/global/esm4_deposition/esm4_wetdust_climo_1993-2014.nc && \
  if (! -d $workDir/INPUT/) mkdir -p $workDir/INPUT/ && \
  ln -f $hsmDir/gpfs/f6/ira-cefi/world-shared/global/esm4_deposition/esm4_wetdust_climo_1993-2014.nc $workDir/INPUT/.
  if ( $status != 0 ) then
    set dataFilesNotOK = ( $dataFilesNotOK /gpfs/f6/ira-cefi/world-shared/global/esm4_deposition/esm4_wetdust_climo_1993-2014.nc )
  endif

  hsmget gpfs/f6/ira-cefi/world-shared/global/esm4_deposition/esm4_dryfe_climo_1993-2014.nc && \
  if (! -d $workDir/INPUT/) mkdir -p $workDir/INPUT/ && \
  ln -f $hsmDir/gpfs/f6/ira-cefi/world-shared/global/esm4_deposition/esm4_dryfe_climo_1993-2014.nc $workDir/INPUT/.
  if ( $status != 0 ) then
    set dataFilesNotOK = ( $dataFilesNotOK /gpfs/f6/ira-cefi/world-shared/global/esm4_deposition/esm4_dryfe_climo_1993-2014.nc )
  endif

  hsmget gpfs/f6/ira-cefi/world-shared/global/esm4_deposition/esm4_wetfe_climo_1993-2014.nc && \
  if (! -d $workDir/INPUT/) mkdir -p $workDir/INPUT/ && \
  ln -f $hsmDir/gpfs/f6/ira-cefi/world-shared/global/esm4_deposition/esm4_wetfe_climo_1993-2014.nc $workDir/INPUT/.
  if ( $status != 0 ) then
    set dataFilesNotOK = ( $dataFilesNotOK /gpfs/f6/ira-cefi/world-shared/global/esm4_deposition/esm4_wetfe_climo_1993-2014.nc )
  endif

  hsmget gpfs/f6/ira-cefi/world-shared/global/esm4_deposition/esm4_drynh4_climo_1993-2014.nc && \
  if (! -d $workDir/INPUT/) mkdir -p $workDir/INPUT/ && \
  ln -f $hsmDir/gpfs/f6/ira-cefi/world-shared/global/esm4_deposition/esm4_drynh4_climo_1993-2014.nc $workDir/INPUT/.
  if ( $status != 0 ) then
    set dataFilesNotOK = ( $dataFilesNotOK /gpfs/f6/ira-cefi/world-shared/global/esm4_deposition/esm4_drynh4_climo_1993-2014.nc )
  endif

  hsmget gpfs/f6/ira-cefi/world-shared/global/esm4_deposition/esm4_wetnh4_climo_1993-2014.nc && \
  if (! -d $workDir/INPUT/) mkdir -p $workDir/INPUT/ && \
  ln -f $hsmDir/gpfs/f6/ira-cefi/world-shared/global/esm4_deposition/esm4_wetnh4_climo_1993-2014.nc $workDir/INPUT/.
  if ( $status != 0 ) then
    set dataFilesNotOK = ( $dataFilesNotOK /gpfs/f6/ira-cefi/world-shared/global/esm4_deposition/esm4_wetnh4_climo_1993-2014.nc )
  endif

  hsmget gpfs/f6/ira-cefi/world-shared/global/esm4_deposition/esm4_drynh3_climo_1993-2014.nc && \
  if (! -d $workDir/INPUT/) mkdir -p $workDir/INPUT/ && \
  ln -f $hsmDir/gpfs/f6/ira-cefi/world-shared/global/esm4_deposition/esm4_drynh3_climo_1993-2014.nc $workDir/INPUT/.
  if ( $status != 0 ) then
    set dataFilesNotOK = ( $dataFilesNotOK /gpfs/f6/ira-cefi/world-shared/global/esm4_deposition/esm4_drynh3_climo_1993-2014.nc )
  endif

  hsmget gpfs/f6/ira-cefi/world-shared/global/esm4_deposition/esm4_wetnh3_climo_1993-2014.nc && \
  if (! -d $workDir/INPUT/) mkdir -p $workDir/INPUT/ && \
  ln -f $hsmDir/gpfs/f6/ira-cefi/world-shared/global/esm4_deposition/esm4_wetnh3_climo_1993-2014.nc $workDir/INPUT/.
  if ( $status != 0 ) then
    set dataFilesNotOK = ( $dataFilesNotOK /gpfs/f6/ira-cefi/world-shared/global/esm4_deposition/esm4_wetnh3_climo_1993-2014.nc )
  endif

  hsmget gpfs/f6/ira-cefi/world-shared/global/esm4_deposition/esm4_wetnoy_climo_1993-2014.nc && \
  if (! -d $workDir/INPUT/) mkdir -p $workDir/INPUT/ && \
  ln -f $hsmDir/gpfs/f6/ira-cefi/world-shared/global/esm4_deposition/esm4_wetnoy_climo_1993-2014.nc $workDir/INPUT/.
  if ( $status != 0 ) then
    set dataFilesNotOK = ( $dataFilesNotOK /gpfs/f6/ira-cefi/world-shared/global/esm4_deposition/esm4_wetnoy_climo_1993-2014.nc )
  endif

  hsmget gpfs/f6/ira-cefi/world-shared/global/esm4_deposition/esm4_drynoy_climo_1993-2014.nc && \
  if (! -d $workDir/INPUT/) mkdir -p $workDir/INPUT/ && \
  ln -f $hsmDir/gpfs/f6/ira-cefi/world-shared/global/esm4_deposition/esm4_drynoy_climo_1993-2014.nc $workDir/INPUT/.
  if ( $status != 0 ) then
    set dataFilesNotOK = ( $dataFilesNotOK /gpfs/f6/ira-cefi/world-shared/global/esm4_deposition/esm4_drynoy_climo_1993-2014.nc )
  endif

  hsmget gpfs/f6/ira-cefi/world-shared/global/co2/mole_fraction_of_co2_extended_ssp245.nc && \
  if (! -d $workDir/INPUT/) mkdir -p $workDir/INPUT/ && \
  ln -f $hsmDir/gpfs/f6/ira-cefi/world-shared/global/co2/mole_fraction_of_co2_extended_ssp245.nc $workDir/INPUT/.
  if ( $status != 0 ) then
    set dataFilesNotOK = ( $dataFilesNotOK /gpfs/f6/ira-cefi/world-shared/global/co2/mole_fraction_of_co2_extended_ssp245.nc )
  endif

  hsmget gpfs/f6/ira-cefi/world-shared/NEP_input/runoff/RiverNutrients_Combined_Q100_NEP10k.nc && \
  if (! -d $workDir/INPUT/) mkdir -p $workDir/INPUT/ && \
  ln -f $hsmDir/gpfs/f6/ira-cefi/world-shared/NEP_input/runoff/RiverNutrients_Combined_Q100_NEP10k.nc $workDir/INPUT/.
  if ( $status != 0 ) then
    set dataFilesNotOK = ( $dataFilesNotOK /gpfs/f6/ira-cefi/world-shared/NEP_input/runoff/RiverNutrients_Combined_Q100_NEP10k.nc )
  endif

  hsmget gpfs/f6/ira-cefi/world-shared/NEP_input/global_input/depflux_total.mean.1860.nc && \
  if (! -d $workDir/INPUT/) mkdir -p $workDir/INPUT/ && \
  ln -f $hsmDir/gpfs/f6/ira-cefi/world-shared/NEP_input/global_input/depflux_total.mean.1860.nc $workDir/INPUT/.
  if ( $status != 0 ) then
    set dataFilesNotOK = ( $dataFilesNotOK /gpfs/f6/ira-cefi/world-shared/NEP_input/global_input/depflux_total.mean.1860.nc )
  endif

  hsmget gpfs/f6/ira-cefi/world-shared/NEP_input/global_input/Mineral_Flux_AM4.nc && \
  if (! -d $workDir/INPUT/) mkdir -p $workDir/INPUT/ && \
  ln -f $hsmDir/gpfs/f6/ira-cefi/world-shared/NEP_input/global_input/Mineral_Flux_AM4.nc $workDir/INPUT/.
  if ( $status != 0 ) then
    set dataFilesNotOK = ( $dataFilesNotOK /gpfs/f6/ira-cefi/world-shared/NEP_input/global_input/Mineral_Flux_AM4.nc )
  endif

  hsmget gpfs/f6/ira-cefi/scratch/Liz.Drenkard/mom6_configs/NEP/NEP_10km_prod/SIS_input && \
  if (! -d $workDir/INPUT/) mkdir -p $workDir/INPUT/ && \
  ln -f $hsmDir/gpfs/f6/ira-cefi/scratch/Liz.Drenkard/mom6_configs/NEP/NEP_10km_prod/SIS_input $workDir/INPUT/.
  if ( $status != 0 ) then
    set dataFilesNotOK = ( $dataFilesNotOK /gpfs/f6/ira-cefi/scratch/Liz.Drenkard/mom6_configs/NEP/NEP_10km_prod/SIS_input )
  endif



if ( $#dataFilesNotOK > 0 ) then
   if ( $echoOn ) unset echo
   foreach dataFile ( $dataFilesNotOK )
      echo "*ERROR*: A problem with the data file: $dataFile"
   end
   echo "*ERROR*: Failed to copy data files"
   if ( $echoOn ) set echo
   exit 1
endif

@ gridSpecStatus = 0

if ( ( $gridSpec:e == 'cpio' || $gridSpec:e == 'tar' ) && $gridSpec:r:e == 'nc' ) then
   hsmget $gridSpec:r:r:s+/++/\* && \
   find $hsmDir$gridSpec:r:r -maxdepth 1 -type f | xargs ln -f -t $workDir/INPUT
   @ gridSpecStatus = $status
else if ( ( $gridSpec:e == 'cpio' || $gridSpec:e == 'tar' ) && $gridSpec:r:e != 'nc' ) then
   hsmget $gridSpec:r:s+/++/\* && \
   find $hsmDir$gridSpec:r -maxdepth 1 -type f | xargs ln -f -t $workDir/INPUT
   @ gridSpecStatus = $status
else if ( $gridSpec:e == 'nc' ) then
   hsmget $gridSpec:s+/++ && \
   ln -f $hsmDir/$gridSpec:s+/++ $workDir/INPUT/grid_spec.nc
   @ gridSpecStatus = $status
else if ( $gridSpec != "" && -d "$gridSpec" ) then
   hsmget $gridSpec:s+/++/\* && \
   find $hsmDir$gridSpec -maxdepth 1 -type f | xargs ln -f -t $workDir/INPUT
   @ gridSpecStatus = $status
else if ( $gridSpec != "" && -f "$gridSpec" ) then
   hsmget $gridSpec:s+/++ && \
   ln -f $hsmDir/$gridSpec:s+/++ $workDir/INPUT/grid_spec.nc
   @ gridSpecStatus = $status
endif

if ( $gridSpecStatus ) then
   if ( $echoOn ) unset echo
   echo "*ERROR*: Failed to copy grid specification"
   if ( $echoOn ) set echo
   exit 1
endif

unset gridSpecStatus

@ initCondStatus = 0

if ( ( $initCond:e == 'cpio' || $initCond:e == 'tar' ) && $initCond:r:e == 'nc' ) then
   hsmget $initCond:r:r:s+/++/\* && \
   find $hsmDir$initCond:r:r -maxdepth 1 -type f | xargs ln -f -t $workDir/INPUT
   @ initCondStatus = $status
else if ( ( $initCond:e == 'cpio' || $initCond:e == 'tar' ) && $initCond:r:e != 'nc' ) then
   hsmget $initCond:r:s+/++/\* && \
   find $hsmDir$initCond:r -maxdepth 1 -type f | xargs ln -f -t $workDir/INPUT
   @ initCondStatus = $status
else if ( $initCond:e == 'nc' ) then
   hsmget $initCond:s+/++ && \
   ln -f $hsmDir/$initCond:s+/++ $workDir/INPUT/.
   @ initCondStatus = $status
else if ( $initCond != "" && -d "$initCond" ) then
   hsmget $initCond:s+/++/\* && \
   find $hsmDir$initCond -maxdepth 1 -type f | xargs ln -f -t $workDir/INPUT
   @ initCondStatus = $status
else if ( $initCond != "" && -f "$initCond" ) then
   hsmget $initCond:s+/++ && \
   ln -f $hsmDir/$initCond:s+/++ $workDir/INPUT/.
   @ initCondStatus = $status
endif

if ( $initCondStatus ) then
   if ( $echoOn ) unset echo
   echo "*ERROR*: Failed to copy initial conditions"
   if ( $echoOn ) set echo
   exit 1
endif

unset initCondStatus

hsmget $executable:s+/++



cd $workDir

if ( $echoOn ) unset echo
ls -l INPUT/*
if ( $echoOn ) set echo

ln -f $ptmpDir$executable . || cp -pf $ptmpDir$executable .

if ( $status == 0 ) then
   if ( $echoOn ) unset echo
   echo "<NOTE> : Using the executable '$ptmpDir$executable'"
   if ( $echoOn ) set echo
else
   if ( $echoOn ) unset echo
   echo "*ERROR*: Failed to copy the executable"
   if ( $echoOn ) set echo
   exit 1
endif

cat >> diag_table <<EOF
NEP10k_202507_physics_bgc
1993 1 1 0 0 0
#"ocean_hour_snap", 1, "hours",  1, "hours", "time"
#"ocean_model",   "ssh",      "ssh",         "ocean_hour_snap", "all", "none", "none", 2
#"ocean_model",   "zos",      "zos",         "ocean_hour_snap", "all", "none", "none", 2
#"ocean_model",   "SSU",      "ssu",         "ocean_hour_snap", "all", "none", "none", 2
#"ocean_model",   "SSV",      "ssv",         "ocean_hour_snap", "all", "none", "none", 2
      #=============================================================================================================================
# OBGC/COBALT DIAG Table (CAS, 1/17/2018)
#==========================================================================================
#==========================================================================================
# Proposed ESM4 production diagnostics (CAS, 1/11/18)
#==========================================================================================
"ocean_cobalt_sfc",             1, "months", 1, "days", "time",
"ocean_cobalt_btm",             1, "months", 1, "days", "time",
"ocean_cobalt_tracers_int",     1, "months", 1, "days", "time",
"ocean_cobalt_fluxes_int",      1, "months", 1, "days", "time",
"ocean_cobalt_fdet_100",        1, "months", 1, "days", "time",
"ocean_cobalt_tracers_month_z", 1, "months", 1, "days", "time",
"ocean_cobalt_tracers_instant",12, "months", 1, "days", "time",
"ocean_cobalt_daily_2d",          24, "hours",  1, "days", "time",
#
#======================
# GENERIC OCEAN COBALT DIAGNOSTICS
#======================
#
# "generic_cobalt","mld03",       "mld03",       "ocean_cobalt_daily_2d","all","mean","none",2
# "generic_cobalt","sfc_chl",       "sfc_chl",       "ocean_cobalt_daily_2d","all","mean","none",2
# "generic_cobalt","sfc_chl_lgp",   "sfc_chl_lgp",   "ocean_cobalt_daily_2d","all","mean","none",2
# "generic_cobalt","sfc_chl_mdp",   "sfc_chl_mdp",   "ocean_cobalt_daily_2d","all","mean","none",2
# "generic_cobalt","sfc_chl_smp",   "sfc_chl_smp",   "ocean_cobalt_daily_2d","all","mean","none",2
# "generic_cobalt","sfc_chl_di",    "sfc_chl_di",    "ocean_cobalt_daily_2d","all","mean","none",2
"generic_cobalt", "phos",             "phos",             "ocean_cobalt_daily_2d","all","mean","none",2
"generic_cobalt", "no3os",            "no3os",            "ocean_cobalt_daily_2d","all","mean","none",2
"generic_cobalt", "pco2surf",         "pco2surf",         "ocean_cobalt_daily_2d","all","mean","none",2
"generic_cobalt", "mesozoo_200",      "mesozoo_200",      "ocean_cobalt_daily_2d","all","mean","none",2
"generic_cobalt", "btm_o2",           "btm_o2",           "ocean_cobalt_daily_2d","all","mean","none",2
"generic_cobalt", "btm_co3_sol_arag", "btm_co3_sol_arag", "ocean_cobalt_daily_2d","all","mean","none",2
"generic_cobalt", "btm_co3_sol_calc", "btm_co3_sol_calc", "ocean_cobalt_daily_2d","all","mean","none",2
"generic_cobalt", "btm_co3_ion",      "btm_co3_ion",      "ocean_cobalt_daily_2d","all","mean","none",2
"generic_cobalt", "btm_htotal",       "btm_htotal",       "ocean_cobalt_daily_2d","all","mean","none",2
#===================
# Generic COBALT surface fields:
#==================
 "generic_cobalt","dic_csurf",         "dic_csurf",        "ocean_cobalt_sfc","all","mean","none",2
 "generic_cobalt","dic_deltap",        "dic_deltap",       "ocean_cobalt_sfc","all","mean","none",2
 "generic_cobalt","dic_kw",            "dic_kw",           "ocean_cobalt_sfc","all","mean","none",2
 "generic_cobalt","dic_sc_no",         "dic_sc_no",        "ocean_cobalt_sfc","all","mean","none",2
 "generic_cobalt","pco2surf",          "pco2surf",         "ocean_cobalt_sfc","all","mean","none",2
 "generic_cobalt","o2_alpha",          "o2_alpha",         "ocean_cobalt_sfc","all","mean","none",2
 "generic_cobalt","o2_csurf",          "o2_csurf",         "ocean_cobalt_sfc","all","mean","none",2
 "generic_cobalt","o2_deltap",         "o2_deltap",        "ocean_cobalt_sfc","all","mean","none",2
 "generic_cobalt","o2_kw",             "o2_kw",            "ocean_cobalt_sfc","all","mean","none",2
 "generic_cobalt","o2_sc_no",          "o2_sc_no",         "ocean_cobalt_sfc","all","mean","none",2
 "generic_cobalt","dic_stf_gas",       "dic_stf_gas",      "ocean_cobalt_sfc","all","mean","none",2
 "generic_cobalt","o2_stf_gas",        "o2_stf_gas",       "ocean_cobalt_sfc","all","mean","none",2
 "generic_cobalt","dep_dry_fed",       "dep_dry_fed",      "ocean_cobalt_sfc","all","mean","none",2
 "generic_cobalt","dep_dry_nh4",       "dep_dry_nh4",      "ocean_cobalt_sfc","all","mean","none",2
 "generic_cobalt","dep_dry_no3",       "dep_dry_no3",      "ocean_cobalt_sfc","all","mean","none",2
 "generic_cobalt","dep_dry_po4",       "dep_dry_po4",      "ocean_cobalt_sfc","all","mean","none",2
 "generic_cobalt","dep_dry_lith",      "dep_dry_lith",     "ocean_cobalt_sfc","all","mean","none",2
 "generic_cobalt","dep_wet_fed",       "dep_wet_fed",      "ocean_cobalt_sfc","all","mean","none",2
 "generic_cobalt","dep_wet_nh4",       "dep_wet_nh4",      "ocean_cobalt_sfc","all","mean","none",2
 "generic_cobalt","dep_wet_no3",       "dep_wet_no3",      "ocean_cobalt_sfc","all","mean","none",2
 # no wet dep of po4
 #"generic_cobalt","dep_wet_po4",       "dep_wet_po4",      "ocean_cobalt_sfc","all","mean","none",2
 "generic_cobalt","dep_wet_lith",      "dep_wet_lith",     "ocean_cobalt_sfc","all","mean","none",2
 "generic_cobalt","runoff_flux_alk",   "runoff_flux_alk",  "ocean_cobalt_sfc","all","mean","none",2
 "generic_cobalt","runoff_flux_dic",   "runoff_flux_dic",  "ocean_cobalt_sfc","all","mean","none",2
 "generic_cobalt","runoff_flux_fed",   "runoff_flux_fed",  "ocean_cobalt_sfc","all","mean","none",2
 "generic_cobalt","runoff_flux_lith",  "runoff_flux_lith", "ocean_cobalt_sfc","all","mean","none",2
 "generic_cobalt","runoff_flux_no3",   "runoff_flux_no3",  "ocean_cobalt_sfc","all","mean","none",2
 "generic_cobalt","runoff_flux_ldon",  "runoff_flux_ldon", "ocean_cobalt_sfc","all","mean","none",2
 "generic_cobalt","runoff_flux_sldon", "runoff_flux_sldon","ocean_cobalt_sfc","all","mean","none",2
 "generic_cobalt","runoff_flux_srdon", "runoff_flux_srdon","ocean_cobalt_sfc","all","mean","none",2
 "generic_cobalt","runoff_flux_ndet",  "runoff_flux_ndet", "ocean_cobalt_sfc","all","mean","none",2
 "generic_cobalt","runoff_flux_pdet",  "runoff_flux_pdet", "ocean_cobalt_sfc","all","mean","none",2
 "generic_cobalt","runoff_flux_po4",   "runoff_flux_po4",  "ocean_cobalt_sfc","all","mean","none",2
 "generic_cobalt","runoff_flux_ldop",  "runoff_flux_ldop", "ocean_cobalt_sfc","all","mean","none",2
 "generic_cobalt","runoff_flux_sldop", "runoff_flux_sldop","ocean_cobalt_sfc","all","mean","none",2
 "generic_cobalt","runoff_flux_srdop", "runoff_flux_srdop","ocean_cobalt_sfc","all","mean","none",2
 "generic_cobalt","sfc_def_fe_di",     "sfc_def_fe_di",    "ocean_cobalt_sfc","all","mean","none",2
 "generic_cobalt","sfc_def_fe_lgp",    "sfc_def_fe_lgp",   "ocean_cobalt_sfc","all","mean","none",2
 "generic_cobalt","sfc_def_fe_mdp",    "sfc_def_fe_mdp",   "ocean_cobalt_sfc","all","mean","none",2
 "generic_cobalt","sfc_def_fe_smp",    "sfc_def_fe_smp",   "ocean_cobalt_sfc","all","mean","none",2
 "generic_cobalt","sfc_felim_di",      "sfc_felim_di",     "ocean_cobalt_sfc","all","mean","none",2
 "generic_cobalt","sfc_felim_lgp",     "sfc_felim_lgp",    "ocean_cobalt_sfc","all","mean","none",2
 "generic_cobalt","sfc_felim_mdp",     "sfc_felim_mdp",    "ocean_cobalt_sfc","all","mean","none",2
 "generic_cobalt","sfc_felim_smp",     "sfc_felim_smp",    "ocean_cobalt_sfc","all","mean","none",2
 "generic_cobalt","sfc_irrlim_di",     "sfc_irrlim_di",    "ocean_cobalt_sfc","all","mean","none",2
 "generic_cobalt","sfc_irrlim_lgp",    "sfc_irrlim_lgp",   "ocean_cobalt_sfc","all","mean","none",2
 "generic_cobalt","sfc_irrlim_mdp",    "sfc_irrlim_mdp",   "ocean_cobalt_sfc","all","mean","none",2
 "generic_cobalt","sfc_irrlim_smp",    "sfc_irrlim_smp",   "ocean_cobalt_sfc","all","mean","none",2
 "generic_cobalt","sfc_theta_di",      "sfc_theta_di",     "ocean_cobalt_sfc","all","mean","none",2
 "generic_cobalt","sfc_theta_lgp",     "sfc_theta_lgp",    "ocean_cobalt_sfc","all","mean","none",2
 "generic_cobalt","sfc_theta_mdp",     "sfc_theta_mdp",    "ocean_cobalt_sfc","all","mean","none",2
 "generic_cobalt","sfc_theta_smp",     "sfc_theta_smp",    "ocean_cobalt_sfc","all","mean","none",2
 "generic_cobalt","sfc_mu_di",         "sfc_mu_di",        "ocean_cobalt_sfc","all","mean","none",2
 "generic_cobalt","sfc_mu_lgp",        "sfc_mu_lgp",       "ocean_cobalt_sfc","all","mean","none",2
 "generic_cobalt","sfc_mu_mdp",        "sfc_mu_mdp",       "ocean_cobalt_sfc","all","mean","none",2
 "generic_cobalt","sfc_mu_smp",        "sfc_mu_smp",       "ocean_cobalt_sfc","all","mean","none",2
 "generic_cobalt","sfc_nh4lim_lgp",    "sfc_nh4lim_lgp",   "ocean_cobalt_sfc","all","mean","none",2
 "generic_cobalt","sfc_nh4lim_mdp",    "sfc_nh4lim_mdp",   "ocean_cobalt_sfc","all","mean","none",2
 "generic_cobalt","sfc_nh4lim_smp",    "sfc_nh4lim_smp",   "ocean_cobalt_sfc","all","mean","none",2
 "generic_cobalt","sfc_no3lim_lgp",    "sfc_no3lim_lgp",   "ocean_cobalt_sfc","all","mean","none",2
 "generic_cobalt","sfc_no3lim_mdp",    "sfc_no3lim_mdp",   "ocean_cobalt_sfc","all","mean","none",2
 "generic_cobalt","sfc_no3lim_smp",    "sfc_no3lim_smp",   "ocean_cobalt_sfc","all","mean","none",2
 "generic_cobalt","sfc_po4lim_di",     "sfc_po4lim_di",    "ocean_cobalt_sfc","all","mean","none",2
 "generic_cobalt","sfc_po4lim_lgp",    "sfc_po4lim_lgp",   "ocean_cobalt_sfc","all","mean","none",2
 "generic_cobalt","sfc_po4lim_mdp",    "sfc_po4lim_mdp",   "ocean_cobalt_sfc","all","mean","none",2
 "generic_cobalt","sfc_po4lim_smp",    "sfc_po4lim_smp",   "ocean_cobalt_sfc","all","mean","none",2
 "generic_cobalt","sfc_q_fe_2_n_di",   "sfc_q_fe_2_n_di",  "ocean_cobalt_sfc","all","mean","none",2
 "generic_cobalt","sfc_q_fe_2_n_lgp",  "sfc_q_fe_2_n_lgp", "ocean_cobalt_sfc","all","mean","none",2
 "generic_cobalt","sfc_q_fe_2_n_mdp",  "sfc_q_fe_2_n_mdp", "ocean_cobalt_sfc","all","mean","none",2
 "generic_cobalt","sfc_q_fe_2_n_smp",  "sfc_q_fe_2_n_smp", "ocean_cobalt_sfc","all","mean","none",2
# "generic_cobalt","pka_nh3",           "pka_nh3",          "ocean_cobalt_sfc","all","mean","none",2
 "generic_cobalt","nh4_stf",           "nh4_stf",          "ocean_cobalt_sfc","all","mean","none",2
# "generic_cobalt","nh4_stf_gas",       "nh4_stf_gas",      "ocean_cobalt_sfc","all","mean","none",2
# "generic_cobalt","nh4_alpha",         "nh4_alpha",        "ocean_cobalt_sfc","all","mean","none",2
# "generic_cobalt","nh4_csurf",         "nh4_csurf",        "ocean_cobalt_sfc","all","mean","none",2
# "generic_cobalt","nh4_deltap",        "nh4_deltap",       "ocean_cobalt_sfc","all","mean","none",2
# "generic_cobalt","nh4_kw",            "nh4_kw",           "ocean_cobalt_sfc","all","mean","none",2
# "generic_cobalt","nh4_sc_no",         "nh4_sc_no",        "ocean_cobalt_sfc","all","mean","none",2
# "generic_cobalt","pnh3surf",          "pnh3surf",         "ocean_cobalt_sfc","all","mean","none",2
 "generic_cobalt","mld03",             "mld03",            "ocean_cobalt_sfc","all","mean","none",2
# "ocean_model",   "h_ML",              "h_ML",             "ocean_cobalt_sfc","all","mean","none",2
# "ocean_model",   "ePBL_h_ML",         "ePBL_h_ML",        "ocean_cobalt_sfc","all","mean","none",2
# "ocean_model",   "mlotst",            "mlotst",           "ocean_cobalt_sfc","all","mean","none",2
 "generic_cobalt_z","irr_mem_sfc",        "irr_mem_sfc",  "ocean_cobalt_tracers_month_z","all","mean","none",2
 "generic_cobalt","sfc_no3",  "sfc_no3", "ocean_cobalt_sfc","all","mean","none",2
 "generic_cobalt","sfc_po4",  "sfc_po4", "ocean_cobalt_sfc","all","mean","none",2
 "generic_cobalt","sfc_sio4",  "sfc_sio4", "ocean_cobalt_sfc","all","mean","none",2
 "generic_cobalt","sfc_co3_sol_arag", "sfc_co3_sol_arag","ocean_cobalt_sfc","all","mean","none",2
 "generic_cobalt","sfc_co3_sol_calc", "sfc_co3_sol_calc","ocean_cobalt_sfc","all","mean","none",2
 "generic_cobalt","sfc_co3_ion",      "sfc_co3_ion",     "ocean_cobalt_sfc","all","mean","none",2
#===================
# Generic COBALT bottom fields:
#==================
 "generic_cobalt","btm_temp",         "btm_temp",        "ocean_cobalt_btm","all","mean","none",2
 "generic_cobalt","btm_o2",           "btm_o2",          "ocean_cobalt_btm","all","mean","none",2
 "generic_cobalt","ffedet_btm",       "ffedet_btm",      "ocean_cobalt_btm","all","mean","none",2
 "generic_cobalt","ffedi_btm",        "ffedi_btm",       "ocean_cobalt_btm","all","mean","none",2
 "generic_cobalt","ffetot_btm",        "ffetot_btm",       "ocean_cobalt_btm","all","mean","none",2
 "generic_cobalt","ffemd_btm",        "ffemd_btm",       "ocean_cobalt_btm","all","mean","none",2
 "generic_cobalt","ffelg_btm",        "ffelg_btm",       "ocean_cobalt_btm","all","mean","none",2
 "generic_cobalt","ffe_sed",          "ffe_sed",         "ocean_cobalt_btm","all","mean","none",2
# "generic_cobalt","ffe_geotherm",     "ffe_geotherm",    "ocean_cobalt_btm","all","mean","none",2
 "generic_cobalt","flithdet_btm",     "flithdet_btm",    "ocean_cobalt_btm","all","mean","none",2
 "generic_cobalt","fndet_btm",        "fndet_btm",       "ocean_cobalt_btm","all","mean","none",2
 "generic_cobalt","fndi_btm",         "fndi_btm",        "ocean_cobalt_btm","all","mean","none",2
 "generic_cobalt","fntot_btm",         "fntot_btm",        "ocean_cobalt_btm","all","mean","none",2
 "generic_cobalt","fnmd_btm",         "fnmd_btm",        "ocean_cobalt_btm","all","mean","none",2
 "generic_cobalt","fnlg_btm",         "fnlg_btm",        "ocean_cobalt_btm","all","mean","none",2
 "generic_cobalt","fpdet_btm",        "fpdet_btm",       "ocean_cobalt_btm","all","mean","none",2
 "generic_cobalt","fpdi_btm",         "fpdi_btm",        "ocean_cobalt_btm","all","mean","none",2
 "generic_cobalt","fptot_btm",         "fptot_btm",        "ocean_cobalt_btm","all","mean","none",2
 "generic_cobalt","fpmd_btm",         "fpmd_btm",        "ocean_cobalt_btm","all","mean","none",2
 "generic_cobalt","fplg_btm",         "fplg_btm",        "ocean_cobalt_btm","all","mean","none",2
 "generic_cobalt","fsidet_btm",       "fsidet_btm",      "ocean_cobalt_btm","all","mean","none",2
 "generic_cobalt","fsimd_btm",        "fsimd_btm",       "ocean_cobalt_btm","all","mean","none",2
 "generic_cobalt","fsilg_btm",        "fsilg_btm",       "ocean_cobalt_btm","all","mean","none",2
 "generic_cobalt","fcadet_arag_btm",  "fcadet_arag_btm", "ocean_cobalt_btm","all","mean","none",2
 "generic_cobalt","fcadet_calc_btm",  "fcadet_calc_btm", "ocean_cobalt_btm","all","mean","none",2
 "generic_cobalt","fcased_burial",    "fcased_burial",   "ocean_cobalt_btm","all","mean","none",2
 "generic_cobalt","fcased_redis",     "fcased_redis",    "ocean_cobalt_btm","all","mean","none",2
 "generic_cobalt","fnfeso4red_sed",   "fnfeso4red_sed",  "ocean_cobalt_btm","all","mean","none",2
 "generic_cobalt","fno3denit_sed",    "fno3denit_sed",   "ocean_cobalt_btm","all","mean","none",2
 "generic_cobalt","fnoxic_sed",       "fnoxic_sed",      "ocean_cobalt_btm","all","mean","none",2
# "generic_cobalt","fndet_burial",     "fndet_burial",    "ocean_cobalt_btm","all","mean","none",2
# "generic_cobalt","fpdet_burial",     "fpdet_burial",    "ocean_cobalt_btm","all","mean","none",2
 "generic_cobalt","cased_2d",         "cased",           "ocean_cobalt_btm","all","mean","none",2
 "generic_cobalt","btm_co3_sol_arag", "btm_co3_sol_arag","ocean_cobalt_btm","all","mean","none",2
 "generic_cobalt","btm_co3_sol_calc", "btm_co3_sol_calc","ocean_cobalt_btm","all","mean","none",2
 "generic_cobalt","btm_co3_ion",      "btm_co3_ion",     "ocean_cobalt_btm","all","mean","none",2
 "generic_cobalt","btm_htotal",       "btm_htotal",      "ocean_cobalt_btm","all","mean","none",2
 "generic_cobalt","fcased_redis_surfresp","fcased_redis_surfresp","ocean_cobalt_btm","all","mean","none",2
 "generic_cobalt","cased_redis_coef",     "cased_redis_coef",     "ocean_cobalt_btm","all","mean","none",2
 "generic_cobalt","cased_redis_delz",     "cased_redis_delz",     "ocean_cobalt_btm","all","mean","none",2
#======================
# Generic COBALT downward fluxes at 100 meters
#======================
 "generic_cobalt","fndet_100",        "fndet_100",        "ocean_cobalt_fdet_100","all","mean","none",2
 "generic_cobalt","fntot_100",        "fntot_100",        "ocean_cobalt_fdet_100","all","mean","none",2
 "generic_cobalt","fpdet_100",        "fpdet_100",        "ocean_cobalt_fdet_100","all","mean","none",2
 "generic_cobalt","fptot_100",        "fptot_100",        "ocean_cobalt_fdet_100","all","mean","none",2
 "generic_cobalt","ffedet_100",       "ffedet_100",       "ocean_cobalt_fdet_100","all","mean","none",2
 "generic_cobalt","fsidet_100",       "fsidet_100",       "ocean_cobalt_fdet_100","all","mean","none",2
 "generic_cobalt","fcadet_calc_100",  "fcadet_calc_100",  "ocean_cobalt_fdet_100","all","mean","none",2
 "generic_cobalt","fcadet_arag_100",  "fcadet_arag_100",  "ocean_cobalt_fdet_100","all","mean","none",2
 "generic_cobalt","flithdet_100",     "flithdet_100",     "ocean_cobalt_fdet_100","all","mean","none",2
#=======================
# Generic COBALT integrated tracer variables
#=======================
 "generic_cobalt","nsmp_100",         "nsmp_100",        "ocean_cobalt_tracers_int","all","mean","none",2
 "generic_cobalt","nmdp_100",         "nmdp_100",        "ocean_cobalt_tracers_int","all","mean","none",2
 "generic_cobalt","nlgp_100",         "nlgp_100",        "ocean_cobalt_tracers_int","all","mean","none",2
 "generic_cobalt","ndi_100",          "ndi_100",         "ocean_cobalt_tracers_int","all","mean","none",2
 "generic_cobalt","silgp_100",        "silgp_100",       "ocean_cobalt_tracers_int","all","mean","none",2
 "generic_cobalt","simdp_100",        "simdp_100",       "ocean_cobalt_tracers_int","all","mean","none",2
 "generic_cobalt","nsmz_100",         "nsmz_100",        "ocean_cobalt_tracers_int","all","mean","none",2
 "generic_cobalt","nmdz_100",         "nmdz_100",        "ocean_cobalt_tracers_int","all","mean","none",2
 "generic_cobalt","nlgz_100",         "nlgz_100",        "ocean_cobalt_tracers_int","all","mean","none",2
 "generic_cobalt","nbact_100",        "nbact_100",       "ocean_cobalt_tracers_int","all","mean","none",2
 "generic_cobalt","don_100",          "don_100",         "ocean_cobalt_tracers_int","all","mean","none",2
 "generic_cobalt","ndet_100",         "ndet_100",        "ocean_cobalt_tracers_int","all","mean","none",2
 "generic_cobalt","mesozoo_200",      "mesozoo_200",     "ocean_cobalt_tracers_int","all","mean","none",2
 "generic_cobalt","dp_fac",           "dp_fac",          "ocean_cobalt_tracers_int","all","mean","none",2
#=======================
# Generic COBALT instant tracer variables (for budgets)
#=======================
 "generic_cobalt","wc_vert_int_c",    "wc_vert_int_c",   "ocean_cobalt_tracers_instant","all",".false.","none",2
 "generic_cobalt","wc_vert_int_dic",  "wc_vert_int_dic", "ocean_cobalt_tracers_instant","all",".false.","none",2
 "generic_cobalt","wc_vert_int_doc",  "wc_vert_int_doc", "ocean_cobalt_tracers_instant","all",".false.","none",2
 "generic_cobalt","wc_vert_int_poc",  "wc_vert_int_poc", "ocean_cobalt_tracers_instant","all",".false.","none",2
 "generic_cobalt","wc_vert_int_n",    "wc_vert_int_n",   "ocean_cobalt_tracers_instant","all",".false.","none",2
 "generic_cobalt","wc_vert_int_p",    "wc_vert_int_p",   "ocean_cobalt_tracers_instant","all",".false.","none",2
 "generic_cobalt","wc_vert_int_fe",   "wc_vert_int_fe",  "ocean_cobalt_tracers_instant","all",".false.","none",2
 "generic_cobalt","wc_vert_int_si",   "wc_vert_int_si",  "ocean_cobalt_tracers_instant","all",".false.","none",2
 "generic_cobalt","wc_vert_int_o2",   "wc_vert_int_o2",  "ocean_cobalt_tracers_instant","all",".false.","none",2
 "generic_cobalt","wc_vert_int_alk",  "wc_vert_int_alk", "ocean_cobalt_tracers_instant","all",".false.","none",2
#=======================
# Generic COBALT integrated flux variables
#=======================
 "generic_cobalt","jprod_nsmp_100",          "jprod_nsmp_100",           "ocean_cobalt_fluxes_int","all","mean","none",2
 "generic_cobalt","jprod_nmdp_100",          "jprod_nmdp_100",           "ocean_cobalt_fluxes_int","all","mean","none",2
 "generic_cobalt","jprod_nlgp_100",          "jprod_nlgp_100",           "ocean_cobalt_fluxes_int","all","mean","none",2
 "generic_cobalt","jprod_ndi_100",           "jprod_ndi_100",            "ocean_cobalt_fluxes_int","all","mean","none",2
 "generic_cobalt","jprod_nsmp_new_100",      "jprod_nsmp_new_100",       "ocean_cobalt_fluxes_int","all","mean","none",2
 "generic_cobalt","jprod_nmdp_new_100",      "jprod_nmdp_new_100",       "ocean_cobalt_fluxes_int","all","mean","none",2
 "generic_cobalt","jprod_nlgp_new_100",      "jprod_nlgp_new_100",       "ocean_cobalt_fluxes_int","all","mean","none",2
 "generic_cobalt","jprod_ndi_new_100",       "jprod_ndi_new_100",        "ocean_cobalt_fluxes_int","all","mean","none",2
 "generic_cobalt","jprod_ndi_n2_100",        "jprod_ndi_n2_100",         "ocean_cobalt_fluxes_int","all","mean","none",2
 "generic_cobalt","jprod_nsmz_100",          "jprod_nsmz_100",           "ocean_cobalt_fluxes_int","all","mean","none",2
 "generic_cobalt","jprod_nmdz_100",          "jprod_nmdz_100",           "ocean_cobalt_fluxes_int","all","mean","none",2
 "generic_cobalt","jprod_nlgz_100",          "jprod_nlgz_100",           "ocean_cobalt_fluxes_int","all","mean","none",2
 "generic_cobalt","jprod_nbact_100",         "jprod_nbact_100",          "ocean_cobalt_fluxes_int","all","mean","none",2
 "generic_cobalt","jprod_mesozoo_200",       "jprod_mesozoo_200",        "ocean_cobalt_fluxes_int","all","mean","none",2
 "generic_cobalt","jzloss_nsmp_100",         "jzloss_nsmp_100",          "ocean_cobalt_fluxes_int","all","mean","none",2
 "generic_cobalt","jzloss_nmdp_100",         "jzloss_nmdp_100",          "ocean_cobalt_fluxes_int","all","mean","none",2
 "generic_cobalt","jzloss_nlgp_100",         "jzloss_nlgp_100",          "ocean_cobalt_fluxes_int","all","mean","none",2
 "generic_cobalt","jzloss_ndi_100",          "jzloss_ndi_100",           "ocean_cobalt_fluxes_int","all","mean","none",2
 "generic_cobalt","jaggloss_nsmp_100",       "jaggloss_nsmp_100",        "ocean_cobalt_fluxes_int","all","mean","none",2
 "generic_cobalt","jaggloss_nmdp_100",       "jaggloss_nmdp_100",        "ocean_cobalt_fluxes_int","all","mean","none",2
 "generic_cobalt","jaggloss_nlgp_100",       "jaggloss_nlgp_100",        "ocean_cobalt_fluxes_int","all","mean","none",2
 "generic_cobalt","jvirloss_nsmp_100",       "jvirloss_nsmp_100",        "ocean_cobalt_fluxes_int","all","mean","none",2
 "generic_cobalt","jvirloss_nmdp_100",       "jvirloss_nmdp_100",        "ocean_cobalt_fluxes_int","all","mean","none",2
 "generic_cobalt","jvirloss_nlgp_100",       "jvirloss_nlgp_100",        "ocean_cobalt_fluxes_int","all","mean","none",2
 "generic_cobalt","jmortloss_nsmp_100",      "jmortloss_nsmp_100",       "ocean_cobalt_fluxes_int","all","mean","none",2
 "generic_cobalt","jmortloss_nmdp_100",      "jmortloss_nmdp_100",       "ocean_cobalt_fluxes_int","all","mean","none",2
 "generic_cobalt","jmortloss_nlgp_100",      "jmortloss_nlgp_100",       "ocean_cobalt_fluxes_int","all","mean","none",2
 "generic_cobalt","jmortloss_ndi_100",       "jmortloss_ndi_100",       "ocean_cobalt_fluxes_int","all","mean","none",2
 "generic_cobalt","jexuloss_nsmp_100",       "jexuloss_nsmp_100",        "ocean_cobalt_fluxes_int","all","mean","none",2
 "generic_cobalt","jexuloss_nmdp_100",       "jexuloss_nmdp_100",        "ocean_cobalt_fluxes_int","all","mean","none",2
 "generic_cobalt","jexuloss_nlgp_100",       "jexuloss_nlgp_100",        "ocean_cobalt_fluxes_int","all","mean","none",2
 "generic_cobalt","jexuloss_ndi_100",        "jexuloss_ndi_100",         "ocean_cobalt_fluxes_int","all","mean","none",2
 "generic_cobalt","jingest_n_nsmz_100",      "jingest_n_nsmz_100",       "ocean_cobalt_fluxes_int","all","mean","none",2
 "generic_cobalt","jingest_n_nmdz_100",      "jingest_n_nmdz_100",       "ocean_cobalt_fluxes_int","all","mean","none",2
 "generic_cobalt","jingest_n_nlgz_100",      "jingest_n_nlgz_100",       "ocean_cobalt_fluxes_int","all","mean","none",2
 "generic_cobalt","jingest_n_hp_100",        "jingest_n_hp_100",         "ocean_cobalt_fluxes_int","all","mean","none",2
 "generic_cobalt","jzloss_nsmz_100",         "jzloss_nsmz_100",          "ocean_cobalt_fluxes_int","all","mean","none",2
 "generic_cobalt","jzloss_nmdz_100",         "jzloss_nmdz_100",          "ocean_cobalt_fluxes_int","all","mean","none",2
 "generic_cobalt","jhploss_nmdz_100",        "jhploss_nmdz_100",         "ocean_cobalt_fluxes_int","all","mean","none",2
 "generic_cobalt","jhploss_nlgz_100",        "jhploss_nlgz_100",         "ocean_cobalt_fluxes_int","all","mean","none",2
 "generic_cobalt","jprod_ndet_nmdz_100",     "jprod_ndet_nmdz_100",      "ocean_cobalt_fluxes_int","all","mean","none",2
 "generic_cobalt","jprod_ndet_nlgz_100",     "jprod_ndet_nlgz_100",      "ocean_cobalt_fluxes_int","all","mean","none",2
 "generic_cobalt","jprod_ndet_hp_100",       "jprod_ndet_hp_100",        "ocean_cobalt_fluxes_int","all","mean","none",2
 "generic_cobalt","jprod_don_nsmz_100",      "jprod_don_nsmz_100",       "ocean_cobalt_fluxes_int","all","mean","none",2
 "generic_cobalt","jprod_don_nmdz_100",      "jprod_don_nmdz_100",       "ocean_cobalt_fluxes_int","all","mean","none",2
 "generic_cobalt","jremin_n_nsmz_100",       "jremin_n_nsmz_100",        "ocean_cobalt_fluxes_int","all","mean","none",2
 "generic_cobalt","jremin_n_nmdz_100",       "jremin_n_nmdz_100",        "ocean_cobalt_fluxes_int","all","mean","none",2
 "generic_cobalt","jremin_n_nlgz_100",       "jremin_n_nlgz_100",        "ocean_cobalt_fluxes_int","all","mean","none",2
 "generic_cobalt","jremin_n_hp_100",         "jremin_n_hp_100",          "ocean_cobalt_fluxes_int","all","mean","none",2
 "generic_cobalt","juptake_ldon_nbact_100",  "juptake_ldon_nbact_100",   "ocean_cobalt_fluxes_int","all","mean","none",2
 "generic_cobalt","jvirloss_nbact_100",      "jvirloss_nbact_100",       "ocean_cobalt_fluxes_int","all","mean","none",2
 "generic_cobalt","jzloss_nbact_100",        "jzloss_nbact_100",         "ocean_cobalt_fluxes_int","all","mean","none",2
 "generic_cobalt","jremin_n_nbact_100",      "jremin_n_nbact_100",       "ocean_cobalt_fluxes_int","all","mean","none",2
 "generic_cobalt","jprod_lithdet_100",       "jprod_lithdet_100",        "ocean_cobalt_fluxes_int","all","mean","none",2
 "generic_cobalt","jprod_sidet_100",         "jprod_sidet_100",          "ocean_cobalt_fluxes_int","all","mean","none",2
 "generic_cobalt","jprod_cadet_calc_100",    "jprod_cadet_calc_100",     "ocean_cobalt_fluxes_int","all","mean","none",2
 "generic_cobalt","jprod_cadet_arag_100",    "jprod_cadet_arag_100",     "ocean_cobalt_fluxes_int","all","mean","none",2
 "generic_cobalt ","jremin_ndet_100",        "jremin_ndet_100",          "ocean_cobalt_fluxes_int","all","mean","none",2
 "generic_cobalt ","wc_vert_int_jdiss_sidet","wc_vert_int_jdiss_sidet",  "ocean_cobalt_fluxes_int","all","mean","none",2
 "generic_cobalt ","wc_vert_int_jdiss_cadet","wc_vert_int_jdiss_cadet",  "ocean_cobalt_fluxes_int","all","mean","none",2
 "generic_cobalt ","wc_vert_int_jo2resp",    "wc_vert_int_jo2resp",      "ocean_cobalt_fluxes_int","all","mean","none",2
 "generic_cobalt ","wc_vert_int_jprod_cadet","wc_vert_int_jprod_cadet",  "ocean_cobalt_fluxes_int","all","mean","none",2
 "generic_cobalt ","wc_vert_int_jno3denit",  "wc_vert_int_jno3denit",    "ocean_cobalt_fluxes_int","all","mean","none",2
 "generic_cobalt ","wc_vert_int_jprod_no3nitrif","wc_vert_int_jprod_no3nitrif","ocean_cobalt_fluxes_int","all","mean","none",2
 "generic_cobalt ","wc_vert_int_juptake_nh4","wc_vert_int_juptake_nh4",  "ocean_cobalt_fluxes_int","all","mean","none",2
 "generic_cobalt ","wc_vert_int_juptake_no3","wc_vert_int_juptake_no3",  "ocean_cobalt_fluxes_int","all","mean","none",2
 "generic_cobalt ","wc_vert_int_nfix",       "wc_vert_int_nfix",         "ocean_cobalt_fluxes_int","all","mean","none",2
 "generic_cobalt ","wc_vert_int_jprod_nh4",  "wc_vert_int_jprod_nh4",    "ocean_cobalt_fluxes_int","all","mean","none",2
 #"generic_cobalt ","wc_vert_int_jfe_iceberg","wc_vert_int_jfe_iceberg",  "ocean_cobalt_fluxes_int","all","mean","none",2
 #"generic_cobalt ","wc_vert_int_jno3_iceberg","wc_vert_int_jno3_iceberg","ocean_cobalt_fluxes_int","all","mean","none",2
 #"generic_cobalt ","wc_vert_int_jpo4_iceberg","wc_vert_int_jpo4_iceberg","ocean_cobalt_fluxes_int","all","mean","none",2
 "generic_cobalt ","wc_vert_int_jprod_n2amx", "wc_vert_int_jprod_n2amx", "ocean_cobalt_fluxes_int","all","mean","none",2
 "generic_cobalt ","wc_vert_int_net_phyto_resp", "wc_vert_int_net_phyto_resp", "ocean_cobalt_fluxes_int","all","mean","none",2
 "generic_cobalt ","wc_vert_int_npp",         "wc_vert_int_npp",         "ocean_cobalt_fluxes_int","all","mean","none",2
 "generic_cobalt ","wc_vert_int_chemoautopp", "wc_vert_int_chemoautopp", "ocean_cobalt_fluxes_int","all","mean","none",2
#=======================================
# ocean_cobalt_tracers_month_z
#=======================================
"generic_cobalt_z","htotal",             "htotal",             "ocean_cobalt_tracers_month_z","all","mean","none",2
"ocean_model_z","volcello",        "volcello",                 "ocean_cobalt_tracers_month_z","all","mean","none",2
 #"generic_cobalt_z","chl2sfcchl",         "chl2sfcchl",         "ocean_cobalt_tracers_month_z","all","mean","none",2
 #"generic_cobalt_z","jupswim_n_Smz",      "jupswim_n_Smz",      "ocean_cobalt_tracers_month_z","all","mean","none",2
 #"generic_cobalt_z","jupswim_n_Mdz",      "jupswim_n_Mdz",      "ocean_cobalt_tracers_month_z","all","mean","none",2
 #"generic_cobalt_z","jupswim_n_Lgz",      "jupswim_n_Lgz",      "ocean_cobalt_tracers_month_z","all","mean","none",2
 #"generic_cobalt_z","chl",                "chl",                "ocean_cobalt_tracers_month_z","all","mean","none",2
 "generic_cobalt_z","no3",                "no3",               "ocean_cobalt_tracers_month_z","all","mean","none",2
 "generic_cobalt_z","o2",                 "o2",               "ocean_cobalt_tracers_month_z","all","mean","none",2
 "generic_cobalt_z","o2",                 "o2min",               "ocean_cobalt_tracers_month_z","all","min","none",2
 "generic_cobalt_z","o2",                 "o2max",               "ocean_cobalt_tracers_month_z","all","max","none",2
# "generic_cobalt_z","cadet_arag",         "cadet_arag",         "ocean_cobalt_tracers_month_z","all","mean","none",2
# "generic_cobalt_z","cadet_calc",         "cadet_calc",         "ocean_cobalt_tracers_month_z","all","mean","none",2
# "generic_cobalt_z","ldon",               "ldon",               "ocean_cobalt_tracers_month_z","all","mean","none",2
# "generic_cobalt_z","ldop",               "ldop",               "ocean_cobalt_tracers_month_z","all","mean","none",2
# "generic_cobalt_z","lith",               "lith",               "ocean_cobalt_tracers_month_z","all","mean","none",2
# "generic_cobalt_z","lithdet",            "lithdet",            "ocean_cobalt_tracers_month_z","all","mean","none",2
# "generic_cobalt_z","pdet",               "pdet",               "ocean_cobalt_tracers_month_z","all","mean","none",2
# "generic_cobalt_z","srdon",              "srdon",              "ocean_cobalt_tracers_month_z","all","mean","none",2
# "generic_cobalt_z","srdop",              "srdop",              "ocean_cobalt_tracers_month_z","all","mean","none",2
# "generic_cobalt_z","sldon",              "sldon",              "ocean_cobalt_tracers_month_z","all","mean","none",2
# "generic_cobalt_z","sldop",              "sldop",              "ocean_cobalt_tracers_month_z","all","mean","none",2
# "generic_cobalt_z","sidet",              "sidet",              "ocean_cobalt_tracers_month_z","all","mean","none",2
"generic_cobalt_z","omega_arag",         "omega_arag",         "ocean_cobalt_tracers_month_z","all","mean","none",2
"generic_cobalt_z","omega_calc",         "omega_calc",         "ocean_cobalt_tracers_month_z","all","mean","none",2
"generic_cobalt_z","ndi",                "ndi",          "ocean_cobalt_tracers_month_z","all","mean","none",2
 "generic_cobalt_z","nlg",                "nlg",          "ocean_cobalt_tracers_month_z","all","mean","none",2
 "generic_cobalt_z","nmd",                "nmd",          "ocean_cobalt_tracers_month_z","all","mean","none",2
 "generic_cobalt_z","nsm",                "nsm",          "ocean_cobalt_tracers_month_z","all","mean","none",2
 "generic_cobalt_z","pdi",                "pdi",          "ocean_cobalt_tracers_month_z","all","mean","none",2
 "generic_cobalt_z","plg",                "plg",          "ocean_cobalt_tracers_month_z","all","mean","none",2
 "generic_cobalt_z","pmd",                "pmd",          "ocean_cobalt_tracers_month_z","all","mean","none",2
 "generic_cobalt_z","psm",                "psm",          "ocean_cobalt_tracers_month_z","all","mean","none",2
 "generic_cobalt_z","q_p_2_n_Sm",         "q_p_2_n_Sm",   "ocean_cobalt_tracers_month_z","all","mean","none",2
 "generic_cobalt_z","q_p_2_n_Md",         "q_p_2_n_Md",   "ocean_cobalt_tracers_month_z","all","mean","none",2
 "generic_cobalt_z","q_p_2_n_Lg",         "q_p_2_n_Lg",   "ocean_cobalt_tracers_month_z","all","mean","none",2
 "generic_cobalt_z","q_p_2_n_Di",         "q_p_2_n_Di",   "ocean_cobalt_tracers_month_z","all","mean","none",2
 "generic_cobalt_z","silg",               "silg",         "ocean_cobalt_tracers_month_z","all","mean","none",2
 "generic_cobalt_z","simd",               "simd",         "ocean_cobalt_tracers_month_z","all","mean","none",2
 "generic_cobalt_z","chl",                "chl",          "ocean_cobalt_tracers_month_z","all","mean","none",2
 "generic_cobalt_z","chl_Lg",             "chl_Lg",       "ocean_cobalt_tracers_month_z","all","mean","none",2
 "generic_cobalt_z","chl_Md",             "chl_Md",       "ocean_cobalt_tracers_month_z","all","mean","none",2
 "generic_cobalt_z","chl_Sm",             "chl_Sm",       "ocean_cobalt_tracers_month_z","all","mean","none",2
 "generic_cobalt_z","chl_Di",             "chl_Di",       "ocean_cobalt_tracers_month_z","all","mean","none",2
 "generic_cobalt_z","mu_Lg",              "mu_Lg",        "ocean_cobalt_tracers_month_z","all","mean","none",2
 "generic_cobalt_z","mu_Md",              "mu_Md",        "ocean_cobalt_tracers_month_z","all","mean","none",2
 "generic_cobalt_z","mu_Sm",              "mu_Sm",        "ocean_cobalt_tracers_month_z","all","mean","none",2
 "generic_cobalt_z","mu_Di",              "mu_Di",        "ocean_cobalt_tracers_month_z","all","mean","none",2
 "generic_cobalt_z","irrlim_Lg",          "irrlim_Lg",    "ocean_cobalt_tracers_month_z","all","mean","none",2
 "generic_cobalt_z","irrlim_Md",          "irrlim_Md",    "ocean_cobalt_tracers_month_z","all","mean","none",2
 "generic_cobalt_z","irrlim_Sm",          "irrlim_Sm",    "ocean_cobalt_tracers_month_z","all","mean","none",2
 "generic_cobalt_z","irrlim_Di",          "irrlim_Di",    "ocean_cobalt_tracers_month_z","all","mean","none",2
 # agg_lim diags are not registered
 #"generic_cobalt_z","agg_lim_Lg",         "agg_lim_Lg",   "ocean_cobalt_tracers_month_z","all","mean","none",2
 #"generic_cobalt_z","agg_lim_Md",         "agg_lim_Md",   "ocean_cobalt_tracers_month_z","all","mean","none",2
 #"generic_cobalt_z","agg_lim_Sm",         "agg_lim_Sm",   "ocean_cobalt_tracers_month_z","all","mean","none",2
 #"generic_cobalt_z","agg_lim_Di",         "agg_lim_Di",   "ocean_cobalt_tracers_month_z","all","mean","none",2
 "generic_cobalt_z","nbact",              "nbact",        "ocean_cobalt_tracers_month_z","all","mean","none",2
 "generic_cobalt_z","nsmz",               "nsmz",         "ocean_cobalt_tracers_month_z","all","mean","none",2
 "generic_cobalt_z","nmdz",               "nmdz",         "ocean_cobalt_tracers_month_z","all","mean","none",2
 "generic_cobalt_z","nlgz",               "nlgz",         "ocean_cobalt_tracers_month_z","all","mean","none",2
 "generic_cobalt_z","po4",                "po4",          "ocean_cobalt_tracers_month_z","all","mean","none",2
 "generic_cobalt_z","nh4",                "nh4",          "ocean_cobalt_tracers_month_z","all","mean","none",2
 "generic_cobalt_z","fed",                "fed",          "ocean_cobalt_tracers_month_z","all","mean","none",2
 "generic_cobalt_z","fedet",              "fedet",        "ocean_cobalt_tracers_month_z","all","mean","none",2
 "generic_cobalt_z","ndet",               "ndet",         "ocean_cobalt_tracers_month_z","all","mean","none",2
 "generic_cobalt_z","feprime",            "feprime",      "ocean_cobalt_tracers_month_z","all","mean","none",2
# "generic_cobalt_z","kfe_eq_lig",         "kfe_eq_lig",   "ocean_cobalt_tracers_month_z","all","mean","none",2
 "generic_cobalt_z","theta_Lg",           "theta_Lg",     "ocean_cobalt_tracers_month_z","all","mean","none",2
 "generic_cobalt_z","theta_Md",           "theta_Md",     "ocean_cobalt_tracers_month_z","all","mean","none",2
 "generic_cobalt_z","theta_Sm",           "theta_Sm",     "ocean_cobalt_tracers_month_z","all","mean","none",2
 "generic_cobalt_z","theta_Di",           "theta_Di",     "ocean_cobalt_tracers_month_z","all","mean","none",2
 "generic_cobalt_z","irr_mix",            "irr_mix",      "ocean_cobalt_tracers_month_z","all","mean","none",2
 "generic_cobalt_z","irr_acclim",         "irr_acclim",   "ocean_cobalt_tracers_month_z","all","mean","none",2
 "generic_cobalt_z","irr_inst",           "irr_inst",     "ocean_cobalt_tracers_month_z","all","mean","none",2
 "generic_cobalt_z","irr_mem",            "irr_mem",      "ocean_cobalt_tracers_month_z","all","mean","none",2
 "generic_cobalt_z","vmove_Di",           "vmove_Di",     "ocean_cobalt_tracers_month_z","all","mean","none",2
 "generic_cobalt_z","vmove_Sm",           "vmove_Sm",     "ocean_cobalt_tracers_month_z","all","mean","none",2
 "generic_cobalt_z","vmove_Md",           "vmove_Md",     "ocean_cobalt_tracers_month_z","all","mean","none",2
 "generic_cobalt_z","vmove_Lg",           "vmove_Lg",     "ocean_cobalt_tracers_month_z","all","mean","none",2
# "generic_cobalt_z","chl2sfcchl",         "chl2sfcchl",   "ocean_cobalt_tracers_month_z","all","mean","none",2
# "generic_cobalt_z","jupswim_n_Smz",      "jupswim_n_Smz","ocean_cobalt_tracers_month_z","all","mean","none",2
# "generic_cobalt_z","jupswim_n_Mdz",      "jupswim_n_Mdz","ocean_cobalt_tracers_month_z","all","mean","none",2
# "generic_cobalt_z","jupswim_n_Lgz",      "jupswim_n_Lgz","ocean_cobalt_tracers_month_z","all","mean","none",2
# "generic_cobalt_z","vmove_Smz",          "vmove_Smz",    "ocean_cobalt_tracers_month_z","all","mean","none",2
# "generic_cobalt_z","vmove_Mdz",          "vmove_Mdz",    "ocean_cobalt_tracers_month_z","all","mean","none",2
# "generic_cobalt_z","vmove_Lgz",          "vmove_Lgz",    "ocean_cobalt_tracers_month_z","all","mean","none",2
"generic_cobalt_z","dissic",          "dissic",    "ocean_cobalt_tracers_month_z","all","mean","none",2
"generic_cobalt_z","dissoc",          "dissoc",    "ocean_cobalt_tracers_month_z","all","mean","none",2
"generic_cobalt_z","talk",          "talk",    "ocean_cobalt_tracers_month_z","all","mean","none",2
"generic_cobalt_z","si",          "si",    "ocean_cobalt_tracers_month_z","all","mean","none",2
"generic_cobalt_z","co3",          "co3",    "ocean_cobalt_tracers_month_z","all","mean","none",2
#=============================================================================================================================
# CMIP6_OMIP_biogeochemistry DIAGNOSTICS  JGJ 2017/12/04
# To be used with GENERIC OCEAN COBALT
# Oyr, Omon and day are requested.
# Additionally, output _z versions of 3-D fields.
# added variables not in spreadsheet (but in OMIP BGC documentation paper)
# Based on Data Request Version_01.00.18 - omitted any fields not in this data request
## 2017/12/11 added volcello to 3-D fields
## 2018/07/13  Updated - removed geolon/geolat, geolon_c/geolat_c, removed redundant volcello
#              reorganized and cleaned-up for production sumulations
#              Match Data Request 01.00.27b1
## 2018/07/19  Updated to add P limitation diagnostics, daily mesozoo_200, and remove limndiaz (redundant)
## 2018/08/21  added nh4os, removed fields from ocean_cobalt_omip_tracers_month_z (being saved annual and sfc, and will cut down on disk space)
#=============================================================================================================================
#output files (native horizontal and vertical).  Will be remapped to 1x1
#
"ocean_cobalt_omip_daily",          24, "hours",  1, "days", "time",
"ocean_cobalt_omip_sfc",             1, "months", 1, "days", "time",
"ocean_cobalt_omip_2d",              1, "months", 1, "days", "time",
#"ocean_cobalt_omip_2d_ann",         12, "months", 1, "days", "time",
#
#output files (native horizontal on _z). fields here will be remapped to 1x1_z
#
# "ocean_cobalt_omip_tracers_month_z",   1, "months", 1, "days", "time",
"ocean_cobalt_omip_tracers_year_z",   12, "months", 1, "days", "time",
"ocean_cobalt_omip_rates_year_z",     12, "months", 1, "days", "time",
#
#=============================================================================================================================
# ocean_cobalt_omip_daily 
# should we serve publicly as daily ?   priority 3 duplicated as monthly priority 2
#=============================================================================================================================
"generic_cobalt","chlos",        "chlos",                  "ocean_cobalt_omip_daily","all","mean","none",2
"generic_cobalt","phycos",       "phycos",                 "ocean_cobalt_omip_daily","all","mean","none",2
# not requested by CMIP/OMIP
# "generic_cobalt","mesozoo_200",  "mesozoo_200",            "ocean_cobalt_omip_daily","all","mean","none",2
#
#====================================================================================================================
# Omon: 2-D Marine Biogeochemical Surface Tracer Fields:  ocean_cobalt_omip_sfc   
#====================================================================================================================
 "generic_cobalt","dissicos",       "dissicos",             "ocean_cobalt_omip_sfc","all","mean","none",2
# pending
# "generic_cobalt","dissicnatos",    "dissicnatos",          "ocean_cobalt_omip_sfc","all","mean","none",2
# "generic_cobalt","dissicabioos",   "dissicabioos",         "ocean_cobalt_omip_sfc","all","mean","none",2
# "generic_cobalt","dissi14cabioos", "dissi14cabioos",       "ocean_cobalt_omip_sfc","all","mean","none",2
 "generic_cobalt","dissocos",       "dissocos",             "ocean_cobalt_omip_sfc","all","mean","none",2
 "generic_cobalt","phycos",         "phycos",               "ocean_cobalt_omip_sfc","all","mean","none",2
 "generic_cobalt","zoocos",         "zoocos",               "ocean_cobalt_omip_sfc","all","mean","none",2
 "generic_cobalt","baccos",         "baccos",               "ocean_cobalt_omip_sfc","all","mean","none",2
 "generic_cobalt","detocos",        "detocos",              "ocean_cobalt_omip_sfc","all","mean","none",2
 "generic_cobalt","calcos",         "calcos",               "ocean_cobalt_omip_sfc","all","mean","none",2
 "generic_cobalt","aragos",         "aragos",               "ocean_cobalt_omip_sfc","all","mean","none",2
 "generic_cobalt","phydiatos",      "phydiatos",            "ocean_cobalt_omip_sfc","all","mean","none",2
 "generic_cobalt","phydiazos",      "phydiazos",            "ocean_cobalt_omip_sfc","all","mean","none",2
 "generic_cobalt","phypicoos",      "phypicoos",            "ocean_cobalt_omip_sfc","all","mean","none",2
 "generic_cobalt","phymiscos",      "phymiscos",            "ocean_cobalt_omip_sfc","all","mean","none",2
 "generic_cobalt","zmicroos",       "zmicroos",             "ocean_cobalt_omip_sfc","all","mean","none",2
 "generic_cobalt","zmesoos",        "zmesoos",              "ocean_cobalt_omip_sfc","all","mean","none",2
 "generic_cobalt","talkos",         "talkos",               "ocean_cobalt_omip_sfc","all","mean","none",2
# pending
# "generic_cobalt","talknatos",      "talknatos",            "ocean_cobalt_omip_sfc","all","mean","none",2
 "generic_cobalt","phos",           "phos",                 "ocean_cobalt_omip_sfc","all","mean","none",2
# pending
# "generic_cobalt","phnatos",        "phnat",                "ocean_cobalt_omip_sfc","all","mean","none",2
# "generic_cobalt","phabioos",       "phabio",               "ocean_cobalt_omip_sfc","all","mean","none",2
 "generic_cobalt","o2os",           "o2os",                 "ocean_cobalt_omip_sfc","all","mean","none",2
 "generic_cobalt","o2satos",        "o2satos",              "ocean_cobalt_omip_sfc","all","mean","none",2
 "generic_cobalt","no3os",          "no3os",                "ocean_cobalt_omip_sfc","all","mean","none",2
 "generic_cobalt","nh4os",          "nh4os",                "ocean_cobalt_omip_sfc","all","mean","none",2
 "generic_cobalt","po4os",          "po4os",                "ocean_cobalt_omip_sfc","all","mean","none",2
 "generic_cobalt","dfeos",          "dfeos",                "ocean_cobalt_omip_sfc","all","mean","none",2
 "generic_cobalt","sios",           "sios",                 "ocean_cobalt_omip_sfc","all","mean","none",2
 "generic_cobalt","chlos",          "chlos",                "ocean_cobalt_omip_sfc","all","mean","none",2
 "generic_cobalt","chldiatos",      "chldiatos",            "ocean_cobalt_omip_sfc","all","mean","none",2
 "generic_cobalt","chldiazos",      "chldiazos",            "ocean_cobalt_omip_sfc","all","mean","none",2
 "generic_cobalt","chlpicoos",      "chlpicoos",            "ocean_cobalt_omip_sfc","all","mean","none",2
 "generic_cobalt","chlmiscos",      "chlmiscos",            "ocean_cobalt_omip_sfc","all","mean","none",2
 "generic_cobalt","ponos",          "ponos",                "ocean_cobalt_omip_sfc","all","mean","none",2
 "generic_cobalt","popos",          "popos",                "ocean_cobalt_omip_sfc","all","mean","none",2
 "generic_cobalt","bfeos",          "bfeos",                "ocean_cobalt_omip_sfc","all","mean","none",2
 "generic_cobalt","bsios",          "bsios",                "ocean_cobalt_omip_sfc","all","mean","none",2
 "generic_cobalt","phynos",         "phynos",               "ocean_cobalt_omip_sfc","all","mean","none",2
 "generic_cobalt","phypos",         "phypos",               "ocean_cobalt_omip_sfc","all","mean","none",2
 "generic_cobalt","phyfeos",        "phyfeos",              "ocean_cobalt_omip_sfc","all","mean","none",2
 "generic_cobalt","physios",        "physios",              "ocean_cobalt_omip_sfc","all","mean","none",2
 "generic_cobalt","co3os",          "co3os",                "ocean_cobalt_omip_sfc","all","mean","none",2
#pending
# "generic_cobalt","co3natos",       "co3natos",             "ocean_cobalt_omip_sfc","all","mean","none",2
# "generic_cobalt","co3abioos",      "co3abioos",            "ocean_cobalt_omip_sfc","all","mean","none",2
 "generic_cobalt","co3satcalcos",   "co3satcalcos",         "ocean_cobalt_omip_sfc","all","mean","none",2
 "generic_cobalt","co3sataragos",   "co3sataragos",         "ocean_cobalt_omip_sfc","all","mean","none",2
#
#=============================================================================================================================
# Omon: Additional 2-D Marine Biogeochemical Fields (e.g. vertically integrated, 100m, etc)  
#=============================================================================================================================
 "generic_cobalt","limndiat",        "limndiat",            "ocean_cobalt_omip_2d","all","mean","none",2
 "generic_cobalt","limnpico",        "limnpico",            "ocean_cobalt_omip_2d","all","mean","none",2
 "generic_cobalt","limnmisc",        "limnmisc",            "ocean_cobalt_omip_2d","all","mean","none",2
 "generic_cobalt","limirrdiat",      "limirrdiat",          "ocean_cobalt_omip_2d","all","mean","none",2
 "generic_cobalt","limirrdiaz",      "limirrdiaz",          "ocean_cobalt_omip_2d","all","mean","none",2
 "generic_cobalt","limirrpico",      "limirrpico",          "ocean_cobalt_omip_2d","all","mean","none",2
 "generic_cobalt","limirrmisc",      "limirrmisc",          "ocean_cobalt_omip_2d","all","mean","none",2
 "generic_cobalt","limfediat",       "limfediat",           "ocean_cobalt_omip_2d","all","mean","none",2
 "generic_cobalt","limfediaz",       "limfediaz",           "ocean_cobalt_omip_2d","all","mean","none",2
 "generic_cobalt","limfepico",       "limfepico",           "ocean_cobalt_omip_2d","all","mean","none",2
 "generic_cobalt","limfemisc",       "limfemisc",           "ocean_cobalt_omip_2d","all","mean","none",2
# NOTE: P limitation diagnostics not requested by CMIP
 "generic_cobalt","limpdiat",        "limpdiat",            "ocean_cobalt_omip_2d","all","mean","none",2
 "generic_cobalt","limpdiaz",        "limpdiaz",            "ocean_cobalt_omip_2d","all","mean","none",2
 "generic_cobalt","limppico",        "limppico",            "ocean_cobalt_omip_2d","all","mean","none",2
 "generic_cobalt","limpmisc",        "limpmisc",            "ocean_cobalt_omip_2d","all","mean","none",2
#
 "generic_cobalt","intpp",           "intpp",               "ocean_cobalt_omip_2d","all","mean","none",2
 "generic_cobalt","intppnitrate",    "intppnitrate",        "ocean_cobalt_omip_2d","all","mean","none",2
 "generic_cobalt","intppdiat",       "intppdiat",           "ocean_cobalt_omip_2d","all","mean","none",2
 "generic_cobalt","intppdiaz",       "intppdiaz",           "ocean_cobalt_omip_2d","all","mean","none",2
 "generic_cobalt","intpppico",       "intpppico",           "ocean_cobalt_omip_2d","all","mean","none",2
 "generic_cobalt","intppmisc",       "intppmisc",           "ocean_cobalt_omip_2d","all","mean","none",2
 "generic_cobalt","intpbn",          "intpbn",              "ocean_cobalt_omip_2d","all","mean","none",2
 "generic_cobalt","intpbp",          "intpbp",              "ocean_cobalt_omip_2d","all","mean","none",2
 "generic_cobalt","intpbfe",         "intpbfe",             "ocean_cobalt_omip_2d","all","mean","none",2
 "generic_cobalt","intpbsi",         "intpbsi",             "ocean_cobalt_omip_2d","all","mean","none",2
 "generic_cobalt","intpcalcite",     "intpcalcite",         "ocean_cobalt_omip_2d","all","mean","none",2
 "generic_cobalt","intparag",        "intparag",            "ocean_cobalt_omip_2d","all","mean","none",2
 "generic_cobalt","epc100",          "epc100",              "ocean_cobalt_omip_2d","all","mean","none",2
 "generic_cobalt","epn100",          "epn100",              "ocean_cobalt_omip_2d","all","mean","none",2
 "generic_cobalt","epp100",          "epp100",              "ocean_cobalt_omip_2d","all","mean","none",2
 "generic_cobalt","epfe100",         "epfe100",             "ocean_cobalt_omip_2d","all","mean","none",2
 "generic_cobalt","epsi100",         "epsi100",             "ocean_cobalt_omip_2d","all","mean","none",2
 "generic_cobalt","epcalc100",       "epcalc100",           "ocean_cobalt_omip_2d","all","mean","none",2
 "generic_cobalt","eparag100",       "eparag100",           "ocean_cobalt_omip_2d","all","mean","none",2
 "generic_cobalt","intdic",          "intdic",              "ocean_cobalt_omip_2d","all","mean","none",2
 "generic_cobalt","intdoc",          "intdoc",              "ocean_cobalt_omip_2d","all","mean","none",2
 "generic_cobalt","intpoc",          "intpoc",              "ocean_cobalt_omip_2d","all","mean","none",2
 "generic_cobalt","spco2",           "spco2",               "ocean_cobalt_omip_2d","all","mean","none",2
# pending
# "generic_cobalt","spco2nat",        "spco2nat",            "ocean_cobalt_omip_2d","all","mean","none",2
# "generic_cobalt","spco2abio",       "spco2abio",           "ocean_cobalt_omip_2d","all","mean","none",2
 "generic_cobalt","dpco2",           "dpco2",               "ocean_cobalt_omip_2d","all","mean","none",2
# pending
# "generic_cobalt","dpco2nat",        "dpco2nat",            "ocean_cobalt_omip_2d","all","mean","none",2
# "generic_cobalt","dpco2abio",       "dpco2abio",           "ocean_cobalt_omip_2d","all","mean","none",2
 "generic_cobalt","dpo2",            "dpo2",                "ocean_cobalt_omip_2d","all","mean","none",2
 "generic_cobalt","fgco2",           "fgco2",               "ocean_cobalt_omip_2d","all","mean","none",2
# pending
# "generic_cobalt","fgco2nat",        "fgco2nat",            "ocean_cobalt_omip_2d","all","mean","none",2
# "generic_cobalt","fgco2abio",       "fgco2abio",           "ocean_cobalt_omip_2d","all","mean","none",2
# "generic_cobalt","fg14co2abio",     "fg14co2abio",         "ocean_cobalt_omip_2d","all","mean","none",2
 "generic_cobalt","fgo2",            "fgo2",                "ocean_cobalt_omip_2d","all","mean","none",2
 "generic_cobalt","icfriver",        "icfriver",            "ocean_cobalt_omip_2d","all","mean","none",2
 "generic_cobalt","fric",            "fric",                "ocean_cobalt_omip_2d","all","mean","none",2
 "generic_cobalt","ocfriver",        "ocfriver",            "ocean_cobalt_omip_2d","all","mean","none",2
 "generic_cobalt","froc",            "froc",                "ocean_cobalt_omip_2d","all","mean","none",2
 "generic_cobalt","intpn2",          "intpn2",              "ocean_cobalt_omip_2d","all","mean","none",2
 "generic_cobalt","fsn",             "fsn",                 "ocean_cobalt_omip_2d","all","mean","none",2
 "generic_cobalt","frn",             "frn",                 "ocean_cobalt_omip_2d","all","mean","none",2
 "generic_cobalt","fsfe",            "fsfe",                "ocean_cobalt_omip_2d","all","mean","none",2
 "generic_cobalt","frfe",            "frfe",                "ocean_cobalt_omip_2d","all","mean","none",2
#
#=============================================================================================================================
# Oyr: Additional 2-D Marine Biogeochemical Fields 
# Will be postprocessed via ts/ann
#=============================================================================================================================
# "generic_cobalt","fgco2",           "fgco2",               "ocean_cobalt_omip_2d_ann","all","mean","none",2
# pending
# "generic_cobalt","fgco2nat",        "fgco2nat",            "ocean_cobalt_omip_2d_ann","all","mean","none",2
# "generic_cobalt","fgco2abio",       "fgco2abio",           "ocean_cobalt_omip_2d_ann","all","mean","none",2
# "generic_cobalt","fg14co2abio",     "fg14co2abio",         "ocean_cobalt_omip_2d_ann","all","mean","none",2
#
#=============================================================================================================================
# CMIP6_OMIP_biogeochemistry DIAGNOSTICS  JGJ 2016/08/15
# To be used with GENERIC OCEAN COBALT
# output _z versions of 3-D fields.
#=============================================================================================================================
# Omon: 3-D Marine Biogeochemical Tracer Fields:  ocean_cobalt_omip_tracers_month_z
#=============================================================================================================================
 #"ocean_model_z","volcello",        "volcello",               "ocean_cobalt_omip_tracers_month_z","all","mean","none",2
#
# "generic_cobalt_z","dissic",       "dissic",                 "ocean_cobalt_omip_tracers_month_z","all","mean","none",2
# pending
# "generic_cobalt_z","dissicnat",    "dissicnat",              "ocean_cobalt_omip_tracers_month_z","all","mean","none",2
# "generic_cobalt_z","dissicabio",   "dissicabio",             "ocean_cobalt_omip_tracers_month_z","all","mean","none",2
# "generic_cobalt_z","dissi14cabio", "dissi14cabio",           "ocean_cobalt_omip_tracers_month_z","all","mean","none",2
# "generic_cobalt_z","dissoc",       "dissoc",                 "ocean_cobalt_omip_tracers_month_z","all","mean","none",2
# "generic_cobalt_z","phyc",         "phyc",                   "ocean_cobalt_omip_tracers_month_z","all","mean","none",2
# "generic_cobalt_z","zooc",         "zooc",                   "ocean_cobalt_omip_tracers_month_z","all","mean","none",2
# sufficient to save annually and at sfc for CMIP6
# "generic_cobalt_z","bacc",         "bacc",                   "ocean_cobalt_omip_tracers_month_z","all","mean","none",2
# "generic_cobalt_z","detoc",        "detoc",                  "ocean_cobalt_omip_tracers_month_z","all","mean","none",2
# "generic_cobalt_z","calc",         "calc",                   "ocean_cobalt_omip_tracers_month_z","all","mean","none",2
# "generic_cobalt_z","arag",         "arag",                   "ocean_cobalt_omip_tracers_month_z","all","mean","none",2
# "generic_cobalt_z","phydiat",      "phydiat",                "ocean_cobalt_omip_tracers_month_z","all","mean","none",2
# "generic_cobalt_z","phydiaz",      "phydiaz",                "ocean_cobalt_omip_tracers_month_z","all","mean","none",2
# "generic_cobalt_z","phypico",      "phypico",                "ocean_cobalt_omip_tracers_month_z","all","mean","none",2
# "generic_cobalt_z","phymisc",      "phymisc",                "ocean_cobalt_omip_tracers_month_z","all","mean","none",2
# "generic_cobalt_z","zmicro",       "zmicro",                 "ocean_cobalt_omip_tracers_month_z","all","mean","none",2
# "generic_cobalt_z","zmeso",        "zmeso",                  "ocean_cobalt_omip_tracers_month_z","all","mean","none",2
# "generic_cobalt_z","talk",         "talk",                   "ocean_cobalt_omip_tracers_month_z","all","mean","none",2
# pending
# "generic_cobalt_z","talknat",      "talknat",                "ocean_cobalt_omip_tracers_month_z","all","mean","none",2
# "generic_cobalt_z","ph",           "ph",                     "ocean_cobalt_omip_tracers_month_z","all","mean","none",2
# pending
# "generic_cobalt_z","phnat",        "phnat",                  "ocean_cobalt_omip_tracers_month_z","all","mean","none",2
# "generic_cobalt_z","phabio",       "phabio",                 "ocean_cobalt_omip_tracers_month_z","all","mean","none",2
# "generic_cobalt_z","o2_cmip",      "o2",                     "ocean_cobalt_omip_tracers_month_z","all","mean","none",2
# "generic_cobalt_z","o2sat",        "o2sat",                  "ocean_cobalt_omip_tracers_month_z","all","mean","none",2
# "generic_cobalt_z","no3_cmip",     "no3",                    "ocean_cobalt_omip_tracers_month_z","all","mean","none",2
# "generic_cobalt_z","nh4_cmip",     "nh4",                    "ocean_cobalt_omip_tracers_month_z","all","mean","none",2
# "generic_cobalt_z","po4_cmip",     "po4",                    "ocean_cobalt_omip_tracers_month_z","all","mean","none",2
# "generic_cobalt_z","dfe",          "dfe",                    "ocean_cobalt_omip_tracers_month_z","all","mean","none",2
# "generic_cobalt_z","si",           "si",                     "ocean_cobalt_omip_tracers_month_z","all","mean","none",2
# "generic_cobalt_z","chl_cmip",     "chl",                    "ocean_cobalt_omip_tracers_month_z","all","mean","none",2
# sufficient to save annually and at sfc for CMIP6
# "generic_cobalt_z","chldiat",      "chldiat",                "ocean_cobalt_omip_tracers_month_z","all","mean","none",2
# "generic_cobalt_z","chldiaz",      "chldiaz",                "ocean_cobalt_omip_tracers_month_z","all","mean","none",2
# "generic_cobalt_z","chlpico",      "chlpico",                "ocean_cobalt_omip_tracers_month_z","all","mean","none",2
# "generic_cobalt_z","chlmisc",      "chlmisc",                "ocean_cobalt_omip_tracers_month_z","all","mean","none",2
# "generic_cobalt_z","pon",          "pon",                    "ocean_cobalt_omip_tracers_month_z","all","mean","none",2
# sufficient to save annually and at sfc for CMIP6
# "generic_cobalt_z","pop",          "pop",                    "ocean_cobalt_omip_tracers_month_z","all","mean","none",2
# "generic_cobalt_z","bfe",          "bfe",                    "ocean_cobalt_omip_tracers_month_z","all","mean","none",2
# "generic_cobalt_z","bsi",          "bsi",                    "ocean_cobalt_omip_tracers_month_z","all","mean","none",2
# "generic_cobalt_z","phyn",         "phyn",                   "ocean_cobalt_omip_tracers_month_z","all","mean","none",2
# "generic_cobalt_z","phyp",         "phyp",                   "ocean_cobalt_omip_tracers_month_z","all","mean","none",2
# "generic_cobalt_z","phyfe",        "phyfe",                  "ocean_cobalt_omip_tracers_month_z","all","mean","none",2
# "generic_cobalt_z","physi",        "physi",                  "ocean_cobalt_omip_tracers_month_z","all","mean","none",2
# "generic_cobalt_z","co3",          "co3",                    "ocean_cobalt_omip_tracers_month_z","all","mean","none",2
# pending
# "generic_cobalt_z","co3nat",       "co3nat",                 "ocean_cobalt_omip_tracers_month_z","all","mean","none",2
# "generic_cobalt_z","co3abio",      "co3abio",                "ocean_cobalt_omip_tracers_month_z","all","mean","none",2
# "generic_cobalt_z","co3satcalc",   "co3satcalc",             "ocean_cobalt_omip_tracers_month_z","all","mean","none",2
# "generic_cobalt_z","co3satarag",   "co3satarag",             "ocean_cobalt_omip_tracers_month_z","all","mean","none",2
#
#=============================================================================================================================
# Additional Omon: 3-D Marine Biogeochemical Fields:  ocean_cobalt_omip_tracers_month_z
#=============================================================================================================================
# "generic_cobalt_z","pp",           "pp",                     "ocean_cobalt_omip_tracers_month_z","all","mean","none",2
# "generic_cobalt_z","graz",         "graz",                   "ocean_cobalt_omip_tracers_month_z","all","mean","none",2
# "generic_cobalt_z","expc",         "expc",                   "ocean_cobalt_omip_tracers_month_z","all","mean","none",2
#
#=============================================================================================================================
# Oyr: 3-D Marine Biogeochemical Tracer Fields:  ocean_cobalt_omip_tracers_year_z
#=============================================================================================================================
# "ocean_model_z","volcello",        "volcello",               "ocean_cobalt_omip_tracers_year_z","all","mean","none",2
#
# "generic_cobalt_z","dissic",       "dissic",                 "ocean_cobalt_omip_tracers_year_z","all","mean","none",2
# pending
# "generic_cobalt_z","dissicnat",    "dissicnat",              "ocean_cobalt_omip_tracers_year_z","all","mean","none",2
# "generic_cobalt_z","dissicabio",   "dissicabio",             "ocean_cobalt_omip_tracers_year_z","all","mean","none",2
# "generic_cobalt_z","dissi14cabio", "dissi14cabio",           "ocean_cobalt_omip_tracers_year_z","all","mean","none",2
# "generic_cobalt_z","dissoc",       "dissoc",                 "ocean_cobalt_omip_tracers_year_z","all","mean","none",2
# "generic_cobalt_z","phyc",         "phyc",                   "ocean_cobalt_omip_tracers_year_z","all","mean","none",2
# "generic_cobalt_z","zooc",         "zooc",                   "ocean_cobalt_omip_tracers_year_z","all","mean","none",2
# "generic_cobalt_z","bacc",         "bacc",                   "ocean_cobalt_omip_tracers_year_z","all","mean","none",2
# "generic_cobalt_z","detoc",        "detoc",                  "ocean_cobalt_omip_tracers_year_z","all","mean","none",2
# "generic_cobalt_z","calc",         "calc",                   "ocean_cobalt_omip_tracers_year_z","all","mean","none",2
# "generic_cobalt_z","arag",         "arag",                   "ocean_cobalt_omip_tracers_year_z","all","mean","none",2
# "generic_cobalt_z","phydiat",      "phydiat",                "ocean_cobalt_omip_tracers_year_z","all","mean","none",2
# "generic_cobalt_z","phydiaz",      "phydiaz",                "ocean_cobalt_omip_tracers_year_z","all","mean","none",2
# "generic_cobalt_z","phypico",      "phypico",                "ocean_cobalt_omip_tracers_year_z","all","mean","none",2
# "generic_cobalt_z","phymisc",      "phymisc",                "ocean_cobalt_omip_tracers_year_z","all","mean","none",2
# "generic_cobalt_z","zmicro",       "zmicro",                 "ocean_cobalt_omip_tracers_year_z","all","mean","none",2
# "generic_cobalt_z","zmeso",        "zmeso",                  "ocean_cobalt_omip_tracers_year_z","all","mean","none",2
# "generic_cobalt_z","talk",         "talk",                   "ocean_cobalt_omip_tracers_year_z","all","mean","none",2
# pending
# "generic_cobalt_z","talknat",      "talknat",                "ocean_cobalt_omip_tracers_year_z","all","mean","none",2
# "generic_cobalt_z","ph",           "ph",                     "ocean_cobalt_omip_tracers_year_z","all","mean","none",2
# pending
# "generic_cobalt_z","phnat",        "phnat",                  "ocean_cobalt_omip_tracers_year_z","all","mean","none",2
# "generic_cobalt_z","phabio",       "phabio",                 "ocean_cobalt_omip_tracers_year_z","all","mean","none",2
# "generic_cobalt_z","o2_cmip",      "o2",                     "ocean_cobalt_omip_tracers_year_z","all","mean","none",2
# "generic_cobalt_z","o2sat",        "o2sat",                  "ocean_cobalt_omip_tracers_year_z","all","mean","none",2
# "generic_cobalt_z","no3_cmip",     "no3",                    "ocean_cobalt_omip_tracers_year_z","all","mean","none",2
# "generic_cobalt_z","nh4_cmip",     "nh4",                    "ocean_cobalt_omip_tracers_year_z","all","mean","none",2
# "generic_cobalt_z","po4_cmip",     "po4",                    "ocean_cobalt_omip_tracers_year_z","all","mean","none",2
# "generic_cobalt_z","dfe",          "dfe",                    "ocean_cobalt_omip_tracers_year_z","all","mean","none",2
# "generic_cobalt_z","si",           "si",                     "ocean_cobalt_omip_tracers_year_z","all","mean","none",2
# "generic_cobalt_z","chl_cmip",     "chl",                    "ocean_cobalt_omip_tracers_year_z","all","mean","none",2
# "generic_cobalt_z","chldiat",      "chldiat",                "ocean_cobalt_omip_tracers_year_z","all","mean","none",2
# "generic_cobalt_z","chldiaz",      "chldiaz",                "ocean_cobalt_omip_tracers_year_z","all","mean","none",2
# "generic_cobalt_z","chlpico",      "chlpico",                "ocean_cobalt_omip_tracers_year_z","all","mean","none",2
# "generic_cobalt_z","chlmisc",      "chlmisc",                "ocean_cobalt_omip_tracers_year_z","all","mean","none",2
# "generic_cobalt_z","pon",          "pon",                    "ocean_cobalt_omip_tracers_year_z","all","mean","none",2
# "generic_cobalt_z","pop",          "pop",                    "ocean_cobalt_omip_tracers_year_z","all","mean","none",2
# "generic_cobalt_z","bfe",          "bfe",                    "ocean_cobalt_omip_tracers_year_z","all","mean","none",2
# "generic_cobalt_z","bsi",          "bsi",                    "ocean_cobalt_omip_tracers_year_z","all","mean","none",2
# "generic_cobalt_z","phyn",         "phyn",                   "ocean_cobalt_omip_tracers_year_z","all","mean","none",2
# "generic_cobalt_z","phyp",         "phyp",                   "ocean_cobalt_omip_tracers_year_z","all","mean","none",2
# "generic_cobalt_z","phyfe",        "phyfe",                  "ocean_cobalt_omip_tracers_year_z","all","mean","none",2
# "generic_cobalt_z","physi",        "physi",                  "ocean_cobalt_omip_tracers_year_z","all","mean","none",2
# "generic_cobalt_z","co3",          "co3",                    "ocean_cobalt_omip_tracers_year_z","all","mean","none",2
# pending
# "generic_cobalt_z","co3nat",       "co3nat",                 "ocean_cobalt_omip_tracers_year_z","all","mean","none",2
# "generic_cobalt_z","co3abio",      "co3abio",                "ocean_cobalt_omip_tracers_year_z","all","mean","none",2
# "generic_cobalt_z","co3satcalc",   "co3satcalc",             "ocean_cobalt_omip_tracers_year_z","all","mean","none",2
# "generic_cobalt_z","co3satarag",   "co3satarag",             "ocean_cobalt_omip_tracers_year_z","all","mean","none",2
#
#=============================================================================================================================
# Oyr: 3-D Marine Biogeochemical Rates of Production and Removal:  ocean_cobalt_omip_rates_year_z
#=============================================================================================================================
# volcello is needed here of model will crash
 "ocean_model_z","volcello",        "volcello",               "ocean_cobalt_omip_rates_year_z","all","mean","none",2
 "generic_cobalt_z","pp",           "pp",                     "ocean_cobalt_omip_rates_year_z","all","mean","none",2
 "generic_cobalt_z","pnitrate",     "pnitrate",               "ocean_cobalt_omip_rates_year_z","all","mean","none",2
 "generic_cobalt_z","pbfe",         "pbfe",                   "ocean_cobalt_omip_rates_year_z","all","mean","none",2
 "generic_cobalt_z","pbsi",         "pbsi",                   "ocean_cobalt_omip_rates_year_z","all","mean","none",2
 "generic_cobalt_z","pcalc",        "pcalc",                  "ocean_cobalt_omip_rates_year_z","all","mean","none",2
 "generic_cobalt_z","parag",        "parag",                  "ocean_cobalt_omip_rates_year_z","all","mean","none",2
 "generic_cobalt_z","expc",         "expc",                   "ocean_cobalt_omip_rates_year_z","all","mean","none",2
 "generic_cobalt_z","expn",         "expn",                   "ocean_cobalt_omip_rates_year_z","all","mean","none",2
 "generic_cobalt_z","expp",         "expp",                   "ocean_cobalt_omip_rates_year_z","all","mean","none",2
 "generic_cobalt_z","expfe",        "expfe",                  "ocean_cobalt_omip_rates_year_z","all","mean","none",2
 "generic_cobalt_z","expsi",        "expsi",                  "ocean_cobalt_omip_rates_year_z","all","mean","none",2
 "generic_cobalt_z","expcalc",      "expcalc",                "ocean_cobalt_omip_rates_year_z","all","mean","none",2
 "generic_cobalt_z","exparag",      "exparag",                "ocean_cobalt_omip_rates_year_z","all","mean","none",2
 "generic_cobalt_z","remoc",        "remoc",                  "ocean_cobalt_omip_rates_year_z","all","mean","none",2
 "generic_cobalt_z","dcalc",        "dcalc",                  "ocean_cobalt_omip_rates_year_z","all","mean","none",2
 "generic_cobalt_z","darag",        "darag",                  "ocean_cobalt_omip_rates_year_z","all","mean","none",2
 "generic_cobalt_z","ppdiat",       "ppdiat",                 "ocean_cobalt_omip_rates_year_z","all","mean","none",2
 "generic_cobalt_z","ppdiaz",       "ppdiaz",                 "ocean_cobalt_omip_rates_year_z","all","mean","none",2
 "generic_cobalt_z","pppico",       "pppico",                 "ocean_cobalt_omip_rates_year_z","all","mean","none",2
 "generic_cobalt_z","ppmisc",       "ppmisc",                 "ocean_cobalt_omip_rates_year_z","all","mean","none",2
 "generic_cobalt_z","bddtdic",      "bddtdic",                "ocean_cobalt_omip_rates_year_z","all","mean","none",2
 "generic_cobalt_z","bddtdin",      "bddtdin",                "ocean_cobalt_omip_rates_year_z","all","mean","none",2
 "generic_cobalt_z","bddtdip",      "bddtdip",                "ocean_cobalt_omip_rates_year_z","all","mean","none",2
 "generic_cobalt_z","bddtdife",     "bddtdife",               "ocean_cobalt_omip_rates_year_z","all","mean","none",2
 "generic_cobalt_z","bddtdisi",     "bddtdisi",               "ocean_cobalt_omip_rates_year_z","all","mean","none",2
 "generic_cobalt_z","bddtalk",      "bddtalk",                "ocean_cobalt_omip_rates_year_z","all","mean","none",2
 "generic_cobalt_z","fescav",       "fescav",                 "ocean_cobalt_omip_rates_year_z","all","mean","none",2
 "generic_cobalt_z","fediss",       "fediss",                 "ocean_cobalt_omip_rates_year_z","all","mean","none",2
 "generic_cobalt_z","graz",         "graz",                   "ocean_cobalt_omip_rates_year_z","all","mean","none",2
#
# MOM6 ocean diagnostics files
"ocean_daily",            1, "days",   1, "days", "time"
"ocean_month_snap",       1, "months", 1, "days", "time"
"ocean_month",            1, "months", 1, "days", "time"
"ocean_month_z",          1, "months", 1, "days", "time"
"ocean_annual",          12, "months", 1, "days", "time"
"ocean_annual_z",        12, "months", 1, "days", "time"
"ocean_static",          -1, "months", 1, "days", "time" # ocean_static is a protected name. Do not change this line.
# -----------------------------------------------------------------------------------------
# CMIP6/OMIP Table G1: static information
 "ocean_model", "areacello",   "areacello",   "ocean_static", "all", "none", "none", 2
 "ocean_model", "deptho",      "deptho",      "ocean_static", "all", "none", "none", 2
#"ocean_model", "basin",       "basin",       "ocean_static", "all", "none", "none", 2  # in /archive/gold/datasets/OM4_025/
# "ocean_model", "hfgeou",      "hfgeou",      "ocean_static", "all", "none", "none", 2  # for static geothermal heat
 "ocean_model", "sftof",       "sftof",       "ocean_static", "all", "none", "none", 2
# Extra static geometry data beyond CMIP6/OMIP Table 2.1
 "ocean_model", "Coriolis",    "Coriolis",    "ocean_static", "all", "none", "none", 2
 "ocean_model", "geolon",      "geolon",      "ocean_static", "all", "none", "none", 2
 "ocean_model", "geolat",      "geolat",      "ocean_static", "all", "none", "none", 2
 "ocean_model", "geolon_c",    "geolon_c",    "ocean_static", "all", "none", "none", 2
 "ocean_model", "geolat_c",    "geolat_c",    "ocean_static", "all", "none", "none", 2
 "ocean_model", "geolon_u",    "geolon_u",    "ocean_static", "all", "none", "none", 2
 "ocean_model", "geolat_u",    "geolat_u",    "ocean_static", "all", "none", "none", 2
 "ocean_model", "geolon_v",    "geolon_v",    "ocean_static", "all", "none", "none", 2
 "ocean_model", "geolat_v",    "geolat_v",    "ocean_static", "all", "none", "none", 2
 "ocean_model", "wet",         "wet",         "ocean_static", "all", "none", "none", 2
 "ocean_model", "wet_c",       "wet_c",       "ocean_static", "all", "none", "none", 2
 "ocean_model", "wet_u",       "wet_u",       "ocean_static", "all", "none", "none", 2
 "ocean_model", "wet_v",       "wet_v",       "ocean_static", "all", "none", "none", 2
 "ocean_model", "dxt",         "dxt",         "ocean_static", "all", "none", "none", 2
 "ocean_model", "dyt",         "dyt",         "ocean_static", "all", "none", "none", 2
 "ocean_model", "dxCu",        "dxCu",        "ocean_static", "all", "none", "none", 2
 "ocean_model", "dyCu",        "dyCu",        "ocean_static", "all", "none", "none", 2
 "ocean_model", "dxCv",        "dxCv",        "ocean_static", "all", "none", "none", 2
 "ocean_model", "dyCv",        "dyCv",        "ocean_static", "all", "none", "none", 2
 "ocean_model", "areacello_cu","areacello_cu","ocean_static", "all", "none", "none", 2
 "ocean_model", "areacello_cv","areacello_cv","ocean_static", "all", "none", "none", 2
 "ocean_model", "areacello_bu","areacello_bu","ocean_static", "all", "none", "none", 2
# -----------------------------------------------------------------------------------------
# CMIP6/OMIP Table H1: scalar fields such as tracers, cell mass/volume, sea level, MLD
# Generally save annuals, and sometimes monthly and daily.
 "ocean_model_z", "volcello",     "volcello",         "ocean_annual_z",      "all", "mean", "none",2 # Cell measure for 3d data
 "ocean_model_z", "volcello",     "volcello",         "ocean_month_z",       "all", "mean", "none",2 # Cell measure for 3d data
 "ocean_model",   "volcello",     "volcello",         "ocean_annual",        "all", "mean", "none",2 # Cell measure for 3d data
# "ocean_model",   "volcello",     "volcello",         "ocean_month",         "all", "mean", "none",2 # Cell measure for 3d data
 "ocean_model",   "pbo",          "pbo",              "ocean_annual",        "all", "mean", "none",2
 "ocean_model",   "pbo",          "pbo",              "ocean_month",         "all", "mean", "none",2
# "ocean_model",   "pso",          "pso",              "ocean_annual",        "all", "mean", "none",2
# "ocean_model",   "pso",          "pso",              "ocean_month",         "all", "mean", "none",2
 "ocean_model",   "masscello",    "masscello",        "ocean_annual",        "all", "mean", "none",2
#"ocean_model",   "masscello",    "masscello",        "ocean_month",         "all", "mean", "none",2
 "ocean_model",   "thkcello",     "thkcello",         "ocean_annual",        "all", "mean", "none",2  # Only needed in native space a static field needs to be provided for CMIP6
#"ocean_model",   "thkcello",     "thkcello",         "ocean_month",         "all", "mean", "none",2
 "ocean_model",   "ssh",          "ssh",              "ocean_annual",        "all", "mean", "none",2
 "ocean_model",   "zos",          "zos",              "ocean_month",         "all", "mean", "none",2
 "ocean_model",   "ssh",          "ssh",              "ocean_month",         "all", "mean", "none",2
#  "ocean_model",   "zos",          "zos",              "ocean_daily",         "all", "mean", "none",2
  "ocean_model",   "ssh",          "ssh",              "ocean_daily",         "all", "mean", "none",2
# "ocean_model",   "zos",          "zosmin",           "ocean_daily",         "all", "min",  "none",2
# "ocean_model",   "zos",          "zosmax",           "ocean_daily",         "all", "max",  "none",2
 "ocean_model",   "ssh",          "sshmin",           "ocean_daily",         "all", "min",  "none",2
 "ocean_model",   "ssh",          "sshmax",           "ocean_daily",         "all", "max",  "none",2
 "ocean_model",   "zossq",        "zossq",            "ocean_annual",        "all", "mean", "none",2
 "ocean_model",   "zossq",        "zossq",            "ocean_month",         "all", "mean", "none",2
#"ocean_model",   "zostoga",      "zostoga",          "ocean_month",         "all", "mean", "none",2  # to be done offline
 "ocean_model",   "thetao",       "thetao",           "ocean_annual",        "all", "mean", "none",2  # if use pre-TEOS10
#"ocean_model",   "thetao",       "thetao",           "ocean_month",         "all", "mean", "none",2  # if use pre-TEOS10
 "ocean_model_z", "thetao",       "thetao",           "ocean_annual_z",      "all", "mean", "none",2  # if use pre-TEOS10
 "ocean_model_z", "thetao",       "thetao",           "ocean_month_z",       "all", "mean", "none",2  # if use pre-TEOS10
 "ocean_model_z", "thetao_xyave", "thetao_xyave",     "ocean_annual_z",      "all", "mean", "none",2  # if use pre-TEOS10
#"ocean_model",   "bigthetao",    "bigthetao",        "ocean_annual",        "all", "mean", "none",2  # if use TEOS10
#"ocean_model",   "bigthetao",    "bigthetao",        "ocean_month",         "all", "mean", "none",2  # if use TEOS10
 "ocean_model",   "tos",          "tos",              "ocean_annual",        "all", "mean", "none",2
 "ocean_model",   "tos",          "tos",              "ocean_month",         "all", "mean", "none",2
 "ocean_model",   "tos",          "tos",              "ocean_daily",         "all", "mean", "none",2
 "ocean_model",   "tos",          "tosmin",           "ocean_daily",         "all", "min" , "none",2
 "ocean_model",   "tos",          "tosmax",           "ocean_daily",         "all", "max" , "none",2
 "ocean_model",   "tossq",        "tossq",            "ocean_annual",        "all", "mean", "none",2
 "ocean_model",   "tossq",        "tossq",            "ocean_month",         "all", "mean", "none",2
 "ocean_model",   "tossq",        "tossq",            "ocean_daily",         "all", "mean", "none",2
 "ocean_model",   "tob",          "tob",              "ocean_annual",        "all", "mean", "none",2
 "ocean_model",   "tob",          "tob",              "ocean_month",         "all", "mean", "none",2
 "ocean_model",   "tob",          "tob",              "ocean_daily",         "all", "mean", "none",2
 "ocean_model",   "so",           "so",               "ocean_annual",        "all", "mean", "none",2
#"ocean_model",   "so",           "so",               "ocean_month",         "all", "mean", "none",2
 "ocean_model_z", "so",           "so",               "ocean_annual_z",      "all", "mean", "none",2
 "ocean_model_z", "so",           "so",               "ocean_month_z",       "all", "mean", "none",2
 "ocean_model_z", "so_xyave",     "so_xyave",         "ocean_annual_z",      "all", "mean", "none",2
 "ocean_model",   "sos",          "sos",              "ocean_annual",        "all", "mean", "none",2
 "ocean_model",   "sos",          "sos",              "ocean_month",         "all", "mean", "none",2
 "ocean_model",   "sos",          "sos",              "ocean_daily",         "all", "mean", "none",2
 "ocean_model",   "sossq",        "sossq",            "ocean_annual",        "all", "mean", "none",2
 "ocean_model",   "sossq",        "sossq",            "ocean_month",         "all", "mean", "none",2
 "ocean_model",   "sossq",        "sossq",            "ocean_daily",         "all", "mean", "none",2
 "ocean_model",   "sob",          "sob",              "ocean_annual",        "all", "mean", "none",2
 "ocean_model",   "sob",          "sob",              "ocean_month",         "all", "mean", "none",2
 "ocean_model",   "sob",          "sob",              "ocean_daily",         "all", "mean", "none",2
 # not registered
 #"ocean_model_z", "obvfsq",       "obvfsq",           "ocean_annual_z",      "all", "mean", "none",2
 #"ocean_model_z", "obvfsq",       "obvfsq",           "ocean_month_z",       "all", "mean", "none",2
# "ocean_model",   "mlotst",       "mlotst",           "ocean_annual",        "all", "mean", "none",2
# "ocean_model",   "mlotst",       "mlotst",           "ocean_month",         "all", "mean", "none",2
# "ocean_model",   "mlotstsq",     "mlotstsq",         "ocean_annual",        "all", "mean", "none",2
# "ocean_model",   "mlotstsq",     "mlotstsq",         "ocean_month",         "all", "mean", "none",2
 "ocean_model",   "mlotst",       "mlotstmin",        "ocean_annual",        "all", "min",  "none",2
 "ocean_model",   "mlotst",       "mlotstmin",        "ocean_month",         "all", "min",  "none",2
 "ocean_model",   "mlotst",       "mlotstmax",        "ocean_annual",        "all", "max",  "none",2
 "ocean_model",   "mlotst",       "mlotstmax",        "ocean_month",         "all", "max",  "none",2
#"ocean_model",   "msftbarot",    "msftbarot",        "ocean_month",         "all", "mean", "none",2  # to be done offline
# -----------------------------------------------------------------------------------------
# CMIP6/OMIP Table I1: components of vector fields
# (umo,vmo)  =net mass transport from residual mean velocity (model resolved + SGS)
# (uhml,vhml)=parameterized mixed layer restratification mass transport
# (uhGM,vhGM)=parameterized eddy-induced mass transport from GM
# (T_adx_2d,T_ady_2d) = heat transport by residual mean advection (yet to code neutral diffusion diagnostic)
# Offline calculations needed for meridional overturning streamfunctions.
#"ocean_model",  "uo",           "uo",               "ocean_annual",       "all", "mean", "none",2
 "ocean_model_z","uo",           "uo",               "ocean_annual_z",     "all", "mean", "none",2
 "ocean_model_z","uo",           "uo",               "ocean_month_z",      "all", "mean", "none",2
#"ocean_model",  "uo",           "uo",               "ocean_month",        "all", "mean", "none",2
#"ocean_model",  "vo",           "vo",               "ocean_annual",       "all", "mean", "none",2
 "ocean_model_z","vo",           "vo",               "ocean_annual_z",     "all", "mean", "none",2
 "ocean_model_z","vo",           "vo",               "ocean_month_z",      "all", "mean", "none",2
#"ocean_model",  "vo",           "vo",               "ocean_month",        "all", "mean", "none",2
#"ocean_model",  "umo",          "umo",              "ocean_annual",       "all", "mean", "none",2
 "ocean_model_z","umo",          "umo",              "ocean_annual_z",     "all", "mean", "none",2
 "ocean_model_z","umo",          "umo",              "ocean_month_z",      "all", "mean", "none",2
#"ocean_model",  "vmo",          "vmo",              "ocean_annual",       "all", "mean", "none",2
 "ocean_model_z","vmo",          "vmo",              "ocean_annual_z",     "all", "mean", "none",2
 "ocean_model_z","vmo",          "vmo",              "ocean_month_z",      "all", "mean", "none",2
#"ocean_model",  "wmo",          "wmo",              "ocean_annual",       "all", "mean", "none",2  # calculated offline
#"ocean_model",  "wmo",          "wmo",              "ocean_month",        "all", "mean", "none",2  # calculated offline
#"ocean_model",  "uhml",         "uhml",             "ocean_annual",       "all", "mean", "none",2
 "ocean_model_z","uhml",         "uhml",             "ocean_annual_z",     "all", "mean", "none",2
 "ocean_model_z","uhml",         "uhml",             "ocean_month_z",      "all", "mean", "none",2
#"ocean_model",  "vhml",         "vhml",             "ocean_annual",       "all", "mean", "none",2
 "ocean_model_z","vhml",         "vhml",             "ocean_annual_z",     "all", "mean", "none",2
 "ocean_model_z","vhml",         "vhml",             "ocean_month_z",      "all", "mean", "none",2
#"ocean_model",  "uhGM",         "uhGM",             "ocean_annual",       "all", "mean", "none",2
#"ocean_model_z","uhGM",         "uhGM",             "ocean_annual_z",     "all", "mean", "none",2
#"ocean_model_z","uhGM",         "uhGM",             "ocean_month_z",      "all", "mean", "none",2
#"ocean_model",  "vhGM",         "vhGM",             "ocean_annual",       "all", "mean", "none",2
#"ocean_model_z","vhGM",         "vhGM",             "ocean_annual_z",     "all", "mean", "none",2
#"ocean_model_z","vhGM",         "vhGM",             "ocean_month_z",      "all", "mean", "none",2
 "ocean_model_z","uh",           "uh",               "ocean_annual_z",     "all", "mean", "none",2
 "ocean_model_z","vh",           "vh",               "ocean_annual_z",     "all", "mean", "none",2
 "ocean_model_z","T_adx",        "T_adx",            "ocean_annual_z",     "all", "mean", "none",2
 "ocean_model_z","T_ady",        "T_ady",            "ocean_annual_z",     "all", "mean", "none",2
 "ocean_model",  "T_adx_2d",     "T_adx_2d",         "ocean_month",        "all", "mean", "none",2
 "ocean_model",  "T_ady_2d",     "T_ady_2d",         "ocean_month",        "all", "mean", "none",2
 "ocean_model",  "T_adx_2d",     "T_adx_2d",         "ocean_annual",       "all", "mean", "none",2
 "ocean_model",  "T_ady_2d",     "T_ady_2d",         "ocean_annual",       "all", "mean", "none",2
 "ocean_model_z","S_adx",        "S_adx",            "ocean_annual_z",     "all", "mean", "none",2
 "ocean_model_z","S_ady",        "S_ady",            "ocean_annual_z",     "all", "mean", "none",2
 "ocean_model",  "S_adx_2d",     "S_adx_2d",         "ocean_month",        "all", "mean", "none",2
 "ocean_model",  "S_ady_2d",     "S_ady_2d",         "ocean_month",        "all", "mean", "none",2
# -----------------------------------------------------------------------------------------
# CMIP6/OMIP Table J1: in support of mass transport through straits
# net transport of mass through straits is either done offline using
# umo_2d and vmo_2d or via the Sections output just below.
 "ocean_model",  "umo_2d",       "umo_2d",      "ocean_annual",        "all", "mean", "none",2
 "ocean_model",  "vmo_2d",       "vmo_2d",      "ocean_annual",        "all", "mean", "none",2
 "ocean_model",  "umo_2d",       "umo_2d",      "ocean_month",         "all", "mean", "none",2
 "ocean_model",  "vmo_2d",       "vmo_2d",      "ocean_month",         "all", "mean", "none",2
# -----------------------------------------------------------------------------------------
# CMIP6/OMIP Table K1: surface mass fluxes
 "ocean_model",  "prlq",         "prlq",             "ocean_annual",       "all", "mean", "none",2
 "ocean_model",  "prsn",         "prsn",             "ocean_annual",       "all", "mean", "none",2
 "ocean_model",  "evs",          "evs",              "ocean_annual",       "all", "mean", "none",2
 "ocean_model",  "friver",       "friver",           "ocean_annual",       "all", "mean", "none",2
# "ocean_model",  "ficeberg",     "ficeberg",         "ocean_annual",       "all", "mean", "none",2
# "ocean_model",  "fsitherm",     "fsitherm",         "ocean_annual",       "all", "mean", "none",2  # need code to split ice melt from prlq
 "ocean_model",  "wfo",          "wfo",              "ocean_annual",       "all", "mean", "none",2
 "ocean_model",  "prlq",         "prlq",             "ocean_month",        "all", "mean", "none",2  # MOM6 has ice melt/form added to prlq
 "ocean_model",  "prsn",         "prsn",             "ocean_month",        "all", "mean", "none",2
 "ocean_model",  "evs",          "evs",              "ocean_month",        "all", "mean", "none",2
 "ocean_model",  "friver",       "friver",           "ocean_month",        "all", "mean", "none",2
 "ocean_model",  "ficeberg",     "ficeberg",         "ocean_month",        "all", "mean", "none",2
 "ocean_model",  "fsitherm",     "fsitherm",         "ocean_month",        "all", "mean", "none",2  # need code to split ice melt from prlq
 "ocean_model",  "wfo",          "wfo",              "ocean_month",        "all", "mean", "none",2
# extra mass flux information beyond CMIP6/OMIP Table K1
 "ocean_model", "net_massout", "net_massout", "ocean_annual", "all", "mean", "none",2
 "ocean_model", "net_massin",  "net_massin",  "ocean_annual", "all", "mean", "none",2
 "ocean_model", "net_massout", "net_massout", "ocean_month",  "all", "mean", "none",2
 "ocean_model", "net_massin",  "net_massin",  "ocean_month",  "all", "mean", "none",2
# -----------------------------------------------------------------------------------------
# CMIP6/OMIP Table K2: surface salt fluxes
 "ocean_model",  "sfdsi",        "sfdsi",            "ocean_annual",       "all", "mean", "none",2
#"ocean_model",  "sfriver",      "sfriver",          "ocean_annual",       "all", "mean", "none",2  # to be coded if rivers have salt
 "ocean_model",  "sfdsi",        "sfdsi",            "ocean_month",        "all", "mean", "none",2
#"ocean_model",  "sfriver",      "sfriver",          "ocean_month",        "all", "mean", "none",2  # to be coded if rivers have salt
# -----------------------------------------------------------------------------------------
# CMIP6/OMIP Table K3: boundary heat fluxes
# "ocean_model",  "hfgeou",          "hfgeou",           "ocean_annual",       "all", "mean", "none",2  # geothermal heat flux is static
 "ocean_model",  "hfrainds",        "hfrainds",         "ocean_annual",       "all", "mean", "none",2
 "ocean_model",  "hfevapds",        "hfevapds",         "ocean_annual",       "all", "mean", "none",2
 "ocean_model",  "hfrunoffds",      "hfrunoffds",       "ocean_annual",       "all", "mean", "none",2
 "ocean_model",  "hfsnthermds",     "hfsnthermds",      "ocean_annual",       "all", "mean", "none",2
 "ocean_model",  "hfsifrazil",      "hfsifrazil",       "ocean_annual",       "all", "mean", "none",2
# "ocean_model",  "hfibthermds",     "hfibthermds",      "ocean_annual",       "all", "mean", "none",2
# "ocean_model",  "hfsolidrunoffds", "hfsolidrunoffds",  "ocean_annual",       "all", "mean", "none",2  # =0 if ice = 0C # not registered
 "ocean_model",  "rlntds",          "rlntds",           "ocean_annual",       "all", "mean", "none",2
 "ocean_model",  "hflso",           "hflso",            "ocean_annual",       "all", "mean", "none",2
 "ocean_model",  "hfsso",           "hfsso",            "ocean_annual",       "all", "mean", "none",2
 "ocean_model",  "rsntds",          "rsntds",           "ocean_annual",       "all", "mean", "none",2
 "ocean_model",  "rsdo",            "rsdo",             "ocean_annual",       "all", "mean", "none",2
 "ocean_model",  "hfds",            "hfds",             "ocean_annual",       "all", "mean", "none",2
# "ocean_model",  "hfgeou",          "hfgeou",           "ocean_month",        "all", "mean", "none",2  # geothermal heat flux is static
 "ocean_model",  "hfrainds",        "hfrainds",         "ocean_month",        "all", "mean", "none",2  # heat content of lprec fprec condensate
 "ocean_model",  "hfevapds",        "hfevapds",         "ocean_month",        "all", "mean", "none",2  # heat content of mass leaving ocean
 "ocean_model",  "hfrunoffds",      "hfrunoffds",       "ocean_month",        "all", "mean", "none",2  # heat content of lrunoff frunoff
 "ocean_model",  "hfsnthermds",     "hfsnthermds",      "ocean_month",        "all", "mean", "none",2  # latent heat to melt snow
 "ocean_model",  "hfsifrazil",      "hfsifrazil",       "ocean_month",        "all", "mean", "none",2  # frazil formation
#"ocean_model",  "hfsithermds",     "hfsithermds",      "ocean_month",        "all", "mean", "none",2  # computed in SIS2
 "ocean_model",  "hfibthermds",     "hfibthermds",      "ocean_month",        "all", "mean", "none",2  # latent heat to melt icebergs
# "ocean_model",  "hfsolidrunoffds", "hfsolidrunoffds",  "ocean_month",        "all", "mean", "none",2  # ne 0 since ice has SST
 "ocean_model",  "rlntds",          "rlntds",           "ocean_month",        "all", "mean", "none",2  # longwave down
 "ocean_model",  "hflso",           "hflso",            "ocean_month",        "all", "mean", "none",2  # latent heat for evap+melt
 "ocean_model",  "hfsso",           "hfsso",            "ocean_month",        "all", "mean", "none",2  # sensible from air-sea and ice-sea
 "ocean_model",  "rsntds",          "rsntds",           "ocean_month",        "all", "mean", "none",2  # shortwave
 "ocean_model",  "hfds",            "hfds",             "ocean_month",        "all", "mean", "none",2  # total heat entering ocean surface
 "ocean_model",  "rsdo",            "rsdo",             "ocean_month_z",        "all", "mean", "none",2  # penetrative shortwave flux at interface
# Extra heat flux terms beyond Table K3 from CMIP6/OMIP
 "ocean_model", "net_heat_coupler",       "net_heat_coupler",       "ocean_annual", "all", "mean", "none",2
 "ocean_model", "heat_content_massin",    "heat_content_massin",    "ocean_annual", "all", "mean", "none",2
 "ocean_model", "heat_content_massout",   "heat_content_massout",   "ocean_annual", "all", "mean", "none",2
 "ocean_model", "heat_content_surfwater", "heat_content_surfwater", "ocean_annual", "all", "mean", "none",2
 "ocean_model", "heat_content_fprec",     "heat_content_fprec",     "ocean_annual", "all", "mean", "none",2
 "ocean_model", "heat_content_cond",      "heat_content_cond",      "ocean_annual", "all", "mean", "none",2
 "ocean_model", "LwLatSens",              "LwLatSens",              "ocean_annual", "all", "mean", "none",2
 "ocean_model", "Heat_PmE",               "Heat_PmE",               "ocean_annual", "all", "mean", "none",2
 "ocean_model", "nonpenSW",               "nonpenSW",               "ocean_annual", "all", "mean", "none",2
#"ocean_model", "internal_heat",          "internal_heat",          "ocean_annual", "all", "mean", "none",2
 "ocean_model", "net_heat_coupler",       "net_heat_coupler",       "ocean_month", "all", "mean", "none",2
 "ocean_model", "heat_content_massin",    "heat_content_massin",    "ocean_month", "all", "mean", "none",2
 "ocean_model", "heat_content_massout",   "heat_content_massout",   "ocean_month", "all", "mean", "none",2
 "ocean_model", "heat_content_surfwater", "heat_content_surfwater", "ocean_month", "all", "mean", "none",2
 "ocean_model", "heat_content_fprec",     "heat_content_fprec",     "ocean_month", "all", "mean", "none",2
 "ocean_model", "heat_content_cond",      "heat_content_cond",      "ocean_month", "all", "mean", "none",2
 "ocean_model", "LwLatSens",              "LwLatSens",              "ocean_month", "all", "mean", "none",2
 "ocean_model", "Heat_PmE",               "Heat_PmE",               "ocean_month", "all", "mean", "none",2
#  "ocean_model", "nonpenSW",               "nonpenSW",               "ocean_month", "all", "mean", "none",2
#"ocean_model", "internal_heat",          "internal_heat",          "ocean_month", "all", "mean", "none",2
# -----------------------------------------------------------------------------------------
# CMIP6/OMIP Table K4: boundary momentum fluxes
 "ocean_model",  "tauuo",        "tauuo",            "ocean_annual",       "all", "mean", "none",2
 "ocean_model",  "tauvo",        "tauvo",            "ocean_annual",       "all", "mean", "none",2
 "ocean_model",  "tauuo",        "tauuo",            "ocean_month",        "all", "mean", "none",2
 "ocean_model",  "tauvo",        "tauvo",            "ocean_month",        "all", "mean", "none",2
# extra mechanical forcing beyond CMIP6/OMIP Table K4
 "ocean_model", "ustar",  "ustar",  "ocean_annual", "all", "mean", "none",2
 "ocean_model", "ustar",  "ustar",  "ocean_month",  "all", "mean", "none",2
# -----------------------------------------------------------------------------------------
# CMIP6/OMIP/BGC : this table should be computed in generic tracer code
#"ocean_model",  "fgcfc11",      "fgcfc11",          "ocean_month",        "all", "mean", "none",2
#"ocean_model",  "fgcfc12",      "fgcfc12",          "ocean_month",        "all", "mean", "none",2
#"ocean_model",  "fgsf6",        "fgsf6",            "ocean_month",        "all", "mean", "none",2
# -----------------------------------------------------------------------------------------
# CMIP6/OMIP Table L1: table of heat and salt tendencies
 "ocean_model",    "opottempmint",                 "opottempmint",                   "ocean_annual",     "all", "mean", "none",2
#"ocean_model",    "ocontempmint",                 "ocontempmint",                   "ocean_annual",     "all", "mean", "none",2  # to be coded if use TEOS10
 "ocean_model",    "somint",                       "somint",                         "ocean_annual",     "all", "mean", "none",2
 "ocean_model_z",  "rsdoabsorb",                   "rsdoabsorb",                     "ocean_annual_z",   "all", "mean", "none",2
 "ocean_model_z",  "opottemptend",                 "opottemptend",                   "ocean_annual_z",   "all", "mean", "none",2
#"ocean_model_z",  "opottemprmadvect",             "opottemprmadvect",               "ocean_annual_z",   "all", "mean", "none",2 # T_advection_xy+Th_tendency_vert_remap
# "ocean_model",    "opottemppmdiff",               "opottemppmdiff",                 "ocean_annual",     "all", "mean", "none",2
 "ocean_model_z",  "opottempdiff",                 "opottempdiff",                   "ocean_annual_z",   "all", "mean", "none",2
 "ocean_model_z",  "osalttend",                    "osalttend",                      "ocean_annual_z",   "all", "mean", "none",2
#"ocean_model_z",  "osaltrmadvect",                "osaltrmadvect",                  "ocean_annual_z",   "all", "mean", "none",2 # S_advection_xy+Sh_tendency_vert_remap
 "ocean_model_z",  "osaltpmdiff",                  "osaltpmdiff",                    "ocean_annual_z",   "all", "mean", "none",2
 "ocean_model_z",  "osaltdiff",                    "osaltdiff",                      "ocean_annual_z",   "all", "mean", "none",2
 "ocean_model_z",  "frazil_heat_tendency",         "frazil_heat_tendency",           "ocean_annual_z",   "all", "mean", "none",2
 "ocean_model_z",  "T_advection_xy",               "T_advection_xy",                 "ocean_annual_z",   "all", "mean", "none",2
 "ocean_model_z",  "S_advection_xy",               "S_advection_xy",                 "ocean_annual_z",   "all", "mean", "none",2
 "ocean_model_z",  "Th_tendency_vert_remap",       "Th_tendency_vert_remap",         "ocean_annual_z",   "all", "mean", "none",2
 "ocean_model_z",  "Sh_tendency_vert_remap",       "Sh_tendency_vert_remap",         "ocean_annual_z",   "all", "mean", "none",2
 "ocean_model_z","boundary_forcing_heat_tendency", "boundary_forcing_heat_tendency", "ocean_annual_z",   "all", "mean", "none",2
 "ocean_model_z","boundary_forcing_salt_tendency", "boundary_forcing_salt_tendency", "ocean_annual_z",   "all", "mean", "none",2
# -----------------------------------------------------------------------------------------
# CMIP6/OMIP Table M1: vertical tracer diffusivities and potential energy dissipation
"ocean_model_z",  "difvho",     "difvho",           "ocean_annual_z",      "all", "mean", "none",2
"ocean_model_z",  "difvso",     "difvso",           "ocean_annual_z",      "all", "mean", "none",2
#"ocean_model",    "tnpeo",      "tnpeo",            "ocean_annual",        "all", "mean", "none",2  # code needed
# -----------------------------------------------------------------------------------------
# CMIP6/OMIP Table N1: lateral viscosity and diffusivities and impact on kinetic energy
#"ocean_model",  "diftrblo",     "diftrblo",         "ocean_annual",        "all", "mean", "none",2
#"ocean_model",  "diftrelo",     "diftrelo",         "ocean_annual",        "all", "mean", "none",2  # when neutral tracer diffusion
 "ocean_model",  "difmxylo",     "difmxylo",         "ocean_annual",        "all", "mean", "none",2  # save if use Laplacian visc
 "ocean_model",  "difmxybo",     "difmxybo",         "ocean_annual",        "all", "mean", "none",2
 #"ocean_model",  "dispkexyfo",   "dispkexyfo",       "ocean_annual",        "all", "mean", "none",2  # not registered
#"ocean_model",  "tnkebto",      "tnkebto",          "ocean_annual",        "all", "mean", "none",2
 "ocean_model_z","difmxybo",     "difmxybo",         "ocean_annual_z",      "all", "mean", "none",2
 "ocean_model_z","dispkexyfo",   "dispkexyfo",       "ocean_annual_z",      "all", "mean", "none",2
#############################################################################################
###### Diagnostics in addition to CMIP6/OMIP request#########################################
# -----------------------------------------------------------------------------------------
# High-frequency
 "ocean_model", "SSU",          "ssu",              "ocean_daily", "all", "mean", "none",2
 "ocean_model", "SSV",          "ssv",              "ocean_daily", "all", "mean", "none",2
#"ocean_model", "tos",          "tos_max",          "ocean_daily", "all", "max",  "none",2
#"ocean_model", "tos",          "tos_min",          "ocean_daily", "all", "min",  "none",2
 "ocean_model", "ePBL_h_ML",    "omldamax",         "ocean_daily", "all", "max",  "none",2
# -----------------------------------------------------------------------------------------
# various fields
 "ocean_model",   "e",                "e",                  "ocean_annual",   "all", "mean", "none",2
#"ocean_model",   "e",                "e",                  "ocean_month",    "all", "mean", "none",2
 "ocean_model",   "speed",            "speed",              "ocean_annual",   "all", "mean", "none",2
 "ocean_model",   "speed",            "speed",              "ocean_month",   "all", "mean", "none",2
 "ocean_model",   "KE",               "KE",                 "ocean_annual",   "all", "mean", "none",2
# "ocean_model",   "KE",               "KE",                 "ocean_month",   "all", "mean", "none",2
 "ocean_model",   "mass_wt",          "mass_wt",            "ocean_annual",   "all", "mean", "none",2
"ocean_model_z", "Kd_interface",     "Kd_interface",       "ocean_annual_z", "all", "mean", "none",2
"ocean_model_z", "Kd_shear",         "Kd_shear",           "ocean_annual_z", "all", "mean", "none",2
"ocean_model_z", "Kd_itides",        "Kd_itides",          "ocean_annual_z", "all", "mean", "none",2
"ocean_model_z", "Kd_BBL",           "Kd_BBL",             "ocean_annual_z", "all", "mean", "none",2
"ocean_model_z", "Kd_ePBL",          "Kd_ePBL",            "ocean_annual_z", "all", "mean", "none",2
"ocean_model_z", "Kd_heat",          "Kd_heat",            "ocean_annual_z", "all", "mean", "none",2
"ocean_model_z", "Kd_salt",          "Kd_salt",            "ocean_annual_z", "all", "mean", "none",2
# "ocean_model",   "TKE_tidal",        "TKE_tidal",          "ocean_annual",   "all", "mean", "none",2
# "ocean_model",   "TKE_itidal",       "TKE_itidal",         "ocean_annual",   "all", "mean", "none",2
# OLD MLD_003
 "ocean_model",   "MLD_003",          "MLD_003",            "ocean_annual",   "all", "mean", "none",2
 "ocean_model",   "MLD_003",          "MLD_003",            "ocean_month",    "all", "mean", "none",2
 "ocean_model",   "MLD_003",          "MLD_003_min",        "ocean_annual",   "all", "min",  "none",2
 "ocean_model",   "MLD_003",          "MLD_003_max",        "ocean_annual",   "all", "max",  "none",2
# "ocean_model",   "MLD_003",          "MLD_DBM",            "ocean_annual",   "all", "mean", "none",2
# "ocean_model",   "MLD_003",          "MLD_DBM",            "ocean_month",    "all", "mean", "none",2
# "ocean_model",   "MLD_003",          "MLD_DBM_min",        "ocean_annual",   "all", "min",  "none",2
# "ocean_model",   "MLD_003",          "MLD_DBM_max",        "ocean_annual",   "all", "max",  "none",2
# "ocean_model",   "MLD_user",          "MLD_003",            "ocean_annual",   "all", "mean", "none",2
# "ocean_model",   "MLD_user",          "MLD_003",            "ocean_month",    "all", "mean", "none",2
# "ocean_model",   "MLD_user",          "MLD_003_min",        "ocean_annual",   "all", "min",  "none",2
# "ocean_model",   "MLD_user",          "MLD_003_max",        "ocean_annual",   "all", "max",  "none",2
 "ocean_model",   "MLD_restrat",      "MLD_restrat",        "ocean_month",    "all", "mean", "none",2
 "ocean_model",   "udml_restrat",     "udml_restrat",       "ocean_month",    "all", "mean", "none",2
 "ocean_model",   "vdml_restrat",     "vdml_restrat",       "ocean_month",    "all", "mean", "none",2
 "ocean_model",   "uml_restrat",      "uml_restrat",        "ocean_month",    "all", "mean", "none",2
 "ocean_model",   "vml_restrat",      "vml_restrat",        "ocean_month",    "all", "mean", "none",2
 "ocean_model",   "MLD_EN1",          "MLD_EN1",            "ocean_annual",   "all", "mean", "none",2
 "ocean_model",   "MLD_EN1",          "MLD_EN1",            "ocean_month",    "all", "mean", "none",2
#"ocean_model",   "MSTAR_LT",         "MSTAR_LT",           "ocean_annual",   "all", "mean", "none",2
 "ocean_model",   "MSTAR",            "MSTAR",              "ocean_annual",   "all", "mean", "none",2
#"ocean_model",   "MSTAR_LT",         "MSTAR_LT",           "ocean_month",    "all", "mean", "none",2
 "ocean_model",   "MSTAR",            "MSTAR",              "ocean_month",    "all", "mean", "none",2
#"ocean_model",   "vintage",          "vintage",            "ocean_annual",   "all", "mean", "none",2
# MEKE not used
# "ocean_model",   "MEKE_Ue",          "MEKE_Ue",            "ocean_annual",   "all", "mean", "none",2
# "ocean_model",   "MEKE_Le",          "MEKE_Le",            "ocean_annual",   "all", "mean", "none",2
# "ocean_model",   "MEKE_KH",          "MEKE_KH",            "ocean_annual",   "all", "mean", "none",2
 "ocean_model",   "subML_N2",         "subML_N2",           "ocean_annual",   "all", "mean", "none",2
 "ocean_model",   "tos",              "tos_max",            "ocean_annual",   "all", "max",  "none",2
 "ocean_model",   "tos",              "tos_min",            "ocean_annual",   "all", "min",  "none",2
 "ocean_model_z", "rhopot0",       "rhopot0",           "ocean_month_z",      "all", "mean", "none",2 
 "ocean_model_z", "rhopot0",       "rhopot0",           "ocean_annual_z",      "all", "mean", "none",2 
 "ocean_model_z", "rhoinsitu",       "rhoinsitu",           "ocean_month_z",      "all", "mean", "none",2 
 "ocean_model_z", "rhoinsitu",       "rhoinsitu",           "ocean_annual_z",      "all", "mean", "none",2
# -----------------------------------------------------------------------------------------
# Monthly snapshots
 "ocean_model", "mass_wt",     "mass_wt",     "ocean_month_snap", "all", "none", "none",2
 "ocean_model", "opottempmint","opottempmint","ocean_month_snap", "all", "none", "none",2
 "ocean_model", "somint",      "somint",      "ocean_month_snap", "all", "none", "none",2
# -----------------------------------------------------------------------------------------
# tracer concentration time tendencies due to various processes
# vertical diffusion tendencies for T and S
"ocean_model","diabatic_diff_temp_tendency","diabatic_diff_temp_tendency","ocean_annual","all","mean","none",2
"ocean_model","diabatic_diff_saln_tendency","diabatic_diff_saln_tendency","ocean_annual","all","mean","none",2
# neutral diffusion tendencies for T and S
#"ocean_model","ndiff_tracer_conc_tendency_T","ndiff_tracer_conc_tendency_T" ,"ocean_annual","all","mean","none",2
#"ocean_model","ndiff_tracer_conc_tendency_S","ndiff_tracer_conc_tendency_S" ,"ocean_annual","all","mean","none",2
# "ocean_model","opottemppmdiff_2d"           ,"opottemppmdiff_2d"            ,"ocean_annual","all","mean","none",2
# "ocean_model","osaltpmdiff_2d"              ,"osaltpmdiff_2d"               ,"ocean_annual","all","mean","none",2
# net tendencies and lateral advection tendencies for T and S
 "ocean_model", "T_tendency",        "T_tendency",         "ocean_annual","all","mean","none",2
 "ocean_model", "S_tendency",        "S_tendency",         "ocean_annual","all","mean","none",2
 "ocean_model", "opottemptend_2d",   "opottemptend_2d",    "ocean_annual","all","mean","none",2
 "ocean_model", "osalttend_2d",      "osalttend_2d",       "ocean_annual","all","mean","none",2
 "ocean_model", "T_advection_xy_2d", "T_advection_xy_2d",  "ocean_annual","all","mean","none",2
 "ocean_model", "S_advection_xy_2d", "S_advection_xy_2d",  "ocean_annual","all","mean","none",2
# tendencies from vertical remapping for T and S
"ocean_model","T_tendency_vert_remap",     "T_tendency_vert_remap",     "ocean_annual","all","mean","none",2
"ocean_model","S_tendency_vert_remap",     "S_tendency_vert_remap",     "ocean_annual","all","mean","none",2
"ocean_model","Th_tendency_vert_remap_2d", "Th_tendency_vert_remap_2d", "ocean_annual","all","mean","none",2
"ocean_model","Sh_tendency_vert_remap_2d", "Sh_tendency_vert_remap_2d", "ocean_annual","all","mean","none",2
# tendencies from boundary terms which have a 3d contribution
"ocean_model","frazil_heat_tendency_2d"           ,"frazil_heat_tendency_2d",          "ocean_annual","all","mean","none",2
"ocean_model","boundary_forcing_heat_tendency_2d" ,"boundary_forcing_heat_tendency_2d","ocean_annual","all","mean","none",2
"ocean_model","boundary_forcing_salt_tendency_2d" ,"boundary_forcing_salt_tendency_2d","ocean_annual","all","mean","none",2
## output files
"ice_daily",              1, "days",   1, "days", "time"
"ice_month",              1, "months", 1, "days", "time"
"ice_static",            -1, "months", 1, "days", "time"
#================
# ICE DIAGNOSTICS
#================
 "ice_model", "CELL_AREA",  "CELL_AREA",    "ice_static", "all", "none", "none", 2
 "ice_model", "COSROT",     "COSROT",       "ice_static", "all", "none", "none", 2
 "ice_model", "GEOLAT",     "GEOLAT",       "ice_static", "all", "none", "none", 2
 "ice_model", "GEOLON",     "GEOLON",       "ice_static", "all", "none", "none", 2
 "ice_model", "SINROT",     "SINROT",       "ice_static", "all", "none", "none", 2
# Daily sea-ice
#"ice_model", "SST",        "SST",          "ice_daily", "all", "mean", "none", 2
# "ice_model", "SSH",        "SSH",          "ice_daily", "all", "mean", "none", 2
# "ice_model", "SSS",        "SSS",          "ice_daily", "all", "mean", "none", 2
 "ice_model", "EXT",        "EXT",          "ice_daily", "all", "mean", "none", 2
 "ice_model", "siconc",     "siconc",       "ice_daily", "all", "mean", "none", 2
# Monthly sea-ice
# "ice_model", "CELL_AREA",  "CELL_AREA",    "ice_month", "all", "none", "none", 2
# "ice_model", "COSROT",     "COSROT",       "ice_month", "all", "none", "none", 2
# "ice_model", "GEOLAT",     "GEOLAT",       "ice_month", "all", "none", "none", 2
# "ice_model", "GEOLON",     "GEOLON",       "ice_month", "all", "none", "none", 2
# "ice_model", "SINROT",     "SINROT",       "ice_month", "all", "none", "none", 2
#"ice_model", "AGE",        "AGE",          "ice_month", "all", "mean", "none", 2
 "ice_model", "ALB",        "ALB",          "ice_month", "all", "mean", "none", 2
 "ice_model", "BHEAT",      "BHEAT",        "ice_month", "all", "mean", "none", 2
 "ice_model", "BMELT",      "BMELT",        "ice_month", "all", "mean", "none", 2
 "ice_model", "BSNK",       "BSNK",         "ice_month", "all", "mean", "none", 2
# "ice_model", "CALVING",    "CALVING",      "ice_month", "all", "mean", "none", 2
# "ice_model", "CALVING_HFLX","CALVING_HFLX","ice_month", "all", "mean", "none", 2
 "ice_model", "CN",         "CN",           "ice_month", "all", "mean", "none", 2
 "ice_model", "E2MELT",     "E2MELT",       "ice_month", "all", "mean", "none", 2
# "ice_model", "EVAP",       "EVAP",         "ice_month", "all", "mean", "none", 2
 "ice_model", "EXT",        "EXT",          "ice_month", "all", "mean", "none", 2
 "ice_model", "EXT",        "EXT_MIN",      "ice_month", "all", "min",  "none", 2
 "ice_model", "EXT",        "EXT_MAX",      "ice_month", "all", "max",  "none", 2
 "ice_model", "FA_X",       "FA_X",         "ice_month", "all", "mean", "none", 2
 "ice_model", "FA_Y",       "FA_Y",         "ice_month", "all", "mean", "none", 2
#"ice_model", "FC_X",       "FC_X",         "ice_month", "all", "mean", "none", 2
#"ice_model", "FC_Y",       "FC_Y",         "ice_month", "all", "mean", "none", 2
 "ice_model", "FI_X",       "FI_X",         "ice_month", "all", "mean", "none", 2
 "ice_model", "FI_Y",       "FI_Y",         "ice_month", "all", "mean", "none", 2
#"ice_model", "FW_X",       "FW_X",         "ice_month", "all", "mean", "none", 2
#"ice_model", "FW_Y",       "FW_Y",         "ice_month", "all", "mean", "none", 2
 "ice_model", "FRAZIL",     "FRAZIL",       "ice_month", "all", "mean", "none", 2
#"ice_model", "HI_PART",    "HI_PART",      "ice_month", "all", "mean", "none", 2
  "ice_model", "IX_TRANS",   "IX_TRANS",     "ice_month", "all", "mean", "none", 2
 "ice_model", "IY_TRANS",   "IY_TRANS",     "ice_month", "all", "mean", "none", 2
# "ice_model", "LH",         "LH",           "ice_month", "all", "mean", "none", 2
 "ice_model", "LSNK",       "LSNK",         "ice_month", "all", "mean", "none", 2
 "ice_model", "LSRC",       "LSRC",         "ice_month", "all", "mean", "none", 2
# "ice_model", "LW",         "LW",           "ice_month", "all", "mean", "none", 2
#"ice_model", "LWDN",       "LWDN",         "ice_month", "all", "mean", "none", 2
 "ice_model", "RAIN",       "RAIN",         "ice_month", "all", "mean", "none", 2
#"ice_model", "RDG_RATE",   "RDG_RATE",     "ice_month", "all", "mean", "none", 2
#"ice_model", "RDG_FRAC",   "RDG_FRAC",     "ice_month", "all", "mean", "none", 2
# "ice_model", "RUNOFF",     "RUNOFF",       "ice_month", "all", "mean", "none", 2
#"ice_model", "RUNOFF_HFLX","RUNOFF_HFLX",  "ice_month", "all", "mean", "none", 2
 "ice_model", "SALTF",      "SALTF",        "ice_month", "all", "mean", "none", 2
# "ice_model", "SH",         "SH",           "ice_month", "all", "mean", "none", 2
#"ice_model", "SIGI",       "SIGI",         "ice_month", "all", "mean", "none", 2
#"ice_model", "SIGII",      "SIGII",        "ice_month", "all", "mean", "none", 2
#"ice_model", "SLP",        "SLP",          "ice_month", "all", "mean", "none", 2
 "ice_model", "SNOWFL",     "SNOWFL",       "ice_month", "all", "mean", "none", 2
 "ice_model", "SN2IC",      "SN2IC",        "ice_month", "all", "mean", "none", 2
# "ice_model", "SSH",        "SSH",          "ice_month", "all", "mean", "none", 2
# "ice_model", "SSS",        "SSS",          "ice_month", "all", "mean", "none", 2
# "ice_model", "SST",        "SST",          "ice_month", "all", "mean", "none", 2
#"ice_model", "STRENGTH",   "STRENGTH",     "ice_month", "all", "mean", "none", 2
#"ice_model", "STRAIN_ANGLE","STRAIN_ANGLE","ice_month", "all", "mean", "none", 2
# "ice_model", "SW",         "SW",           "ice_month", "all", "mean", "none", 2
#"ice_model", "SWDN",       "SWDN",         "ice_month", "all", "mean", "none", 2
#"ice_model", "SW_NIR_DIF", "SW_NIR_DIF",   "ice_month", "all", "mean", "none", 2
#"ice_model", "SW_NIR_DIR", "SW_NIR_DIR",   "ice_month", "all", "mean", "none", 2
#"ice_model", "SW_VIS",     "SW_VIS",       "ice_month", "all", "mean", "none", 2
#"ice_model", "SW_VIS_DIF", "SW_VIS_DIF",   "ice_month", "all", "mean", "none", 2
#"ice_model", "SW_VIS_DIR", "SW_VIS_DIR",   "ice_month", "all", "mean", "none", 2
 "ice_model", "TMELT",      "TMELT",        "ice_month", "all", "mean", "none", 2
 "ice_model", "TSN",        "TSN",           "ice_month", "all", "mean", "none", 2
 "ice_model", "T1",         "T1",           "ice_month", "all", "mean", "none", 2
 "ice_model", "T2",         "T2",           "ice_month", "all", "mean", "none", 2
 "ice_model", "T3",         "T3",           "ice_month", "all", "mean", "none", 2
 "ice_model", "T4",         "T4",           "ice_month", "all", "mean", "none", 2
# "ice_model", "UO",         "UO",           "ice_month", "all", "mean", "none", 2
# "ice_model", "VO",         "VO",           "ice_month", "all", "mean", "none", 2
 "ice_model", "XPRT",       "XPRT",         "ice_month", "all", "mean", "none", 2
 "ice_model", "siu",        "siu",          "ice_month", "all", "mean", "none", 2
 "ice_model", "siv",        "siv",          "ice_month", "all", "mean", "none", 2
 "ice_model", "sispeed",    "sispeed",      "ice_month", "all", "mean", "none", 2
 "ice_model", "STRENGTH_hf","STRENGTH_hf",  "ice_month", "all", "mean", "none", 2
 "ice_model", "sitimefrac", "sitimefrac",   "ice_month", "all", "mean", "none", 2
 "ice_model", "sitemptop",  "sitemptop",    "ice_month", "all", "mean", "none", 2
 "ice_model", "siconc",     "siconc",       "ice_month", "all", "mean", "none", 2
 "ice_model", "sisnconc",   "sisnconc",     "ice_month", "all", "mean", "none", 2
 "ice_model", "simass",     "simass",       "ice_month", "all", "mean", "none", 2
 "ice_model", "sisnmass",   "sisnmass",     "ice_month", "all", "mean", "none", 2
 "ice_model", "sisnthick",  "sisnthick",    "ice_month", "all", "mean", "none", 2
 "ice_model", "sithick",    "sithick",      "ice_month", "all", "mean", "none", 2
 "ice_model", "sivol",      "sivol",        "ice_month", "all", "mean", "none", 2
 "ice_model", "MIB",        "MIB",          "ice_month", "all", "mean", "none", 2
# WMT 3D, monthly, coarsened (D2) horizontal resolution
# 
# This file contains the required diagnostics for calculation of 3-dimensional
# watermass transformation (in temperature, salinity, or density space) at a
# down-sampled horizontal resolution (D2) at monthly resolution.
# Date: 06/17/2024
# Contact:      Henri F. Drake, henri.drake@noaa.gov
#               Graeme MacGilchrist, graeme.macgilchrist@noaa.gov
#               Stephen Griffies, stephen.griffies@noaa.gov
#               Jan-Erik Tesdal, jt7058@princeton.edu
#               John Krasting, john.krasting@noaa.gov
### file formats
"ocean_month_rho2",       1, "months", 1, "days", "time"
"ocean_month_rho2_snap",     1, "months", 1, "days", "time"
# INTERIOR OCEAN FIELDS, saved monthly on rho2 grid
### state variables
"ocean_model_rho2",      "thetao",                              "thetao",                          "ocean_month_rho2",   "all", "mean", "none",2
"ocean_model_rho2",      "so",                                  "so",                              "ocean_month_rho2",   "all", "mean", "none",2
"ocean_model_rho2",      "rhopot2",                             "rhopot2",                         "ocean_month_rho2",   "all", "mean", "none",2
"ocean_model_rho2",      "thkcello",                            "thkcello",                        "ocean_month_rho2",   "all", "mean", "none",2
"ocean_model_rho2",      "volcello",                            "volcello",                        "ocean_month_rho2",   "all", "mean", "none",2
### heat and salt tendencies
# heat
"ocean_model_rho2", "opottemptend",                        "opottemptend",                         "ocean_month_rho2",        "all", "mean", "none",2
"ocean_model_rho2", "Th_tendency_vert_remap",              "Th_tendency_vert_remap",               "ocean_month_rho2",        "all", "mean", "none",2
"ocean_model_rho2", "T_advection_xy",                      "T_advection_xy",                       "ocean_month_rho2",        "all", "mean", "none",2
"ocean_model_rho2", "opottemppmdiff",                      "opottemppmdiff",                       "ocean_month_rho2",        "all", "mean", "none",2
"ocean_model_rho2", "opottempdiff",                        "opottempdiff",                         "ocean_month_rho2",        "all", "mean", "none",2
"ocean_model_rho2", "boundary_forcing_heat_tendency",      "boundary_forcing_heat_tendency",       "ocean_month_rho2",        "all", "mean", "none",2
"ocean_model_rho2", "frazil_heat_tendency",                "frazil_heat_tendency",                 "ocean_month_rho2",        "all", "mean", "none",2
"ocean_model_rho2", "internal_heat_heat_tendency",         "internal_heat_heat_tendency",          "ocean_month_rho2",        "all", "mean", "none",2
# salt
"ocean_model_rho2", "osalttend",                           "osalttend",                            "ocean_month_rho2",        "all", "mean", "none",2
"ocean_model_rho2", "Sh_tendency_vert_remap",              "Sh_tendency_vert_remap",               "ocean_month_rho2",        "all", "mean", "none",2
"ocean_model_rho2", "S_advection_xy",                      "S_advection_xy",                       "ocean_month_rho2",        "all", "mean", "none",2
"ocean_model_rho2", "osaltpmdiff",                         "osaltpmdiff",                          "ocean_month_rho2",        "all", "mean", "none",2
"ocean_model_rho2", "osaltdiff",                           "osaltdiff",                            "ocean_month_rho2",        "all", "mean", "none",2
"ocean_model_rho2", "boundary_forcing_salt_tendency",      "boundary_forcing_salt_tendency",       "ocean_month_rho2",        "all", "mean", "none",2
# thickness
"ocean_model_rho2", "dhdt",                                "dhdt",                                 "ocean_month_rho2",        "all", "mean", "none",2
"ocean_model_rho2", "dynamics_h_tendency",                 "dynamics_h_tendency",                  "ocean_month_rho2",        "all", "mean", "none",2
"ocean_model_rho2", "vert_remap_h_tendency",               "vert_remap_h_tendency",                "ocean_month_rho2",        "all", "mean", "none",2
"ocean_model_rho2", "boundary_forcing_h_tendency",         "boundary_forcing_h_tendency",          "ocean_month_rho2",        "all", "mean", "none",2
"ocean_model_rho2", "internal_heat_h_tendency",            "internal_heat_h_tendency",             "ocean_month_rho2",        "all", "mean", "none",2
# mass transport for residual mean velocity
"ocean_model_rho2",           "umo",                 "umo",                  "ocean_month_rho2",           "all", "mean", "none",2
"ocean_model_rho2",           "vmo",                 "vmo",                  "ocean_month_rho2",           "all", "mean", "none",2
# heat and salinity transport by residual mean advection
"ocean_model_rho2", "T_adx",                 "T_adx",                  "ocean_month_rho2",        "all", "mean", "none",2
"ocean_model_rho2", "T_ady",                 "T_ady",                  "ocean_month_rho2",        "all", "mean", "none",2
"ocean_model_rho2", "S_adx",                 "S_adx",                  "ocean_month_rho2",        "all", "mean", "none",2
"ocean_model_rho2", "S_ady",                 "S_ady",                  "ocean_month_rho2",        "all", "mean", "none",2
### snapshots (required for closing layer-wise mass budgets)
"ocean_model_rho2", "thetao",                              "thetao",                               "ocean_month_rho2_snap",   "all", "none", "none",2
"ocean_model_rho2", "so",                                  "so",                                   "ocean_month_rho2_snap",   "all", "none", "none",2
"ocean_model_rho2", "rhopot2",                             "rhopot2",                              "ocean_month_rho2_snap",   "all", "none", "none",2
"ocean_model_rho2", "thkcello",                            "thkcello",                             "ocean_month_rho2_snap",   "all", "none", "none",2
"ocean_model_rho2", "volcello",                            "volcello",                             "ocean_month_rho2_snap",   "all", "none", "none",2
# MOM6 ocean diagnostics files
"ocean_daily_z",                  1, "days",   1, "days", "time"
"ocean_cobalt_daily_z",           1, "days",   1, "days", "time"
# -----------------------------------------------------------------------------------------
"ocean_model_z",    "thetao",     "thetao",           "ocean_daily_z",        "all", "mean", "none",2
"ocean_model_z",    "so",         "so",               "ocean_daily_z",        "all", "mean", "none",2
"ocean_model_z",    "uo",         "uo",               "ocean_daily_z",        "all", "mean", "none",2
"ocean_model_z",    "vo",         "vo",               "ocean_daily_z",        "all", "mean", "none",2
"ocean_model_z",    "volcello",   "volcello",         "ocean_daily_z",        "all", "mean", "none",2
"generic_cobalt_z", "no3",        "no3",              "ocean_cobalt_daily_z", "all", "mean", "none",2
"generic_cobalt_z", "po4",        "po4",              "ocean_cobalt_daily_z", "all", "mean", "none",2
"generic_cobalt_z", "o2",         "o2",               "ocean_cobalt_daily_z", "all", "mean", "none",2
"generic_cobalt_z", "si",         "si",               "ocean_cobalt_daily_z", "all", "mean", "none",2
"generic_cobalt_z", "talk",       "talk",             "ocean_cobalt_daily_z", "all", "mean", "none",2
"generic_cobalt_z", "dissic",     "dissic",           "ocean_cobalt_daily_z", "all", "mean", "none",2
"ocean_model_z",    "volcello",   "vollcello",        "ocean_cobalt_daily_z", "all", "mean", "none",2
# diag table for GOA obcs from NEP
#
"goa_obcs_west",              1, "hours",   1, "hours", "time"
"goa_obcs_east",              1, "hours",   1, "hours", "time"
#
#
"ocean_model_z",  "uo",       "uo",       "goa_obcs_west", "all", "mean", "148, 148, 440, 570 -1 -1",2
"ocean_model_z",  "vo",       "vo",       "goa_obcs_west", "all", "mean", "148, 149, 440, 570 -1 -1",2
"ocean_model_z",  "thetao",   "thetao",   "goa_obcs_west", "all", "mean", "148, 149, 440, 570 -1 -1",2
"ocean_model_z",  "so",       "so",       "goa_obcs_west", "all", "mean", "148, 149, 440, 570 -1 -1",2
"ocean_model_z",  "volcello", "volcello", "goa_obcs_west", "all", "mean", "148, 149, 440, 570 -1 -1",2
"ocean_model",    "ssh",      "ssh",      "goa_obcs_west", "all", "mean", "148, 149, 440, 570 -1 -1",2
"ocean_model",    "geolon",   "geolon",   "goa_obcs_west", "all", "mean", "148, 149, 440, 570 -1 -1",2
"ocean_model",    "geolat",   "geolat",   "goa_obcs_west", "all", "mean", "148, 149, 440, 570 -1 -1",2
"ocean_model",    "geolon_u", "geolon_u", "goa_obcs_west", "all", "mean", "148, 148, 440, 570 -1 -1",2
"ocean_model",    "geolat_u", "geolat_u", "goa_obcs_west", "all", "mean", "148, 148, 440, 570 -1 -1",2
"ocean_model",    "geolon_v", "geolon_v", "goa_obcs_west", "all", "mean", "148, 149, 440, 570 -1 -1",2
"ocean_model",    "geolat_v", "geolat_v", "goa_obcs_west", "all", "mean", "148, 149, 440, 570 -1 -1",2
#
"ocean_model_z",  "uo",       "uo",       "goa_obcs_east",  "all", "mean", "148, 268, 440, 441 -1 -1",2
"ocean_model_z",  "vo",       "vo",       "goa_obcs_east",  "all", "mean", "148, 268, 440, 440 -1 -1",2
"ocean_model_z",  "thetao",   "thetao",   "goa_obcs_east",  "all", "mean", "148, 268, 440, 441 -1 -1",2
"ocean_model_z",  "so",       "so",       "goa_obcs_east",  "all", "mean", "148, 268, 440, 441 -1 -1",2
"ocean_model_z",  "volcello", "volcello", "goa_obcs_east",  "all", "mean", "148, 268, 440, 441 -1 -1",2
"ocean_model",    "ssh",      "ssh",      "goa_obcs_east",  "all", "mean", "148, 268, 440, 441 -1 -1",2
"ocean_model",    "geolon",   "geolon",   "goa_obcs_east",  "all", "mean", "148, 268, 440, 441 -1 -1",2
"ocean_model",    "geolat",   "geolat",   "goa_obcs_east",  "all", "mean", "148, 268, 440, 441 -1 -1",2
"ocean_model",    "geolon_u", "geolon_u", "goa_obcs_east",  "all", "mean", "148, 268, 440, 441 -1 -1",2
"ocean_model",    "geolat_u", "geolat_u", "goa_obcs_east",  "all", "mean", "148, 268, 440, 441 -1 -1",2
"ocean_model",    "geolon_v", "geolon_v", "goa_obcs_east",  "all", "mean", "148, 268, 440, 440 -1 -1",2
"ocean_model",    "geolat_v", "geolat_v", "goa_obcs_east",  "all", "mean", "148, 268, 440, 440 -1 -1",2
EOF

#FRE table(diag_table.yaml)
cat >> field_table <<EOF
# specific humidity for moist runs
"TRACER", "atmos_mod", "sphum"
          "longname",     "specific humidity"
          "units",        "kg/kg" /
# prognostic cloud scheme tracers
"TRACER", "atmos_mod", "liq_wat"
          "longname",     "cloud liquid specific humidity"
          "units",        "kg/kg" /
"TRACER", "atmos_mod", "ice_wat"
          "longname",     "cloud ice water specific humidity"
          "units",        "kg/kg" /
"TRACER", "atmos_mod", "cld_amt"
          "longname",     "cloud fraction"
          "units",        "none" /
# sphum must be present on land as well
"TRACER", "land_mod",     "sphum"
          "longname",     "specific humidity"
          "units",        "kg/kg" /
"namelists","ocean_mod","generic_COBALT"
  enforce_src_info = f
  alk_obc_src_file_name = bgc_esper.nc
  alk_obc_lfac_in = 0.03
  alk_obc_lfac_out = 1.0
  cadet_arag_obc_src_file_name = bgc_cobalt.nc
  cadet_arag_obc_lfac_in = 0.03
  cadet_ararg_obc_lfac_out = 1.0
  cadet_calc_obc_src_file_name = bgc_cobalt.nc
  cadet_calc_obc_lfac_in = 0.03
  cadet_calc_obc_lfac_out = 1.0
  dic_obc_src_file_name = bgc_esper.nc
  dic_obc_lfac_in = 0.03
  dic_obc_lfac_out = 1.0
  dic14_obc_src_file_name = bgc_zero.nc
  dic14_obc_lfac_in = 0.03
  dic14_obc_lfac_out = 1.0
  do14_obc_src_file_name = bgc_zero.nc
  do14_obc_lfac_in = 0.03
  do14_obc_lfac_out = 1.0
  do14c_obc_src_file_name = bgc_zero.nc
  do14c_obc_lfac_in = 0.03
  do14c_obc_lfac_out = 1.0
  di14c_obc_src_file_name = bgc_zero.nc
  di14c_obc_lfac_in = 0.03
  di14c_obc_lfac_out = 1.0
  fed_obc_src_file_name = bgc_cobalt.nc
  fed_obc_lfac_in = 0.03
  fed_obc_lfac_out = 1.0
  fedi_obc_src_file_name = bgc_cobalt.nc
  fedi_obc_lfac_in = 0.03
  fedi_obc_lfac_out = 1.0
  felg_obc_src_file_name = bgc_cobalt.nc
  felg_obc_lfac_in = 0.03
  felg_obc_lfac_out = 1.0
  fedet_obc_src_file_name = bgc_cobalt.nc
  fedet_obc_lfac_in = 0.03
  fedet_obc_lfac_out = 1.0
  fesm_obc_src_file_name = bgc_cobalt.nc
  fesm_obc_lfac_in = 0.03
  fesm_obc_lfac_out = 1.0
  ldon_obc_src_file_name = bgc_cobalt.nc
  ldon_obc_lfac_in = 0.03
  ldon_obc_lfac_out = 1.0
  ldop_obc_src_file_name = bgc_cobalt.nc
  ldop_obc_lfac_in = 0.03
  ldop_obc_lfac_out = 1.0
  lith_obc_src_file_name = bgc_cobalt.nc
  lith_obc_lfac_in = 0.03
  lith_obc_lfac_out = 1.0
  lithdet_obc_src_file_name = bgc_cobalt.nc
  lithdet_obc_lfac_in = 0.03
  lithdet_obc_lfac_out = 1.0
  nbact_obc_src_file_name = bgc_cobalt.nc
  nbact_obc_lfac_in = 0.03
  nbact_obc_lfac_out = 1.0
  ndet_obc_src_file_name = bgc_cobalt.nc
  ndet_obc_lfac_in = 0.03
  ndet_obc_lfac_out = 1.0
  ndi_obc_src_file_name = bgc_cobalt.nc
  ndi_obc_lfac_in = 0.03
  ndi_obc_lfac_out = 1.0
  nlg_obc_src_file_name = bgc_cobalt.nc
  nlg_obc_lfac_in = 0.03
  nlg_obc_lfac_out = 1.0
  nsm_obc_src_file_name = bgc_cobalt.nc
  nsm_obc_lfac_in = 0.03
  nsm_obc_lfac_out = 1.0
  nh3_obc_src_file_name = bgc_zero.nc
  nh3_obc_lfac_in = 0.03
  nh3_obc_lfac_out = 1.0
  nh4_obc_src_file_name = bgc_cobalt.nc
  nh4_obc_lfac_in = 0.03
  nh4_obc_lfac_out = 1.0
  no3_obc_src_file_name = bgc_woa.nc
  no3_obc_lfac_in = 0.03
  no3_obc_lfac_out = 1.0
  o2_obc_src_file_name = bgc_woa.nc
  o2_obc_lfac_in = 0.03
  o2_obc_lfac_out = 1.0
  pdet_obc_src_file_name = bgc_cobalt.nc
  pdet_obc_lfac_in = 0.03
  pdet_obc_lfac_out = 1.0
  po4_obc_src_file_name = bgc_woa.nc
  po4_obc_lfac_in = 0.03
  po4_obc_lfac_out = 1.0
  srdon_obc_src_file_name = bgc_cobalt.nc
  srdon_obc_lfac_in = 0.03
  srdon_obc_lfac_out = 1.0
  srdop_obc_src_file_name = bgc_cobalt.nc
  srdop_obc_lfac_in = 0.03
  srdop_obc_lfac_out = 1.0
  sldon_obc_src_file_name = bgc_cobalt.nc
  sldon_obc_lfac_in = 0.03
  sldon_obc_lfac_out = 1.0
  sldop_obc_src_file_name = bgc_cobalt.nc
  sldop_obc_lfac_in = 0.03
  sldop_obc_lfac_out = 1.0
  sidet_obc_src_file_name = bgc_cobalt.nc
  sidet_obc_lfac_in = 0.03
  sidet_obc_lfac_out = 1.0
  silg_obc_src_file_name = bgc_cobalt.nc
  silg_obc_lfac_in = 0.03
  silg_obc_lfac_out = 1.0
  sio4_obc_src_file_name = bgc_woa.nc
  sio4_obc_lfac_in = 0.03
  sio4_obc_lfac_out = 1.0
  nsmz_obc_src_file_name = bgc_cobalt.nc
  nsmz_obc_lfac_in = 0.03
  nsmz_obc_lfac_out = 1.0
  nmdz_obc_src_file_name = bgc_cobalt.nc
  nmdz_obc_lfac_in = 0.03
  nmdz_obc_lfac_out = 1.0
  nlgz_obc_src_file_name = bgc_cobalt.nc
  nlgz_obc_lfac_in = 0.03
  nlgz_obc_lfac_out = 1.0
  nmdp_obc_src_file_name = bgc_cobalt.nc
  nmdp_obc_lfac_in = 0.03
  nmdp_obc_lfac_out = 1.0
  femdp_obc_src_file_name = bgc_cobalt.nc
  femdp_obc_lfac_in = 0.03
  femdp_obc_lfac_out = 1.0
  femd_obc_src_file_name = bgc_cobalt.nc
  femd_obc_lfac_in = 0.03
  femd_obc_lfac_out = 1.0
  simd_obc_src_file_name = bgc_cobalt.nc
  simd_obc_lfac_in = 0.03
  simd_obc_lfac_out = 1.0
  pdi_obc_src_file_name = bgc_cobalt.nc
  pdi_obc_lfac_in = 0.03
  pdi_obc_lfac_out = 1.0
  psm_obc_src_file_name = bgc_cobalt.nc
  psm_obc_lfac_in = 0.03
  psm_obc_lfac_out = 1.0
  pmd_obc_src_file_name = bgc_cobalt.nc
  pmd_obc_lfac_in = 0.03
  pmd_obc_lfac_out = 1.0
  nmd_obc_src_file_name = bgc_cobalt.nc
  nmd_obc_lfac_in = 0.03
  nmd_obc_lfac_out = 1.0
  plg_obc_src_file_name = bgc_cobalt.nc
  plg_obc_lfac_in = 0.03
  plg_obc_lfac_out = 1.0
  pcmlim_aclm_nlg_requires_restart = f
  pcmlim_aclm_nmd_requires_restart = f
  pcmlim_aclm_nsm_requires_restart = f
  pdet_fast_requires_restart = f
  ndet_fast_requires_restart = f
  pdet_fast_btf_requires_restart = f
  ndet_fast_btf_requires_restart = f
  pdet_fast_obc_has = false
  ndet_fast_obc_has = false
  pcmlim_aclm_ndi_requires_restart = f
  pcmlim_aclm_ndi_src_file = INPUT/init_ocean_cobalt.res.nc
  pcmlim_aclm_ndi_src_var_name = mu_mem_ndi
  pcmlim_aclm_ndi_src_var_unit = none
  pcmlim_aclm_ndi_dest_var_name = pcmlim_aclm_ndi
  pcmlim_aclm_ndi_dest_var_unit = none
  pcmlim_aclm_ndi_src_var_record = 1
  pcmlim_aclm_ndi_src_var_gridspec = NONE
  pcmlim_aclm_ndi_valid_min = 0.0
/
EOF

#FRE table(field_table.yaml)
cat >> data_table <<EOF
"ATM", "p_surf",             "msl",    "INPUT/ERA5_msl_${fyear}_padded.nc",    "bilinear",  1.0
"ATM", "p_bot",              "msl",    "INPUT/ERA5_msl_${fyear}_padded.nc",    "bilinear",  1.0
"ATM", "t_bot",              "t2m",    "INPUT/ERA5_t2m_${fyear}_padded.nc",    "bilinear",  1.0
"ATM", "sphum_bot",          "sphum",  "INPUT/ERA5_sphum_${fyear}_padded.nc",  "bilinear",  1.0
"ATM", "u_bot",              "u10",    "INPUT/ERA5_u10_${fyear}_padded.nc",    "bicubic",   1.0
"ATM", "v_bot",              "v10",    "INPUT/ERA5_v10_${fyear}_padded.nc",    "bicubic",   1.0
"ATM", "z_bot",              "",       "",                            "bilinear",  10.0
"ATM", "gust",               "",       "",                            "bilinear",  1.0e-4
"ATM", "o2_flux_pcair_atm",  "",       "",                            "none",      0.214
"ATM", "co2_flux_pcair_atm", "mole_fraction_of_carbon_dioxide_in_air", "INPUT/mole_fraction_of_co2_extended_ssp245.nc", "bilinear", 1.0e-06
"ATM", "co2_bot",            "mole_fraction_of_carbon_dioxide_in_air", "INPUT/mole_fraction_of_co2_extended_ssp245.nc", "bilinear", 1.0e-06
"ATM", "co2_dvmr_restore",   "mole_fraction_of_carbon_dioxide_in_air", "INPUT/mole_fraction_of_co2_extended_ssp245.nc", "bilinear", 1.0e-06
# Scaling factors in the last column include both
# units conversion (radiation: J m-2 -> W m-2, precipitation: m -> kg m-2 s-1 == mm s-1)
# and division of shortwave radiation (57% visible, 43% near IR, both half direct and half diffuse).
"ICE", "lw_flux_dn"        , "strd",   "INPUT/ERA5_strd_${fyear}_padded.nc",   "bilinear",  2.77778e-4
"ICE", "sw_flux_vis_dir_dn", "ssrd",   "INPUT/ERA5_ssrd_${fyear}_padded.nc",   "bilinear",  7.9167e-5
"ICE", "sw_flux_vis_dif_dn", "ssrd",   "INPUT/ERA5_ssrd_${fyear}_padded.nc",   "bilinear",  7.9167e-5
"ICE", "sw_flux_nir_dir_dn", "ssrd",   "INPUT/ERA5_ssrd_${fyear}_padded.nc",   "bilinear",  5.9722e-5
"ICE", "sw_flux_nir_dif_dn", "ssrd",   "INPUT/ERA5_ssrd_${fyear}_padded.nc",   "bilinear",  5.9722e-5
"ICE", "lprec",              "lp",     "INPUT/ERA5_lp_${fyear}_padded.nc",     "bilinear",  0.277777778
"ICE", "fprec",              "sf",     "INPUT/ERA5_sf_${fyear}_padded.nc",     "bilinear",  0.277777778
"ICE", "runoff",             "runoff", "INPUT/glofas_v4_hill_dis_runoff_${fyear}.nc",      "none",      1.0
"ICE", "calving",            "",       "",                           "none",      0.0
"ICE", "dhdt",               "",       "",                           "none",     80.0
"ICE", "dedt",               "",       "",                           "none",      2.0e-6
"ICE", "drdt",               "",       "",                           "none",     10.0
#
"LND", "t_surf",             "",       "",                           "none",    273.0
"LND", "t_ca",               "",       "",                           "none",    273.0
"LND", "q_ca",               "",       "",                           "none",     0.0
"LND", "rough_mom",          "",       "",                           "none",     0.01
"LND", "rough_heat",         "",       "",                           "none",     0.1
"LND", "albedo",             "",       "",                           "none",     0.1
"LND", "sphum_surf",         "",       "",                           "none",     0.0
"LND", "sphum_ca",           "",       "",                           "none",     0.0
"LND", "t_flux",             "",       "",                           "none",     0.0
"LND", "sphum_flux",         "",       "",                           "none",     0.0
"LND", "lw_flux",            "",       "",                           "none",     0.0
"LND", "sw_flux",            "",       "",                           "none",     0.0
"LND", "lprec",              "",       "",                           "none",     0.0
"LND", "fprec",              "",       "",                           "none",     0.0
"LND", "dhdt",               "",       "",                           "none",     5.0
"LND", "dedt",               "",       "",                           "none",     2.0e-6
"LND", "dedq",               "",       "",                           "none",     0.0
"LND", "drdt",               "",       "",                           "none",     5.0
"LND", "drag_q",             "",       "",                           "none",     0.0
"LND", "p_surf",             "",       "",                           "none",     1.0e5
#
"OCN", "runoff_ldon_flux_ice_ocn",  "LDON_CONC",  "./INPUT/RiverNutrients_Combined_Q100_NEP10k.nc",  "none",      1.0e-3
"OCN", "runoff_sldon_flux_ice_ocn", "SLDON_CONC", "./INPUT/RiverNutrients_Combined_Q100_NEP10k.nc",  "none",      1.0e-3
"OCN", "runoff_srdon_flux_ice_ocn", "SRDON_CONC", "./INPUT/RiverNutrients_Combined_Q100_NEP10k.nc",  "none",      1.0e-3
"OCN", "runoff_pdet_flux_ice_ocn",  "PDET_CONC",  "./INPUT/RiverNutrients_Combined_Q100_NEP10k.nc",  "none",      1.0e-3
"OCN", "runoff_ndet_flux_ice_ocn",  "NDET_CONC",  "./INPUT/RiverNutrients_Combined_Q100_NEP10k.nc",  "none",      1.0e-3
"OCN", "runoff_ldop_flux_ice_ocn",  "LDOP_CONC",  "./INPUT/RiverNutrients_Combined_Q100_NEP10k.nc",  "none",      1.0e-3
"OCN", "runoff_sldop_flux_ice_ocn", "SLDOP_CONC", "./INPUT/RiverNutrients_Combined_Q100_NEP10k.nc",  "none",      1.0e-3
"OCN", "runoff_srdop_flux_ice_ocn", "SRDOP_CONC", "./INPUT/RiverNutrients_Combined_Q100_NEP10k.nc",  "none",      1.0e-3
"OCN", "runoff_no3_flux_ice_ocn",   "NO3_CONC",   "./INPUT/RiverNutrients_Combined_Q100_NEP10k.nc",  "none",      1.0e-3
"OCN", "runoff_po4_flux_ice_ocn",   "PO4_CONC",   "./INPUT/RiverNutrients_Combined_Q100_NEP10k.nc",  "none",      1.0e-3
"OCN", "runoff_fed_flux_ice_ocn",   "FED_CONC",   "./INPUT/RiverNutrients_Combined_Q100_NEP10k.nc",  "none",      1.0e-3
"OCN", "runoff_alk_flux_ice_ocn",   "ALK_CONC",   "./INPUT/RiverNutrients_Combined_Q100_NEP10k.nc",  "none",      1.0e-3
"OCN", "runoff_dic_flux_ice_ocn",   "DIC_CONC",   "./INPUT/RiverNutrients_Combined_Q100_NEP10k.nc",  "none",      1.0e-3
"OCN", "runoff_nh4_flux_ice_ocn",   "NH4_CONC",   "./INPUT/RiverNutrients_Combined_Q100_NEP10k.nc",  "none",      1.0e-3
"OCN", "runoff_fedet_flux_ice_ocn", "FEDET_CONC", "./INPUT/RiverNutrients_Combined_Q100_NEP10k.nc",  "none",      1.0e-3
"OCN", "runoff_o2_flux_ice_ocn",    "O2_CONC",     "./INPUT/RiverNutrients_Combined_Q100_NEP10k.nc", "none",      1.0e-3
"OCN", "runoff_sio4_flux_ice_ocn",  "SI_CONC",     "./INPUT/RiverNutrients_Combined_Q100_NEP10k.nc", "none",      1.0e-3
"OCN", "runoff_lith_flux_ice_ocn",  "",           "",                                                             "none",     13.0e-3
#
"OCN", "dry_dep_fed_flux_ice_ocn",  "dryfe",         "./INPUT/esm4_dryfe_climo_1993-2014.nc",                       "bilinear", -1.0
"OCN", "wet_dep_fed_flux_ice_ocn",  "wetfe",         "./INPUT/esm4_wetfe_climo_1993-2014.nc",                       "bilinear", -1.0
"OCN", "dry_dep_lith_flux_ice_ocn", "drydust",       "./INPUT/esm4_drydust_climo_1993-2014.nc",                     "bilinear", -1.0
"OCN", "wet_dep_lith_flux_ice_ocn", "wetdust",       "./INPUT/esm4_wetdust_climo_1993-2014.nc",                     "bilinear", -1.0
"OCN", "dry_dep_po4_flux_ice_ocn",  "drydust",       "./INPUT/esm4_drydust_climo_1993-2014.nc",                     "bilinear",  -4.0e-6
"OCN", "wet_dep_no3_flux_ice_ocn",  "drynoy",        "./INPUT/esm4_drynoy_climo_1993-2014.nc",                      "bilinear", -1.0
"OCN", "dry_dep_no3_flux_ice_ocn",  "wetnoy",         "./INPUT/esm4_wetnoy_climo_1993-2014.nc",                      "bilinear", -1.0
"OCN", "wet_dep_nh4_flux_ice_ocn",  "drynh4",        "./INPUT/esm4_drynh4_climo_1993-2014.nc",                      "bilinear", -1.0
"OCN", "dry_dep_nh4_flux_ice_ocn",  "wetnh4",        "./INPUT/esm4_wetnh4_climo_1993-2014.nc",                      "bilinear", -1.0
EOF

#FRE table(data_table.yaml)



cat > input.nml.unexpanded <<\EOF
 &MOM_input_nml
         output_directory = './'
         input_filename = '$restart_flag'
         restart_input_dir = 'INPUT/'
         restart_output_dir = 'RESTART/'
         parameter_filename = 'INPUT/MOM_input','INPUT/MOM_layout','INPUT/MOM_override'
/

 &SIS_input_nml
        output_directory = './'
        input_filename = '$restart_flag'
        restart_input_dir = 'INPUT/'
        restart_output_dir = 'RESTART/'
        parameter_filename = 'INPUT/SIS_input','INPUT/SIS_layout','INPUT/SIS_override'
/

 &atmos_model_nml
        layout= 1,1
/

 &cobalt_input_nml
        parameter_filename = 'INPUT/COBALT_input','INPUT/COBALT_override'
/

 &coupler_nml
        months = $months
        days   = $days
        current_date = 1993,1,1,0,0,0
        hours = 0
        minutes = 0
        seconds = 0
        calendar = 'gregorian'
        dt_cpld  = 3600
        dt_atmos = 3600
        do_atmos = .false.
        do_land = .false.
        do_ice = .true.
        do_ocean = .true.
        atmos_npes = 0,
        ocean_npes = 0,
        concurrent = .false.
        use_lag_fluxes=.false.
        atmos_nthreads = $atm_threads
        ocean_nthreads = $ocn_threads
        do_chksum = .false.
        do_endpoint_chksum = .false.
/

 &diag_manager_nml
        max_files = 600
        flush_nc_files=.false.
        max_axes = 600
        max_num_axis_sets = 600
        max_input_fields = 2000
        max_output_fields = 5000
        mix_snapshot_average_fields=.false.
/

 &fms2_io_nml
        fms_netcdf_restart=.true.
        threading_read='multi'
        max_files_r = 800
        max_files_w = 800
        checksum_required=.false.
/

 &fms_nml
        clock_grain='ROUTINE'
        clock_flags='NONE'
        domains_stack_size = 8000000
        stack_size =0
/

 &generic_COBALT_nml
       co2_calc = 'mocsy'
       imbalance_tolerance=1.0e-9
/

 &generic_abiotic_nml
       co2_calc='mocsy'
/

 &generic_tracer_nml
        do_generic_tracer=.true.
        do_generic_abiotic=.false.
        do_generic_CFC=.false.
        do_generic_COBALT=.true.
        do_generic_age=.false.
        do_generic_SF6=.false.
        force_update_fluxes=.true.
        as_param='W14'
        do_vertfill_post=.true.
/

 &ice_albedo_nml
        t_range = 10.
/

 &icebergs_nml
        verbose=.false.
        verbose_hrs=24
        traj_sample_hrs=24
        debug=.false.
        really_debug=.false.
        use_slow_find=.true.
        add_weight_to_ocean=.true.
        passive_mode=.false.
        generate_test_icebergs=.false.
        speed_limit=0.
        use_roundoff_fix=.true.
        make_calving_reproduce=.true.
/

 &monin_obukhov_nml
        neutral = .true.
/

 &ocean_albedo_nml
        ocean_albedo_option = 2
/

 &ocean_rough_nml
        rough_scheme = 'beljaars'
/

 &sat_vapor_pres_nml
        construct_table_wrt_liq = .true.
        construct_table_wrt_liq_and_ice = .true.
/

 &surface_flux_nml
        ncar_ocean_flux_multilevel = .true.
        bulk_zu = 10.0
        bulk_zt = 2.0
        bulk_zq = 2.0
        raoult_sat_vap = .true.
/

 &time_interp_external_nml
        max_files = 600
        max_fields = 400
/

 &xgrid_nml
        make_exchange_reproduce = .false.
        interp_method = 'second_order'
/

\EOF


set months = $monthslist[1]
set days = $dayslist[1]
set hours = $hourslist[1]
set adjust_dry_mass = `adjust_dry_mass_tool`

set | sort > $envFile
sleep $envFileDelay
set -r | sort >> $envFile
sleep $envFileDelay
env --unset=TERMCAP | grep -e '^[a-zA-Z0-9_]*=' | sort >> $envFile

expandVariables $envFile < input.nml.unexpanded > input.nml || exit 1

rm -f $envFile

if ( $?FRE_STAGE ) then
   if ( $FRE_STAGE == 'CHAIN' ) then
      if ( -f $scriptName ) then
         if ( -r $scriptName ) then
            set result = `submit $scriptName`
            if ( $status == 0 ) then
               if ( $echoOn ) unset echo
               echo "<NOTE> : The job '$result' to run the '$scriptName' has been submitted successfully"
               if ( $echoOn ) set echo
               workDirCleaner $workDir
               if ( $echoOn ) unset echo
               echo "<NOTE> : Natural end-of-input-chaining for '$scriptName'"
               if ( $echoOn ) set echo
               exit 0
            else
               workDirCleaner $workDir
               if ( $echoOn ) unset echo
               echo "*ERROR*: Can't submit the '$scriptName'"
               if ( $echoOn ) set echo
               exit 1
            endif
            unset result
         else
            workDirCleaner $workDir
            if ( $echoOn ) unset echo
            echo "*ERROR*: The script '$scriptName' exists, but is not readable - it can't be submitted"
            if ( $echoOn ) set echo
            exit 1
         endif
      else
         workDirCleaner $workDir
         if ( $echoOn ) unset echo
         echo "*ERROR*: The script '$scriptName' does not exist - it can't be submitted"
         if ( $echoOn ) set echo
         exit 1
      endif
   else if ( $FRE_STAGE == 'DEBUG' ) then
      if ( $echoOn ) unset echo
      echo "<NOTE> : The working directory '$workDir' is ready for debugging"
      echo "<NOTE> : Natural end-of-debug-staging for '$scriptName'"
      if ( $echoOn ) set echo
      exit 0
   else
      workDirCleaner $workDir
      if ( $echoOn ) unset echo
      echo "<NOTE> : Natural end-of-input-staging for '$scriptName'"
      if ( $echoOn ) set echo
      exit 0
   endif
endif

################################################################################
#------------------------------ remote settings --------------------------------
################################################################################

set outputDirRemoteAscii = $archiveDirRemote
set outputDirRemoteRestart = $archiveDirRemote

if ( $?flagOutputCacheHistoryOn ) then
   set outputDirRemoteHistory = $stmpDirRemote
else
   set outputDirRemoteHistory = $archiveDirRemote
endif

if ( $?flagOutputXferOn && $?flagOutputPostProcessOn ) then
   set xmlFilesRemote = ( )
   foreach xmlFile ( $xmlFiles )
      set xmlFileRemote = `echo $xmlFile | sed -r "$patternSedHome;$patternSedFXX"`
      if ( $echoOn ) unset echo
      echo "<NOTE> : The file '$xmlFile' will be copied to the file '$xmlFileRemote' @ GFDL to be used in the post-processing..."
      if ( $echoOn ) set echo
      set xmlFilesRemote = ( $xmlFilesRemote $xmlFileRemote )
      unset xmlFileRemote
   end
   set -r xmlFilesRemote = ( $xmlFilesRemote )
else
   set -r xmlFilesRemote = ( )
endif

################################################################################
#------------------------------- the main loop ---------------------------------
################################################################################

while ( $irun <= $segmentsPerJob && $currentSeg <= $segmentsPerSimulation )
   if ( $echoOn ) unset echo
   echo "################################################################################"
   echo "# $currentSeg/$segmentsPerSimulation"
   echo "################################################################################"
   if ( $echoOn ) set echo

   # ---------------- test checkpointing conditions and exit if it has been requested

   if ( $?batch ) then
      if ( -e $checkPointDir/all ) then
         if ( $echoOn ) unset echo
         echo "<NOTE> : The checkpointing condition 'all' is on - exiting..."
         if ( $echoOn ) set echo
         exit 99
      else if ( -e $checkPointDir/$SLURM_CLUSTER_NAME ) then
         if ( $echoOn ) unset echo
         echo "<NOTE> : The checkpointing condition '$SLURM_CLUSTER_NAME' is on - exiting..."
         if ( $echoOn ) set echo
         exit 99
      else if ( -e $checkPointDir/$SLURM_CLUSTER_NAME-$SLURM_JOB_QOS ) then
         if ( $echoOn ) unset echo
         echo "<NOTE> : The checkpointing condition '$SLURM_CLUSTER_NAME-$SLURM_JOB_QOS' is on - exiting..."
         if ( $echoOn ) set echo
         exit 99
      else if ( -e $checkPointDir/$SLURM_JOB_USER ) then
         if ( $echoOn ) unset echo
         echo "<NOTE> : The checkpointing condition '$SLURM_JOB_USER' is on - exiting..."
         if ( $echoOn ) set echo
         exit 99
      endif
   endif

   # ---------------- reload the queue file and exit if it has been requested

   if ( $?flagRunTypeProduction ) then
      if ( -f $queue_file ) then
         if ( -r $queue_file ) then
            source $queue_file
         else
            if ( $echoOn ) unset echo
            echo "*ERROR*: The queue file '$queue_file' is not readable"
            if ( $echoOn ) set echo
            exit 1
         endif
      endif

      if ( ! $continueFlag ) then
         if ( $echoOn ) unset echo
         echo "<NOTE> : Stopping execution"
         if ( $echoOn ) set echo
         exit 0
      endif
   endif

   # ---------------- commands, copied from XML (experiment/input/csh[@type="always" or @type="postInit"])


         
#------------------------------------------
## Find out whether to restart.

if ( $currentSeg == 1 ) then
    set restart_flag = 'n'
    if(-e $work/INPUT/coupler.res ) then
        rm -rf $work/INPUT/coupler.res
        rm -rf $work/INPUT/ice_cobalt.res.nc
        rm -rf $work/INPUT/ice_model.res.nc
        rm -rf $work/INPUT/MOM.res*.nc
        rm -rf $work/INPUT/ocean_cobalt_airsea_flux.res.nc
    endif
else
    set restart_flag = 'r'
    #Because of a technical issue FRE does not delete old uncombined restarts before copying the new ones for the next segment
    #The INPUT/ ends up with inconsistent restart files which at best cause the model to crash right away.
    if(-e $work/INPUT/MOM.res.nc.0000 ) \rm -rf $work/INPUT/MOM.res*.nc
endif
         
      
         
ln -s $work/INPUT/ocean_topog.nc $work/INPUT/topog.nc

touch $work/INPUT/MOM_override
touch $work/INPUT/SIS_override
touch $work/INPUT/MOM_layout
touch $work/INPUT/SIS_layout

# Record the job stdout location for later use timings database
cat >> /ncrc/home2/Liz.Drenkard/frejobs_stdout <<EOF_frejobs
$stdoutDir/$FRE_JOBID
EOF_frejobs

cat > $work/INPUT/MOM_layout << MOM_LAYOUT_EOF
#override IO_LAYOUT = $ocn_io_layout
#override LAYOUT    = $ocn_layout
#override MASKTABLE = $ocn_mask_table
#override OCEAN_OMP_THREADS = $ocn_threads
MOM_LAYOUT_EOF

cat > $work/INPUT/SIS_layout << SIS_LAYOUT_EOF
#override IO_LAYOUT = $ice_io_layout
#override LAYOUT    = $ice_layout
#override MASKTABLE = $ice_mask_table
SIS_LAYOUT_EOF

cat > $work/INPUT/SIS_override << SIS_OVERRIDE_EOF
#override ICE_STATS_INTERVAL = 10.
#override DO_ICEBERGS = False
#override ICE_OCEAN_STRESS_STAGGER = "C"
SIS_OVERRIDE_EOF

cat > $work/INPUT/SIS_diurnal << SIS_diurnal_EOF
SIS_diurnal_EOF

# add empty MOM_mask_table
if ( ! -e $work/INPUT/MOM_mask_table ) then
    echo "0" > $work/INPUT/MOM_mask_table
endif
cd $work/INPUT
ln -sf /gpfs/f6/ira-cefi/world-shared/NEP_input/obcs/glorys/nep_10km_glorys_obcs_${fyear}.nc obcs.nc
ln -sf /gpfs/f6/ira-cefi/world-shared/NEP_input/sponge/clims/glorys_monthly_NEP_sponge_${fyear}_clim.nc  nep_10k_glorys_mnClim.nc

       
      
         
truncate -s 0 $work/INPUT/MOM_override
cat > $work/INPUT/MOM_override << MOM_OVERRIDE_EOF
#override USE_generic_tracer = True
#override MAX_FIELDS=500
#override CHL_FROM_FILE = False
#override DO_GEOTHERMAL = True
#override DT = 400
# Update the nodal modulation of the tide every year
#override TIDE_NODAL_REF_DATE = ${fyear},7,2
#override MLE%USE_BODNER23 = True
#override MLE%CR = 0.03
#override MLE%BLD_DECAYING_TFILTER = 8.64E+04
#override MLE%MLD_DECAYING_TFILTER = 2.592E+06
#override MLE%MIN_WSTAR2 = 1.0E-09
#override MLE_USE_PBL_MLD = True
#override EPBL_ANSWER_DATE = 20231231
#override BBL_EFFIC = 0.0
#override LZ_RESCALE = 0.2
#override DIABATIC_FIRST = False
#override PHA_MLD_CALC = True
#override PHA_MLD_USE_DELTA_RHO = True
#override PHA_MLD_HREF = 10.0
#override PHA_MLD_DRHO = 0.03
#override HREF_FOR_MLD = 5.0
#override DIAG_MLD_DENSITY_DIFF = 0.03
#override VISC_REM_TIMESTEP_BUG = False
#override VISC_REM_BT_WEIGHT_BUG = False
#override EPBL_MLD_ITER_BUG = False
#override GENERIC_TRACER_IC_FILE = "NEP_COBALT_spinup_92-93_new_relax_ts_2003_restart.nc"
#override SPONGE = True
#override SPONGE_DAMPING_FILE = "nep_10km_damp_2dy_dist_fillnn_gaussmooth_sig_20gc.nc"
#override USE_INDEX_DIAGNOSTIC_AXES = True
MOM_OVERRIDE_EOF

truncate -s 0 $work/INPUT/COBALT_override
cat > $work/INPUT/COBALT_override << COBALT_OVERRIDE_EOF
! Put the contents of your COBALT_override file here.
! For parameters which are not specified in the COBALT_input file, just set the new value, ex:
! do_case2_mod = True
! For parameters which are specified in the COBALT_input file, specify an override, ex:
!#override do_case2_mod = True
!#override scale_burial = 1.0
COBALT_OVERRIDE_EOF

truncate -s 0 $work/INPUT/COBALT_input
cat > $work/INPUT/COBALT_input << COBALT_INPUT_EOF
! Put the contents of your COBALT_input file here
do_case2_mod = True
COBALT_INPUT_EOF
         
      

   cd $workDir

   # ---------------- expand namelists

   set months = $monthslist[$irun]
   set days = $dayslist[$irun]
   set hours = $hourslist[$irun]
   set adjust_dry_mass = `adjust_dry_mass_tool`

   set | sort > $envFile
   sleep $envFileDelay
   set -r | sort >> $envFile
   sleep $envFileDelay
   env --unset=TERMCAP | grep -e '^[a-zA-Z0-9_]*=' | sort >> $envFile

   expandVariables $envFile < input.nml.unexpanded > input.nml || exit 1

   rm -f $envFile

   # ---------------- prepare MPI call, execute it, analyze results

   unsetenv OMP_NUM_THREADS

   echo "Time before runCommand"
   date

   # ---------------- if model container used, load modules

   if ( $?flagUseContainerOn ) then
      if ( $echoOn ) unset echo
      ##container
      echo "LOADING CRAY-MPICH-ABI"
      module load cray-mpich-abi

      echo "SET MPICH_SMP_SINGLE_COPY_MODE"
      setenv MPICH_SMP_SINGLE_COPY_MODE "NONE"

      echo "SET APPTAINERENV_LD_LIBRARY_PATH"
      module unload cray-hdf5
      setenv APPTAINERENV_LD_LIBRARY_PATH ${CRAY_LD_LIBRARY_PATH}:${LD_LIBRARY_PATH}:/opt/cray/pe/lib64:/usr/lib64/libibverbs:/opt/cray/libfabric/1.20.1/lib64:/opt/cray/pals/1.4/lib:\$LD_LIBRARY_PATH

      echo "SET APPTAINER_CONTAINLIBS"
      setenv APPTAINER_CONTAINLIBS "/usr/lib64/libcxi.so,/usr/lib64/libcxi.so.1,/usr/lib64/libcxi.so.1.5.0,/usr/lib64/libjansson.so.4,/usr/lib64/libjson-c.so.3,/usr/lib64/libdrm.so.2,/lib64/libtinfo.so.6,/usr/lib64/libnl-3.so.200,/usr/lib64/librdmacm.so.1,/usr/lib64/libibverbs.so.1,/usr/lib64/libibverbs/libmlx5-rdmav34.so,/usr/lib64/libnuma.so.1,/usr/lib64/libnl-cli-3.so.200,/usr/lib64/libnl-genl-3.so.200,/usr/lib64/libnl-nf-3.so.200,/usr/lib64/libnl-route-3.so.200,/usr/lib64/libnl-3.so.200,/usr/lib64/libnl-idiag-3.so.200,/usr/lib64/libnl-xfrm-3.so.200,/usr/lib64/libnl-genl-3.so.200"

      echo "SET APPTAINER_BIND"
      setenv APPTAINER_BIND "/usr/share/libdrm,/var/spool/slurmd,/opt/cray,/opt/intel,${PWD},/etc/libibverbs.d,/usr/lib64/libibverbs,/usr/lib64/libnl3-200,${HOME}"

      if ( $echoOn ) set echo
   endif

   runCommand |& tee fms.out

   if ( $status == 0 ) then
      if ( $echoOn ) unset echo
      echo "<NOTE> : The MPI launcher (srun) exited normally"
      if ( $echoOn ) set echo
   else if ( $status == 1 ) then
      set msg =       "*ERROR*: Automatic message from the job '$FRE_JOBID'\n"
      set msg = "${msg}*ERROR*: -----------------------------------------------------------------------\n"
      set msg = "${msg}*ERROR*: The MPI launcher (srun) exited with error status\n"
      set msg = "${msg}*ERROR*: \n"
      set msg = "${msg}*ERROR*: Possible Reasons: incorrect srun options (for example more cores specified\n"
      set msg = "${msg}*ERROR*: than available), node failure or untrapped srun error.\n"
      set msg = "${msg}*ERROR*: \n"
      set msg = "${msg}*ERROR*: Please see the job stdout, located at:\n"
      set msg = "${msg}*ERROR*: \n"
      set msg = "${msg}*ERROR*: \t$stdoutDir/$FRE_JOBID\n"
      set msg = "${msg}*ERROR*: \n"

      set MPI_FAIL
   else
      set msg =       "*ERROR*: Automatic message from the job '$FRE_JOBID'\n"
      set msg = "${msg}*ERROR*: -----------------------------------------------------------------------\n"
      set msg = "${msg}*ERROR*: The MPI launcher (srun) exited abnormally\n"
      set msg = "${msg}*ERROR*: \n"
      set msg = "${msg}*ERROR*: Possible Reasons: job cancelled or job ended through MPI_Abort or segfault.\n"
      set msg = "${msg}*ERROR*: \n"
      set msg = "${msg}*ERROR*: Please see the job stdout, located at:\n"
      set msg = "${msg}*ERROR*: \n"
      set msg = "${msg}*ERROR*: \t$stdoutDir/$FRE_JOBID\n"
      set msg = "${msg}*ERROR*: \n"

      set MPI_FAIL
   endif

   if ( $?MPI_FAIL ) then
      set coreFiles = ( `ls core*` )

      if ( $#coreFiles > 0 ) then
         if ( ! $?MPI_COREDUMP_DEBUGGER ) setenv MPI_COREDUMP_DEBUGGER 'gdb -batch'
         echo 'where' > .gdbinit

         set coreFileFirst = $coreFiles[1]
         echo "Dump of the core file '$coreFileFirst'" > $coreFileFirst.out
         $MPI_COREDUMP_DEBUGGER $executable:t $coreFileFirst >> $coreFileFirst.out
         cat $coreFileFirst.out >> fms.out
         cat $coreFileFirst.out
         unset coreFileFirst

         set msg = "${msg}*ERROR*: Your job has produced $#coreFiles core files (segment $currentSeg)\n"
         set msg = "${msg}*ERROR*: Please go to the working directory '$workDir' and issue the following command for each core file there:\n"
         set msg = "${msg}*ERROR*: \n"

         @ count = 0
         @ countMax = 20

         foreach coreFile ( $coreFiles )
            set msg = "${msg}*ERROR*: \t$MPI_COREDUMP_DEBUGGER $executable:t $coreFile >> $coreFile.out\n"
            if ( $count < $countMax ) then
               @ count++
            else
               break
            endif
         end

         set msg = "${msg}*ERROR*: \n"
         set msg = "${msg}*ERROR*: FRE has executed the command above for one core file and echoed the result to the job stdout.\n"

         if ( $count == $countMax ) then
            set msg = "${msg}*ERROR*: In order to save space only the first $countMax core files are presented in this list.\n"
            set msg = "${msg}*ERROR*: \n"
         endif

         unset countMax
         unset count
      else
         set cdsize = `limit coredumpsize`
         set msg = "${msg}*ERROR*: No core files produced (segment $currentSeg)\n"
         set msg = "${msg}*ERROR*: You are using the $cdsize\n"
         set msg = "${msg}*ERROR*: \n"
         unset cdsize
      endif

      set msg = "${msg}*ERROR*: -----------------------------------------------------------------------\n"
      set msg = "${msg}*ERROR*: This message has been generated by FRE\n"
      set msg = "${msg}*ERROR*: `date`"

      if ( $?batch ) then
         if ( $echoOn ) unset echo
         printf "$msg" | mailx -s "The MPI launcher has failed" $mailList
         printf "$msg"
         if ( $echoOn ) set echo
      endif

      unset coreFiles
      unset msg

      set outputDir = ${outputDir}_crash
   endif

   echo "Time after runCommand"
   date

   # ---------------- generate date for file names

   set begindate = `timeStamp -b`
   if ( $begindate == 'no_time_stamp' ) set begindate = tmp`date '+%j%H%M%S'`
   set enddate = `timeStamp -e`
   if ( $enddate == 'no_time_stamp' ) set enddate = tmp`date '+%j%H%M%S'`
   set fyear = `echo $enddate | timeStamp -y`

   # ---------------- commands, copied from XML (experiment/postProcess/csh)


         cd $work
         # Archive an assortment of model input files and model metadata
         mkdir metadata.out
         mv MOM_parameter_doc* SIS_parameter_doc* COBALT_parameter_doc* metadata.out/
         cp diag_table input.nml metadata.out/
         cp INPUT/*_input INPUT/*_override metadata.out/
         # Save the Git commit hash for each source code submodule
         git -C /gpfs/f6/ira-cefi/scratch/Liz.Drenkard/fre/cefi/NEP/2025_07/MOM6_SIS2_GENERIC_4P_compile_symm/src/mom6 submodule status --recursive > metadata.out/git_submodule_status
         # Archive a copy of the xml used to run the model and the run script (fre sets these)
         cp $rtsxml metadata.out/
         cp $scriptName metadata.out/runscript.csh
      

   cd $workDir

   # ---------------- remove time_stamp.out file

   if ( -f time_stamp.out ) rm -f time_stamp.out

   # ---------------- save ascii files

   set asciiFiles = ( `ls -1 | egrep "$patternGrepAscii"` )

   if ( $#asciiFiles > 0 ) then
      set asciiSuffix = ascii/$begindate.ascii_out
      set asciiArchDir = $outputDir/$asciiSuffix
      set asciiWorkDir = $tmpOutputDir$asciiArchDir

      prepareDir $asciiWorkDir 'clean' || exit 1

      # include batch job stdout in ascii tarfile
      cp $stdoutDir/$FRE_JOBID $asciiWorkDir

      if ( ! $?MPI_FAIL ) then
         ls -1 | egrep "$patternGrepAscii" | xargs -I'{}' mv --force '{}' $asciiWorkDir/$begindate.'{}'

         if ( $?flagOutputXferOn ) then
            if ( $?flagRunTypeRegression || $?flagOutputTypeUnique ) then
               set asciiOutputDirRemote = $outputDirRemoteAscii/$outputDir:t/$asciiSuffix
            else
               set asciiOutputDirRemote = $outputDirRemoteAscii/$asciiSuffix
            endif
         else
            set asciiOutputDirRemote = ""
         endif

         set actionSaveOn    =   1
         set actionXferOn    =   $?flagOutputXferOn
         set paramArchiveOn  =   $?flagOutputArchiveOn
         @   paramPtmpOn     = ! $?flagOutputArchiveOn
         set paramCheckSumOn =   $?flagCheckSumOn
         set paramCompressOn =   $?flagOutputCompressAsciiOn
      else
         ls -1 | egrep "$patternGrepAscii" | xargs -I'{}' ln --force '{}' $asciiWorkDir/$begindate.'{}'

         set asciiOutputDirRemote = ""
         set actionSaveOn         = 1
         set actionXferOn         = 0
         set paramArchiveOn       = 1
         set paramPtmpOn          = 0
         set paramCheckSumOn      = 0
         set paramCompressOn      = 0
      endif

      set asciiJobName = $FRE_JOBID.output.stager.$begindate.A
      set asciiArgFile = $stateDir/$asciiJobName.args

      set asciiOptions = ( $submitOptionsOutputStagerXfer $submitOptionsProject )
      set asciiOptions = ( $asciiOptions --job-name=${asciiJobName} )
      set asciiOptions = ( $asciiOptions --time=$outputStagerXferRuntimeAscii --mincpus=$outputStagerSaveCoreSpec )

      if ( $?flagOutputXferOn ) then
         set arOptions = ( $submitOptionsOutputStagerXfer $submitOptionsProject )
      else
         set arOptions = ( $submitOptionsOutputStagerSave $submitOptionsProject )
      endif
      set arOptions = ( $arOptions --job-name=$FRE_JOBID.output.stager.$begindate.AR )
      set arOptions = ( $arOptions --time=$outputStagerXferRuntimeAscii --mincpus=$outputStagerSaveCoreSpec )

      echo "set expName                   =   $name"                       > $asciiArgFile
      echo "set type                      =   ascii"                      >> $asciiArgFile
      echo "set stagingType               =   $outputStagingType"         >> $asciiArgFile
      echo "set actionCombineOn           =   0"                          >> $asciiArgFile
      echo "set actionCheckOn             =   0"                          >> $asciiArgFile
      echo "set actionSaveOn              =   $actionSaveOn"              >> $asciiArgFile
      echo "set actionXferOn              =   $actionXferOn"              >> $asciiArgFile
      echo "set actionPPStartOn           =   0"                          >> $asciiArgFile
      echo "set paramArchiveOn            =   $paramArchiveOn"            >> $asciiArgFile
      echo "set paramPtmpOn               =   $paramPtmpOn"               >> $asciiArgFile
      echo "set paramCheckSumOn           =   $paramCheckSumOn"           >> $asciiArgFile
      echo "set paramCompressOn           =   $paramCompressOn"           >> $asciiArgFile
      echo "set paramVerbosityOn          =   $?flagVerbosityOn"          >> $asciiArgFile
      echo "set workDir                   =   $tmpOutputDir"              >> $asciiArgFile
      echo "set ptmpDir                   =   $ptmpDir"                   >> $asciiArgFile
      echo "set archDir                   =   $asciiArchDir"              >> $asciiArgFile
      echo "set outputDirRemote           =   $asciiOutputDirRemote"      >> $asciiArgFile
      echo "set saveOptions               = ( $asciiOptions )"            >> $asciiArgFile
      echo "set xferOptions               = ( $asciiOptions )"            >> $asciiArgFile
      echo "set saveRetries               =   $outputStagerSaveRetries"   >> $asciiArgFile
      echo "set xferRetries               =   $outputStagerXferRetries"   >> $asciiArgFile
      echo "set saveRetry                 =   0"                          >> $asciiArgFile
      echo "set xferRetry                 =   0"                          >> $asciiArgFile
      echo "set freCommandsModuleFilesDir =   $freCommandsModuleFilesDir" >> $asciiArgFile
      echo "set freCommandsVersion        =   $freCommandsVersion"        >> $asciiArgFile
      echo "set hsmModuleFilesDir         =   $hsmModuleFilesDir"         >> $asciiArgFile
      echo "set hsmVersion                =   $hsmVersion"                >> $asciiArgFile
      echo "set xferToolModuleFilesDir    =   $xferToolModuleFilesDir"    >> $asciiArgFile
      echo "set xferToolVersion           =   $xferToolVersion"           >> $asciiArgFile
      echo "set actionXferForce           =   1"                          >> $asciiArgFile

      # Allow FRE_*TEST* variables to pass into output.stager jobs
      if ( ${freCommandsVersion} =~ "test" ) then
         if ( $?FRE_HSM_TEST_VERSION ) then
            echo "setenv FRE_HSM_TEST_VERSION $FRE_HSM_TEST_VERSION" >> $asciiArgFile
         endif
         if ( $?FRE_GCP_TEST_VERSION ) then
            echo "setenv FRE_GCP_TEST_VERSION $FRE_GCP_TEST_VERSION" >> $asciiArgFile
         endif
         if ( $?FRE_COMMANDS_TEST ) then
            echo "setenv FRE_COMMANDS_TEST $FRE_COMMANDS_TEST" >> $asciiArgFile
         endif
         if ( $?FRE_NCTOOLS_TEST ) then
            echo "setenv FRE_NCTOOLS_TEST $FRE_NCTOOLS_TEST" >> $asciiArgFile
         endif
         if ( $?FRE_CURATOR_TEST ) then
            echo "setenv FRE_CURATOR_TEST $FRE_CURATOR_TEST" >> $asciiArgFile
         endif
      endif

      if ( $?flagOutputStagingTypeOnline ) then
         if ( $?MPICH_RANK_REORDER_METHOD ) then
            set mpiRankReorderMethod = $MPICH_RANK_REORDER_METHOD
            unsetenv MPICH_RANK_REORDER_METHOD
         endif

         outputStager $asciiArgFile

         if ( $status == 0 ) then
            if ( $echoOn ) unset echo
            echo "<NOTE> : The ascii directory '$asciiArchDir' has been processed successfully"
            if ( $echoOn ) set echo
         else
            @ outputStagerErrors += 1
            if ( $echoOn ) unset echo
            set msg =       "*WARNING*: Can't process the ascii directory '$asciiArchDir'\n"
            set msg = "${msg}*WARNING*: ascii files have not been saved, you may need to transfer them manually.\n\n"
            set msg = "${msg}*WARNING*: The ascii ArgFile has been saved at $asciiArgFile.  You may be able\n"
            set msg = "${msg}*WARNING*: use the following command:\n\n"
            set msg = "${msg}*WARNING*: $outputStager $asciiArgFile\n"
            if ( $?batch ) then
               printf "$msg" | mailx -s "Can't process ascii directory '$asciiArchDir'" $mailList
            endif
            printf "$msg"
            if ( $echoOn ) set echo
         endif

         if ( $?mpiRankReorderMethod ) then
            setenv MPICH_RANK_REORDER_METHOD $mpiRankReorderMethod
            unset $mpiRankReorderMethod
         endif
      endif
      # NOTE: Traditionally the staged and chained submissions are done here
      # but now they are after the restart processing block so that
      # the ascii and restart-save processing are done by the same batch job

      unset asciiJobName

      unset paramCompressOn
      unset paramCheckSumOn
      unset paramPtmpOn
      unset paramArchiveOn
      unset actionXferOn
      unset actionSaveOn

      unset asciiOutputDirRemote
      unset asciiWorkDir
      unset asciiSuffix
   endif

   # ---------------- save restart files, namelist, tables etc. and move them from RESTART to INPUT

   pushd $workDir/RESTART

   set restartFiles = ( `ls -1 | egrep "$patternGrepRestart"` )

   if ( $#restartFiles > 0 ) then
      set restartSuffix = restart/$enddate
      set restartArchDir = $outputDir/$restartSuffix
      set restartWorkDir = $tmpOutputDir$restartArchDir

      prepareDir $restartWorkDir 'clean' || exit 1

      ls -1 | egrep "$patternGrepRestart" | xargs ln --force --target-directory=$restartWorkDir

      cp --force --preserve=mode,ownership,timestamps $workDir/input.nml $restartWorkDir
      cp --force --preserve=mode,ownership,timestamps $workDir/*_table   $restartWorkDir
      cp --force --preserve=mode,ownership,timestamps $workDir/*_table.yaml $restartWorkDir
      cp --force --preserve=mode,ownership,timestamps $rtsxml            $restartWorkDir
      cp --force --preserve=mode,ownership,timestamps $scriptName        $restartWorkDir

      if ( ! $?MPI_FAIL ) then
         if ( $?flagOutputXferOn ) then
            if ( $?flagRunTypeRegression || $?flagOutputTypeUnique  ) then
               set restartOutputDirRemote = $outputDirRemoteRestart/$outputDir:t/$restartSuffix
            else
               set restartOutputDirRemote = $outputDirRemoteRestart/$restartSuffix
            endif
         else
            set restartOutputDirRemote = ""
         endif

         if ( $currentSeg < $segmentsPerSimulation && $irun < $segmentsPerJob ) then
            find $workDir/INPUT   -maxdepth 1 -type f | egrep "$patternGrepRestartNextDrop" | xargs --no-run-if-empty rm --force
            find $workDir/RESTART -maxdepth 1 -type f | egrep "$patternGrepRestartNextMove" | xargs --no-run-if-empty mv --force --target-directory ../INPUT

            set actionCombineOn = $?flagRunTypeRegression
            set actionCheckOn   = $?flagOutputCheckOn
            set actionSaveOn    = 1
            set restartActionXferOn = 0
            set paramArchiveOn  = $?flagOutputArchiveOn
            set paramPtmpOn     = 1
            set paramCheckSumOn = $?flagCheckSumOn
            set paramCompressOn = $?flagOutputCompressRestartOn
         else
            if ( $currentSeg < $segmentsPerSimulation && ( $?flagOutputStagingTypeStaged || $?flagOutputStagingTypeChained ) ) then
               hsmput $restartArchDir:s+/++
               if ( $status == 0 ) then
                  if ( $echoOn ) unset echo
                  echo "<NOTE> : The restart directory '$restartArchDir' has been saved successfully"
                  if ( $echoOn ) set echo
               else
                  if ( $echoOn ) unset echo
                  set msg =       "*ERROR*: Can't save the restart directory '$restartArchDir'\n"
                  set msg = "${msg}*ERROR*: restart files have not been saved.  Files will remain in the work directory\n\n"
                  set msg = "${msg}*ERROR*: $workDir\n\n"
                  set msg = "${msg}*ERROR*: To continue the model, you will need to recover the restart files manually.\n"
                  if ( $?batch ) then
                     printf "$msg" | mailx -s "Can't save the restart directory '$restartArchDir'\n" $mailList
                  endif
                  printf "$msg"
                  set restartSaveFailure = 1
                  if ( $echoOn ) set echo
               endif
            endif

            set actionCombineOn = $?flagRunTypeRegression
            set actionCheckOn   = $?flagOutputCheckOn
            set actionSaveOn    = 1
            set restartActionXferOn = $?flagOutputXferOn
            set paramArchiveOn  = $?flagOutputArchiveOn
            set paramPtmpOn     = 1
            set paramCheckSumOn = $?flagCheckSumOn
            set paramCompressOn = $?flagOutputCompressRestartOn
         endif
      else
         set restartOutputDirRemote = ""
         set actionCombineOn        = 0
         set actionCheckOn          = 0
         set actionSaveOn           = 1
         set restartActionXferOn    = 0
         set paramArchiveOn         = 1
         set paramPtmpOn            = 0
         set paramCheckSumOn        = 0
         set paramCompressOn        = 0
      endif

      set restartJobName = $FRE_JOBID.output.stager.$enddate.R
      set restartArgFile = $stateDir/$restartJobName.args

      set restartSaveOptions = ( $submitOptionsOutputStagerSave $submitOptionsProject )
      set restartSaveOptions = ( $restartSaveOptions --job-name=${restartJobName}S )
      set restartSaveOptions = ( $restartSaveOptions --time=$outputStagerSaveRuntimeRestart --mincpus=$outputStagerSaveCoreSpec )

      set restartXferOptions = ( $submitOptionsOutputStagerXfer $submitOptionsProject )
      set restartXferOptions = ( $restartXferOptions --job-name=${restartJobName}T )
      set restartXferOptions = ( $restartXferOptions --time=$outputStagerXferRuntimeRestart --mincpus=$outputStagerXferCoreSpec )

      echo "set expName                   =   $name"                       > $restartArgFile
      echo "set type                      =   restart"                    >> $restartArgFile
      echo "set stagingType               =   $outputStagingType"         >> $restartArgFile
      echo "set actionCombineOn           =   $actionCombineOn"           >> $restartArgFile
      echo "set actionCheckOn             =   $actionCheckOn"             >> $restartArgFile
      echo "set actionSaveOn              =   $actionSaveOn"              >> $restartArgFile
      echo "set actionXferOn              =   $restartActionXferOn"       >> $restartArgFile
      echo "set actionPPStartOn           =   0"                          >> $restartArgFile
      echo "set paramArchiveOn            =   $paramArchiveOn"            >> $restartArgFile
      echo "set paramPtmpOn               =   $paramPtmpOn"               >> $restartArgFile
      echo "set paramCheckSumOn           =   $paramCheckSumOn"           >> $restartArgFile
      echo "set paramCompressOn           =   $paramCompressOn"           >> $restartArgFile
      echo "set paramVerbosityOn          =   $?flagVerbosityOn"          >> $restartArgFile
      echo "set workDir                   =   $tmpOutputDir"              >> $restartArgFile
      echo "set ptmpDir                   =   $ptmpDir"                   >> $restartArgFile
      echo "set archDir                   =   $restartArchDir"            >> $restartArgFile
      echo "set outputDirRemote           =   $restartOutputDirRemote"    >> $restartArgFile
      echo "set saveOptions               = ( $restartSaveOptions )"      >> $restartArgFile
      echo "set xferOptions               = ( $restartXferOptions )"      >> $restartArgFile
      echo "set saveRetries               =   $outputStagerSaveRetries"   >> $restartArgFile
      echo "set xferRetries               =   $outputStagerXferRetries"   >> $restartArgFile
      echo "set saveRetry                 =   0"                          >> $restartArgFile
      echo "set xferRetry                 =   0"                          >> $restartArgFile
      echo "set freCommandsModuleFilesDir =   $freCommandsModuleFilesDir" >> $restartArgFile
      echo "set freCommandsVersion        =   $freCommandsVersion"        >> $restartArgFile
      echo "set hsmModuleFilesDir         =   $hsmModuleFilesDir"         >> $restartArgFile
      echo "set hsmVersion                =   $hsmVersion"                >> $restartArgFile
      echo "set xferToolModuleFilesDir    =   $xferToolModuleFilesDir"    >> $restartArgFile
      echo "set xferToolVersion           =   $xferToolVersion"           >> $restartArgFile
      echo "set mppnccombineOptString     =  '$mppnccombineOptsRestart'"  >> $restartArgFile
      echo "set ardiffTmpdir              =   $ardiffTmpdir"              >> $restartArgFile

      # Allow FRE_*TEST* variables to pass into output.stager jobs
      if ( ${freCommandsVersion} =~ "test" ) then
         if ( $?FRE_HSM_TEST_VERSION ) then
            echo "setenv FRE_HSM_TEST_VERSION $FRE_HSM_TEST_VERSION" >> $restartArgFile
         endif
         if ( $?FRE_GCP_TEST_VERSION ) then
            echo "setenv FRE_GCP_TEST_VERSION $FRE_GCP_TEST_VERSION" >> $restartArgFile
         endif
         if ( $?FRE_COMMANDS_TEST ) then
            echo "setenv FRE_COMMANDS_TEST $FRE_COMMANDS_TEST" >> $restartArgFile
         endif
         if ( $?FRE_NCTOOLS_TEST ) then
            echo "setenv FRE_NCTOOLS_TEST $FRE_NCTOOLS_TEST" >> $restartArgFile
         endif
         if ( $?FRE_CURATOR_TEST ) then
            echo "setenv FRE_CURATOR_TEST $FRE_CURATOR_TEST" >> $restartArgFile
         endif
      endif

      if ( $?flagOutputStagingTypeOnline ) then
         if ( $?MPICH_RANK_REORDER_METHOD ) then
            set mpiRankReorderMethod = $MPICH_RANK_REORDER_METHOD
            unsetenv MPICH_RANK_REORDER_METHOD
         endif

         outputStager $restartArgFile

         if ( $status == 0 ) then
            if ( $echoOn ) unset echo
            echo "<NOTE> : The restart directory '$restartArchDir' has been processed successfully"
            if ( $echoOn ) set echo
         else
            @ outputStagerErrors += 1
            if ( $echoOn ) unset echo
            set msg =       "*WARNING*: Can't save the restart directory '$restartArchDir'\n"
            set msg = "${msg}*WARNING*: restart files have not been saved, you may need to transfer them manually.\n\n"
            set msg = "${msg}*WARNING*: The restart ArgFile has been saved at $restartArgFile.  You may be able\n"
            set msg = "${msg}*WARNING*: use the following command:\n\n"
            set msg = "${msg}*WARNING*: $outputStager $restartArgFile\n"
            if ( $?batch ) then
               printf "$msg" | mailx -s "Can't save the restart directory '$restartArchDir'\n" $mailList
            endif
            printf "$msg"
            if ( $echoOn ) set echo
         endif

         if ( $?mpiRankReorderMethod ) then
            setenv MPICH_RANK_REORDER_METHOD $mpiRankReorderMethod
            unset $mpiRankReorderMethod
         endif
      endif
      # NOTE: Traditionally the staged and chained submissions are done here
      # but now they are after the restart processing block so that
      # the ascii and restart-save processing are done by the same batch job

      unset restartJobName

      unset paramCompressOn
      unset paramCheckSumOn
      unset paramPtmpOn
      unset paramArchiveOn
      unset actionSaveOn
      unset actionCheckOn
      unset actionCombineOn

      unset restartOutputDirRemote
      unset restartWorkDir
      unset restartSuffix
   endif

   # If using batch (chained) staging, then submit the ascii and restart staging together.
   if ( $?flagOutputStagingTypeChained ) then
      # if ascii files and restart files, then submit both together now
      if ( $#restartFiles > 0 && $#asciiFiles > 0 ) then
         set result = `submit -O "$arOptions --export=argFile=$asciiArgFile,argFile2=$restartArgFile" $outputStager`

         if ( $status == 0 ) then
            if ( $echoOn ) unset echo
            echo "<NOTE> : The output stager job '$result' to process '$asciiArchDir' and '$restartArchDir' has been submitted successfully"
            if ( $echoOn ) set echo
            # save the jobid twice so the index count matches the argfile count
            set saveJobIds = ( $saveJobIds $result $result )
            set argFiles = ( $argFiles $asciiArgFile:t $restartArgFile:t )
         else
            @ outputStagerErrors += 1
            if ( $echoOn ) unset echo
            set msg =       "*WARNING*: Can't submit the output stager job to process '$asciiArchDir' and '$restartArchDir'\n"
            set msg = "${msg}*WARNING*: ascii files have not been saved, you may need to transfer them manually.\n\n"
            set msg = "${msg}*WARNING*: The ascii ArgFile has been saved at $asciiArgFile.  You may be able\n"
            set msg = "${msg}*WARNING*: use the following command:\n\n"
            set msg = "${msg}*WARNING*: $outputStager $asciiArgFile\n"
            set msg = "${msg}*WARNING*: restart files have not been saved, you may need to transfer them manually.\n\n"
            set msg = "${msg}*WARNING*: The restart ArgFile has been saved at $restartArgFile.  You may be able\n"
            set msg = "${msg}*WARNING*: use the following command:\n\n"
            set msg = "${msg}*WARNING*: $outputStager $restartArgFile\n"
            if ( $?batch ) then
               printf "$msg" | mailx -s "Can't submit the output stager job to process '$asciiArchDir' and '$restartArchDir'" $mailList
            endif
            printf "$msg"
            if ( $echoOn ) set echo
         endif
      # else if ascii files and no restart files, then submit ascii stagers
      else if ( $#asciiFiles > 0 ) then
         set asciiResult = `submit -O "$asciiOptions --export=argFile=$asciiArgFile" $outputStager`

         if ( $status == 0 ) then
            if ( $echoOn ) unset echo
            echo "<NOTE> : The output stager job '$asciiResult' to process the '$asciiArchDir' has been submitted successfully"
            if ( $echoOn ) set echo
            set saveJobIds = ( $saveJobIds $asciiResult )
            set argFiles = ( $argFiles $asciiArgFile:t )
         else
            @ outputStagerErrors += 1
            if ( $echoOn ) unset echo
            set msg =       "*WARNING*: Can't submit the output stager job to process the '$asciiArchDir'\n"
            set msg = "${msg}*WARNING*: ascii files have not been saved, you may need to transfer them manually.\n\n"
            set msg = "${msg}*WARNING*: The ascii ArgFile has been saved at $asciiArgFile.  You may be able\n"
            set msg = "${msg}*WARNING*: use the following command:\n\n"
            set msg = "${msg}*WARNING*: $outputStager $asciiArgFile\n"
            if ( $?batch ) then
               printf "$msg" | mailx -s "Can't submit the output stager job to process the '$asciiArchDir'" $mailList
            endif
            printf "$msg"
            if ( $echoOn ) set echo
         endif

         unset asciiResult
      # else if restart files and no ascii files (unlikely), then submit restart stagers
      else if ( $#restartFiles > 0 ) then
         set restartResult = `submit -O "$restartSaveOptions --export=argFile=$restartArgFile" $outputStager`

         if ( $status == 0 ) then
            if ( $echoOn ) unset echo
            echo "<NOTE> : The output stager job '$restartResult' to process the '$restartArchDir' has been submitted successfully"
            if ( $echoOn ) set echo
            set saveJobIds = ( $saveJobIds $restartResult )
            set argFiles = ( $argFiles $restartArgFile:t )
         else
            @ outputStagerErrors += 1
            if ( $echoOn ) unset echo
            set msg =       "*WARNING*: Can't submit the output stager job to process the '$restartArchDir'\n"
            set msg = "${msg}*WARNING*: restart files have not been saved, you may need to transfer them manually.\n\n"
            set msg = "${msg}*WARNING*: The restart ArgFile has been saved at $restartArgFile.  You may be able\n"
            set msg = "${msg}*WARNING*: use the following command:\n\n"
            set msg = "${msg}*WARNING*: $outputStager $restartArgFile\n"
            if ( $?batch ) then
               printf "$msg" | mailx -s "Can't submit the output stager job to process the '$restartArchDir'" $mailList
            endif
            printf "$msg"
            if ( $echoOn ) set echo
         endif

         unset restartResult
      endif
   endif

   # now safe to unset these
   unset asciiFiles
   unset asciiArchDir
   unset asciiArgFile
   unset asciiOptions

   unset restartArgFile
   unset restartSaveOptions
   unset restartXferOptions
   unset restartActionXferOn

   popd

   # ---------------- rename region history files

   set regionHistoryFiles = ( `ls -1 | egrep "$patternGrepRegion"` )

   if ( $#regionHistoryFiles > 0 ) then
      if ( ! $?MPI_FAIL ) then
         foreach file ( $regionHistoryFiles )
            mv -f $file `echo $file | sed -r "s/$patternGrepRegion//"`
         end
      endif
   endif

   unset regionHistoryFiles

   # ---------------- combine, save and post-process history files

   set historyFiles = ( `ls -1 | egrep "$patternGrepHistory"` )

   if ( $#historyFiles > 0 ) then
      if ( $?flagOutputCombineHistoryOn ) then
         set historySuffix = history/$begindate.nc
      else
         set historySuffix = history/$begindate.raw.nc
      endif

      set historyArchDir = $outputDir/$historySuffix
      set historyWorkDir = $tmpOutputDir$historyArchDir

      prepareDir $historyWorkDir 'clean' || exit 1

      if ( ! $?MPI_FAIL ) then
         ls -1 | egrep "^[0-9][0-9][0-9][0-9][0-9][0-9].+$patternGrepHistory" | xargs -I'{}' mv --force '{}' $historyWorkDir/'{}'
         ls -1 | egrep "$patternGrepHistory" | xargs -I'{}' mv --force '{}' $historyWorkDir/$begindate.'{}'
         ls -1 | egrep "^diag_manifest" | xargs -I'{}' mv --force '{}' $historyWorkDir/$begindate.'{}'

         if ( $?flagOutputXferOn ) then
            if ( $?flagRunTypeRegression || $?flagOutputTypeUnique  ) then
               set historyOutputDirRemote = $outputDirRemoteHistory/$outputDir:t/$historySuffix
            else
               set historyOutputDirRemote = $outputDirRemoteHistory/$historySuffix
            endif
         else
            set historyOutputDirRemote = ""
         endif

         set actionCombineOn = $?flagOutputCombineHistoryOn
         set actionCheckOn   = $?flagOutputCheckOn
         set actionSaveOn    = 1
         set actionXferOn    = $?flagOutputXferOn
         set actionFillGridOn = $?flagOutputFillGridOn
         set actionCheckHistoryVars = $?flagOutputCheckHistoryVars

         set combineList = ( $combineList $historyArchDir:t.tar )

         if ( $?flagOutputPostProcessOn && $?flagOutputXferOn && $segmentsPerPPCall > 0 && $#combineList == $segmentsPerPPCall && $monthslist[$irun] > 0 ) then
            set actionPPStartOn = 1
            if ( $#combineList > 0 ) then
               set firstDate = `echo $combineList[1] | awk -F . '{print $1}'`
            else
               set firstDate = $begindate
            endif
            set historySize = `du --block-size=1000000 --summarize $historyWorkDir | sed -r 's/^([0-9]+).*$/\1/'`
            if ( $?flagOutputCombineHistoryOn ) then
               if ( $historySize / $monthslist[$irun] > $ppStarterHistorySizeThreshold ) then
                  set ppStarterOptionsQueueAndRuntime = ( --constraint=$ppStarterCombineOnLargeOnConstraint --time=$ppStarterCombineOnLargeOnRuntime )
               else
                  set ppStarterOptionsQueueAndRuntime = ( --constraint=$ppStarterCombineOnLargeOffConstraint --time=$ppStarterCombineOnLargeOffRuntime )
               endif
            else
               if ( $historySize / $monthslist[$irun] > $ppStarterHistorySizeThreshold ) then
                  set ppStarterOptionsQueueAndRuntime = ( --constraint=$ppStarterCombineOffLargeOnConstraint --time=$ppStarterCombineOffLargeOnRuntime )
               else
                  set ppStarterOptionsQueueAndRuntime = ( --constraint=$ppStarterCombineOffLargeOffConstraint --time=$ppStarterCombineOffLargeOffRuntime )
               endif
            endif
            set ppStarterOptions = ( $submitOptionsPPStarter $submitOptionsProjectPP )
            set ppStarterOptions = ( $ppStarterOptions --job-name=$FRE_JOBID.pp.starter.$firstDate )
            set ppStarterOptions = ( $ppStarterOptions $ppStarterOptionsQueueAndRuntime --mincpus=$ppStarterCoreSpec )
            set ppStarterOptions = ( $ppStarterOptions --export=expName=$name,xmlFile=$xmlFilesRemote[1],platform=$platformRemote,target=$target,firstDate=$firstDate,freVersion=$freCommandsVersion,mailList=\"$mailList\" )
            set combineList = ( )
            unset ppStarterOptionsQueueAndRuntime
            unset historySize
            unset firstDate
         else
            set actionPPStartOn = 0
            set ppStarterOptions = ( )
         endif

         set actionRetryOn   =   1
         set paramArchiveOn  =   $?flagOutputArchiveOn
         @   paramPtmpOn     = ! $?flagOutputArchiveOn
         set paramCheckSumOn =   $?flagCheckSumOn
         set paramCompressOn =   $?flagOutputCompressHistoryOn
      else
         ls -1 | egrep "^[0-9][0-9][0-9][0-9][0-9][0-9].+$patternGrepHistory" | xargs -I'{}' mv --force '{}' $historyWorkDir/$begindate.'{}'
         ls -1 | egrep "$patternGrepHistory" | xargs -I'{}' ln --force '{}' $historyWorkDir/$begindate.'{}'

         set historyOutputDirRemote = ""
         set actionCombineOn        = 0
         set actionCheckOn          = 0
         set actionSaveOn           = 1
         set actionXferOn           = 0
         set actionPPStartOn        = 0
         set actionRetryOn          = 0
         set ppStarterOptions       = ( )
         set paramArchiveOn         = 1
         set paramPtmpOn            = 0
         set paramCheckSumOn        = 0
         set paramCompressOn        = 0
         set actionFillGridOn       = 0
      endif

      set historyJobName = $FRE_JOBID.output.stager.$begindate.H
      set historyArgFile = $stateDir/$historyJobName.args

      set historySaveOptions = ( $submitOptionsOutputStagerSave $submitOptionsProject )
      set historySaveOptions = ( $historySaveOptions --job-name=${historyJobName}S )
      set historySaveOptions = ( $historySaveOptions --time=$outputStagerSaveRuntimeHistory --mincpus=$outputStagerSaveCoreSpec )

      set historyXferOptions = ( $submitOptionsOutputStagerXfer $submitOptionsProject )
      set historyXferOptions = ( $historyXferOptions --job-name=${historyJobName}T )
      set historyXferOptions = ( $historyXferOptions --time=$outputStagerXferRuntimeHistory --mincpus=$outputStagerXferCoreSpec )

      echo "set expName                   =   $name"                       > $historyArgFile
      echo "set type                      =   history"                    >> $historyArgFile
      echo "set stagingType               =   $outputStagingType"         >> $historyArgFile
      echo "set actionCombineOn           =   $actionCombineOn"           >> $historyArgFile
      echo "set actionCheckOn             =   $actionCheckOn"             >> $historyArgFile
      echo "set actionSaveOn              =   $actionSaveOn"              >> $historyArgFile
      echo "set actionXferOn              =   $actionXferOn"              >> $historyArgFile
      echo "set actionPPStartOn           =   $actionPPStartOn"           >> $historyArgFile
      echo "set actionRetryOn             =   $actionRetryOn"             >> $historyArgFile
      echo "set actionFillGridOn          =   $actionFillGridOn"          >> $historyArgFile
      echo "set actionCheckHistoryVars    =   $actionCheckHistoryVars"    >> $historyArgFile
      echo "set paramArchiveOn            =   $paramArchiveOn"            >> $historyArgFile
      echo "set paramPtmpOn               =   $paramPtmpOn"               >> $historyArgFile
      echo "set paramCheckSumOn           =   $paramCheckSumOn"           >> $historyArgFile
      echo "set paramCompressOn           =   $paramCompressOn"           >> $historyArgFile
      echo "set paramVerbosityOn          =   $?flagVerbosityOn"          >> $historyArgFile
      echo "set workDir                   =   $tmpOutputDir"              >> $historyArgFile
      echo "set ptmpDir                   =   $ptmpDir"                   >> $historyArgFile
      echo "set archDir                   =   $historyArchDir"            >> $historyArgFile
      echo "set outputDirRemote           =   $historyOutputDirRemote"    >> $historyArgFile
      echo "set saveOptions               = ( $historySaveOptions )"      >> $historyArgFile
      echo "set xferOptions               = ( $historyXferOptions )"      >> $historyArgFile
      echo "set saveRetries               =   $outputStagerSaveRetries"   >> $historyArgFile
      echo "set xferRetries               =   $outputStagerXferRetries"   >> $historyArgFile
      echo "set saveRetry                 =   0"                          >> $historyArgFile
      echo "set xferRetry                 =   0"                          >> $historyArgFile
      echo "set xmlFiles                  = ( $xmlFiles )"                >> $historyArgFile
      echo "set xmlFilesRemote            = ( $xmlFilesRemote )"          >> $historyArgFile
      echo "set includeDir                =   $includeDir"                >> $historyArgFile
      echo "set includeDirRemote          =   $includeDirRemote"          >> $historyArgFile
      echo "set ppStarterOptions          = ( $ppStarterOptions )"        >> $historyArgFile
      echo "set stdoutDirRemote           =   $stdoutDirRemote"           >> $historyArgFile
      echo "set freCommandsModuleFilesDir =   $freCommandsModuleFilesDir" >> $historyArgFile
      echo "set freCommandsVersion        =   $freCommandsVersion"        >> $historyArgFile
      echo "set hsmModuleFilesDir         =   $hsmModuleFilesDir"         >> $historyArgFile
      echo "set hsmVersion                =   $hsmVersion"                >> $historyArgFile
      echo "set xferToolModuleFilesDir    =   $xferToolModuleFilesDir"    >> $historyArgFile
      echo "set xferToolVersion           =   $xferToolVersion"           >> $historyArgFile
      echo "set mppnccombineOptString     =  '$mppnccombineOptsHistory'"  >> $historyArgFile
      echo "set gridSpec                  =   $gridSpec"                  >> $historyArgFile

      # Allow FRE_*TEST* variables to pass into output.stager jobs
      if ( ${freCommandsVersion} =~ "test" ) then
         if ( $?FRE_HSM_TEST_VERSION ) then
            echo "setenv FRE_HSM_TEST_VERSION $FRE_HSM_TEST_VERSION" >> $historyArgFile
         endif
         if ( $?FRE_GCP_TEST_VERSION ) then
            echo "setenv FRE_GCP_TEST_VERSION $FRE_GCP_TEST_VERSION" >> $historyArgFile
         endif
         if ( $?FRE_COMMANDS_TEST ) then
            echo "setenv FRE_COMMANDS_TEST $FRE_COMMANDS_TEST" >> $historyArgFile
         endif
         if ( $?FRE_NCTOOLS_TEST ) then
            echo "setenv FRE_NCTOOLS_TEST $FRE_NCTOOLS_TEST" >> $historyArgFile
         endif
         if ( $?FRE_CURATOR_TEST ) then
            echo "setenv FRE_CURATOR_TEST $FRE_CURATOR_TEST" >> $historyArgFile
         endif
      endif

      if ( $?flagOutputStagingTypeOnline ) then
         if ( $?MPICH_RANK_REORDER_METHOD ) then
            set mpiRankReorderMethod = $MPICH_RANK_REORDER_METHOD
            unsetenv MPICH_RANK_REORDER_METHOD
         endif

         outputStager $historyArgFile

         if ( $status == 0 ) then
            if ( $echoOn ) unset echo
            echo "<NOTE> : The history directory '$historyArchDir' has been processed successfully"
            if ( $echoOn ) set echo
         else
            @ outputStagerErrors += 1
            if ( $echoOn ) unset echo
            set msg =       "*WARNING*: Can't process the history directory '$historyArchDir'\n"
            set msg = "${msg}*WARNING*: history files have not been saved, you may need to transfer them manually.\n\n"
            set msg = "${msg}*WARNING*: The history ArgFile has been saved at $historyArgFile.  You may be able\n"
            set msg = "${msg}*WARNING*: use the following command:\n\n"
            set msg = "${msg}*WARNING*: $outputStager $historyArgFile\n"
            if ( $?batch ) then
               printf "$msg" | mailx -s "Can't process the history directory '$historyArchDir'" $mailList
            endif
            printf "$msg"
            if ( $echoOn ) set echo
         endif

         if ( $?mpiRankReorderMethod ) then
            setenv MPICH_RANK_REORDER_METHOD $mpiRankReorderMethod
            unset $mpiRankReorderMethod
         endif
      else if ( $?flagOutputStagingTypeStaged ) then
         if ( $actionCombineOn || $actionSaveOn || $actionCheckOn ) then
            set historyResult = `submit -O "$historySaveOptions --export=argFile=$historyArgFile" $outputStager`

            if ( $status == 0 ) then
               if ( $echoOn ) unset echo
               echo "<NOTE> : The output stager job '$historyResult' to process the '$historyArchDir' (saving) has been submitted successfully"
               if ( $echoOn ) set echo
               set saveJobIds = ( $saveJobIds $historyResult )
               set argFiles = ( $argFiles $historyArgFile:t )
            else
               @ outputStagerErrors += 1
               if ( $echoOn ) unset echo
               set msg =       "*WARNING*: Can't submit the output stager job to process the '$historyArchDir' (saving)\n"
               set msg = "${msg}*WARNING*: history files have not been saved, you may need to transfer them manually.\n\n"
               set msg = "${msg}*WARNING*: The history ArgFile has been saved at $historyArgFile.  You may be able\n"
               set msg = "${msg}*WARNING*: use the following command:\n\n"
               set msg = "${msg}*WARNING*: $outputStager $historyArgFile\n"
               if ( $?batch ) then
                  printf "$msg" | mailx -s "Can't submit the output stager job to process the '$historyArchDir' (saving)" $mailList
               endif
               printf "$msg"
               if ( $echoOn ) set echo
            endif

            unset historyResult
         endif

         if ( $actionXferOn || $actionPPStartOn ) then
            set historyResult = `submit -O "$historyXferOptions --export=argFile=$historyArgFile --dependency=afterok:$saveJobIds[$#saveJobIds]" $outputStager`

            if ( $status == 0 ) then
               if ( $echoOn ) unset echo
               echo "<NOTE> : The output stager job '$historyResult' to process the '$historyArchDir' (transfer) has been submitted successfully"
               if ( $echoOn ) set echo
            else
               @ outputStagerErrors += 1
               if ( $echoOn ) unset echo
               set msg =       "*WARNING*: Can't submit the output stager job to process the '$historyArchDir' (transfer)\n"
               set msg = "${msg}*WARNING*: history files have not been saved, you may need to transfer them manually.\n\n"
               set msg = "${msg}*WARNING*: The history ArgFile has been saved at $historyArgFile.  You may be able\n"
               set msg = "${msg}*WARNING*: use the following command:\n\n"
               set msg = "${msg}*WARNING*: $outputStager $historyArgFile\n"
               if ( $?batch ) then
                  printf "$msg" | mailx -s "Can't submit the output stager job to process the '$historyArchDir' (transfer)" $mailList
               endif
               printf "$msg"
               if ( $echoOn ) set echo
            endif

            unset historyResult
         endif
      else if ( $?flagOutputStagingTypeChained ) then
         if ( $actionCombineOn || $actionSaveOn || $actionCheckOn || $actionXferOn || $actionPPStartOn ) then
            set historyResult = `submit -O "$historySaveOptions --export=argFile=$historyArgFile" $outputStager`

            if ( $status == 0 ) then
               if ( $echoOn ) unset echo
               echo "<NOTE> : The output stager job '$historyResult' to process the '$historyArchDir' has been submitted successfully"
               if ( $echoOn ) set echo
               set saveJobIds = ( $saveJobIds $historyResult )
               set argFiles = ( $argFiles $historyArgFile:t )
            else
               @ outputStagerErrors += 1
               if ( $echoOn ) unset echo
               set msg =       "*WARNING*: Can't submit the output stager job to process the '$historyArchDir'\n"
               set msg = "${msg}*WARNING*: history files have not been saved, you may need to transfer them manually.\n\n"
               set msg = "${msg}*WARNING*: The history ArgFile has been saved at $historyArgFile.  You may be able\n"
               set msg = "${msg}*WARNING*: use the following command:\n\n"
               set msg = "${msg}*WARNING*: $outputStager $historyArgFile\n"
               if ( $?batch ) then
                  printf "$msg" | mailx -s "Can't submit the output stager job to process the '$historyArchDir'" $mailList
               endif
               printf "$msg"
               if ( $echoOn ) set echo
            endif

            unset historyResult
         endif
      endif

      unset historyXferOptions
      unset historySaveOptions

      unset historyArgFile
      unset historyJobName

      unset paramCompressOn
      unset paramCheckSumOn
      unset paramPtmpOn
      unset paramArchiveOn
      unset ppStarterOptions
      unset actionPPStartOn
      unset actionXferOn
      unset actionSaveOn
      unset actionCheckOn
      unset actionCombineOn

      unset historyOutputDirRemote
      unset historyWorkDir
      unset historyArchDir
      unset historySuffix
   endif

   unset historyFiles

   # ---------------- terminate script if MPI failed

   if ( $?MPI_FAIL ) then
      if ( $echoOn ) unset echo
      echo "*ERROR*: The MPI failed (segment $currentSeg)"
      echo "*ERROR*: Any output that may have been generated is in the '$outputDir'"
      echo "*ERROR*: The '$workDir' is being kept for possible debugging"
      if ( $echoOn ) set echo

      exit 1
   endif

   # ---------------- terminate script if there are no restart files

   if ( $#restartFiles == 0 || $?restartSaveFailure ) then
      if ( $echoOn ) unset echo
      echo "*ERROR*: no restart files exist or save failed (segment $currentSeg)"
      if ( $echoOn ) set echo

      exit 1
   endif

   # ---------------- write new reload information (production runs only)

   if ( $?flagRunTypeProduction ) then
      @ nextSeg = $currentSeg + 1

      if ( -f $reload_file ) mv -f $reload_file ${reload_file}_prev
      touch $reload_file

      if ( $status == 0 ) then
         if ( $echoOn ) unset echo
         echo "<NOTE> : Writing reload information to the reload file '$reload_file' at `date +%s`"
         if ( $echoOn ) set echo
         echo "@ currentSeg    =   $nextSeg"                 >> $reload_file
         echo "set initCond    =   $restartArchDir.$archExt" >> $reload_file
         echo "set combineList = ( $combineList )"           >> $reload_file
         echo "set saveJobIds  = ( $saveJobIds )"            >> $reload_file
         echo "set argFiles    = ( $argFiles )"              >> $reload_file
         echo "set fyear       =   $fyear"                   >> $reload_file
         chmod 644 $reload_file
      else
         if ( $echoOn ) unset echo
         echo "*ERROR*: The reload file '$reload_file' can't be saved"
         if ( $echoOn ) set echo
         exit 1
      endif

      unset nextSeg
   endif

   # ---------------- unset remaining restart variables

   unset restartArchDir
   unset restartFiles

   # ---------------- increment loop counters

   @ currentSeg++
   @ irun++
end

################################################################################
#--------------------------- after the main loop -------------------------------
################################################################################

if ( $echoOn ) unset echo
echo "################################################################################"
echo "# ending"
echo "################################################################################"
if ( $echoOn ) set echo

if ( $?flagRunTypeProduction ) then
   if ( $currentSeg <= $segmentsPerSimulation ) then
      if ( -f $queue_file ) then
         if ( -r $queue_file ) then
            source $queue_file
         else
            if ( $echoOn ) unset echo
            echo "*ERROR*: The queue file '$queue_file' is not readable"
            if ( $echoOn ) set echo
            exit 1
         endif
      endif

      if ( ! $continueFlag ) then
         if ( $echoOn ) unset echo
         echo "<NOTE> : Stopping execution"
         if ( $echoOn ) set echo
         exit 0
      endif

      if ( -f $scriptName ) then
         if ( -r $scriptName ) then
            set nextOptions = ( $submitOptionsProject )
            set result = `submit -O "$nextOptions" $scriptName`
            if ( $status == 0 ) then
               if ( $echoOn ) unset echo
               echo "<NOTE> : The job '$result' to run the '$scriptName' has been submitted successfully"
               if ( $echoOn ) set echo
            else
               if ( $echoOn ) unset echo
               echo "*ERROR*: Can't submit the '$scriptName'"
               if ( $echoOn ) set echo
               exit 1
            endif
            unset result
            unset nextOptions
         else
            if ( $echoOn ) unset echo
            @ lastSeg = $currentSeg - 1
            echo "WARNING: The script '$scriptName' exists, but is not readable (run $lastSeg) - it can't be resubmitted"
            unset lastSeg
            if ( $echoOn ) set echo
         endif
      else
         if ( $echoOn ) unset echo
         @ lastSeg = $currentSeg - 1
         echo "WARNING: The script '$scriptName' does not exist (run $lastSeg) - it can't be resubmitted"
         unset lastSeg
         if ( $echoOn ) set echo
      endif
   endif
endif

if ( $?flagWorkDirCleanOn && $outputStagerErrors == 0 ) then
   if ( $?flagOutputStagingTypeOnline ) then
      workDirCleaner $workDir

      if ( $status == 0 ) then
         if ( $echoOn ) unset echo
         echo "<NOTE> : The working directory has been cleaned successfully"
         if ( $echoOn ) set echo
      else
         if ( $echoOn ) unset echo
         echo "WARNING: Can't clean the working directory"
         if ( $echoOn ) set echo
      endif
   else if ( $?flagOutputStagingTypeStaged || $?flagOutputStagingTypeChained ) then
      @ inx = 1
      set saveJobList = ( )

      while ( $inx <= $#argFiles )
         set argFile = $stateDir/$argFiles[$inx]
         if ( -f $argFile ) then
            if ( `grep --count --fixed-strings 'set actionSaveOk = 1' $argFile` == 0 ) then
               set saveJobList = ( $saveJobList $saveJobIds[$inx] )
            endif
         endif
         unset argFile
         @ inx++
      end

      set workDirCleanerOptions = ( $submitOptionsWorkDirCleaner $submitOptionsProject )
      set workDirCleanerOptions = ( $workDirCleanerOptions --job-name=$FRE_JOBID.workDir.cleaner )
      set workDirCleanerOptions = ( $workDirCleanerOptions --time=$workDirCleanerRuntime --mincpus=$workDirCleanerCoreSpec )

      if ( $#saveJobList > 0 ) then
         set saveJobListAsString = `echo $saveJobList | tr ' ' ':'`
         set workDirCleanerOptions = ( $workDirCleanerOptions --dependency=afterok:$saveJobListAsString )
         unset saveJobListAsString
      endif

      set workDirCleanerResult = `submit -O "$workDirCleanerOptions --export=dir=$workDir" $workDirCleaner`

      if ( $status == 0 ) then
         if ( $echoOn ) unset echo
         echo "<NOTE> : The working directory cleaning job '$workDirCleanerResult' has been submitted successfully"
         if ( $echoOn ) set echo
      else
         if ( $echoOn ) unset echo
         echo "WARNING: Can't submit the working directory cleaning job"
         if ( $echoOn ) set echo
      endif

      unset workDirCleanerResult
      unset workDirCleanerOptions
      unset saveJobList
      unset inx
   endif
else if ( $?flagWorkDirCleanOn && $outputStagerErrors != 0 ) then
   if ( $echoOn ) unset echo
   echo "WARNING: Output stager errors ($outputStagerErrors) were encountered.  Unable to clean $workDir."
   if ( $echoOn ) set echo
endif

if ( $?NiNaC_LVL ) then
   if ( $NiNaC_LVL > 0 ) then
      set NiNaC_RunRx_Script = `which "$NiNaC_RunRx"`
      set NiNaC_RunRx_SubOpts = "--export=NiNaC_SRCDIR='$FreCommandsSrcDir',NiNaC_BLDDIR='$FreCommandsBldDir',NiNaC_RUNDIR='$workDir' --job-name='${FRE_JOBID}.NiNaCgetRunSig'"
      set NiNaC_RunRx_JobId = `submit -O "$NiNaC_RunRx_SubOpts" "$NiNaC_RunRx_Script"`

      if ( $status == 0 ) then
         if ( $echoOn ) unset echo
         echo "NiNaC Note: The NiNaC_RunRx job '$NiNaC_RunRx_JobId' has been submitted successfully"
         if ( $echoOn ) set echo
      else
         if ( $echoOn ) unset echo
         echo "NiNaC Note: While NiNaC loaded attempt to submit the NiNaC_RunRx job failed with exit status $status : FRE continuing as normal."
         if ( $echoOn ) set echo
      endif

      unset NiNaC_RunRx_Script
      unset NiNaC_RunRx_SubOpts
      unset NiNaC_RunRx_JobId
   endif
endif

set -r runtimeEnd = `date "+%s"`
set -r runtime = `echo "$runtimeEnd - $runtimeBeg" | bc -l`

if ( $echoOn ) unset echo
echo "<NOTE> : Finishing on `date`"
echo "<NOTE> : Runtime = '$runtime' (seconds)"
echo "<NOTE> : Natural end-of-script for '$scriptName'"
if ( $echoOn ) set echo

exit 0
