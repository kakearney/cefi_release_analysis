#!/bin/csh -fx
#FRE scheduler-options
#SBATCH --chdir=/gpfs/f6/ira-cefi/scratch/Andrew.C.Ross/fre/NWA/2025_04/NWA12_COBALT_2025_04_bugfixes/ncrc6.intel23-prod-hdf5/stdout/run
#SBATCH --output=/gpfs/f6/ira-cefi/scratch/Andrew.C.Ross/fre/NWA/2025_04/NWA12_COBALT_2025_04_bugfixes/ncrc6.intel23-prod-hdf5/stdout/run/%x.o%j
#SBATCH --job-name=NWA12_COBALT_2025_04_bugfixes
#SBATCH --comment=fre/bronx-23
#SBATCH --time=420
#SBATCH --qos=normal
#SBATCH --partition=batch
#SBATCH --mail-user=Andrew.C.Ross@noaa.gov
#SBATCH --mail-type=fail
#SBATCH --export=NONE
#SBATCH --clusters=c6
#SBATCH --nodes=9
#SBATCH --account=ira-cefi

#===============================================================================
# The script created at 2025-04-25T11:49:31 via:
# /ncrc/home2/fms/local/opt/fre-commands/bronx-23/bin/frerun --archive --cluster=c6 --combine-history --free --ncores=1 --platform=ncrc6.intel23 --qos=normal --submit --target=prod,hdf5 --transfer --walltime=240 --xmlfile=/autofs/ncrc-svm1_home2/Andrew.C.Ross/nwa-xml/NWA12/NWA12_cobalt_2025_04.xml NWA12_COBALT_2025_04_bugfixes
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
set -r target = prod-hdf5
set -r name = NWA12_COBALT_2025_04_bugfixes
set -r rtsxml = /autofs/ncrc-svm1_home2/Andrew.C.Ross/nwa-xml/NWA12/NWA12_cobalt_2025_04.xml
set -r stdoutDir = /gpfs/f6/ira-cefi/scratch/Andrew.C.Ross/fre/NWA/2025_04/NWA12_COBALT_2025_04_bugfixes/ncrc6.intel23-prod-hdf5/stdout/run
set -r stdoutTmpDir = /gpfs/f6/ira-cefi/scratch/Andrew.C.Ross/fre/NWA/2025_04/NWA12_COBALT_2025_04_bugfixes/ncrc6.intel23-prod-hdf5/stdout/run
set -r stateDir = /gpfs/f6/ira-cefi/scratch/Andrew.C.Ross/fre/NWA/2025_04/NWA12_COBALT_2025_04_bugfixes/ncrc6.intel23-prod-hdf5/state/run
set -r workDir = /gpfs/f6/ira-cefi/scratch/Andrew.C.Ross/work/$FRE_JOBID
set -r ptmpDir = /gpfs/f6/ira-cefi/scratch/Andrew.C.Ross/volatile/fre/NWA/2025_04/NWA12_COBALT_2025_04_bugfixes/ptmp
set -r archiveDir = /gpfs/f6/ira-cefi/scratch/Andrew.C.Ross/fre/NWA/2025_04/NWA12_COBALT_2025_04_bugfixes/ncrc6.intel23-prod-hdf5/archive
set -r scriptName = /gpfs/f6/ira-cefi/scratch/Andrew.C.Ross/fre/NWA/2025_04/NWA12_COBALT_2025_04_bugfixes/ncrc6.intel23-prod-hdf5/scripts/run/NWA12_COBALT_2025_04_bugfixes
set -r executable = /gpfs/f6/ira-cefi/scratch/Andrew.C.Ross/fre/NWA/2025_04/FMS2_MOM6_SIS2_COBALT_compile_symm/ncrc6.intel23-prod-hdf5/exec/fms_FMS2_MOM6_SIS2_COBALT_compile_symm.x
set -r segmentsPerSimulation = 31
set segmentsPerPPCall = 1
set -r segmentsPerJob = 1
set -r monthslist = ( 12 )
set -r dayslist = ( 0 )
set -r hourslist = ( 0 )
set -r timeStampOptions = ( -f digital )
set -r baseDate = '1993 1 1 0 0 0'
set -r mailMode = fail
set -r mailList = Andrew.C.Ross@noaa.gov
set -r includeDir = 
set -r includeDirRemote = 
set -r ardiffTmpdir = /gpfs/f6/ira-cefi/scratch/Andrew.C.Ross/tmp

set -r platformRemote = 'gfdl.ncrc6-intel23'
set -r stdoutDirRemote = '/home/$USER/fre/NWA/2025_04/NWA12_COBALT_2025_04_bugfixes/gfdl.ncrc6-intel23-prod-hdf5/stdout'
set -r stmpDirRemote = '/work/$USER'
set -r archiveDirRemote = '/archive/$USER/fre/NWA/2025_04/NWA12_COBALT_2025_04_bugfixes/gfdl.ncrc6-intel23-prod-hdf5'
set -r envRemote = '#+Platform+environment+defaults+from+/ncrc/home2/fms/local/opt/fre-commands/bronx-23/site/gfdl/env.defaults:source+\$MODULESHOME/init/csh:module+use+-a+/home/fms/local/modulefiles:module+purge:module+load+fre/bronx-23:module+load+git:setenv+NC_BLKSZ+64K:set+ncksopt+=+"--no-abc+-h+-F+--header_pad+32768":set+ncrcatopt+=+"-h+-O+-t+2+--header_pad+32768":#+Platform+environment+overrides+from+XML:source+\$MODULESHOME/init/csh:module+use+-a+/home/fms/local/modulefiles:module+purge:module+load+fre/bronx-23:module+load+git:setenv+FREVERSION+fre/bronx-23+:setenv+NBROOT+/nbhome/\$USER/fre/NWA/2025_04/\NWA12_COBALT_2025_04_bugfixes:'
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
set -r flagOutputTypeInitial
set -r flagOutputFormatHDF5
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

set outputDir = /gpfs/f6/ira-cefi/scratch/Andrew.C.Ross/fre/NWA/2025_04/NWA12_COBALT_2025_04_bugfixes/ncrc6.intel23-prod-hdf5/archive
set gridSpec = /gpfs/f6/ira-cefi/world-shared/northwest_atlantic/nwa12_input/nwa12_grid_75z.tar
set initCond = /gpfs/f6/ira-cefi/world-shared/northwest_atlantic/nwa12_input/restarts/NWA12_COBALT_2025_04_repeating_bugfixes/20230101.tar

  set -r npes = 1646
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
  set -r ocn_ranks = 1646
  set -r tot_ocn_ranks = 1646
  set -r ocn_threads = 1
  set -r ocn_layout = 50,50
  set -r ocn_io_layout = 1,1
  set -r ocn_mask_table = mask_table.854.50x50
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
  set -r ice_layout = 50,50
  set -r ice_io_layout = 1,1
  set -r ice_mask_table = mask_table.854.50x50
  set -r ice_hyperthread = .false.
  set -r scheduler_ice_threads = 

alias runCommand time `which srun` --ntasks=$tot_ocn_ranks --cpus-per-task=$scheduler_ocn_threads --export=ALL ./$executable:t

set -r mppnccombineOptsRestart = '-h 65536 -m'
set -r mppnccombineOptsHistory = '-h 65536 -m'

set -r FreCommandsSrcDir = /gpfs/f6/ira-cefi/scratch/Andrew.C.Ross/fre/NWA/2025_04/FMS2_MOM6_SIS2_COBALT_compile_symm/src
set -r FreCommandsBldDir = /gpfs/f6/ira-cefi/scratch/Andrew.C.Ross/fre/NWA/2025_04/FMS2_MOM6_SIS2_COBALT_compile_symm/ncrc6.intel23-prod-hdf5/exec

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
module load PrgEnv-intel/8.5.0
module unload intel intel-classic intel-oneapi
module load intel-classic/2023.2.0
module load fre/bronx-23
module load cray-hdf5/1.12.2.11
module load cray-netcdf/4.9.0.9
module load libyaml/0.2.5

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

  hsmget gpfs/f6/ira-cefi/world-shared/northwest_atlantic/nwa12_input/ocean_static.nc && \
  if (! -d $workDir/INPUT/) mkdir -p $workDir/INPUT/ && \
  ln -f $hsmDir/gpfs/f6/ira-cefi/world-shared/northwest_atlantic/nwa12_input/ocean_static.nc $workDir/INPUT/ocean_static_no_mask_table.nc
  if ( $status != 0 ) then
    set dataFilesNotOK = ( $dataFilesNotOK /gpfs/f6/ira-cefi/world-shared/northwest_atlantic/nwa12_input/ocean_static.nc )
  endif

  hsmget ncrc/home2/Andrew.C.Ross/nwa-xml/NWA12/MOM_inputs/2025_04/MOM_input && \
  if (! -d $workDir/INPUT/) mkdir -p $workDir/INPUT/ && \
  ln -f $hsmDir/ncrc/home2/Andrew.C.Ross/nwa-xml/NWA12/MOM_inputs/2025_04/MOM_input $workDir/INPUT/.
  if ( $status != 0 ) then
    set dataFilesNotOK = ( $dataFilesNotOK /ncrc/home2/Andrew.C.Ross/nwa-xml/NWA12/MOM_inputs/2025_04/MOM_input )
  endif

  hsmget gpfs/f6/ira-cefi/world-shared/northwest_atlantic/nwa12_input/bgc/2023-04/bgc_woa.nc && \
  if (! -d $workDir/INPUT/) mkdir -p $workDir/INPUT/ && \
  ln -f $hsmDir/gpfs/f6/ira-cefi/world-shared/northwest_atlantic/nwa12_input/bgc/2023-04/bgc_woa.nc $workDir/INPUT/.
  if ( $status != 0 ) then
    set dataFilesNotOK = ( $dataFilesNotOK /gpfs/f6/ira-cefi/world-shared/northwest_atlantic/nwa12_input/bgc/2023-04/bgc_woa.nc )
  endif

  hsmget gpfs/f6/ira-cefi/world-shared/northwest_atlantic/nwa12_input/analysis_input_data/boundary/esper_glorys_v20250305.nc && \
  if (! -d $workDir/INPUT/) mkdir -p $workDir/INPUT/ && \
  ln -f $hsmDir/gpfs/f6/ira-cefi/world-shared/northwest_atlantic/nwa12_input/analysis_input_data/boundary/esper_glorys_v20250305.nc $workDir/INPUT/.
  if ( $status != 0 ) then
    set dataFilesNotOK = ( $dataFilesNotOK /gpfs/f6/ira-cefi/world-shared/northwest_atlantic/nwa12_input/analysis_input_data/boundary/esper_glorys_v20250305.nc )
  endif

  hsmget gpfs/f6/ira-cefi/world-shared/northwest_atlantic/nwa12_input/bgc/2023-04/bgc_cobalt.nc && \
  if (! -d $workDir/INPUT/) mkdir -p $workDir/INPUT/ && \
  ln -f $hsmDir/gpfs/f6/ira-cefi/world-shared/northwest_atlantic/nwa12_input/bgc/2023-04/bgc_cobalt.nc $workDir/INPUT/.
  if ( $status != 0 ) then
    set dataFilesNotOK = ( $dataFilesNotOK /gpfs/f6/ira-cefi/world-shared/northwest_atlantic/nwa12_input/bgc/2023-04/bgc_cobalt.nc )
  endif

  hsmget gpfs/f6/ira-cefi/world-shared/northwest_atlantic/nwa12_input/analysis_input_data/boundary/so_001_${fyear}.nc && \
  if (! -d $workDir/INPUT/) mkdir -p $workDir/INPUT/ && \
  ln -f $hsmDir/gpfs/f6/ira-cefi/world-shared/northwest_atlantic/nwa12_input/analysis_input_data/boundary/so_001_${fyear}.nc $workDir/INPUT/so_001.nc
  if ( $status != 0 ) then
    set dataFilesNotOK = ( $dataFilesNotOK /gpfs/f6/ira-cefi/world-shared/northwest_atlantic/nwa12_input/analysis_input_data/boundary/so_001_${fyear}.nc )
  endif

  hsmget gpfs/f6/ira-cefi/world-shared/northwest_atlantic/nwa12_input/analysis_input_data/boundary/so_002_${fyear}.nc && \
  if (! -d $workDir/INPUT/) mkdir -p $workDir/INPUT/ && \
  ln -f $hsmDir/gpfs/f6/ira-cefi/world-shared/northwest_atlantic/nwa12_input/analysis_input_data/boundary/so_002_${fyear}.nc $workDir/INPUT/so_002.nc
  if ( $status != 0 ) then
    set dataFilesNotOK = ( $dataFilesNotOK /gpfs/f6/ira-cefi/world-shared/northwest_atlantic/nwa12_input/analysis_input_data/boundary/so_002_${fyear}.nc )
  endif

  hsmget gpfs/f6/ira-cefi/world-shared/northwest_atlantic/nwa12_input/analysis_input_data/boundary/so_003_${fyear}.nc && \
  if (! -d $workDir/INPUT/) mkdir -p $workDir/INPUT/ && \
  ln -f $hsmDir/gpfs/f6/ira-cefi/world-shared/northwest_atlantic/nwa12_input/analysis_input_data/boundary/so_003_${fyear}.nc $workDir/INPUT/so_003.nc
  if ( $status != 0 ) then
    set dataFilesNotOK = ( $dataFilesNotOK /gpfs/f6/ira-cefi/world-shared/northwest_atlantic/nwa12_input/analysis_input_data/boundary/so_003_${fyear}.nc )
  endif

  hsmget gpfs/f6/ira-cefi/world-shared/northwest_atlantic/nwa12_input/analysis_input_data/boundary/thetao_001_${fyear}.nc && \
  if (! -d $workDir/INPUT/) mkdir -p $workDir/INPUT/ && \
  ln -f $hsmDir/gpfs/f6/ira-cefi/world-shared/northwest_atlantic/nwa12_input/analysis_input_data/boundary/thetao_001_${fyear}.nc $workDir/INPUT/thetao_001.nc
  if ( $status != 0 ) then
    set dataFilesNotOK = ( $dataFilesNotOK /gpfs/f6/ira-cefi/world-shared/northwest_atlantic/nwa12_input/analysis_input_data/boundary/thetao_001_${fyear}.nc )
  endif

  hsmget gpfs/f6/ira-cefi/world-shared/northwest_atlantic/nwa12_input/analysis_input_data/boundary/thetao_002_${fyear}.nc && \
  if (! -d $workDir/INPUT/) mkdir -p $workDir/INPUT/ && \
  ln -f $hsmDir/gpfs/f6/ira-cefi/world-shared/northwest_atlantic/nwa12_input/analysis_input_data/boundary/thetao_002_${fyear}.nc $workDir/INPUT/thetao_002.nc
  if ( $status != 0 ) then
    set dataFilesNotOK = ( $dataFilesNotOK /gpfs/f6/ira-cefi/world-shared/northwest_atlantic/nwa12_input/analysis_input_data/boundary/thetao_002_${fyear}.nc )
  endif

  hsmget gpfs/f6/ira-cefi/world-shared/northwest_atlantic/nwa12_input/analysis_input_data/boundary/thetao_003_${fyear}.nc && \
  if (! -d $workDir/INPUT/) mkdir -p $workDir/INPUT/ && \
  ln -f $hsmDir/gpfs/f6/ira-cefi/world-shared/northwest_atlantic/nwa12_input/analysis_input_data/boundary/thetao_003_${fyear}.nc $workDir/INPUT/thetao_003.nc
  if ( $status != 0 ) then
    set dataFilesNotOK = ( $dataFilesNotOK /gpfs/f6/ira-cefi/world-shared/northwest_atlantic/nwa12_input/analysis_input_data/boundary/thetao_003_${fyear}.nc )
  endif

  hsmget gpfs/f6/ira-cefi/world-shared/northwest_atlantic/nwa12_input/analysis_input_data/boundary/uv_001_${fyear}.nc && \
  if (! -d $workDir/INPUT/) mkdir -p $workDir/INPUT/ && \
  ln -f $hsmDir/gpfs/f6/ira-cefi/world-shared/northwest_atlantic/nwa12_input/analysis_input_data/boundary/uv_001_${fyear}.nc $workDir/INPUT/uv_001.nc
  if ( $status != 0 ) then
    set dataFilesNotOK = ( $dataFilesNotOK /gpfs/f6/ira-cefi/world-shared/northwest_atlantic/nwa12_input/analysis_input_data/boundary/uv_001_${fyear}.nc )
  endif

  hsmget gpfs/f6/ira-cefi/world-shared/northwest_atlantic/nwa12_input/analysis_input_data/boundary/uv_002_${fyear}.nc && \
  if (! -d $workDir/INPUT/) mkdir -p $workDir/INPUT/ && \
  ln -f $hsmDir/gpfs/f6/ira-cefi/world-shared/northwest_atlantic/nwa12_input/analysis_input_data/boundary/uv_002_${fyear}.nc $workDir/INPUT/uv_002.nc
  if ( $status != 0 ) then
    set dataFilesNotOK = ( $dataFilesNotOK /gpfs/f6/ira-cefi/world-shared/northwest_atlantic/nwa12_input/analysis_input_data/boundary/uv_002_${fyear}.nc )
  endif

  hsmget gpfs/f6/ira-cefi/world-shared/northwest_atlantic/nwa12_input/analysis_input_data/boundary/uv_003_${fyear}.nc && \
  if (! -d $workDir/INPUT/) mkdir -p $workDir/INPUT/ && \
  ln -f $hsmDir/gpfs/f6/ira-cefi/world-shared/northwest_atlantic/nwa12_input/analysis_input_data/boundary/uv_003_${fyear}.nc $workDir/INPUT/uv_003.nc
  if ( $status != 0 ) then
    set dataFilesNotOK = ( $dataFilesNotOK /gpfs/f6/ira-cefi/world-shared/northwest_atlantic/nwa12_input/analysis_input_data/boundary/uv_003_${fyear}.nc )
  endif

  hsmget gpfs/f6/ira-cefi/world-shared/northwest_atlantic/nwa12_input/analysis_input_data/boundary/zos_001_${fyear}.nc && \
  if (! -d $workDir/INPUT/) mkdir -p $workDir/INPUT/ && \
  ln -f $hsmDir/gpfs/f6/ira-cefi/world-shared/northwest_atlantic/nwa12_input/analysis_input_data/boundary/zos_001_${fyear}.nc $workDir/INPUT/zos_001.nc
  if ( $status != 0 ) then
    set dataFilesNotOK = ( $dataFilesNotOK /gpfs/f6/ira-cefi/world-shared/northwest_atlantic/nwa12_input/analysis_input_data/boundary/zos_001_${fyear}.nc )
  endif

  hsmget gpfs/f6/ira-cefi/world-shared/northwest_atlantic/nwa12_input/analysis_input_data/boundary/zos_002_${fyear}.nc && \
  if (! -d $workDir/INPUT/) mkdir -p $workDir/INPUT/ && \
  ln -f $hsmDir/gpfs/f6/ira-cefi/world-shared/northwest_atlantic/nwa12_input/analysis_input_data/boundary/zos_002_${fyear}.nc $workDir/INPUT/zos_002.nc
  if ( $status != 0 ) then
    set dataFilesNotOK = ( $dataFilesNotOK /gpfs/f6/ira-cefi/world-shared/northwest_atlantic/nwa12_input/analysis_input_data/boundary/zos_002_${fyear}.nc )
  endif

  hsmget gpfs/f6/ira-cefi/world-shared/northwest_atlantic/nwa12_input/analysis_input_data/boundary/zos_003_${fyear}.nc && \
  if (! -d $workDir/INPUT/) mkdir -p $workDir/INPUT/ && \
  ln -f $hsmDir/gpfs/f6/ira-cefi/world-shared/northwest_atlantic/nwa12_input/analysis_input_data/boundary/zos_003_${fyear}.nc $workDir/INPUT/zos_003.nc
  if ( $status != 0 ) then
    set dataFilesNotOK = ( $dataFilesNotOK /gpfs/f6/ira-cefi/world-shared/northwest_atlantic/nwa12_input/analysis_input_data/boundary/zos_003_${fyear}.nc )
  endif

  hsmget gpfs/f6/ira-cefi/world-shared/northwest_atlantic/nwa12_input/bgc/2023-04/RiverNutrients_Integrated_NWA12_GLOFAS_RC4US1990to2022_2023_04_v2.nc && \
  if (! -d $workDir/INPUT/) mkdir -p $workDir/INPUT/ && \
  ln -f $hsmDir/gpfs/f6/ira-cefi/world-shared/northwest_atlantic/nwa12_input/bgc/2023-04/RiverNutrients_Integrated_NWA12_GLOFAS_RC4US1990to2022_2023_04_v2.nc $workDir/INPUT/.
  if ( $status != 0 ) then
    set dataFilesNotOK = ( $dataFilesNotOK /gpfs/f6/ira-cefi/world-shared/northwest_atlantic/nwa12_input/bgc/2023-04/RiverNutrients_Integrated_NWA12_GLOFAS_RC4US1990to2022_2023_04_v2.nc )
  endif

  hsmget gpfs/f6/ira-cefi/world-shared/northwest_atlantic/nwa12_input/tides/updated_2024-01/tu_001.nc && \
  if (! -d $workDir/INPUT/) mkdir -p $workDir/INPUT/ && \
  ln -f $hsmDir/gpfs/f6/ira-cefi/world-shared/northwest_atlantic/nwa12_input/tides/updated_2024-01/tu_001.nc $workDir/INPUT/.
  if ( $status != 0 ) then
    set dataFilesNotOK = ( $dataFilesNotOK /gpfs/f6/ira-cefi/world-shared/northwest_atlantic/nwa12_input/tides/updated_2024-01/tu_001.nc )
  endif

  hsmget gpfs/f6/ira-cefi/world-shared/northwest_atlantic/nwa12_input/tides/updated_2024-01/tu_002.nc && \
  if (! -d $workDir/INPUT/) mkdir -p $workDir/INPUT/ && \
  ln -f $hsmDir/gpfs/f6/ira-cefi/world-shared/northwest_atlantic/nwa12_input/tides/updated_2024-01/tu_002.nc $workDir/INPUT/.
  if ( $status != 0 ) then
    set dataFilesNotOK = ( $dataFilesNotOK /gpfs/f6/ira-cefi/world-shared/northwest_atlantic/nwa12_input/tides/updated_2024-01/tu_002.nc )
  endif

  hsmget gpfs/f6/ira-cefi/world-shared/northwest_atlantic/nwa12_input/tides/updated_2024-01/tu_003.nc && \
  if (! -d $workDir/INPUT/) mkdir -p $workDir/INPUT/ && \
  ln -f $hsmDir/gpfs/f6/ira-cefi/world-shared/northwest_atlantic/nwa12_input/tides/updated_2024-01/tu_003.nc $workDir/INPUT/.
  if ( $status != 0 ) then
    set dataFilesNotOK = ( $dataFilesNotOK /gpfs/f6/ira-cefi/world-shared/northwest_atlantic/nwa12_input/tides/updated_2024-01/tu_003.nc )
  endif

  hsmget gpfs/f6/ira-cefi/world-shared/northwest_atlantic/nwa12_input/tides/updated_2024-01/tz_001.nc && \
  if (! -d $workDir/INPUT/) mkdir -p $workDir/INPUT/ && \
  ln -f $hsmDir/gpfs/f6/ira-cefi/world-shared/northwest_atlantic/nwa12_input/tides/updated_2024-01/tz_001.nc $workDir/INPUT/.
  if ( $status != 0 ) then
    set dataFilesNotOK = ( $dataFilesNotOK /gpfs/f6/ira-cefi/world-shared/northwest_atlantic/nwa12_input/tides/updated_2024-01/tz_001.nc )
  endif

  hsmget gpfs/f6/ira-cefi/world-shared/northwest_atlantic/nwa12_input/tides/updated_2024-01/tz_002.nc && \
  if (! -d $workDir/INPUT/) mkdir -p $workDir/INPUT/ && \
  ln -f $hsmDir/gpfs/f6/ira-cefi/world-shared/northwest_atlantic/nwa12_input/tides/updated_2024-01/tz_002.nc $workDir/INPUT/.
  if ( $status != 0 ) then
    set dataFilesNotOK = ( $dataFilesNotOK /gpfs/f6/ira-cefi/world-shared/northwest_atlantic/nwa12_input/tides/updated_2024-01/tz_002.nc )
  endif

  hsmget gpfs/f6/ira-cefi/world-shared/northwest_atlantic/nwa12_input/tides/updated_2024-01/tz_003.nc && \
  if (! -d $workDir/INPUT/) mkdir -p $workDir/INPUT/ && \
  ln -f $hsmDir/gpfs/f6/ira-cefi/world-shared/northwest_atlantic/nwa12_input/tides/updated_2024-01/tz_003.nc $workDir/INPUT/.
  if ( $status != 0 ) then
    set dataFilesNotOK = ( $dataFilesNotOK /gpfs/f6/ira-cefi/world-shared/northwest_atlantic/nwa12_input/tides/updated_2024-01/tz_003.nc )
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

  hsmget gpfs/f6/ira-cefi/world-shared/global/esm4_deposition/esm4_drynoy_climo_1993-2014.nc && \
  if (! -d $workDir/INPUT/) mkdir -p $workDir/INPUT/ && \
  ln -f $hsmDir/gpfs/f6/ira-cefi/world-shared/global/esm4_deposition/esm4_drynoy_climo_1993-2014.nc $workDir/INPUT/.
  if ( $status != 0 ) then
    set dataFilesNotOK = ( $dataFilesNotOK /gpfs/f6/ira-cefi/world-shared/global/esm4_deposition/esm4_drynoy_climo_1993-2014.nc )
  endif

  hsmget gpfs/f6/ira-cefi/world-shared/global/esm4_deposition/esm4_wetnoy_climo_1993-2014.nc && \
  if (! -d $workDir/INPUT/) mkdir -p $workDir/INPUT/ && \
  ln -f $hsmDir/gpfs/f6/ira-cefi/world-shared/global/esm4_deposition/esm4_wetnoy_climo_1993-2014.nc $workDir/INPUT/.
  if ( $status != 0 ) then
    set dataFilesNotOK = ( $dataFilesNotOK /gpfs/f6/ira-cefi/world-shared/global/esm4_deposition/esm4_wetnoy_climo_1993-2014.nc )
  endif

  hsmget gpfs/f6/ira-cefi/world-shared/global/co2/mole_fraction_of_co2_extended_ssp245.nc && \
  if (! -d $workDir/INPUT/) mkdir -p $workDir/INPUT/ && \
  ln -f $hsmDir/gpfs/f6/ira-cefi/world-shared/global/co2/mole_fraction_of_co2_extended_ssp245.nc $workDir/INPUT/.
  if ( $status != 0 ) then
    set dataFilesNotOK = ( $dataFilesNotOK /gpfs/f6/ira-cefi/world-shared/global/co2/mole_fraction_of_co2_extended_ssp245.nc )
  endif

  hsmget gpfs/f6/ira-cefi/world-shared/northwest_atlantic/era5/ERA5_msl_${fyear}_padded.nc && \
  if (! -d $workDir/INPUT/) mkdir -p $workDir/INPUT/ && \
  ln -f $hsmDir/gpfs/f6/ira-cefi/world-shared/northwest_atlantic/era5/ERA5_msl_${fyear}_padded.nc $workDir/INPUT/.
  if ( $status != 0 ) then
    set dataFilesNotOK = ( $dataFilesNotOK /gpfs/f6/ira-cefi/world-shared/northwest_atlantic/era5/ERA5_msl_${fyear}_padded.nc )
  endif

  hsmget gpfs/f6/ira-cefi/world-shared/northwest_atlantic/era5/ERA5_t2m_${fyear}_padded.nc && \
  if (! -d $workDir/INPUT/) mkdir -p $workDir/INPUT/ && \
  ln -f $hsmDir/gpfs/f6/ira-cefi/world-shared/northwest_atlantic/era5/ERA5_t2m_${fyear}_padded.nc $workDir/INPUT/.
  if ( $status != 0 ) then
    set dataFilesNotOK = ( $dataFilesNotOK /gpfs/f6/ira-cefi/world-shared/northwest_atlantic/era5/ERA5_t2m_${fyear}_padded.nc )
  endif

  hsmget gpfs/f6/ira-cefi/world-shared/northwest_atlantic/era5/ERA5_sphum_${fyear}_padded.nc && \
  if (! -d $workDir/INPUT/) mkdir -p $workDir/INPUT/ && \
  ln -f $hsmDir/gpfs/f6/ira-cefi/world-shared/northwest_atlantic/era5/ERA5_sphum_${fyear}_padded.nc $workDir/INPUT/.
  if ( $status != 0 ) then
    set dataFilesNotOK = ( $dataFilesNotOK /gpfs/f6/ira-cefi/world-shared/northwest_atlantic/era5/ERA5_sphum_${fyear}_padded.nc )
  endif

  hsmget gpfs/f6/ira-cefi/world-shared/northwest_atlantic/era5/ERA5_strd_${fyear}_padded.nc && \
  if (! -d $workDir/INPUT/) mkdir -p $workDir/INPUT/ && \
  ln -f $hsmDir/gpfs/f6/ira-cefi/world-shared/northwest_atlantic/era5/ERA5_strd_${fyear}_padded.nc $workDir/INPUT/.
  if ( $status != 0 ) then
    set dataFilesNotOK = ( $dataFilesNotOK /gpfs/f6/ira-cefi/world-shared/northwest_atlantic/era5/ERA5_strd_${fyear}_padded.nc )
  endif

  hsmget gpfs/f6/ira-cefi/world-shared/northwest_atlantic/era5/ERA5_ssrd_${fyear}_padded.nc && \
  if (! -d $workDir/INPUT/) mkdir -p $workDir/INPUT/ && \
  ln -f $hsmDir/gpfs/f6/ira-cefi/world-shared/northwest_atlantic/era5/ERA5_ssrd_${fyear}_padded.nc $workDir/INPUT/.
  if ( $status != 0 ) then
    set dataFilesNotOK = ( $dataFilesNotOK /gpfs/f6/ira-cefi/world-shared/northwest_atlantic/era5/ERA5_ssrd_${fyear}_padded.nc )
  endif

  hsmget gpfs/f6/ira-cefi/world-shared/northwest_atlantic/era5/ERA5_lp_${fyear}_padded.nc && \
  if (! -d $workDir/INPUT/) mkdir -p $workDir/INPUT/ && \
  ln -f $hsmDir/gpfs/f6/ira-cefi/world-shared/northwest_atlantic/era5/ERA5_lp_${fyear}_padded.nc $workDir/INPUT/.
  if ( $status != 0 ) then
    set dataFilesNotOK = ( $dataFilesNotOK /gpfs/f6/ira-cefi/world-shared/northwest_atlantic/era5/ERA5_lp_${fyear}_padded.nc )
  endif

  hsmget gpfs/f6/ira-cefi/world-shared/northwest_atlantic/era5/ERA5_sf_${fyear}_padded.nc && \
  if (! -d $workDir/INPUT/) mkdir -p $workDir/INPUT/ && \
  ln -f $hsmDir/gpfs/f6/ira-cefi/world-shared/northwest_atlantic/era5/ERA5_sf_${fyear}_padded.nc $workDir/INPUT/.
  if ( $status != 0 ) then
    set dataFilesNotOK = ( $dataFilesNotOK /gpfs/f6/ira-cefi/world-shared/northwest_atlantic/era5/ERA5_sf_${fyear}_padded.nc )
  endif

  hsmget gpfs/f6/ira-cefi/world-shared/northwest_atlantic/era5/ERA5_u10_${fyear}_padded.nc && \
  if (! -d $workDir/INPUT/) mkdir -p $workDir/INPUT/ && \
  ln -f $hsmDir/gpfs/f6/ira-cefi/world-shared/northwest_atlantic/era5/ERA5_u10_${fyear}_padded.nc $workDir/INPUT/.
  if ( $status != 0 ) then
    set dataFilesNotOK = ( $dataFilesNotOK /gpfs/f6/ira-cefi/world-shared/northwest_atlantic/era5/ERA5_u10_${fyear}_padded.nc )
  endif

  hsmget gpfs/f6/ira-cefi/world-shared/northwest_atlantic/era5/ERA5_v10_${fyear}_padded.nc && \
  if (! -d $workDir/INPUT/) mkdir -p $workDir/INPUT/ && \
  ln -f $hsmDir/gpfs/f6/ira-cefi/world-shared/northwest_atlantic/era5/ERA5_v10_${fyear}_padded.nc $workDir/INPUT/.
  if ( $status != 0 ) then
    set dataFilesNotOK = ( $dataFilesNotOK /gpfs/f6/ira-cefi/world-shared/northwest_atlantic/era5/ERA5_v10_${fyear}_padded.nc )
  endif

  hsmget gpfs/f6/ira-cefi/world-shared/northwest_atlantic/nwa12_input/glofas/2023_04_v2/glofas_runoff_${fyear}.nc && \
  if (! -d $workDir/INPUT/) mkdir -p $workDir/INPUT/ && \
  ln -f $hsmDir/gpfs/f6/ira-cefi/world-shared/northwest_atlantic/nwa12_input/glofas/2023_04_v2/glofas_runoff_${fyear}.nc $workDir/INPUT/.
  if ( $status != 0 ) then
    set dataFilesNotOK = ( $dataFilesNotOK /gpfs/f6/ira-cefi/world-shared/northwest_atlantic/nwa12_input/glofas/2023_04_v2/glofas_runoff_${fyear}.nc )
  endif

  hsmget ncrc/home2/Andrew.C.Ross/nwa-xml/NWA12/MOM_inputs/2025_04/SIS_input && \
  if (! -d $workDir/INPUT/) mkdir -p $workDir/INPUT/ && \
  ln -f $hsmDir/ncrc/home2/Andrew.C.Ross/nwa-xml/NWA12/MOM_inputs/2025_04/SIS_input $workDir/INPUT/.
  if ( $status != 0 ) then
    set dataFilesNotOK = ( $dataFilesNotOK /ncrc/home2/Andrew.C.Ross/nwa-xml/NWA12/MOM_inputs/2025_04/SIS_input )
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
NWA12_COBALT_2025_04_bugfixes
1993 1 1 0 0 0
      # CEFI OBGC/COBALT diagnostics files 
"ocean_cobalt_sfc",             1, "months", 1, "days", "time"
"ocean_cobalt_btm",             1, "months", 1, "days", "time"
"ocean_cobalt_tracers_int",     1, "months", 1, "days", "time"
"ocean_cobalt_fluxes_int",      1, "months", 1, "days", "time"
"ocean_cobalt_fdet_100",        1, "months", 1, "days", "time"
"ocean_cobalt_tracers_month_z", 1, "months", 1, "days", "time"
"ocean_cobalt_daily_2d",       24, "hours",  1, "days", "time"
"ocean_cobalt_omip_sfc",             1, "months", 1, "days", "time"
"ocean_cobalt_omip_2d",              1, "months", 1, "days", "time"
# Daily COBALT 2D fileds
"generic_cobalt", "phos",             "phos",             "ocean_cobalt_daily_2d","all","mean","none",2 # Surface pH
"generic_cobalt", "no3os",            "no3os",            "ocean_cobalt_daily_2d","all","mean","none",2 # Surface Dissolved Nitrate Concentration
"generic_cobalt", "pco2surf",         "pco2surf",         "ocean_cobalt_daily_2d","all","mean","none",2 # Oceanic pCO2
"generic_cobalt", "mesozoo_200",      "mesozoo_200",      "ocean_cobalt_daily_2d","all","mean","none",2 # Mesozooplankton biomass, 200m integral
"generic_cobalt", "btm_o2",           "btm_o2",           "ocean_cobalt_daily_2d","all","mean","none",2 # Bottom Oxygen
"generic_cobalt", "btm_co3_sol_arag", "btm_co3_sol_arag", "ocean_cobalt_daily_2d","all","mean","none",2 # Bottom Aragonite Solubility
"generic_cobalt", "btm_co3_sol_calc", "btm_co3_sol_calc", "ocean_cobalt_daily_2d","all","mean","none",2 # Bottom Calcite Solubility
"generic_cobalt", "btm_co3_ion",      "btm_co3_ion",      "ocean_cobalt_daily_2d","all","mean","none",2 # Bottom Carbonate Ion
"generic_cobalt", "btm_htotal",       "btm_htotal",       "ocean_cobalt_daily_2d","all","mean","none",2 # Bottom Htotal
"generic_cobalt","chlos",             "chlos",            "ocean_cobalt_daily_2d","all","mean","none",2 # Surface Mass Concentration of Total Phytoplankton expressed as Chlorophyll in sea water
"generic_cobalt","phycos",            "phycos",           "ocean_cobalt_daily_2d","all","mean","none",2 # Surface Phytoplankton Carbon Concentration
# Monthly COBALT surface fields (2D)
"generic_cobalt","dic_csurf",         "dic_csurf",        "ocean_cobalt_sfc","all","mean","none",2 # Ocean surface gas concentration of dic
"generic_cobalt","dic_deltap",        "dic_deltap",       "ocean_cobalt_sfc","all","mean","none",2 # Ocn minus Atm pressure of dic
"generic_cobalt","dic_kw",            "dic_kw",           "ocean_cobalt_sfc","all","mean","none",2 # Gas Exchange piston velocity for dic
"generic_cobalt","dic_sc_no",         "dic_sc_no",        "ocean_cobalt_sfc","all","mean","none",2 # Ocean surface Schmidt Number for dic
"generic_cobalt","pco2surf",          "pco2surf",         "ocean_cobalt_sfc","all","mean","none",2 # Oceanic pCO2
"generic_cobalt","o2_alpha",          "o2_alpha",         "ocean_cobalt_sfc","all","mean","none",2 # Atmospheric saturation for o2
"generic_cobalt","o2_csurf",          "o2_csurf",         "ocean_cobalt_sfc","all","mean","none",2 # Ocean surface gas concentration of o2
"generic_cobalt","o2_deltap",         "o2_deltap",        "ocean_cobalt_sfc","all","mean","none",2 # Ocn minus Atm pressure of o2
"generic_cobalt","o2_kw",             "o2_kw",            "ocean_cobalt_sfc","all","mean","none",2 # Gas Exchange piston velocity for o2
"generic_cobalt","o2_sc_no",          "o2_sc_no",         "ocean_cobalt_sfc","all","mean","none",2 # Ocean surface Schmidt Number for o2
"generic_cobalt","dic_stf_gas",       "dic_stf_gas",      "ocean_cobalt_sfc","all","mean","none",2 # Gas exchange flux of dic into Ocean Surface
"generic_cobalt","o2_stf_gas",        "o2_stf_gas",       "ocean_cobalt_sfc","all","mean","none",2 # Gas exchange flux of o2 into Ocean Surface
"generic_cobalt","dep_dry_fed",       "dep_dry_fed",      "ocean_cobalt_sfc","all","mean","none",2 # Dry Deposition of Iron to the ocean
"generic_cobalt","dep_dry_nh4",       "dep_dry_nh4",      "ocean_cobalt_sfc","all","mean","none",2 # Dry Deposition of Ammonia to the ocean
"generic_cobalt","dep_dry_no3",       "dep_dry_no3",      "ocean_cobalt_sfc","all","mean","none",2 # Dry Deposition of Nitrate to the ocean
"generic_cobalt","dep_dry_po4",       "dep_dry_po4",      "ocean_cobalt_sfc","all","mean","none",2 # Dry Deposition of Phosphate to the ocean
"generic_cobalt","dep_dry_lith",      "dep_dry_lith",     "ocean_cobalt_sfc","all","mean","none",2 # Dry Deposition of Lithogenic Material
"generic_cobalt","dep_wet_fed",       "dep_wet_fed",      "ocean_cobalt_sfc","all","mean","none",2 # Wet Deposition of Iron to the ocean
"generic_cobalt","dep_wet_nh4",       "dep_wet_nh4",      "ocean_cobalt_sfc","all","mean","none",2 # Wet Deposition of Ammonia to the ocean
"generic_cobalt","dep_wet_no3",       "dep_wet_no3",      "ocean_cobalt_sfc","all","mean","none",2 # Wet Deposition of Nitrate to the ocean
"generic_cobalt","dep_wet_lith",      "dep_wet_lith",     "ocean_cobalt_sfc","all","mean","none",2 # Wet Deposition of Lithogenic Material
"generic_cobalt","runoff_flux_alk",   "runoff_flux_alk",  "ocean_cobalt_sfc","all","mean","none",2 # Alkalinity runoff flux to the ocean
"generic_cobalt","runoff_flux_dic",   "runoff_flux_dic",  "ocean_cobalt_sfc","all","mean","none",2 # Dissolved Inorganic Carbon runoff flux to the ocean
"generic_cobalt","runoff_flux_fed",   "runoff_flux_fed",  "ocean_cobalt_sfc","all","mean","none",2 # Iron runoff flux to the ocean
"generic_cobalt","runoff_flux_lith",  "runoff_flux_lith", "ocean_cobalt_sfc","all","mean","none",2 # Lithogenic runoff flux to the ocean
"generic_cobalt","runoff_flux_no3",   "runoff_flux_no3",  "ocean_cobalt_sfc","all","mean","none",2 # Nitrate runoff flux to the ocean
"generic_cobalt","runoff_flux_ldon",  "runoff_flux_ldon", "ocean_cobalt_sfc","all","mean","none",2 # LDON runoff flux to the ocean
"generic_cobalt","runoff_flux_sldon", "runoff_flux_sldon","ocean_cobalt_sfc","all","mean","none",2 # SLDON runoff flux to the ocean
"generic_cobalt","runoff_flux_srdon", "runoff_flux_srdon","ocean_cobalt_sfc","all","mean","none",2 # SRDON runoff flux to the ocean
"generic_cobalt","runoff_flux_ndet",  "runoff_flux_ndet", "ocean_cobalt_sfc","all","mean","none",2 # NDET runoff flux to the ocean
"generic_cobalt","runoff_flux_pdet",  "runoff_flux_pdet", "ocean_cobalt_sfc","all","mean","none",2 # PDET runoff flux to the ocean
"generic_cobalt","runoff_flux_po4",   "runoff_flux_po4",  "ocean_cobalt_sfc","all","mean","none",2 # PO4 runoff flux to the ocean
"generic_cobalt","runoff_flux_ldop",  "runoff_flux_ldop", "ocean_cobalt_sfc","all","mean","none",2 # LDOP runoff flux to the ocean
"generic_cobalt","runoff_flux_sldop", "runoff_flux_sldop","ocean_cobalt_sfc","all","mean","none",2 # SLDOP runoff flux to the ocean
"generic_cobalt","runoff_flux_srdop", "runoff_flux_srdop","ocean_cobalt_sfc","all","mean","none",2 # SRDOP runoff flux to the ocean
"generic_cobalt","sfc_def_fe_di",     "sfc_def_fe_di",    "ocean_cobalt_sfc","all","mean","none",2 # Surface diazotroph iron deficiency
"generic_cobalt","sfc_def_fe_lgp",    "sfc_def_fe_lgp",   "ocean_cobalt_sfc","all","mean","none",2 # Surface large phyto. iron deficiency
"generic_cobalt","sfc_def_fe_mdp",    "sfc_def_fe_mdp",   "ocean_cobalt_sfc","all","mean","none",2 # Surface medium phyto. iron deficiency
"generic_cobalt","sfc_def_fe_smp",    "sfc_def_fe_smp",   "ocean_cobalt_sfc","all","mean","none",2 # Surface small phyto. iron deficiency
"generic_cobalt","sfc_felim_di",      "sfc_felim_di",     "ocean_cobalt_sfc","all","mean","none",2 # Surface diazotroph iron uptake limitation
"generic_cobalt","sfc_felim_lgp",     "sfc_felim_lgp",    "ocean_cobalt_sfc","all","mean","none",2 # Surface large phyto. iron uptake limitation
"generic_cobalt","sfc_felim_mdp",     "sfc_felim_mdp",    "ocean_cobalt_sfc","all","mean","none",2 # Surface medium phyto. iron uptake limitation
"generic_cobalt","sfc_felim_smp",     "sfc_felim_smp",    "ocean_cobalt_sfc","all","mean","none",2 # Surface small phyto. iron uptake limitation
"generic_cobalt","sfc_irrlim_di",     "sfc_irrlim_di",    "ocean_cobalt_sfc","all","mean","none",2 # Surface diazotroph light limitation
"generic_cobalt","sfc_irrlim_lgp",    "sfc_irrlim_lgp",   "ocean_cobalt_sfc","all","mean","none",2 # Surface large phyto. light limitation
"generic_cobalt","sfc_irrlim_mdp",    "sfc_irrlim_mdp",   "ocean_cobalt_sfc","all","mean","none",2 # Surface medium phyto. light limitation
"generic_cobalt","sfc_irrlim_smp",    "sfc_irrlim_smp",   "ocean_cobalt_sfc","all","mean","none",2 # Surface small phyto. light limitation
"generic_cobalt","sfc_theta_di",      "sfc_theta_di",     "ocean_cobalt_sfc","all","mean","none",2 # Surface diazotroph Chl:C
"generic_cobalt","sfc_theta_lgp",     "sfc_theta_lgp",    "ocean_cobalt_sfc","all","mean","none",2 # Surface large phyto. Chl:C
"generic_cobalt","sfc_theta_mdp",     "sfc_theta_mdp",    "ocean_cobalt_sfc","all","mean","none",2 # Surface medium phyto. Chl:C
"generic_cobalt","sfc_theta_smp",     "sfc_theta_smp",    "ocean_cobalt_sfc","all","mean","none",2 # Surface small phyto. Chl:C
"generic_cobalt","sfc_mu_di",         "sfc_mu_di",        "ocean_cobalt_sfc","all","mean","none",2 # Surface diazotroph growth rate
"generic_cobalt","sfc_mu_lgp",        "sfc_mu_lgp",       "ocean_cobalt_sfc","all","mean","none",2 # Surface large phyto. Chl:C
"generic_cobalt","sfc_mu_mdp",        "sfc_mu_mdp",       "ocean_cobalt_sfc","all","mean","none",2 # Surface medium phyto. Chl:C
"generic_cobalt","sfc_mu_smp",        "sfc_mu_smp",       "ocean_cobalt_sfc","all","mean","none",2 # Surface small phyto. Chl:C
"generic_cobalt","sfc_nh4lim_lgp",    "sfc_nh4lim_lgp",   "ocean_cobalt_sfc","all","mean","none",2 # Surface large phyto. ammonia limitation
"generic_cobalt","sfc_nh4lim_mdp",    "sfc_nh4lim_mdp",   "ocean_cobalt_sfc","all","mean","none",2 # Surface medium phyto. ammonia limitation
"generic_cobalt","sfc_nh4lim_smp",    "sfc_nh4lim_smp",   "ocean_cobalt_sfc","all","mean","none",2 # Surface small phyto. ammonia limitation
"generic_cobalt","sfc_no3lim_lgp",    "sfc_no3lim_lgp",   "ocean_cobalt_sfc","all","mean","none",2 # Surface large phyto. nitrate limitation
"generic_cobalt","sfc_no3lim_mdp",    "sfc_no3lim_mdp",   "ocean_cobalt_sfc","all","mean","none",2 # Surface medium phyto. nitrate limitation
"generic_cobalt","sfc_no3lim_smp",    "sfc_no3lim_smp",   "ocean_cobalt_sfc","all","mean","none",2 # Surface small phyto. nitrate limitation
"generic_cobalt","sfc_po4lim_di",     "sfc_po4lim_di",    "ocean_cobalt_sfc","all","mean","none",2 # Surface diazotroph phosphate limitation
"generic_cobalt","sfc_po4lim_lgp",    "sfc_po4lim_lgp",   "ocean_cobalt_sfc","all","mean","none",2 # Surface large phyto. phosphate limitation
"generic_cobalt","sfc_po4lim_mdp",    "sfc_po4lim_mdp",   "ocean_cobalt_sfc","all","mean","none",2 # Surface medium phyto. phosphate limitation
"generic_cobalt","sfc_po4lim_smp",    "sfc_po4lim_smp",   "ocean_cobalt_sfc","all","mean","none",2 # Surface small phyto. phosphate limitation
"generic_cobalt","sfc_q_fe_2_n_di",   "sfc_q_fe_2_n_di",  "ocean_cobalt_sfc","all","mean","none",2 # Surface diazotroph iron:nitrogen
"generic_cobalt","sfc_q_fe_2_n_lgp",  "sfc_q_fe_2_n_lgp", "ocean_cobalt_sfc","all","mean","none",2 # Surface large phyto. iron:nitrogen
"generic_cobalt","sfc_q_fe_2_n_mdp",  "sfc_q_fe_2_n_mdp", "ocean_cobalt_sfc","all","mean","none",2 # Surface medium phyto. iron:nitrogen
"generic_cobalt","sfc_q_fe_2_n_smp",  "sfc_q_fe_2_n_smp", "ocean_cobalt_sfc","all","mean","none",2 # Surface small phyto. iron:nitrogen
"generic_cobalt","nh4_stf",           "nh4_stf",          "ocean_cobalt_sfc","all","mean","none",2 # Total flux of nh4 into Ocean Surface
"generic_cobalt","sfc_no3",           "sfc_no3",           "ocean_cobalt_sfc","all","mean","none",2 # Surface NO3
"generic_cobalt","sfc_po4",           "sfc_po4",           "ocean_cobalt_sfc","all","mean","none",2 # Surface PO4
"generic_cobalt","sfc_sio4",          "sfc_sio4",          "ocean_cobalt_sfc","all","mean","none",2 # Surface SiO4
"generic_cobalt","sfc_co3_sol_arag",  "sfc_co3_sol_arag",  "ocean_cobalt_sfc","all","mean","none",2 # Surface Carbonate Ion Solubility for Aragonite
"generic_cobalt","sfc_co3_sol_calc",  "sfc_co3_sol_calc",  "ocean_cobalt_sfc","all","mean","none",2 # Surface Carbonate Ion Solubility for Calcite
"generic_cobalt","sfc_co3_ion",       "sfc_co3_ion",       "ocean_cobalt_sfc","all","mean","none",2 # Surface Carbonate Ion
# Monthly COBALT bottom fields (2D)
"generic_cobalt","btm_temp",         "btm_temp",        "ocean_cobalt_btm","all","mean","none",2 # Bottom Temperature
"generic_cobalt","btm_o2",           "btm_o2",          "ocean_cobalt_btm","all","mean","none",2 # Bottom Oxygen
"generic_cobalt","ffedet_btm",       "ffedet_btm",      "ocean_cobalt_btm","all","mean","none",2 # fedet sinking flux burial
"generic_cobalt","ffedi_btm",        "ffedi_btm",       "ocean_cobalt_btm","all","mean","none",2 # diazo Fe sinking flux to bottom
"generic_cobalt","ffetot_btm",       "ffetot_btm",       "ocean_cobalt_btm","all","mean","none",2 # Total Fe sinking flux to bottom
"generic_cobalt","ffemd_btm",        "ffemd_btm",       "ocean_cobalt_btm","all","mean","none",2 # medium phyto Fe sinking flux to bottom
"generic_cobalt","ffelg_btm",        "ffelg_btm",       "ocean_cobalt_btm","all","mean","none",2 # large phyto Fe sinking flux to bottom
"generic_cobalt","ffe_sed",          "ffe_sed",         "ocean_cobalt_btm","all","mean","none",2 # Sediment iron efflux
"generic_cobalt","flithdet_btm",     "flithdet_btm",    "ocean_cobalt_btm","all","mean","none",2 # Lithogenic detrital sinking flux burial
"generic_cobalt","fndet_btm",        "fndet_btm",       "ocean_cobalt_btm","all","mean","none",2 # ndet sinking flux to bottom
"generic_cobalt","fndi_btm",         "fndi_btm",        "ocean_cobalt_btm","all","mean","none",2 # diazo N sinking flux to bottom
"generic_cobalt","fntot_btm",        "fntot_btm",        "ocean_cobalt_btm","all","mean","none",2 # Total N sinking flux to bottom
"generic_cobalt","fnmd_btm",         "fnmd_btm",        "ocean_cobalt_btm","all","mean","none",2 # medium phyto N sinking flux to bottom
"generic_cobalt","fnlg_btm",         "fnlg_btm",        "ocean_cobalt_btm","all","mean","none",2 # large phyto N sinking flux to bottom
"generic_cobalt","fpdet_btm",        "fpdet_btm",       "ocean_cobalt_btm","all","mean","none",2 # pdet sinking flux to bottom
"generic_cobalt","fpdi_btm",         "fpdi_btm",        "ocean_cobalt_btm","all","mean","none",2 # diazo P sinking flux to bottom
"generic_cobalt","fptot_btm",        "fptot_btm",        "ocean_cobalt_btm","all","mean","none",2 # Total P sinking flux to bottom
"generic_cobalt","fpmd_btm",         "fpmd_btm",        "ocean_cobalt_btm","all","mean","none",2 # medium phyto P sinking flux to bottom
"generic_cobalt","fplg_btm",         "fplg_btm",        "ocean_cobalt_btm","all","mean","none",2 # large phyto P sinking flux to bottom
"generic_cobalt","fsidet_btm",       "fsidet_btm",      "ocean_cobalt_btm","all","mean","none",2 # sidet sinking flux to bottom
"generic_cobalt","fsimd_btm",        "fsimd_btm",       "ocean_cobalt_btm","all","mean","none",2 # medium phyto Si sinking flux to bottom
"generic_cobalt","fsilg_btm",        "fsilg_btm",       "ocean_cobalt_btm","all","mean","none",2 # large phyto Si sinking flux to bottom
"generic_cobalt","fcadet_arag_btm",  "fcadet_arag_btm", "ocean_cobalt_btm","all","mean","none",2 # Aragonite sinking flux at bottom
"generic_cobalt","fcadet_calc_btm",  "fcadet_calc_btm", "ocean_cobalt_btm","all","mean","none",2 # Calcite sinking flux at bottom
"generic_cobalt","fcased_burial",    "fcased_burial",   "ocean_cobalt_btm","all","mean","none",2 # Calcite permanent burial flux
"generic_cobalt","fcased_redis",     "fcased_redis",    "ocean_cobalt_btm","all","mean","none",2 # Calcite redissolution from sediments
"generic_cobalt","fnso4red_sed",     "fnso4red_sed",  "ocean_cobalt_btm","all","mean","none",2 # Sediment Ndet remineralized by SO4 reduction without HS- oxidation 
"generic_cobalt","fno3denit_sed",    "fno3denit_sed",   "ocean_cobalt_btm","all","mean","none",2 # Sediment denitrification flux
"generic_cobalt","fnoxic_sed",       "fnoxic_sed",      "ocean_cobalt_btm","all","mean","none",2 # Sediment oxic Ndet remineralization flux
"generic_cobalt","cased_2d",         "cased",           "ocean_cobalt_btm","all","mean","none",2 # calcium carbonate in sediment
"generic_cobalt","btm_co3_sol_arag", "btm_co3_sol_arag","ocean_cobalt_btm","all","mean","none",2 # Bottom Aragonite Solubility
"generic_cobalt","btm_co3_sol_calc", "btm_co3_sol_calc","ocean_cobalt_btm","all","mean","none",2 # Bottom Calcite Solubility
"generic_cobalt","btm_co3_ion",      "btm_co3_ion",     "ocean_cobalt_btm","all","mean","none",2 # Bottom Carbonate Ion
"generic_cobalt","btm_htotal",       "btm_htotal",      "ocean_cobalt_btm","all","mean","none",2 # Bottom Htotal
"generic_cobalt","fcased_redis_surfresp","fcased_redis_surfresp","ocean_cobalt_btm","all","mean","none",2 # Calcite redissolution rom sediments, surfresp
"generic_cobalt","cased_redis_coef",     "cased_redis_coef",     "ocean_cobalt_btm","all","mean","none",2 # Calcite redissolution from sediments, deepresp coefficient,
"generic_cobalt","cased_redis_delz",     "cased_redis_delz",     "ocean_cobalt_btm","all","mean","none",2 # Calcite redissolution from sediments, effective depth
# COBALT downward fluxes at 100 meters
"generic_cobalt","fndet_100",        "fndet_100",        "ocean_cobalt_fdet_100","all","mean","none",2 # Nitrogen detritus sinking flux @ 100m
"generic_cobalt","fntot_100",        "fntot_100",        "ocean_cobalt_fdet_100","all","mean","none",2 # total nitrogen sinking flux @ 100m
"generic_cobalt","fpdet_100",        "fpdet_100",        "ocean_cobalt_fdet_100","all","mean","none",2 # Phosphorous detritus sinking flux @ 100m
"generic_cobalt","fptot_100",        "fptot_100",        "ocean_cobalt_fdet_100","all","mean","none",2 # total phosphorous sinking flux @ 100m
"generic_cobalt","ffedet_100",       "ffedet_100",       "ocean_cobalt_fdet_100","all","mean","none",2 # Iron detritus sinking flux @ 100m
"generic_cobalt","fsidet_100",       "fsidet_100",       "ocean_cobalt_fdet_100","all","mean","none",2 # Silicon detritus sinking flux @ 100m
"generic_cobalt","fcadet_calc_100",  "fcadet_calc_100",  "ocean_cobalt_fdet_100","all","mean","none",2 # Calcite detritus sinking flux @ 100m
"generic_cobalt","fcadet_arag_100",  "fcadet_arag_100",  "ocean_cobalt_fdet_100","all","mean","none",2 # Aragonite detritus sinking flux @ 100m
"generic_cobalt","flithdet_100",     "flithdet_100",     "ocean_cobalt_fdet_100","all","mean","none",2 # Lithogenic detritus sinking flux @ 100m
# COBALT integrated tracer variables at 100 meters
"generic_cobalt","nsmp_100",         "nsmp_100",        "ocean_cobalt_tracers_int","all","mean","none",2 # Small phytoplankton nitrogen biomass in upper 100m
"generic_cobalt","nmdp_100",         "nmdp_100",        "ocean_cobalt_tracers_int","all","mean","none",2 # Medium phytoplankton nitrogen biomass in upper 100m
"generic_cobalt","nlgp_100",         "nlgp_100",        "ocean_cobalt_tracers_int","all","mean","none",2 # Large phytoplankton nitrogen biomass in upper 100m
"generic_cobalt","ndi_100",          "ndi_100",         "ocean_cobalt_tracers_int","all","mean","none",2 # Diazotroph nitrogen biomass in upper 100m
"generic_cobalt","silgp_100",        "silgp_100",       "ocean_cobalt_tracers_int","all","mean","none",2 # Large phytoplankton silicon biomass in upper 100m
"generic_cobalt","simdp_100",        "simdp_100",       "ocean_cobalt_tracers_int","all","mean","none",2 # Medium phytoplankton silicon biomass in upper 100m
"generic_cobalt","nsmz_100",         "nsmz_100",        "ocean_cobalt_tracers_int","all","mean","none",2 # Small zooplankton nitrogen biomass in upper 100m
"generic_cobalt","nmdz_100",         "nmdz_100",        "ocean_cobalt_tracers_int","all","mean","none",2 # Medium zooplankton nitrogen biomass in upper 100m
"generic_cobalt","nlgz_100",         "nlgz_100",        "ocean_cobalt_tracers_int","all","mean","none",2 # Large zooplankton nitrogen biomass in upper 100m
"generic_cobalt","nbact_100",        "nbact_100",       "ocean_cobalt_tracers_int","all","mean","none",2 # Bacterial nitrogen biomass in upper 100m
"generic_cobalt","don_100",          "don_100",         "ocean_cobalt_tracers_int","all","mean","none",2 # Dissolved organic nitrogen (sr+sl+l) in upper 100m
"generic_cobalt","ndet_100",         "ndet_100",        "ocean_cobalt_tracers_int","all","mean","none",2 # Nitrogen detritus biomass in upper 100m
"generic_cobalt","mesozoo_200",      "mesozoo_200",     "ocean_cobalt_tracers_int","all","mean","none",2 # Mesozooplankton biomass, 200m integral
# Generic COBALT integrated flux variables
"generic_cobalt","jprod_nsmp_100",          "jprod_nsmp_100",           "ocean_cobalt_fluxes_int","all","mean","none",2 # Small phyto. nitrogen  prim. prod. integral in upper 100m
"generic_cobalt","jprod_nmdp_100",          "jprod_nmdp_100",           "ocean_cobalt_fluxes_int","all","mean","none",2 # Medium phyto. nitrogen  prim. prod. integral in upper 100m
"generic_cobalt","jprod_nlgp_100",          "jprod_nlgp_100",           "ocean_cobalt_fluxes_int","all","mean","none",2 # Large phyto. nitrogen  prim. prod. integral in upper 100m
"generic_cobalt","jprod_ndi_100",           "jprod_ndi_100",            "ocean_cobalt_fluxes_int","all","mean","none",2 # Diazotroph nitrogen prim. prod. integral in upper 100m
"generic_cobalt","jprod_nsmp_new_100",      "jprod_nsmp_new_100",       "ocean_cobalt_fluxes_int","all","mean","none",2 # Small phyto. new (NO3-based) prim. prod. integral in upper 100m
"generic_cobalt","jprod_nmdp_new_100",      "jprod_nmdp_new_100",       "ocean_cobalt_fluxes_int","all","mean","none",2 # Medium phyto. new (NO3-based) prim. prod. integral in upper 100m
"generic_cobalt","jprod_nlgp_new_100",      "jprod_nlgp_new_100",       "ocean_cobalt_fluxes_int","all","mean","none",2 # Large phyto. new (NO3-based) prim. prod. integral in upper 100m
"generic_cobalt","jprod_ndi_new_100",       "jprod_ndi_new_100",        "ocean_cobalt_fluxes_int","all","mean","none",2 # Diazotroph new (NO3-based) prim. prod. integral in upper 100m
"generic_cobalt","jprod_ndi_n2_100",        "jprod_ndi_n2_100",         "ocean_cobalt_fluxes_int","all","mean","none",2 # Diazotroph nitrogen fixation in upper 100m
"generic_cobalt","jprod_nsmz_100",          "jprod_nsmz_100",           "ocean_cobalt_fluxes_int","all","mean","none",2 # Small zooplankton nitrogen prod. integral in upper 100m
"generic_cobalt","jprod_nmdz_100",          "jprod_nmdz_100",           "ocean_cobalt_fluxes_int","all","mean","none",2 # Medium zooplankton nitrogen prod. integral in upper 100m
"generic_cobalt","jprod_nlgz_100",          "jprod_nlgz_100",           "ocean_cobalt_fluxes_int","all","mean","none",2 # Large zooplankton nitrogen prod. integral in upper 100m
"generic_cobalt","jprod_nbact_100",         "jprod_nbact_100",          "ocean_cobalt_fluxes_int","all","mean","none",2 # Bacteria nitrogen prod. integral in upper 100m
"generic_cobalt","jprod_mesozoo_200",       "jprod_mesozoo_200",        "ocean_cobalt_fluxes_int","all","mean","none",2 # Mesozooplankton Production, 200m integration
"generic_cobalt","jzloss_nsmp_100",         "jzloss_nsmp_100",          "ocean_cobalt_fluxes_int","all","mean","none",2 # Small phyto. nitrogen loss to zooplankton integral in upper 100m
"generic_cobalt","jzloss_nmdp_100",         "jzloss_nmdp_100",          "ocean_cobalt_fluxes_int","all","mean","none",2 # Medium phyto. nitrogen loss to zooplankton integral in upper 100m
"generic_cobalt","jzloss_nlgp_100",         "jzloss_nlgp_100",          "ocean_cobalt_fluxes_int","all","mean","none",2 # Large phyto. nitrogen loss to zooplankton integral in upper 100m
"generic_cobalt","jzloss_ndi_100",          "jzloss_ndi_100",           "ocean_cobalt_fluxes_int","all","mean","none",2 # Diazotroph nitrogen loss to zooplankton integral in upper 100m
"generic_cobalt","jaggloss_nsmp_100",       "jaggloss_nsmp_100",        "ocean_cobalt_fluxes_int","all","mean","none",2 # Small phyto. nitrogen aggregation loss integral in upper 100m
"generic_cobalt","jaggloss_nmdp_100",       "jaggloss_nmdp_100",        "ocean_cobalt_fluxes_int","all","mean","none",2 # Medium phyto. nitrogen aggregation loss integral in upper 100m
"generic_cobalt","jaggloss_nlgp_100",       "jaggloss_nlgp_100",        "ocean_cobalt_fluxes_int","all","mean","none",2 # Large phyto. nitrogen aggregation loss integral in upper 100m
"generic_cobalt","jvirloss_nsmp_100",       "jvirloss_nsmp_100",        "ocean_cobalt_fluxes_int","all","mean","none",2 # Small phyto. nitrogen virus loss integral in upper 100m
"generic_cobalt","jvirloss_nmdp_100",       "jvirloss_nmdp_100",        "ocean_cobalt_fluxes_int","all","mean","none",2 # Medium phyto. nitrogen virus loss integral in upper 100m
"generic_cobalt","jvirloss_nlgp_100",       "jvirloss_nlgp_100",        "ocean_cobalt_fluxes_int","all","mean","none",2 # Large phyto. nitrogen virus loss integral in upper 100m
"generic_cobalt","jmortloss_nsmp_100",      "jmortloss_nsmp_100",       "ocean_cobalt_fluxes_int","all","mean","none",2 # Small phyto. nitrogen mortality loss integral in upper 100m
"generic_cobalt","jmortloss_nmdp_100",      "jmortloss_nmdp_100",       "ocean_cobalt_fluxes_int","all","mean","none",2 # Medium phyto. nitrogen mortality loss integral in upper 100m
"generic_cobalt","jmortloss_nlgp_100",      "jmortloss_nlgp_100",       "ocean_cobalt_fluxes_int","all","mean","none",2 # Large phyto. nitrogen mortality loss integral in upper 100m
"generic_cobalt","jmortloss_ndi_100",       "jmortloss_ndi_100",        "ocean_cobalt_fluxes_int","all","mean","none",2 # Diazotroph nitrogen mortality loss integral in upper 100m
"generic_cobalt","jexuloss_nsmp_100",       "jexuloss_nsmp_100",        "ocean_cobalt_fluxes_int","all","mean","none",2 # Small phyto. nitrogen exudation loss integral in upper 100m
"generic_cobalt","jexuloss_nmdp_100",       "jexuloss_nmdp_100",        "ocean_cobalt_fluxes_int","all","mean","none",2 # Medium phyto. nitrogen exudation loss integral in upper 100m
"generic_cobalt","jexuloss_nlgp_100",       "jexuloss_nlgp_100",        "ocean_cobalt_fluxes_int","all","mean","none",2 # Large phyto. nitrogen exudation loss integral in upper 100m
"generic_cobalt","jexuloss_ndi_100",        "jexuloss_ndi_100",         "ocean_cobalt_fluxes_int","all","mean","none",2 # Diazotroph nitrogen exudation loss integral in upper 100m
"generic_cobalt","jingest_n_nsmz_100",      "jingest_n_nsmz_100",       "ocean_cobalt_fluxes_int","all","mean","none",2 # Small zooplankton nitrogen ingestion integral in upper 100m
"generic_cobalt","jingest_n_nmdz_100",      "jingest_n_nmdz_100",       "ocean_cobalt_fluxes_int","all","mean","none",2 # Medium zooplankton nitrogen ingestion integral in upper 100m
"generic_cobalt","jingest_n_nlgz_100",      "jingest_n_nlgz_100",       "ocean_cobalt_fluxes_int","all","mean","none",2 # Large zooplankton nitrogen ingestion integral in upper 100m
"generic_cobalt","jingest_n_hp_100",        "jingest_n_hp_100",         "ocean_cobalt_fluxes_int","all","mean","none",2 # Higher predator ingestion of nitrogen integral in upper 100m
"generic_cobalt","jzloss_nsmz_100",         "jzloss_nsmz_100",          "ocean_cobalt_fluxes_int","all","mean","none",2 # Small zooplankton nitrogen loss to zooplankton integral in upper 100m
"generic_cobalt","jzloss_nmdz_100",         "jzloss_nmdz_100",          "ocean_cobalt_fluxes_int","all","mean","none",2 # Medium zooplankton nitrogen loss to zooplankton integral in upper 100m
"generic_cobalt","jhploss_nmdz_100",        "jhploss_nmdz_100",         "ocean_cobalt_fluxes_int","all","mean","none",2 # Medium zooplankton nitrogen loss to higher preds. integral in upper 100m
"generic_cobalt","jhploss_nlgz_100",        "jhploss_nlgz_100",         "ocean_cobalt_fluxes_int","all","mean","none",2 # Large zooplankton nitrogen loss to higher preds. integral in upper 100m
"generic_cobalt","jprod_ndet_nmdz_100",     "jprod_ndet_nmdz_100",      "ocean_cobalt_fluxes_int","all","mean","none",2 # Medium zooplankton nitrogen detritus prod. integral in upper 100m
"generic_cobalt","jprod_ndet_nlgz_100",     "jprod_ndet_nlgz_100",      "ocean_cobalt_fluxes_int","all","mean","none",2 # Large zooplankton nitrogen detritus prod. integral in upper 100m
"generic_cobalt","jprod_ndet_hp_100",       "jprod_ndet_hp_100",        "ocean_cobalt_fluxes_int","all","mean","none",2 # Higher predator nitrogen detritus prod. integral in upper 100m
"generic_cobalt","jprod_don_nsmz_100",      "jprod_don_nsmz_100",       "ocean_cobalt_fluxes_int","all","mean","none",2 # Small zooplankton dissolved org. nitrogen prod. integral in upper 100m
"generic_cobalt","jprod_don_nmdz_100",      "jprod_don_nmdz_100",       "ocean_cobalt_fluxes_int","all","mean","none",2 # Medium zooplankton dissolved org. nitrogen prod. integral in upper 100m
"generic_cobalt","jremin_n_nsmz_100",       "jremin_n_nsmz_100",        "ocean_cobalt_fluxes_int","all","mean","none",2 # Small zooplankton nitrogen remineralization integral in upper 100m
"generic_cobalt","jremin_n_nmdz_100",       "jremin_n_nmdz_100",        "ocean_cobalt_fluxes_int","all","mean","none",2 # Medium zooplankton nitrogen remineralization integral in upper 100m
"generic_cobalt","jremin_n_nlgz_100",       "jremin_n_nlgz_100",        "ocean_cobalt_fluxes_int","all","mean","none",2 # Large zooplankton nitrogen remineralization integral in upper 100m
"generic_cobalt","jremin_n_hp_100",         "jremin_n_hp_100",          "ocean_cobalt_fluxes_int","all","mean","none",2 # Higher predator nitrogen remineralization integral in upper 100m
"generic_cobalt","juptake_ldon_nbact_100",  "juptake_ldon_nbact_100",   "ocean_cobalt_fluxes_int","all","mean","none",2 # Bacterial uptake of labile dissolved org. nitrogen in upper 100m
"generic_cobalt","jvirloss_nbact_100",      "jvirloss_nbact_100",       "ocean_cobalt_fluxes_int","all","mean","none",2 # Bacteria nitrogen loss to viruses integral in upper 100m
"generic_cobalt","jzloss_nbact_100",        "jzloss_nbact_100",         "ocean_cobalt_fluxes_int","all","mean","none",2 # Bacteria nitrogen loss to zooplankton integral in upper 100m
"generic_cobalt","jremin_n_nbact_100",      "jremin_n_nbact_100",       "ocean_cobalt_fluxes_int","all","mean","none",2 # Bacteria nitrogen remineralization integral in upper 100m
"generic_cobalt","jprod_lithdet_100",       "jprod_lithdet_100",        "ocean_cobalt_fluxes_int","all","mean","none",2 # Lithogenic detritus production integral in upper 100m
"generic_cobalt","jprod_sidet_100",         "jprod_sidet_100",          "ocean_cobalt_fluxes_int","all","mean","none",2 # Silica detritus production integral in upper 100m
"generic_cobalt","jprod_cadet_calc_100",    "jprod_cadet_calc_100",     "ocean_cobalt_fluxes_int","all","mean","none",2 # Calcite detritus production integral in upper 100m
"generic_cobalt","jprod_cadet_arag_100",    "jprod_cadet_arag_100",     "ocean_cobalt_fluxes_int","all","mean","none",2 # Aragonite detritus production integral in upper 100m
"generic_cobalt ","jremin_ndet_100",        "jremin_ndet_100",          "ocean_cobalt_fluxes_int","all","mean","none",2 # Remineralization of nitrogen detritus integral in upper 100m
"generic_cobalt ","wc_vert_int_jdiss_sidet","wc_vert_int_jdiss_sidet",  "ocean_cobalt_fluxes_int","all","mean","none",2 # Water column silica dissolution vertical integral
"generic_cobalt ","wc_vert_int_jdiss_cadet","wc_vert_int_jdiss_cadet",  "ocean_cobalt_fluxes_int","all","mean","none",2 # Water column calcium carbonate dissolution vertical integral
"generic_cobalt ","wc_vert_int_jo2resp",    "wc_vert_int_jo2resp",      "ocean_cobalt_fluxes_int","all","mean","none",2 # Water column oxygen respired vertical integral
"generic_cobalt ","wc_vert_int_jprod_cadet","wc_vert_int_jprod_cadet",  "ocean_cobalt_fluxes_int","all","mean","none",2 # Water column calcium carbonate production vertical integral
"generic_cobalt ","wc_vert_int_jno3denit",  "wc_vert_int_jno3denit",    "ocean_cobalt_fluxes_int","all","mean","none",2 # Water column denitrification vertical integral
"generic_cobalt ","wc_vert_int_jprod_no3nitrif","wc_vert_int_jprod_no3nitrif","ocean_cobalt_fluxes_int","all","mean","none",2 # Water column nitrification vertical integral
"generic_cobalt ","wc_vert_int_juptake_nh4","wc_vert_int_juptake_nh4",  "ocean_cobalt_fluxes_int","all","mean","none",2 #  Water column ammonia based NPP vertical integral
"generic_cobalt ","wc_vert_int_juptake_no3","wc_vert_int_juptake_no3",  "ocean_cobalt_fluxes_int","all","mean","none",2 # Water column nitrate based NPP, vertical integral
"generic_cobalt ","wc_vert_int_nfix",       "wc_vert_int_nfix",         "ocean_cobalt_fluxes_int","all","mean","none",2 # Nitrogen fixation vertical integral
"generic_cobalt ","wc_vert_int_jprod_nh4",  "wc_vert_int_jprod_nh4",    "ocean_cobalt_fluxes_int","all","mean","none",2 #  Water column ammonia production vertical integral
"generic_cobalt ","wc_vert_int_npp",         "wc_vert_int_npp",         "ocean_cobalt_fluxes_int","all","mean","none",2 # Water column net primary production vertical integral
# Monthly cobalt tracers in z* coordinates
"generic_cobalt_z","htotal",             "htotal",             "ocean_cobalt_tracers_month_z","all","mean","none",2 # H+ ion concentration
"ocean_model_z","volcello",              "volcello",           "ocean_cobalt_tracers_month_z","all","mean","none",2 # Ocean grid-cell volume
"generic_cobalt_z","no3",                "no3",               "ocean_cobalt_tracers_month_z","all","mean","none",2 # Nitrate
"generic_cobalt_z","o2",                 "o2",                "ocean_cobalt_tracers_month_z","all","mean","none",2 # Oxygen
"generic_cobalt_z","o2",                 "o2min",             "ocean_cobalt_tracers_month_z","all","min","none",2 # Oxygen
"generic_cobalt_z","o2",                 "o2max",             "ocean_cobalt_tracers_month_z","all","max","none",2 # Oxygen
"generic_cobalt_z","omega_arag",         "omega_arag",        "ocean_cobalt_tracers_month_z","all","mean","none",2 # Carbonate Ion Saturation State for Aragonite
"generic_cobalt_z","omega_calc",         "omega_calc",        "ocean_cobalt_tracers_month_z","all","mean","none",2 # Carbonate Ion Saturation State for Calcite
"generic_cobalt_z","ndi",                "ndi",          "ocean_cobalt_tracers_month_z","all","mean","none",2 # Diazotroph Nitrogen
"generic_cobalt_z","nlg",                "nlg",          "ocean_cobalt_tracers_month_z","all","mean","none",2 # Large Phytoplankton Nitrogen
"generic_cobalt_z","nmd",                "nmd",          "ocean_cobalt_tracers_month_z","all","mean","none",2 # Medium Phytoplankton Nitrogen
"generic_cobalt_z","nsm",                "nsm",          "ocean_cobalt_tracers_month_z","all","mean","none",2 # Small Phytoplankton Nitrogen
"generic_cobalt_z","pdi",                "pdi",          "ocean_cobalt_tracers_month_z","all","mean","none",2 # Diazotroph Phosphorus
"generic_cobalt_z","plg",                "plg",          "ocean_cobalt_tracers_month_z","all","mean","none",2 # Large Phytoplankton Phosphorus
"generic_cobalt_z","pmd",                "pmd",          "ocean_cobalt_tracers_month_z","all","mean","none",2 # Medium Phytoplankton Phosphorus
"generic_cobalt_z","psm",                "psm",          "ocean_cobalt_tracers_month_z","all","mean","none",2 # Small Phytoplankton Phosphorus
"generic_cobalt_z","q_p_2_n_Sm",         "q_p_2_n_Sm",   "ocean_cobalt_tracers_month_z","all","mean","none",2 # P:N ratio of Small Phyto
"generic_cobalt_z","q_p_2_n_Md",         "q_p_2_n_Md",   "ocean_cobalt_tracers_month_z","all","mean","none",2 # P:N ratio of Medium Phyto
"generic_cobalt_z","q_p_2_n_Lg",         "q_p_2_n_Lg",   "ocean_cobalt_tracers_month_z","all","mean","none",2 # P:N ratio of Large Phyto
"generic_cobalt_z","q_p_2_n_Di",         "q_p_2_n_Di",   "ocean_cobalt_tracers_month_z","all","mean","none",2 # P:N ratio of Diaz. Phyto
"generic_cobalt_z","silg",               "silg",         "ocean_cobalt_tracers_month_z","all","mean","none",2 # Large Phytoplankton Silicon
"generic_cobalt_z","simd",               "simd",         "ocean_cobalt_tracers_month_z","all","mean","none",2 # Medium Phytoplankton Silicon
"generic_cobalt_z","chl",                "chl",          "ocean_cobalt_tracers_month_z","all","mean","none",2 # Chlorophyll
"generic_cobalt_z","chl_Lg",             "chl_Lg",       "ocean_cobalt_tracers_month_z","all","mean","none",2 # Large Phyto. Chlorophyll
"generic_cobalt_z","chl_Md",             "chl_Md",       "ocean_cobalt_tracers_month_z","all","mean","none",2 # Medium Phyto. Chlorophyll
"generic_cobalt_z","chl_Sm",             "chl_Sm",       "ocean_cobalt_tracers_month_z","all","mean","none",2 # Small Phyto. Chlorophyll
"generic_cobalt_z","chl_Di",             "chl_Di",       "ocean_cobalt_tracers_month_z","all","mean","none",2 # Diaz. Phyto. Chlorophyll
"generic_cobalt_z","mu_Lg",              "mu_Lg",        "ocean_cobalt_tracers_month_z","all","mean","none",2 # Large Phyto. Overall Growth Rate
"generic_cobalt_z","mu_Md",              "mu_Md",        "ocean_cobalt_tracers_month_z","all","mean","none",2 # Medium Phyto. Overall Growth Rate
"generic_cobalt_z","mu_Sm",              "mu_Sm",        "ocean_cobalt_tracers_month_z","all","mean","none",2 # Small Phyto. Growth Rate
"generic_cobalt_z","mu_Di",              "mu_Di",        "ocean_cobalt_tracers_month_z","all","mean","none",2 # Diaz. Phyto. Overall Growth Rate
"generic_cobalt_z","irrlim_Lg",          "irrlim_Lg",    "ocean_cobalt_tracers_month_z","all","mean","none",2 # Large Phyto. Light Limitation
"generic_cobalt_z","irrlim_Md",          "irrlim_Md",    "ocean_cobalt_tracers_month_z","all","mean","none",2 # Medium Phyto. Light Limitation
"generic_cobalt_z","irrlim_Sm",          "irrlim_Sm",    "ocean_cobalt_tracers_month_z","all","mean","none",2 # Small Phyto. Light Limitation
"generic_cobalt_z","irrlim_Di",          "irrlim_Di",    "ocean_cobalt_tracers_month_z","all","mean","none",2 # Diaz. Phyto. Light Limitation
"generic_cobalt_z","nbact",              "nbact",        "ocean_cobalt_tracers_month_z","all","mean","none",2 # bacterial
"generic_cobalt_z","nsmz",               "nsmz",         "ocean_cobalt_tracers_month_z","all","mean","none",2 # Small Zooplankton Nitrogen
"generic_cobalt_z","nmdz",               "nmdz",         "ocean_cobalt_tracers_month_z","all","mean","none",2 # Medium-sized zooplankton Nitrogen
"generic_cobalt_z","nlgz",               "nlgz",         "ocean_cobalt_tracers_month_z","all","mean","none",2 # large Zooplankton Nitrogen
"generic_cobalt_z","po4",                "po4",          "ocean_cobalt_tracers_month_z","all","mean","none",2 # Phosphate
"generic_cobalt_z","nh4",                "nh4",          "ocean_cobalt_tracers_month_z","all","mean","none",2 # Ammonia
"generic_cobalt_z","fed",                "fed",          "ocean_cobalt_tracers_month_z","all","mean","none",2 # Dissolved Iron
"generic_cobalt_z","fedet",              "fedet",        "ocean_cobalt_tracers_month_z","all","mean","none",2 # Detrital Iron
"generic_cobalt_z","ndet",               "ndet",         "ocean_cobalt_tracers_month_z","all","mean","none",2 # ndet
"generic_cobalt_z","feprime",            "feprime",      "ocean_cobalt_tracers_month_z","all","mean","none",2 # Free iron concentration
"generic_cobalt_z","theta_Lg",           "theta_Lg",     "ocean_cobalt_tracers_month_z","all","mean","none",2 # Large Phyto. Chl:C
"generic_cobalt_z","theta_Md",           "theta_Md",     "ocean_cobalt_tracers_month_z","all","mean","none",2 # Medium Phyto. Chl:C
"generic_cobalt_z","theta_Sm",           "theta_Sm",     "ocean_cobalt_tracers_month_z","all","mean","none",2 # Small Phyto. Chl:C
"generic_cobalt_z","theta_Di",           "theta_Di",     "ocean_cobalt_tracers_month_z","all","mean","none",2 # Diaz. Phyto. Chl:C
"generic_cobalt_z","irr_mix",            "irr_mix",      "ocean_cobalt_tracers_month_z","all","mean","none",2 # Instantaneous light, avg over mixing layer
"generic_cobalt_z","irr_inst",           "irr_inst",     "ocean_cobalt_tracers_month_z","all","mean","none",2 # Instantaneous Light
"generic_cobalt_z","dissic",             "dissic",       "ocean_cobalt_tracers_month_z","all","mean","none",2 # Dissolved Inorganic Carbon Concentration
"generic_cobalt_z","dissoc",             "dissoc",       "ocean_cobalt_tracers_month_z","all","mean","none",2 # Dissolved Organic Carbon Concentration
"generic_cobalt_z","talk",               "talk",         "ocean_cobalt_tracers_month_z","all","mean","none",2 # Total Alkalinity
"generic_cobalt_z","si",                 "si",           "ocean_cobalt_tracers_month_z","all","mean","none",2 # Total Dissolved Inorganic Silicon Concentration
"generic_cobalt_z","co3",                "co3",          "ocean_cobalt_tracers_month_z","all","mean","none",2 # Carbonate Ion Concentration
"generic_cobalt_z","calc",               "calc",         "ocean_cobalt_tracers_month_z","all","mean","none",2 # Calcite Concentration
"generic_cobalt_z","zmeso",              "zmeso",        "ocean_cobalt_tracers_month_z","all","mean","none",2 # Mole Concentration of Mesozooplankton expressed as Carbon in sea water
"generic_cobalt_z","zmicro",             "zmicro",       "ocean_cobalt_tracers_month_z","all","mean","none",2 # Mole Concentration of Microzooplankton expressed as Carbon in sea water
# 2-D Monthly Marine Biogeochemical Surface Tracer Fields
"generic_cobalt","dissicos",       "dissicos",             "ocean_cobalt_omip_sfc","all","mean","none",2 # Surface Dissolved Inorganic Carbon Concentration
"generic_cobalt","dissocos",       "dissocos",             "ocean_cobalt_omip_sfc","all","mean","none",2 # Surface Dissolved Organic Carbon Concentration
"generic_cobalt","phycos",         "phycos",               "ocean_cobalt_omip_sfc","all","mean","none",2 # Surface Phytoplankton Carbon Concentration
"generic_cobalt","zoocos",         "zoocos",               "ocean_cobalt_omip_sfc","all","mean","none",2 # Surface Zooplankton Carbon Concentration
"generic_cobalt","baccos",         "baccos",               "ocean_cobalt_omip_sfc","all","mean","none",2 # Surface Bacterial Carbon Concentration
"generic_cobalt","detocos",        "detocos",              "ocean_cobalt_omip_sfc","all","mean","none",2 # Surface Detrital Organic Carbon Concentration
"generic_cobalt","calcos",         "calcos",               "ocean_cobalt_omip_sfc","all","mean","none",2 # Surface Calcite Concentration
"generic_cobalt","aragos",         "aragos",               "ocean_cobalt_omip_sfc","all","mean","none",2 # Surface Aragonite Concentration
"generic_cobalt","phydiatos",      "phydiatos",            "ocean_cobalt_omip_sfc","all","mean","none",2 # Surface Mole Concentration of Diatoms expressed as Carbon in sea water
"generic_cobalt","phydiazos",      "phydiazos",            "ocean_cobalt_omip_sfc","all","mean","none",2 # Surface Mole Concentration of Diazotrophs expressed as Carbon in sea water
"generic_cobalt","phypicoos",      "phypicoos",            "ocean_cobalt_omip_sfc","all","mean","none",2 # Surface Mole Concentration of Picophytoplankton expressed as Carbon in sea water
"generic_cobalt","phymiscos",      "phymiscos",            "ocean_cobalt_omip_sfc","all","mean","none",2 # Surface Mole Concentration of Miscellaneous Phytoplankton expressed as Carbon in sea water
"generic_cobalt","zmicroos",       "zmicroos",             "ocean_cobalt_omip_sfc","all","mean","none",2 # Surface Mole Concentration of Microzooplankton expressed as Carbon in sea water
"generic_cobalt","zmesoos",        "zmesoos",              "ocean_cobalt_omip_sfc","all","mean","none",2 # Surface Mole Concentration of Mesozooplankton expressed as Carbon in sea water
"generic_cobalt","talkos",         "talkos",               "ocean_cobalt_omip_sfc","all","mean","none",2 # Surface Total Alkalinity
"generic_cobalt","phos",           "phos",                 "ocean_cobalt_omip_sfc","all","mean","none",2 # Surface pH
"generic_cobalt","o2os",           "o2os",                 "ocean_cobalt_omip_sfc","all","mean","none",2 # Surface Dissolved Oxygen Concentration
"generic_cobalt","o2satos",        "o2satos",              "ocean_cobalt_omip_sfc","all","mean","none",2 # Surface Dissolved Oxygen Concentration at Saturation
"generic_cobalt","no3os",          "no3os",                "ocean_cobalt_omip_sfc","all","mean","none",2 # Surface Dissolved Nitrate Concentration
"generic_cobalt","nh4os",          "nh4os",                "ocean_cobalt_omip_sfc","all","mean","none",2 # Surface Dissolved Ammonium Concentration
"generic_cobalt","po4os",          "po4os",                "ocean_cobalt_omip_sfc","all","mean","none",2 # Surface Total Dissolved Inorganic Phosphorus Concentration
"generic_cobalt","dfeos",          "dfeos",                "ocean_cobalt_omip_sfc","all","mean","none",2 # Surface Dissolved Iron Concentration
"generic_cobalt","sios",           "sios",                 "ocean_cobalt_omip_sfc","all","mean","none",2 # Surface Total Dissolved Inorganic Silicon Concentration
"generic_cobalt","chlos",          "chlos",                "ocean_cobalt_omip_sfc","all","mean","none",2 # Surface Mass Concentration of Total Phytoplankton expressed as Chlorophyll in sea water
"generic_cobalt","chldiatos",      "chldiatos",            "ocean_cobalt_omip_sfc","all","mean","none",2 # Surface Mass Concentration of Diatoms expressed as Chlorophyll in sea water
"generic_cobalt","chldiazos",      "chldiazos",            "ocean_cobalt_omip_sfc","all","mean","none",2 # Surface Mass Concentration of Diazotrophs expressed as Chlorophyll in sea water
"generic_cobalt","chlpicoos",      "chlpicoos",            "ocean_cobalt_omip_sfc","all","mean","none",2 # Surface Mass Concentration of Picophytoplankton expressed as Chlorophyll in sea water
"generic_cobalt","chlmiscos",      "chlmiscos",            "ocean_cobalt_omip_sfc","all","mean","none",2 # Surface Mass Concentration of Other Phytoplankton expressed as Chlorophyll in sea water
"generic_cobalt","ponos",          "ponos",                "ocean_cobalt_omip_sfc","all","mean","none",2 # Surface Mole Concentration of Particulate Organic Matter expressed as Nitrogen in sea water
"generic_cobalt","popos",          "popos",                "ocean_cobalt_omip_sfc","all","mean","none",2 # Surface Mole Concentration of Particulate Organic Matter expressed as Phosphorus in sea water
"generic_cobalt","bfeos",          "bfeos",                "ocean_cobalt_omip_sfc","all","mean","none",2 # Surface Mole Concentration of Particulate Organic Matter expressed as Iron in sea water
"generic_cobalt","bsios",          "bsios",                "ocean_cobalt_omip_sfc","all","mean","none",2 # Surface Mole Concentration of Particulate Organic Matter expressed as Silicon in sea water
"generic_cobalt","phynos",         "phynos",               "ocean_cobalt_omip_sfc","all","mean","none",2 # Surface Mole Concentration of Phytoplankton Nitrogen in sea water
"generic_cobalt","phypos",         "phypos",               "ocean_cobalt_omip_sfc","all","mean","none",2 # Surface Mole Concentration of Total Phytoplankton expressed as Phosphorus in sea water
"generic_cobalt","phyfeos",        "phyfeos",              "ocean_cobalt_omip_sfc","all","mean","none",2 # Surface Mole Concentration of Total Phytoplankton expressed as Iron in sea water
"generic_cobalt","physios",        "physios",              "ocean_cobalt_omip_sfc","all","mean","none",2 # Surface Mole Concentration of Total Phytoplankton expressed as Silicon in sea water
"generic_cobalt","co3os",          "co3os",                "ocean_cobalt_omip_sfc","all","mean","none",2 # Surface Carbonate Ion Concentration
"generic_cobalt","co3satcalcos",   "co3satcalcos",         "ocean_cobalt_omip_sfc","all","mean","none",2 # Surface Mole Concentration of Carbonate Ion in Equilibrium with Pure Calcite in sea water
"generic_cobalt","co3sataragos",   "co3sataragos",         "ocean_cobalt_omip_sfc","all","mean","none",2 # Surface Mole Concentration of Carbonate Ion in Equilibrium with Pure Aragonite in sea water
# Additional 2-D monthly Marine Biogeochemical Fields (e.g. vertically integrated, 100m, etc)
"generic_cobalt","limndiat",        "limndiat",            "ocean_cobalt_omip_2d","all","mean","none",2 # Nitrogen Limitation of Diatoms
"generic_cobalt","limnpico",        "limnpico",            "ocean_cobalt_omip_2d","all","mean","none",2 # Nitrogen Limitation of Picophytoplankton
"generic_cobalt","limnmisc",        "limnmisc",            "ocean_cobalt_omip_2d","all","mean","none",2 # Nitrogen Limitation of Other Phytoplankton
"generic_cobalt","limirrdiat",      "limirrdiat",          "ocean_cobalt_omip_2d","all","mean","none",2 # Irradiance Limitation of Diatoms
"generic_cobalt","limirrdiaz",      "limirrdiaz",          "ocean_cobalt_omip_2d","all","mean","none",2 # Irradiance Limitation of Diazotrophs
"generic_cobalt","limirrpico",      "limirrpico",          "ocean_cobalt_omip_2d","all","mean","none",2 # Irradiance Limitation of Picophytoplankton
"generic_cobalt","limirrmisc",      "limirrmisc",          "ocean_cobalt_omip_2d","all","mean","none",2 # Irradiance Limitation of Other Phytoplankton
"generic_cobalt","limfediat",       "limfediat",           "ocean_cobalt_omip_2d","all","mean","none",2 # Iron Limitation of Diatoms
"generic_cobalt","limfediaz",       "limfediaz",           "ocean_cobalt_omip_2d","all","mean","none",2 # Iron Limitation of Diazotrophs
"generic_cobalt","limfepico",       "limfepico",           "ocean_cobalt_omip_2d","all","mean","none",2 # Iron Limitation of Picophytoplankton
"generic_cobalt","limfemisc",       "limfemisc",           "ocean_cobalt_omip_2d","all","mean","none",2 # Iron Limitation of Other Phytoplankton
"generic_cobalt","limpdiat",        "limpdiat",            "ocean_cobalt_omip_2d","all","mean","none",2 # Phosphorus Limitation of Diatoms
"generic_cobalt","limpdiaz",        "limpdiaz",            "ocean_cobalt_omip_2d","all","mean","none",2 # Phosphorus Limitation of Diazotrophs
"generic_cobalt","limppico",        "limppico",            "ocean_cobalt_omip_2d","all","mean","none",2 # Phosphorus Limitation of Picophytoplankton
"generic_cobalt","limpmisc",        "limpmisc",            "ocean_cobalt_omip_2d","all","mean","none",2 # Phosphorus Limitation of Other Phytoplankton
"generic_cobalt","intpp",           "intpp",               "ocean_cobalt_omip_2d","all","mean","none",2 # Primary Organic Carbon Production by All Types of Phytoplankton
"generic_cobalt","intppnitrate",    "intppnitrate",        "ocean_cobalt_omip_2d","all","mean","none",2 # Primary Organic Carbon Production by Phytoplankton Based on Nitrate Uptake Alone
"generic_cobalt","intppdiat",       "intppdiat",           "ocean_cobalt_omip_2d","all","mean","none",2 # Net Primary Organic Carbon Production by Diatoms
"generic_cobalt","intppdiaz",       "intppdiaz",           "ocean_cobalt_omip_2d","all","mean","none",2 # Net Primary Mole Productivity of Carbon by Diazotrophs
"generic_cobalt","intpppico",       "intpppico",           "ocean_cobalt_omip_2d","all","mean","none",2 # Net Primary Mole Productivity of Carbon by Picophytoplankton
"generic_cobalt","intppmisc",       "intppmisc",           "ocean_cobalt_omip_2d","all","mean","none",2 # Net Primary Organic Carbon Production by Other Phytoplankton
"generic_cobalt","intpbn",          "intpbn",              "ocean_cobalt_omip_2d","all","mean","none",2 # Nitrogen Production
"generic_cobalt","intpbp",          "intpbp",              "ocean_cobalt_omip_2d","all","mean","none",2 # Phosphorus Production
"generic_cobalt","intpbfe",         "intpbfe",             "ocean_cobalt_omip_2d","all","mean","none",2 # Iron Production
"generic_cobalt","intpbsi",         "intpbsi",             "ocean_cobalt_omip_2d","all","mean","none",2 # Silicon Production
"generic_cobalt","intpcalcite",     "intpcalcite",         "ocean_cobalt_omip_2d","all","mean","none",2 # Calcite Production
"generic_cobalt","intparag",        "intparag",            "ocean_cobalt_omip_2d","all","mean","none",2 # Aragonite Production
"generic_cobalt","epc100",          "epc100",              "ocean_cobalt_omip_2d","all","mean","none",2 # Downward Flux of Particulate Organic Carbon
"generic_cobalt","epn100",          "epn100",              "ocean_cobalt_omip_2d","all","mean","none",2 # Downward Flux of Particulate Nitrogen
"generic_cobalt","epp100",          "epp100",              "ocean_cobalt_omip_2d","all","mean","none",2 # Downward Flux of Particulate Phosphorus
"generic_cobalt","epfe100",         "epfe100",             "ocean_cobalt_omip_2d","all","mean","none",2 # Downward Flux of Particulate Iron
"generic_cobalt","epsi100",         "epsi100",             "ocean_cobalt_omip_2d","all","mean","none",2 # Downward Flux of Particulate Silicon
"generic_cobalt","epcalc100",       "epcalc100",           "ocean_cobalt_omip_2d","all","mean","none",2 # Downward Flux of Calcite
"generic_cobalt","eparag100",       "eparag100",           "ocean_cobalt_omip_2d","all","mean","none",2 # Downward Flux of Aragonite
"generic_cobalt","intdic",          "intdic",              "ocean_cobalt_omip_2d","all","mean","none",2 # Dissolved Inorganic Carbon Content
"generic_cobalt","intdoc",          "intdoc",              "ocean_cobalt_omip_2d","all","mean","none",2 # Dissolved Organic Carbon Content
"generic_cobalt","intpoc",          "intpoc",              "ocean_cobalt_omip_2d","all","mean","none",2 # Particulate Organic Carbon Content
"generic_cobalt","spco2",           "spco2",               "ocean_cobalt_omip_2d","all","mean","none",2 # Surface Aqueous Partial Pressure of CO2
"generic_cobalt","dpco2",           "dpco2",               "ocean_cobalt_omip_2d","all","mean","none",2 # Delta PCO2
"generic_cobalt","dpo2",            "dpo2",                "ocean_cobalt_omip_2d","all","mean","none",2 # Delta PO2
"generic_cobalt","fgco2",           "fgco2",               "ocean_cobalt_omip_2d","all","mean","none",2 # Surface Downward Flux of Total CO2
"generic_cobalt","fgo2",            "fgo2",                "ocean_cobalt_omip_2d","all","mean","none",2 # Surface Downward Flux of O2
"generic_cobalt","icfriver",        "icfriver",            "ocean_cobalt_omip_2d","all","mean","none",2 # Flux of Inorganic Carbon Into Ocean Surface by Runoff
"generic_cobalt","fric",            "fric",                "ocean_cobalt_omip_2d","all","mean","none",2 # Downward Inorganic Carbon Flux at Ocean Bottom
"generic_cobalt","ocfriver",        "ocfriver",            "ocean_cobalt_omip_2d","all","mean","none",2 # Flux of Organic Carbon Into Ocean Surface by Runoff
"generic_cobalt","froc",            "froc",                "ocean_cobalt_omip_2d","all","mean","none",2 # Downward Organic Carbon Flux at Ocean Bottom
"generic_cobalt","intpn2",          "intpn2",              "ocean_cobalt_omip_2d","all","mean","none",2 # Nitrogen Fixation Rate in Ocean
"generic_cobalt","fsn",             "fsn",                 "ocean_cobalt_omip_2d","all","mean","none",2 # Surface Downward Net Flux of Nitrogen
"generic_cobalt","frn",             "frn",                 "ocean_cobalt_omip_2d","all","mean","none",2 # Nitrogen Loss to Sediments and through Denitrification
"generic_cobalt","fsfe",            "fsfe",                "ocean_cobalt_omip_2d","all","mean","none",2 # Surface Downward Net Flux of Iron
"generic_cobalt","frfe",            "frfe",                "ocean_cobalt_omip_2d","all","mean","none",2 # Iron Loss to Sediments
# MOM6 ocean diagnostics files
"ocean_daily",            1, "days",   1, "days", "time"
"ocean_month",            1, "months", 1, "days", "time"
"ocean_month_z",          1, "months", 1, "days", "time"
"ocean_annual",          12, "months", 1, "days", "time"
"ocean_annual_z",        12, "months", 1, "days", "time"
"ocean_static",          -1, "months", 1, "days", "time"
# ocean static information
"ocean_model", "areacello",   "areacello",   "ocean_static", "all", "none", "none", 2 # Ocean Grid-Cell Area
"ocean_model", "deptho",      "deptho",      "ocean_static", "all", "none", "none", 2 # Sea Floor Depth
"ocean_model", "sftof",       "sftof",       "ocean_static", "all", "none", "none", 2 # Sea Area Fraction
"ocean_model", "Coriolis",    "Coriolis",    "ocean_static", "all", "none", "none", 2 # Coriolis parameter at corner (Bu) points
"ocean_model", "geolon",      "geolon",      "ocean_static", "all", "none", "none", 2 # Longitude of tracer (T) points
"ocean_model", "geolat",      "geolat",      "ocean_static", "all", "none", "none", 2 # Latitude of tracer (T) points
"ocean_model", "geolon_c",    "geolon_c",    "ocean_static", "all", "none", "none", 2 # Longitude of corner (Bu) points
"ocean_model", "geolat_c",    "geolat_c",    "ocean_static", "all", "none", "none", 2 # Latitude of corner (Bu) points
"ocean_model", "geolon_u",    "geolon_u",    "ocean_static", "all", "none", "none", 2 # Longitude of zonal velocity (Cu) points
"ocean_model", "geolat_u",    "geolat_u",    "ocean_static", "all", "none", "none", 2 # Latitude of zonal velocity (Cu) points
"ocean_model", "geolon_v",    "geolon_v",    "ocean_static", "all", "none", "none", 2 # Longitude of meridional velocity (Cv) points
"ocean_model", "geolat_v",    "geolat_v",    "ocean_static", "all", "none", "none", 2 # Latitude of meridional velocity (Cv) points
"ocean_model", "wet",         "wet",         "ocean_static", "all", "none", "none", 2 # 0 if land, 1 if ocean at tracer points
"ocean_model", "wet_c",       "wet_c",       "ocean_static", "all", "none", "none", 2 # 0 if land, 1 if ocean at corner (Bu) points
"ocean_model", "wet_u",       "wet_u",       "ocean_static", "all", "none", "none", 2 # 0 if land, 1 if ocean at zonal velocity (Cu) points
"ocean_model", "wet_v",       "wet_v",       "ocean_static", "all", "none", "none", 2 # 0 if land, 1 if ocean at meridional velocity (Cv) points
"ocean_model", "dxt",         "dxt",         "ocean_static", "all", "none", "none", 2 # Delta(x) at thickness/tracer points (meter)
"ocean_model", "dyt",         "dyt",         "ocean_static", "all", "none", "none", 2 # Delta(y) at thickness/tracer points (meter)
"ocean_model", "dxCu",        "dxCu",        "ocean_static", "all", "none", "none", 2 # Delta(x) at u points (meter)
"ocean_model", "dyCu",        "dyCu",        "ocean_static", "all", "none", "none", 2 # Delta(y) at u points (meter)
"ocean_model", "dxCv",        "dxCv",        "ocean_static", "all", "none", "none", 2 # Delta(x) at v points (meter)
"ocean_model", "dyCv",        "dyCv",        "ocean_static", "all", "none", "none", 2 # Delta(y) at v points (meter)
"ocean_model", "areacello_cu","areacello_cu","ocean_static", "all", "none", "none", 2 # Ocean Grid-Cell Area
"ocean_model", "areacello_cv","areacello_cv","ocean_static", "all", "none", "none", 2 # Ocean Grid-Cell Area
"ocean_model", "areacello_bu","areacello_bu","ocean_static", "all", "none", "none", 2 # Ocean Grid-Cell Area
# Daily ocean
"ocean_model",   "ssh",          "ssh",              "ocean_daily",         "all", "mean", "none",2 # Sea Surface Height
"ocean_model",   "ssh",          "sshmin",           "ocean_daily",         "all", "min",  "none",2 # Sea Surface Height
"ocean_model",   "ssh",          "sshmax",           "ocean_daily",         "all", "max",  "none",2 # Sea Surface Height
"ocean_model",   "tos",          "tos",              "ocean_daily",         "all", "mean", "none",2 # Sea Surface Temperature
"ocean_model",   "tos",          "tosmin",           "ocean_daily",         "all", "min" , "none",2 # Sea Surface Temperature
"ocean_model",   "tos",          "tosmax",           "ocean_daily",         "all", "max" , "none",2 # Sea Surface Temperature
"ocean_model",   "tossq",        "tossq",            "ocean_daily",         "all", "mean", "none",2 # Square of Sea Surface Temperature
"ocean_model",   "tob",          "tob",              "ocean_daily",         "all", "mean", "none",2 # Sea Water Potential Temperature at Sea Floor
"ocean_model",   "sos",          "sos",              "ocean_daily",         "all", "mean", "none",2 # Sea Surface Salinity
"ocean_model",   "sossq",        "sossq",            "ocean_daily",         "all", "mean", "none",2 # Square of Sea Surface Salinity
"ocean_model",   "sob",          "sob",              "ocean_daily",         "all", "mean", "none",2 # Sea Water Salinity at Sea Floor
"ocean_model",   "SSU",          "ssu",              "ocean_daily",         "all", "mean", "none",2 # Sea Surface Zonal Velocity
"ocean_model",   "SSV",          "ssv",              "ocean_daily",         "all", "mean", "none",2 # Sea Surface Meridional Velocity
"ocean_model",   "ePBL_h_ML",    "omldamax",         "ocean_daily",         "all", "max",  "none",2 # Surface boundary layer depth
# Monthly ocean in z* coordinates
"ocean_model_z", "volcello",     "volcello",         "ocean_month_z",       "all", "mean", "none",2 # Ocean grid-cell volume
"ocean_model_z", "thetao",       "thetao",           "ocean_month_z",       "all", "mean", "none",2 # Sea Water Potential Temperature
"ocean_model_z", "so",           "so",               "ocean_month_z",       "all", "mean", "none",2 # Sea Water Salinity
"ocean_model_z", "uo",           "uo",               "ocean_month_z",       "all", "mean", "none",2 # Sea Water X Velocity
"ocean_model_z", "vo",           "vo",               "ocean_month_z",       "all", "mean", "none",2 # Sea Water Y Velocity
"ocean_model_z", "umo",          "umo",              "ocean_month_z",       "all", "mean", "none",2 # Ocean Mass X Transport
"ocean_model_z", "vmo",          "vmo",              "ocean_month_z",       "all", "mean", "none",2 # Ocean Mass Y Transport
"ocean_model_z", "uhml",         "uhml",             "ocean_month_z",       "all", "mean", "none",2 # Zonal Thickness Flux to Restratify Mixed Layer
"ocean_model_z", "vhml",         "vhml",             "ocean_month_z",       "all", "mean", "none",2 # Meridional Thickness Flux to Restratify Mixed Layer
"ocean_model_z", "rhopot0",      "rhopot0",          "ocean_month_z",       "all", "mean", "none",2 # Potential density referenced to surface
"ocean_model_z", "rhoinsitu",    "rhoinsitu",        "ocean_month_z",       "all", "mean", "none",2 # In situ density
# Monthly ocean
"ocean_model",   "pbo",          "pbo",              "ocean_month",         "all", "mean", "none",2 # Sea Water Pressure at Sea Floor
"ocean_model",   "zos",          "zos",              "ocean_month",         "all", "mean", "none",2 # Sea surface height above geoid
"ocean_model",   "ssh",          "ssh",              "ocean_month",         "all", "mean", "none",2 # Sea Surface Height
"ocean_model",   "zossq",        "zossq",            "ocean_month",         "all", "mean", "none",2 # Square of sea surface height above geoid
"ocean_model",   "tos",          "tos",              "ocean_month",         "all", "mean", "none",2 # Sea Surface Temperature
"ocean_model",   "tossq",        "tossq",            "ocean_month",         "all", "mean", "none",2 # Square of Sea Surface Temperature
"ocean_model",   "tob",          "tob",              "ocean_month",         "all", "mean", "none",2 # Sea Water Potential Temperature at Sea Floor
"ocean_model",   "sos",          "sos",              "ocean_month",         "all", "mean", "none",2 # Sea Surface Salinity
"ocean_model",   "sossq",        "sossq",            "ocean_month",         "all", "mean", "none",2 # Square of Sea Surface Salinity
"ocean_model",   "sob",          "sob",              "ocean_month",         "all", "mean", "none",2 # Sea Water Salinity at Sea Floor
"ocean_model",   "mlotst",       "mlotstmin",        "ocean_month",         "all", "min",  "none",2 # Ocean Mixed Layer Thickness Defined by Sigma T
"ocean_model",   "mlotst",       "mlotstmax",        "ocean_month",         "all", "max",  "none",2 # Ocean Mixed Layer Thickness Defined by Sigma T
"ocean_model",   "T_adx_2d",     "T_adx_2d",         "ocean_month",         "all", "mean", "none",2 # Vertically Integrated Advective Zonal Flux of Heat
"ocean_model",   "T_ady_2d",     "T_ady_2d",         "ocean_month",         "all", "mean", "none",2 # Vertically Integrated Advective Meridional Flux of Heat
"ocean_model",   "S_adx_2d",     "S_adx_2d",         "ocean_month",         "all", "mean", "none",2 # Vertically Integrated Advective Zonal Flux of Salt
"ocean_model",   "S_ady_2d",     "S_ady_2d",         "ocean_month",         "all", "mean", "none",2 # Vertically Integrated Advective Meridional Flux of Salt
"ocean_model",   "umo_2d",       "umo_2d",           "ocean_month",         "all", "mean", "none",2 # Ocean Mass X Transport Vertical Sum
"ocean_model",   "vmo_2d",       "vmo_2d",           "ocean_month",         "all", "mean", "none",2 # Ocean Mass Y Transport Vertical Sum
"ocean_model",   "prlq",         "prlq",             "ocean_month",         "all", "mean", "none",2 # Rainfall Flux where Ice Free Ocean over Sea
"ocean_model",   "prsn",         "prsn",             "ocean_month",         "all", "mean", "none",2 # Snowfall Flux where Ice Free Ocean over Sea
"ocean_model",   "evs",          "evs",              "ocean_month",         "all", "mean", "none",2 # Water Evaporation Flux Where Ice Free Ocean over Sea
"ocean_model",   "friver",       "friver",           "ocean_month",         "all", "mean", "none",2 # Water Flux into Sea Water From Rivers
"ocean_model",   "ficeberg",     "ficeberg",         "ocean_month",         "all", "mean", "none",2 # Water Flux into Seawater from Icebergs
"ocean_model",   "fsitherm",     "fsitherm",         "ocean_month",         "all", "mean", "none",2 # water flux to ocean from sea ice melt(> 0) or form(< 0)
"ocean_model",   "wfo",          "wfo",              "ocean_month",         "all", "mean", "none",2 # Water Flux Into Sea Water
"ocean_model",   "net_massout",  "net_massout",      "ocean_month",         "all", "mean", "none",2 # Net mass leaving the ocean due to evaporation, seaice formation
"ocean_model",   "net_massin",   "net_massin",       "ocean_month",         "all", "mean", "none",2 # Net mass entering ocean due to precip, runoff, ice melt
"ocean_model",   "sfdsi",        "sfdsi",            "ocean_month",         "all", "mean", "none",2 # Downward Sea Ice Basal Salt Flux
"ocean_model",   "hfrainds",      "hfrainds",        "ocean_month",         "all", "mean", "none",2 # Heat content (relative to 0degC) of liquid+frozen precip entering ocean
"ocean_model",   "hfevapds",      "hfevapds",        "ocean_month",         "all", "mean", "none",2 # Heat Content (relative to 0degC) of Water Leaving Ocean via Evaporation and Ice Formation
"ocean_model",   "hfrunoffds",    "hfrunoffds",      "ocean_month",         "all", "mean", "none",2 # Heat content (relative to 0C) of liquid+solid runoff into ocean
"ocean_model",   "hfsnthermds",   "hfsnthermds",     "ocean_month",         "all", "mean", "none",2 # Latent Heat to Melt Frozen Precipitation
"ocean_model",   "hfsifrazil",    "hfsifrazil",      "ocean_month",         "all", "mean", "none",2 # Heat Flux into Sea Water due to Frazil Ice Formation
"ocean_model",   "hfibthermds",   "hfibthermds",     "ocean_month",         "all", "mean", "none",2 # Latent Heat to Melt Frozen Runoff/Iceberg
"ocean_model",   "rlntds",        "rlntds",          "ocean_month",         "all", "mean", "none",2 # Surface Net Downward Longwave Radiation
"ocean_model",   "hflso",         "hflso",           "ocean_month",         "all", "mean", "none",2 # Surface Downward Latent Heat Flux due to Evap + Melt Snow/Ice
"ocean_model",   "hfsso",         "hfsso",           "ocean_month",         "all", "mean", "none",2 # Surface Downward Sensible Heat Flux
"ocean_model",   "rsntds",        "rsntds",          "ocean_month",         "all", "mean", "none",2 # Net Downward Shortwave Radiation at Sea Water Surface
"ocean_model",   "hfds",          "hfds",            "ocean_month",         "all", "mean", "none",2 # Surface ocean heat flux from SW+LW+latent+sensible+masstransfer+frazil+seaice_melt_heat
"ocean_model",   "rsdo",          "rsdo",            "ocean_month",         "all", "mean", "none",2 # Downwelling Shortwave Flux in Sea Water at Grid Cell Upper Interface
"ocean_model",   "net_heat_coupler",       "net_heat_coupler",       "ocean_month", "all", "mean", "none",2 # Surface ocean heat flux from SW+LW+latent+sensible+seaice_melt_heat (via the coupler)
"ocean_model",   "heat_content_massin",    "heat_content_massin",    "ocean_month", "all", "mean", "none",2 # Heat content (relative to 0degC) of net mass entering ocean ocean
"ocean_model",   "heat_content_massout",   "heat_content_massout",   "ocean_month", "all", "mean", "none",2 # Heat content (relative to 0degC) of net mass leaving ocean ocean via evap and ice form
"ocean_model",   "heat_content_surfwater", "heat_content_surfwater", "ocean_month", "all", "mean", "none",2 # Heat content (relative to 0degC) of net water crossing ocean surface (frozen+liquid)
"ocean_model",   "heat_content_fprec",     "heat_content_fprec",     "ocean_month", "all", "mean", "none",2 # Heat content (relative to 0degC) of frozen prec entering ocean
"ocean_model",   "heat_content_cond",      "heat_content_cond",      "ocean_month", "all", "mean", "none",2 # Heat content (relative to 0degC) of water condensing into ocean
"ocean_model",   "LwLatSens",              "LwLatSens",              "ocean_month", "all", "mean", "none",2 # Combined longwave, latent, and sensible heating at ocean surface
"ocean_model",   "Heat_PmE",               "Heat_PmE",               "ocean_month", "all", "mean", "none",2 # Heat flux into ocean from mass flux into ocean
"ocean_model",   "tauuo",        "tauuo",            "ocean_month",         "all", "mean", "none",2 # Surface Downward X Stress
"ocean_model",   "tauvo",        "tauvo",            "ocean_month",         "all", "mean", "none",2 # Surface Downward Y Stress
"ocean_model",   "ustar",        "ustar",            "ocean_month",         "all", "mean", "none",2 # Surface friction velocity = [(gustiness + tau_magnitude)/rho0]^(1/2)
"ocean_model",   "speed",        "speed",            "ocean_month",         "all", "mean", "none",2 # Sea Surface Speed
"ocean_model",   "MLD_003",      "MLD_003",          "ocean_month",         "all", "mean", "none",2 # Mixed layer depth (delta rho = 0.03)
"ocean_model",   "MLD_003",      "MLD_003_min",      "ocean_month",         "all", "min",  "none",2 # Mixed layer depth (delta rho = 0.03)
"ocean_model",   "MLD_003",      "MLD_003_max",      "ocean_month",         "all", "max",  "none",2 # Mixed layer depth (delta rho = 0.03)
"ocean_model",   "MLD_restrat",  "MLD_restrat",      "ocean_month",         "all", "mean", "none",2 # Mixed Layer Depth as used in the mixed-layer restratification parameterization
"ocean_model",   "udml_restrat", "udml_restrat",     "ocean_month",         "all", "mean", "none",2 # Transport stream function amplitude for zonal restratification of mixed layer
"ocean_model",   "vdml_restrat", "vdml_restrat",     "ocean_month",         "all", "mean", "none",2 # Transport stream function amplitude for meridional restratification of mixed layer
"ocean_model",   "uml_restrat",  "uml_restrat",      "ocean_month",         "all", "mean", "none",2 # Surface zonal velocity component of mixed layer restratification
"ocean_model",   "vml_restrat",  "vml_restrat",      "ocean_month",         "all", "mean", "none",2 # Surface meridional velocity component of mixed layer restratification
"ocean_model",   "MLD_EN1",      "MLD_EN1",          "ocean_month",         "all", "mean", "none",2 # Mixed layer depth for energy value set to      25.00 J/m2 (Energy set by 1st MLD_EN_VALS)
"ocean_model",   "MLD_EN1",      "MLD_EN1_min",      "ocean_month",         "all", "min",  "none",2 # Mixed layer depth for energy value set to      25.00 J/m2 (Energy set by 1st MLD_EN_VALS)
"ocean_model",   "MLD_EN1",      "MLD_EN1_max",      "ocean_month",         "all", "max",  "none",2 # Mixed layer depth for energy value set to      25.00 J/m2 (Energy set by 1st MLD_EN_VALS)
"ocean_model",   "MSTAR",        "MSTAR",            "ocean_month",         "all", "mean", "none",2 # Total mstar that is used.
# Annual ocean in z* coordinates
"ocean_model_z", "volcello",     "volcello",         "ocean_annual_z",      "all", "mean", "none",2 # Ocean grid-cell volume
"ocean_model_z", "thetao",       "thetao",           "ocean_annual_z",      "all", "mean", "none",2 # Sea Water Potential Temperature
"ocean_model_z", "thetao_xyave", "thetao_xyave",     "ocean_annual_z",      "all", "mean", "none",2 # Sea Water Potential Temperature
"ocean_model_z", "so",           "so",               "ocean_annual_z",      "all", "mean", "none",2 # Sea Water Salinity
"ocean_model_z", "so_xyave",     "so_xyave",         "ocean_annual_z",      "all", "mean", "none",2 # Sea Water Salinity
"ocean_model_z", "uo",           "uo",               "ocean_annual_z",      "all", "mean", "none",2 # Sea Water X Velocity
"ocean_model_z", "vo",           "vo",               "ocean_annual_z",      "all", "mean", "none",2 # Sea Water Y Velocity
"ocean_model_z", "umo",          "umo",              "ocean_annual_z",      "all", "mean", "none",2 # Ocean Mass X Transport
"ocean_model_z", "vmo",          "vmo",              "ocean_annual_z",      "all", "mean", "none",2 # Ocean Mass Y Transport
"ocean_model_z", "uhml",         "uhml",             "ocean_annual_z",      "all", "mean", "none",2 # Zonal Thickness Flux to Restratify Mixed Layer
"ocean_model_z", "vhml",         "vhml",             "ocean_annual_z",      "all", "mean", "none",2 # Meridional Thickness Flux to Restratify Mixed Layer
"ocean_model_z", "uh",           "uh",               "ocean_annual_z",      "all", "mean", "none",2 # Zonal Thickness Flux
"ocean_model_z", "vh",           "vh",               "ocean_annual_z",      "all", "mean", "none",2 # Meridional Thickness Flux
"ocean_model_z", "T_adx",        "T_adx",            "ocean_annual_z",      "all", "mean", "none",2 # Advective (by residual mean) Zonal Flux of Heat
"ocean_model_z", "T_ady",        "T_ady",            "ocean_annual_z",      "all", "mean", "none",2 # Advective (by residual mean) Meridional Flux of Heat
"ocean_model_z", "S_adx",        "S_adx",            "ocean_annual_z",      "all", "mean", "none",2 # Advective (by residual mean) Zonal Flux of Salt
"ocean_model_z", "S_ady",        "S_ady",            "ocean_annual_z",      "all", "mean", "none",2 # Advective (by residual mean) Meridional Flux of Salt
"ocean_model_z", "rsdoabsorb",   "rsdoabsorb",       "ocean_annual_z",      "all", "mean", "none",2 # Convergence of Penetrative Shortwave Flux in Sea Water Layer
"ocean_model_z", "opottemptend", "opottemptend",     "ocean_annual_z",      "all", "mean", "none",2 # Tendency of Sea Water Potential Temperature Expressed as Heat Content
"ocean_model_z", "opottempdiff", "opottempdiff",     "ocean_annual_z",      "all", "mean", "none",2 # Tendency of sea water potential temperature expressed as heat content due to parameterized dianeutral mixing
"ocean_model_z", "osalttend",    "osalttend",        "ocean_annual_z",      "all", "mean", "none",2 # Tendency of Sea Water Salinity Expressed as Salt Content
"ocean_model_z", "osaltpmdiff",  "osaltpmdiff",      "ocean_annual_z",      "all", "mean", "none",2 # Tendency of sea water salinity expressed as salt content due to parameterized mesoscale neutral diffusion
"ocean_model_z", "osaltdiff",    "osaltdiff",        "ocean_annual_z",      "all", "mean", "none",2 # Tendency of sea water salinity expressed as salt content due to parameterized dianeutral mixing
"ocean_model_z", "frazil_heat_tendency",           "frazil_heat_tendency",           "ocean_annual_z",   "all", "mean", "none",2 # Heat tendency due to frazil formation
"ocean_model_z", "T_advection_xy",                 "T_advection_xy",                 "ocean_annual_z",   "all", "mean", "none",2 # Horizontal convergence of residual mean advective fluxes of heat
"ocean_model_z", "S_advection_xy",                 "S_advection_xy",                 "ocean_annual_z",   "all", "mean", "none",2 # Horizontal convergence of residual mean advective fluxes of salt
"ocean_model_z", "Th_tendency_vert_remap",         "Th_tendency_vert_remap",         "ocean_annual_z",   "all", "mean", "none",2 # Vertical remapping tracer content tendency for Heat
"ocean_model_z", "Sh_tendency_vert_remap",         "Sh_tendency_vert_remap",         "ocean_annual_z",   "all", "mean", "none",2 # Vertical remapping tracer content tendency for Salt
"ocean_model_z", "boundary_forcing_heat_tendency", "boundary_forcing_heat_tendency", "ocean_annual_z",   "all", "mean", "none",2 # Boundary forcing heat tendency
"ocean_model_z", "boundary_forcing_salt_tendency", "boundary_forcing_salt_tendency", "ocean_annual_z",   "all", "mean", "none",2 # Boundary forcing salt tendency
"ocean_model_z", "difvho",       "difvho",           "ocean_annual_z",      "all", "mean", "none",2 # Ocean vertical heat diffusivity
"ocean_model_z", "difvso",       "difvso",           "ocean_annual_z",      "all", "mean", "none",2 # Ocean vertical salt diffusivity
"ocean_model_z", "difmxybo",     "difmxybo",         "ocean_annual_z",      "all", "mean", "none",2 # Ocean lateral biharmonic viscosity
"ocean_model_z", "Kd_interface", "Kd_interface",     "ocean_annual_z",      "all", "mean", "none",2 # Total diapycnal diffusivity at interfaces
"ocean_model_z", "Kd_shear",     "Kd_shear",         "ocean_annual_z",      "all", "mean", "none",2 # Shear-driven Diapycnal Diffusivity
"ocean_model_z", "Kd_ePBL",      "Kd_ePBL",          "ocean_annual_z",      "all", "mean", "none",2 # ePBL diapycnal diffusivity at interfaces
"ocean_model_z", "Kd_heat",      "Kd_heat",          "ocean_annual_z",      "all", "mean", "none",2 # Total diapycnal diffusivity for heat at interfaces
"ocean_model_z", "Kd_salt",      "Kd_salt",          "ocean_annual_z",      "all", "mean", "none",2 # Total diapycnal diffusivity for salt at interfaces
"ocean_model_z", "rhopot0",      "rhopot0",          "ocean_annual_z",      "all", "mean", "none",2 # Potential density referenced to surface
"ocean_model_z", "rhoinsitu",    "rhoinsitu",        "ocean_annual_z",      "all", "mean", "none",2 # In situ density
# Annual ocean
"ocean_model",   "volcello",     "volcello",         "ocean_annual",        "all", "mean", "none",2 # Ocean grid-cell volume
"ocean_model",   "pbo",          "pbo",              "ocean_annual",        "all", "mean", "none",2 # Sea Water Pressure at Sea Floor
"ocean_model",   "masscello",    "masscello",        "ocean_annual",        "all", "mean", "none",2 # Mass per unit area of liquid ocean grid cell
"ocean_model",   "thkcello",     "thkcello",         "ocean_annual",        "all", "mean", "none",2 # Cell Thickness
"ocean_model",   "ssh",          "ssh",              "ocean_annual",        "all", "mean", "none",2 # Sea Surface Height
"ocean_model",   "zossq",        "zossq",            "ocean_annual",        "all", "mean", "none",2 # Square of sea surface height above geoid
"ocean_model",   "thetao",       "thetao",           "ocean_annual",        "all", "mean", "none",2 # Sea Water Potential Temperature
"ocean_model",   "tos",          "tos",              "ocean_annual",        "all", "mean", "none",2 # Sea Surface Temperature
"ocean_model",   "tossq",        "tossq",            "ocean_annual",        "all", "mean", "none",2 # Square of Sea Surface Temperature
"ocean_model",   "tob",          "tob",              "ocean_annual",        "all", "mean", "none",2 # Sea Water Potential Temperature at Sea Floor
"ocean_model",   "so",           "so",               "ocean_annual",        "all", "mean", "none",2 # Sea Water Salinity
"ocean_model",   "sos",          "sos",              "ocean_annual",        "all", "mean", "none",2 # Sea Surface Salinity
"ocean_model",   "sossq",        "sossq",            "ocean_annual",        "all", "mean", "none",2 # Square of Sea Surface Salinity
"ocean_model",   "sob",          "sob",              "ocean_annual",        "all", "mean", "none",2 # Sea Water Salinity at Sea Floor
"ocean_model",   "mlotst",       "mlotstmin",        "ocean_annual",        "all", "min",  "none",2 # Ocean Mixed Layer Thickness Defined by Sigma T
"ocean_model",   "mlotst",       "mlotstmax",        "ocean_annual",        "all", "max",  "none",2 # Ocean Mixed Layer Thickness Defined by Sigma T
"ocean_model",   "T_adx_2d",     "T_adx_2d",         "ocean_annual",        "all", "mean", "none",2 # Vertically Integrated Advective Zonal Flux of Heat
"ocean_model",   "T_ady_2d",     "T_ady_2d",         "ocean_annual",        "all", "mean", "none",2 # Vertically Integrated Advective Meridional Flux of Heat
"ocean_model",   "umo_2d",       "umo_2d",           "ocean_annual",        "all", "mean", "none",2 # Ocean Mass X Transport Vertical Sum
"ocean_model",   "vmo_2d",       "vmo_2d",           "ocean_annual",        "all", "mean", "none",2 # Ocean Mass Y Transport Vertical Sum
"ocean_model",   "prlq",         "prlq",             "ocean_annual",        "all", "mean", "none",2 # Rainfall Flux where Ice Free Ocean over Sea
"ocean_model",   "prsn",         "prsn",             "ocean_annual",        "all", "mean", "none",2 # Snowfall Flux where Ice Free Ocean over Sea
"ocean_model",   "evs",          "evs",              "ocean_annual",        "all", "mean", "none",2 # Water Evaporation Flux Where Ice Free Ocean over Sea
"ocean_model",   "friver",       "friver",           "ocean_annual",        "all", "mean", "none",2 # Water Flux into Sea Water From Rivers
"ocean_model",   "wfo",          "wfo",              "ocean_annual",        "all", "mean", "none",2 # Water Flux Into Sea Water
"ocean_model",   "net_massout",  "net_massout",      "ocean_annual",        "all", "mean", "none",2 # Net mass leaving the ocean due to evaporation, seaice formation
"ocean_model",   "net_massin",   "net_massin",       "ocean_annual",        "all", "mean", "none",2 # Net mass entering ocean due to precip, runoff, ice melt
"ocean_model",   "sfdsi",        "sfdsi",            "ocean_annual",        "all", "mean", "none",2 # Downward Sea Ice Basal Salt Flux
"ocean_model",   "hfrainds",     "hfrainds",         "ocean_annual",        "all", "mean", "none",2 # Heat content (relative to 0degC) of liquid+frozen precip entering ocean
"ocean_model",   "hfevapds",     "hfevapds",         "ocean_annual",        "all", "mean", "none",2 # Heat Content (relative to 0degC) of Water Leaving Ocean via Evaporation and Ice Formation
"ocean_model",   "hfrunoffds",   "hfrunoffds",       "ocean_annual",        "all", "mean", "none",2 # Heat content (relative to 0C) of liquid+solid runoff into ocean
"ocean_model",   "hfsnthermds",  "hfsnthermds",      "ocean_annual",        "all", "mean", "none",2 # Latent Heat to Melt Frozen Precipitation
"ocean_model",   "hfsifrazil",   "hfsifrazil",       "ocean_annual",        "all", "mean", "none",2 # Heat Flux into Sea Water due to Frazil Ice Formation
"ocean_model",   "rlntds",       "rlntds",           "ocean_annual",        "all", "mean", "none",2 # Surface Net Downward Longwave Radiation
"ocean_model",   "hflso",        "hflso",            "ocean_annual",        "all", "mean", "none",2 # Surface Downward Latent Heat Flux due to Evap + Melt Snow/Ice
"ocean_model",   "hfsso",        "hfsso",            "ocean_annual",        "all", "mean", "none",2 # Surface Downward Sensible Heat Flux
"ocean_model",   "rsntds",       "rsntds",           "ocean_annual",        "all", "mean", "none",2 # Net Downward Shortwave Radiation at Sea Water Surface
"ocean_model",   "rsdo",         "rsdo",             "ocean_annual",        "all", "mean", "none",2 # Downwelling Shortwave Flux in Sea Water at Grid Cell Upper Interface
"ocean_model",   "hfds",         "hfds",             "ocean_annual",        "all", "mean", "none",2 # Surface ocean heat flux from SW+LW+latent+sensible+masstransfer+frazil+seaice_melt_heat
"ocean_model", "net_heat_coupler",       "net_heat_coupler",       "ocean_annual", "all", "mean", "none",2 # Surface ocean heat flux from SW+LW+latent+sensible+seaice_melt_heat (via the coupler)
"ocean_model", "heat_content_massin",    "heat_content_massin",    "ocean_annual", "all", "mean", "none",2 # Heat content (relative to 0degC) of net mass entering ocean ocean
"ocean_model", "heat_content_massout",   "heat_content_massout",   "ocean_annual", "all", "mean", "none",2 # Heat content (relative to 0degC) of net mass leaving ocean ocean via evap and ice form
"ocean_model", "heat_content_surfwater", "heat_content_surfwater", "ocean_annual", "all", "mean", "none",2 # Heat content (relative to 0degC) of net water crossing ocean surface (frozen+liquid)
"ocean_model", "heat_content_fprec",     "heat_content_fprec",     "ocean_annual", "all", "mean", "none",2 # Heat content (relative to 0degC) of frozen prec entering ocean
"ocean_model", "heat_content_cond",      "heat_content_cond",      "ocean_annual", "all", "mean", "none",2 # Heat content (relative to 0degC) of water condensing into ocean
"ocean_model", "LwLatSens",              "LwLatSens",              "ocean_annual", "all", "mean", "none",2 # Combined longwave, latent, and sensible heating at ocean surface
"ocean_model", "Heat_PmE",               "Heat_PmE",               "ocean_annual", "all", "mean", "none",2 # Heat flux into ocean from mass flux into ocean
"ocean_model", "nonpenSW",               "nonpenSW",               "ocean_annual", "all", "mean", "none",2 # Non-downwelling SW radiation (i.e., SW absorbed in ocean surface with LW,SENS,LAT)
"ocean_model",   "tauuo",        "tauuo",            "ocean_annual",        "all", "mean", "none",2 # Surface Downward X Stress
"ocean_model",   "tauvo",        "tauvo",            "ocean_annual",        "all", "mean", "none",2 # Surface Downward Y Stress
"ocean_model",   "ustar",        "ustar",            "ocean_annual",        "all", "mean", "none",2 # Surface friction velocity = [(gustiness + tau_magnitude)/rho0]^(1/2)
"ocean_model",   "opottempmint", "opottempmint",     "ocean_annual",        "all", "mean", "none",2 # integral_wrt_depth_of_product_of_sea_water_density_and_potential_temperature
"ocean_model",   "somint",       "somint",           "ocean_annual",        "all", "mean", "none",2 # integral_wrt_depth_of_product_of_sea_water_density_and_salinity
"ocean_model",   "difmxybo",     "difmxybo",         "ocean_annual",        "all", "mean", "none",2 # Ocean lateral biharmonic viscosity
"ocean_model",   "e",                "e",            "ocean_annual",        "all", "mean", "none",2 # Interface Height Relative to Mean Sea Level
"ocean_model",   "speed",            "speed",        "ocean_annual",        "all", "mean", "none",2 # Sea Surface Speed
"ocean_model",   "KE",               "KE",           "ocean_annual",        "all", "mean", "none",2 # Layer kinetic energy per unit mass
"ocean_model",   "mass_wt",          "mass_wt",      "ocean_annual",        "all", "mean", "none",2 # The column mass for calculating mass-weighted average properties
"ocean_model",   "MLD_003",          "MLD_003",      "ocean_annual",        "all", "mean", "none",2 # Mixed layer depth (delta rho = 0.03)
"ocean_model",   "MLD_003",          "MLD_003_min",  "ocean_annual",        "all", "min",  "none",2 # Mixed layer depth (delta rho = 0.03)
"ocean_model",   "MLD_003",          "MLD_003_max",  "ocean_annual",        "all", "max",  "none",2 # Mixed layer depth (delta rho = 0.03)
"ocean_model",   "MLD_EN1",          "MLD_EN1",      "ocean_annual",        "all", "mean", "none",2 # Mixed layer depth for energy value set to      25.00 J/m2 (Energy set by 1st MLD_EN_VALS)
"ocean_model",   "MLD_EN1",          "MLD_EN1_min",  "ocean_annual",        "all", "min",  "none",2 # Mixed layer depth for energy value set to      25.00 J/m2 (Energy set by 1st MLD_EN_VALS)
"ocean_model",   "MLD_EN1",          "MLD_EN1_max",  "ocean_annual",        "all", "max",  "none",2 # Mixed layer depth for energy value set to      25.00 J/m2 (Energy set by 1st MLD_EN_VALS)
"ocean_model",   "MSTAR",            "MSTAR",        "ocean_annual",        "all", "mean", "none",2 # Total mstar that is used.
"ocean_model",   "subML_N2",         "subML_N2",     "ocean_annual",        "all", "mean", "none",2 # Squared buoyancy frequency below mixed layer
"ocean_model",   "tos",              "tos_max",      "ocean_annual",        "all", "max",  "none",2 # Sea Surface Temperature
"ocean_model",   "tos",              "tos_min",      "ocean_annual",        "all", "min",  "none",2 # Sea Surface Temperature
"ocean_model","diabatic_diff_temp_tendency","diabatic_diff_temp_tendency","ocean_annual","all","mean","none",2 # Diabatic diffusion temperature tendency
"ocean_model","diabatic_diff_saln_tendency","diabatic_diff_saln_tendency","ocean_annual","all","mean","none",2 # Diabatic diffusion salinity tendency
"ocean_model", "T_tendency",        "T_tendency",    "ocean_annual","all","mean","none",2 # Net time tendency for potential temperature
"ocean_model", "S_tendency",        "S_tendency",    "ocean_annual","all","mean","none",2 # Net time tendency for salinity
"ocean_model", "opottemptend_2d",   "opottemptend_2d",    "ocean_annual","all","mean","none",2 # Tendency of Sea Water Potential Temperature Expressed as Heat Content Vertical Sum
"ocean_model", "osalttend_2d",      "osalttend_2d",       "ocean_annual","all","mean","none",2 # Tendency of Sea Water Salinity Expressed as Salt Content Vertical Sum
"ocean_model", "T_advection_xy_2d", "T_advection_xy_2d",  "ocean_annual","all","mean","none",2 # Vertical sum of horizontal convergence of residual mean advective fluxes of heat
"ocean_model", "S_advection_xy_2d", "S_advection_xy_2d",  "ocean_annual","all","mean","none",2 # Vertical sum of horizontal convergence of residual mean advective fluxes of salt
"ocean_model","T_tendency_vert_remap",     "T_tendency_vert_remap",     "ocean_annual","all","mean","none",2 # Vertical remapping tracer concentration tendency for temp
"ocean_model","S_tendency_vert_remap",     "S_tendency_vert_remap",     "ocean_annual","all","mean","none",2 # Vertical remapping tracer concentration tendency for salt
"ocean_model","Th_tendency_vert_remap_2d", "Th_tendency_vert_remap_2d", "ocean_annual","all","mean","none",2 # Vertical sum of vertical remapping tracer content tendency for Heat
"ocean_model","Sh_tendency_vert_remap_2d", "Sh_tendency_vert_remap_2d", "ocean_annual","all","mean","none",2 # Vertical sum of vertical remapping tracer content tendency for Salt
"ocean_model","frazil_heat_tendency_2d"           ,"frazil_heat_tendency_2d",          "ocean_annual","all","mean","none",2 # Depth integrated heat tendency due to frazil formation
"ocean_model","boundary_forcing_heat_tendency_2d" ,"boundary_forcing_heat_tendency_2d","ocean_annual","all","mean","none",2 # Depth integrated boundary forcing of ocean heat
"ocean_model","boundary_forcing_salt_tendency_2d" ,"boundary_forcing_salt_tendency_2d","ocean_annual","all","mean","none",2 # Depth integrated boundary forcing of ocean salt
# SIS2 sea-ice diagnostics files
"ice_daily",              1, "days",   1, "days", "time"
"ice_month",              1, "months", 1, "days", "time"
"ice_static",            -1, "months", 1, "days", "time"
# sea-ice static information
"ice_model", "CELL_AREA",  "CELL_AREA",    "ice_static", "all", "none", "none", 2 # cell area
"ice_model", "COSROT",     "COSROT",       "ice_static", "all", "none", "none", 2 # COSROT,SINROT points east
"ice_model", "GEOLAT",     "GEOLAT",       "ice_static", "all", "none", "none", 2 # latitude
"ice_model", "GEOLON",     "GEOLON",       "ice_static", "all", "none", "none", 2 # longitude
"ice_model", "SINROT",     "SINROT",       "ice_static", "all", "none", "none", 2 # -SINROT,COSROT points north
# Daily sea-ice
"ice_model", "EXT",        "EXT",          "ice_daily", "all", "mean", "none", 2 # ice extension
"ice_model", "siconc",     "siconc",       "ice_daily", "all", "mean", "none", 2 # ice concentration
# Monthly sea-ice
"ice_model", "ALB",        "ALB",          "ice_month", "all", "mean", "none", 2 # Shortwave flux weighted surface albedo, or 1 if no SW
"ice_model", "BHEAT",      "BHEAT",        "ice_month", "all", "mean", "none", 2 # ocean to ice heat flux
"ice_model", "BMELT",      "BMELT",        "ice_month", "all", "mean", "none", 2 # bottom surface melting energy flux
"ice_model", "BSNK",       "BSNK",         "ice_month", "all", "mean", "none", 2 # frozen water local bottom sink
"ice_model", "CN",         "CN",           "ice_month", "all", "mean", "none", 2 # ice concentration
"ice_model", "E2MELT",     "E2MELT",       "ice_month", "all", "mean", "none", 2 # heat needed to melt ice
"ice_model", "EXT",        "EXT",          "ice_month", "all", "mean", "none", 2 # ice extension 
"ice_model", "EXT",        "EXT_MIN",      "ice_month", "all", "min",  "none", 2 # ice extension min 
"ice_model", "EXT",        "EXT_MAX",      "ice_month", "all", "max",  "none", 2 # ice extension max 
"ice_model", "FA_X",       "FA_X",         "ice_month", "all", "mean", "none", 2 # Air stress on ice on C-grid - x component
"ice_model", "FA_Y",       "FA_Y",         "ice_month", "all", "mean", "none", 2 # Air stress on ice on C-grid - y component
"ice_model", "FI_X",       "FI_X",         "ice_month", "all", "mean", "none", 2 # ice internal stress - x component
"ice_model", "FI_Y",       "FI_Y",         "ice_month", "all", "mean", "none", 2 # ice internal stress - y component
"ice_model", "FRAZIL",     "FRAZIL",       "ice_month", "all", "mean", "none", 2 # energy flux of frazil formation
"ice_model", "IX_TRANS",   "IX_TRANS",     "ice_month", "all", "mean", "none", 2 # x-direction ice transport
"ice_model", "IY_TRANS",   "IY_TRANS",     "ice_month", "all", "mean", "none", 2 # y-direction ice transport
"ice_model", "LSNK",       "LSNK",         "ice_month", "all", "mean", "none", 2 # frozen water local sink
"ice_model", "LSRC",       "LSRC",         "ice_month", "all", "mean", "none", 2 # frozen water local source
"ice_model", "RAIN",       "RAIN",         "ice_month", "all", "mean", "none", 2 # rate of rain fall
"ice_model", "SALTF",      "SALTF",        "ice_month", "all", "mean", "none", 2 # ice to ocean salt flux
"ice_model", "SNOWFL",     "SNOWFL",       "ice_month", "all", "mean", "none", 2 # rate of snow fall
"ice_model", "SN2IC",      "SN2IC",        "ice_month", "all", "mean", "none", 2 # rate of snow to ice conversion
"ice_model", "TMELT",      "TMELT",        "ice_month", "all", "mean", "none", 2 # upper surface melting energy flux
"ice_model", "TSN",        "TSN",          "ice_month", "all", "mean", "none", 2 # snow layer temperature
"ice_model", "T1",         "T1",           "ice_month", "all", "mean", "none", 2 # ice layer 1 temperature
"ice_model", "T2",         "T2",           "ice_month", "all", "mean", "none", 2 # ice layer 2 temperature
"ice_model", "T3",         "T3",           "ice_month", "all", "mean", "none", 2 # ice layer 3 temperature
"ice_model", "T4",         "T4",           "ice_month", "all", "mean", "none", 2 # ice layer 4 temperature
"ice_model", "XPRT",       "XPRT",         "ice_month", "all", "mean", "none", 2 # frozen water transport convergence
"ice_model", "siu",        "siu",          "ice_month", "all", "mean", "none", 2 # ice velocity - x component
"ice_model", "siv",        "siv",          "ice_month", "all", "mean", "none", 2 # ice velocity - y component
"ice_model", "sispeed",    "sispeed",      "ice_month", "all", "mean", "none", 2 # ice speed
"ice_model", "STRENGTH_hf","STRENGTH_hf",  "ice_month", "all", "mean", "none", 2 # ice strength
"ice_model", "sitimefrac", "sitimefrac",   "ice_month", "all", "mean", "none", 2 # time fraction of ice cover
"ice_model", "sitemptop",  "sitemptop",    "ice_month", "all", "mean", "none", 2 # surface temperature
"ice_model", "siconc",     "siconc",       "ice_month", "all", "mean", "none", 2 # ice concentration
"ice_model", "sisnconc",   "sisnconc",     "ice_month", "all", "mean", "none", 2 # snow concentration
"ice_model", "simass",     "simass",       "ice_month", "all", "mean", "none", 2 # ice mass
"ice_model", "sisnmass",   "sisnmass",     "ice_month", "all", "mean", "none", 2 # snow mass
"ice_model", "sisnthick",  "sisnthick",    "ice_month", "all", "mean", "none", 2 # snow thickness
"ice_model", "sithick",    "sithick",      "ice_month", "all", "mean", "none", 2 # ice thickness
"ice_model", "sivol",      "sivol",        "ice_month", "all", "mean", "none", 2 # ice volume
"ice_model", "MIB",        "MIB",          "ice_month", "all", "mean", "none", 2 # ice + snow + bergs mass
"ocean_cobalt_neus", 1, "days",  1, "days", "time"
# 2D
"generic_cobalt", "o2os",           "o2os",                 "ocean_cobalt_neus", "all", "mean", "-76.47 -64.48 34.89 45.78 0 400",2
"generic_cobalt", "o2satos",        "o2satos",              "ocean_cobalt_neus", "all", "mean", "-76.47 -64.48 34.89 45.78 0 400",2
"generic_cobalt", "no3os",          "no3os",                "ocean_cobalt_neus", "all", "mean", "-76.47 -64.48 34.89 45.78 0 400",2
"generic_cobalt", "nh4os",          "nh4os",                "ocean_cobalt_neus", "all", "mean", "-76.47 -64.48 34.89 45.78 0 400",2
"generic_cobalt", "po4os",          "po4os",                "ocean_cobalt_neus", "all", "mean", "-76.47 -64.48 34.89 45.78 0 400",2
"generic_cobalt", "dfeos",          "dfeos",                "ocean_cobalt_neus", "all", "mean", "-76.47 -64.48 34.89 45.78 0 400",2
"generic_cobalt", "sios",           "sios",                 "ocean_cobalt_neus", "all", "mean", "-76.47 -64.48 34.89 45.78 0 400",2
"generic_cobalt", "chlos",          "chlos",                "ocean_cobalt_neus", "all", "mean", "-76.47 -64.48 34.89 45.78 0 400",2
"generic_cobalt", "chldiatos",      "chldiatos",            "ocean_cobalt_neus", "all", "mean", "-76.47 -64.48 34.89 45.78 0 400",2
"generic_cobalt", "chldiazos",      "chldiazos",            "ocean_cobalt_neus", "all", "mean", "-76.47 -64.48 34.89 45.78 0 400",2
"generic_cobalt", "chlpicoos",      "chlpicoos",            "ocean_cobalt_neus", "all", "mean", "-76.47 -64.48 34.89 45.78 0 400",2
"generic_cobalt", "chlmiscos",      "chlmiscos",            "ocean_cobalt_neus", "all", "mean", "-76.47 -64.48 34.89 45.78 0 400",2
"generic_cobalt", "ponos",          "ponos",                "ocean_cobalt_neus", "all", "mean", "-76.47 -64.48 34.89 45.78 0 400",2
"generic_cobalt", "popos",          "popos",                "ocean_cobalt_neus", "all", "mean", "-76.47 -64.48 34.89 45.78 0 400",2
"generic_cobalt", "bfeos",          "bfeos",                "ocean_cobalt_neus", "all", "mean", "-76.47 -64.48 34.89 45.78 0 400",2
"generic_cobalt", "bsios",          "bsios",                "ocean_cobalt_neus", "all", "mean", "-76.47 -64.48 34.89 45.78 0 400",2
"generic_cobalt", "phynos",         "phynos",               "ocean_cobalt_neus", "all", "mean", "-76.47 -64.48 34.89 45.78 0 400",2
"generic_cobalt", "phypos",         "phypos",               "ocean_cobalt_neus", "all", "mean", "-76.47 -64.48 34.89 45.78 0 400",2
"generic_cobalt", "phyfeos",        "phyfeos",              "ocean_cobalt_neus", "all", "mean", "-76.47 -64.48 34.89 45.78 0 400",2
"generic_cobalt", "physios",        "physios",              "ocean_cobalt_neus", "all", "mean", "-76.47 -64.48 34.89 45.78 0 400",2
"generic_cobalt", "co3os",          "co3os",                "ocean_cobalt_neus", "all", "mean", "-76.47 -64.48 34.89 45.78 0 400",2
"generic_cobalt", "phos",           "phos",                 "ocean_cobalt_neus", "all", "mean", "-76.47 -64.48 34.89 45.78 0 400",2
"generic_cobalt", "dissocos",       "dissocos",             "ocean_cobalt_neus", "all", "mean", "-76.47 -64.48 34.89 45.78 0 400",2
"generic_cobalt", "phycos",         "phycos",               "ocean_cobalt_neus", "all", "mean", "-76.47 -64.48 34.89 45.78 0 400",2
"generic_cobalt", "zoocos",         "zoocos",               "ocean_cobalt_neus", "all", "mean", "-76.47 -64.48 34.89 45.78 0 400",2
"generic_cobalt", "baccos",         "baccos",               "ocean_cobalt_neus", "all", "mean", "-76.47 -64.48 34.89 45.78 0 400",2
"generic_cobalt", "detocos",        "detocos",              "ocean_cobalt_neus", "all", "mean", "-76.47 -64.48 34.89 45.78 0 400",2
"generic_cobalt", "calcos",         "calcos",               "ocean_cobalt_neus", "all", "mean", "-76.47 -64.48 34.89 45.78 0 400",2
"generic_cobalt", "aragos",         "aragos",               "ocean_cobalt_neus", "all", "mean", "-76.47 -64.48 34.89 45.78 0 400",2
"generic_cobalt", "phydiatos",      "phydiatos",            "ocean_cobalt_neus", "all", "mean", "-76.47 -64.48 34.89 45.78 0 400",2
"generic_cobalt", "phydiazos",      "phydiazos",            "ocean_cobalt_neus", "all", "mean", "-76.47 -64.48 34.89 45.78 0 400",2
"generic_cobalt", "phypicoos",      "phypicoos",            "ocean_cobalt_neus", "all", "mean", "-76.47 -64.48 34.89 45.78 0 400",2
"generic_cobalt", "phymiscos",      "phymiscos",            "ocean_cobalt_neus", "all", "mean", "-76.47 -64.48 34.89 45.78 0 400",2
"generic_cobalt", "zmicroos",       "zmicroos",             "ocean_cobalt_neus", "all", "mean", "-76.47 -64.48 34.89 45.78 0 400",2
"generic_cobalt", "zmesoos",        "zmesoos",              "ocean_cobalt_neus", "all", "mean", "-76.47 -64.48 34.89 45.78 0 400",2
"generic_cobalt", "talkos",         "talkos",               "ocean_cobalt_neus", "all", "mean", "-76.47 -64.48 34.89 45.78 0 400",2
"generic_cobalt", "sfc_no3lim_lgp", "sfc_no3lim_lgp",       "ocean_cobalt_neus", "all", "mean", "-76.47 -64.48 34.89 45.78 0 400",2
"generic_cobalt", "sfc_no3lim_mdp", "sfc_no3lim_mdp",       "ocean_cobalt_neus", "all", "mean", "-76.47 -64.48 34.89 45.78 0 400",2
"generic_cobalt", "sfc_no3lim_smp", "sfc_no3lim_smp",       "ocean_cobalt_neus", "all", "mean", "-76.47 -64.48 34.89 45.78 0 400",2
"generic_cobalt", "sfc_irrlim_di",  "sfc_irrlim_di",        "ocean_cobalt_neus", "all", "mean", "-76.47 -64.48 34.89 45.78 0 400",2
"generic_cobalt", "sfc_irrlim_lgp", "sfc_irrlim_lgp",       "ocean_cobalt_neus", "all", "mean", "-76.47 -64.48 34.89 45.78 0 400",2
"generic_cobalt", "sfc_irrlim_mdp", "sfc_irrlim_mdp",       "ocean_cobalt_neus", "all", "mean", "-76.47 -64.48 34.89 45.78 0 400",2
"generic_cobalt", "sfc_irrlim_smp", "sfc_irrlim_smp",       "ocean_cobalt_neus", "all", "mean", "-76.47 -64.48 34.89 45.78 0 400",2
"generic_cobalt", "zsatarag",       "zsatarag",             "ocean_cobalt_neus", "all", "mean", "-76.47 -64.48 34.89 45.78 0 400",2
# 2D integrated
"generic_cobalt", "nsmp_100",       "nsmp_100",             "ocean_cobalt_neus", "all", "mean", "-76.47 -64.48 34.89 45.78 0 400",2
"generic_cobalt", "nmdp_100",       "nmdp_100",             "ocean_cobalt_neus", "all", "mean", "-76.47 -64.48 34.89 45.78 0 400",2
"generic_cobalt", "nlgp_100",       "nlgp_100",             "ocean_cobalt_neus", "all", "mean", "-76.47 -64.48 34.89 45.78 0 400",2
"generic_cobalt", "ndi_100",        "ndi_100",              "ocean_cobalt_neus", "all", "mean", "-76.47 -64.48 34.89 45.78 0 400",2
# 3D
"ocean_model",    "volcello",       "volcello",             "ocean_cobalt_neus", "all", "mean", "-76.47 -64.48 34.89 45.78 0 400",2
"generic_cobalt", "no3",            "no3",                  "ocean_cobalt_neus", "all", "mean", "-76.47 -64.48 34.89 45.78 0 400",2
"generic_cobalt", "po4",            "po4",                  "ocean_cobalt_neus", "all", "mean", "-76.47 -64.48 34.89 45.78 0 400",2
"generic_cobalt", "chl",            "chl",                  "ocean_cobalt_neus", "all", "mean", "-76.47 -64.48 34.89 45.78 0 400",2
"generic_cobalt", "o2",             "o2",                   "ocean_cobalt_neus", "all", "mean", "-76.47 -64.48 34.89 45.78 0 400",2
"generic_cobalt", "omega_arag",     "omega_arag",           "ocean_cobalt_neus", "all", "mean", "-76.47 -64.48 34.89 45.78 0 400",2
#"generic_cobalt", "pp",             "pp",                   "ocean_cobalt_neus", "all", "mean", "-76.47 -64.48 34.89 45.78 0 400",2
#"generic_cobalt", "expkT",          "expkT",                "ocean_cobalt_neus", "all", "mean", "-76.47 -64.48 34.89 45.78 0 400",2
"ocean_neus", 1, "days",  1, "days", "time"
# Note: diagnostic subsets must be combined after,
# and mppnccombine will fail if dimensions have different lengths
# (if some variables are on yh/xh and others are on yq/xq)
# 2D
"ocean_model", "MLD_003",   "MLD_003",   "ocean_neus", "all", "mean", "-76.47 -64.48 34.89 45.78 0 400",2
"ocean_model", "MLD_EN1",   "MLD_EN1",   "ocean_neus", "all", "mean", "-76.47 -64.48 34.89 45.78 0 400",2
"ocean_model", "ustar",     "ustar",     "ocean_neus", "all", "mean", "-76.47 -64.48 34.89 45.78 0 400",2
"ocean_model", "rsntds",    "rsntds",    "ocean_neus", "all", "mean", "-76.47 -64.48 34.89 45.78 0 400",2
"ocean_model", "tauuo",     "tauuo",     "ocean_neus", "all", "mean", "-76.47 -64.48 34.89 45.78 0 400",2
"ocean_model", "tauvo",     "tauvo",     "ocean_neus", "all", "mean", "-76.47 -64.48 34.89 45.78 0 400",2
# 3D
"ocean_model", "volcello",  "volcello",  "ocean_neus", "all", "mean", "-76.47 -64.48 34.89 45.78 0 400",2
"ocean_model", "rhopot0",   "rhopot0",   "ocean_neus", "all", "mean", "-76.47 -64.48 34.89 45.78 0 400",2
"ocean_model", "rhoinsitu", "rhoinsitu", "ocean_neus", "all", "mean", "-76.47 -64.48 34.89 45.78 0 400",2
"ocean_model", "thetao",    "thetao",    "ocean_neus", "all", "mean", "-76.47 -64.48 34.89 45.78 0 400",2
"ocean_model", "so",        "so",        "ocean_neus", "all", "mean", "-76.47 -64.48 34.89 45.78 0 400",2
"ocean_model", "rsdo",      "rsdo",      "ocean_neus", "all", "mean", "-76.47 -64.48 34.89 45.78 0 400",2
"ocean_cobalt_alk",          24, "hours",  1, "days", "time",
"generic_cobalt", "wc_vert_int_c",    "wc_vert_int_c",   "ocean_cobalt_alk", "all", "mean", "none", 2
"generic_cobalt", "wc_vert_int_dic",    "wc_vert_int_dic",   "ocean_cobalt_alk", "all", "mean", "none", 2
"generic_cobalt", "wc_vert_int_doc",    "wc_vert_int_doc",   "ocean_cobalt_alk", "all", "mean", "none", 2
"generic_cobalt", "wc_vert_int_alk",    "wc_vert_int_alk",   "ocean_cobalt_alk", "all", "mean", "none", 2
"generic_cobalt", "intpp",    "intpp",   "ocean_cobalt_alk", "all", "mean", "none", 2
"generic_cobalt", "fntot_100",    "fntot_100",   "ocean_cobalt_alk", "all", "mean", "none", 2
"generic_cobalt", "eparag100",    "eparag100",   "ocean_cobalt_alk", "all", "mean", "none", 2
"generic_cobalt", "epcalc100",    "epcalc100",   "ocean_cobalt_alk", "all", "mean", "none", 2
"generic_cobalt", "intparag",    "intparag",   "ocean_cobalt_alk", "all", "mean", "none", 2
"generic_cobalt", "intpcalcite",    "intpcalcite",   "ocean_cobalt_alk", "all", "mean", "none", 2
"generic_cobalt", "dic_stf_gas",    "dic_stf_gas",   "ocean_cobalt_alk", "all", "mean", "none", 2
"generic_cobalt", "dic_csurf",    "dic_csurf",   "ocean_cobalt_alk", "all", "mean", "none", 2
"generic_cobalt", "dic_deltap",    "dic_deltap",   "ocean_cobalt_alk", "all", "mean", "none", 2
"generic_cobalt", "runoff_flux_alk",    "runoff_flux_alk",   "ocean_cobalt_alk", "all", "mean", "none", 2
"generic_cobalt", "runoff_flux_dic",    "runoff_flux_dic",   "ocean_cobalt_alk", "all", "mean", "none", 2
"generic_cobalt", "runoff_flux_ldon",    "runoff_flux_ldon",   "ocean_cobalt_alk", "all", "mean", "none", 2
"generic_cobalt", "runoff_flux_sldon",    "runoff_flux_sldon",   "ocean_cobalt_alk", "all", "mean", "none", 2
"generic_cobalt", "runoff_flux_srdon",    "runoff_flux_srdon",   "ocean_cobalt_alk", "all", "mean", "none", 2
"ocean_nefsc_daily", 1, "days",  1, "days", "time"
# 3D
"ocean_model", "volcello", "volcello", "ocean_nefsc_daily", "all", "mean", "-78.0 -62.0 34.0 47.0 0 400", 2
"ocean_model", "so",       "so",       "ocean_nefsc_daily", "all", "mean", "-78.0 -62.0 34.0 47.0 0 400", 2
"ocean_model", "thetao",   "thetao",   "ocean_nefsc_daily", "all", "mean", "-78.0 -62.0 34.0 47.0 0 400", 2
# 2D
"ocean_model", "MLD_003",  "MLD_003",  "ocean_nefsc_daily", "all", "mean", "-78.0 -62.0 34.0 47.0 0 400", 2
"ocean_model", "MLD_EN1",  "MLD_EN1",  "ocean_nefsc_daily", "all", "mean", "-78.0 -62.0 34.0 47.0 0 400", 2
"ocean_model", "nbact_100","nbact_100","ocean_nefsc_daily", "all", "mean", "-78.0 -62.0 34.0 47.0 0 400", 2
"ocean_model", "ndet_100", "ndet_100", "ocean_nefsc_daily", "all", "mean", "-78.0 -62.0 34.0 47.0 0 400", 2
"ocean_model", "ndi_100",  "ndi_100",  "ocean_nefsc_daily", "all", "mean", "-78.0 -62.0 34.0 47.0 0 400", 2
"ocean_model", "nlgp_100", "nlgp_100", "ocean_nefsc_daily", "all", "mean", "-78.0 -62.0 34.0 47.0 0 400", 2
"ocean_model", "nlgz_100", "nlgz_100", "ocean_nefsc_daily", "all", "mean", "-78.0 -62.0 34.0 47.0 0 400", 2
"ocean_model", "nmdp_100", "nmdp_100", "ocean_nefsc_daily", "all", "mean", "-78.0 -62.0 34.0 47.0 0 400", 2
"ocean_model", "nmdz_100", "nmdz_100", "ocean_nefsc_daily", "all", "mean", "-78.0 -62.0 34.0 47.0 0 400", 2
"ocean_model", "nsmp_100", "nsmp_100", "ocean_nefsc_daily", "all", "mean", "-78.0 -62.0 34.0 47.0 0 400", 2
"ocean_model", "nsmz_100", "nsmz_100", "ocean_nefsc_daily", "all", "mean", "-78.0 -62.0 34.0 47.0 0 400", 2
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
###.................................................
# This part sets the files used for boundary conditions for each COBALT tracer
# as well as any modification to the reservoir length scales
# (the inverse length scale is multiplied by lfac to obtain the final inverse length scale).
"namelists","ocean_mod","generic_COBALT"
enforce_src_info = f
alk_obc_src_file_name = esper_glorys_v20250305.nc
alk_obc_lfac_in = 0.03
alk_obc_lfac_out = 1.0
cadet_arag_obc_src_file_name = bgc_cobalt.nc
cadet_arag_obc_lfac_in = 0.03
cadet_ararg_obc_lfac_out = 1.0
cadet_calc_obc_src_file_name = bgc_cobalt.nc
cadet_calc_obc_lfac_in = 0.03
cadet_calc_obc_lfac_out = 1.0
dic_obc_src_file_name = esper_glorys_v20250305.nc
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
/
EOF

#FRE table(field_table.yaml)
cat >> data_table <<EOF
"ATM", "p_surf",             "msl",    "INPUT/ERA5_msl_${fyear}_padded.nc",         "bilinear",  1.0
"ATM", "p_bot",              "msl",    "INPUT/ERA5_msl_${fyear}_padded.nc",         "bilinear",  1.0
"ATM", "t_bot",              "t2m",    "INPUT/ERA5_t2m_${fyear}_padded.nc",         "bilinear",  1.0
# Specific humidity is required as the humidity variable
"ATM", "sphum_bot",          "sphum",  "INPUT/ERA5_sphum_${fyear}_padded.nc",        "bilinear",  1.0
"ATM", "u_bot",              "u10",    "INPUT/ERA5_u10_${fyear}_padded.nc",          "bicubic",   1.0
"ATM", "v_bot",              "v10",    "INPUT/ERA5_v10_${fyear}_padded.nc",          "bicubic",   1.0
"ATM", "z_bot",              "",       "",                           "bilinear", 10.0
"ATM", "gust",               "",       "",                           "bilinear",  1.0e-4
# Mole fraction of oxygen in atmosphere
"ATM", "o2_flux_pcair_atm",  "",       "",                           "none",      0.214
# Mole fraction of CO2 in atmosphere
"ATM", "co2_flux_pcair_atm", "mole_fraction_of_carbon_dioxide_in_air", "INPUT/mole_fraction_of_co2_extended_ssp245.nc", "bilinear", 1.0e-06
"ATM", "co2_bot",            "mole_fraction_of_carbon_dioxide_in_air", "INPUT/mole_fraction_of_co2_extended_ssp245.nc", "bilinear", 1.0e-06
"ATM", "co2_dvmr_restore",   "mole_fraction_of_carbon_dioxide_in_air", "INPUT/mole_fraction_of_co2_extended_ssp245.nc", "bilinear", 1.0e-06
#
# Below, scaling factors in the last column include both
# units conversion (radiation: J m-2 -> W m-2, precipitation: m -> kg m-2 s-1 == mm s-1)
# and division of shortwave radiation (57% visible, 43% near IR, both half direct and half diffuse).
# Longwave radiation
"ICE", "lw_flux_dn"        , "strd",   "INPUT/ERA5_strd_${fyear}_padded.nc",         "bilinear", 2.77778e-4
# Direct visible
"ICE", "sw_flux_vis_dir_dn", "ssrd",   "INPUT/ERA5_ssrd_${fyear}_padded.nc",         "bilinear",  7.9167e-5
# Diffuse visible
"ICE", "sw_flux_vis_dif_dn", "ssrd",   "INPUT/ERA5_ssrd_${fyear}_padded.nc",         "bilinear",  7.9167e-5
# Direct near-infrared
"ICE", "sw_flux_nir_dir_dn", "ssrd",   "INPUT/ERA5_ssrd_${fyear}_padded.nc",         "bilinear",  5.9722e-5
# Diffuse near-infrared
"ICE", "sw_flux_nir_dif_dn", "ssrd",   "INPUT/ERA5_ssrd_${fyear}_padded.nc",         "bilinear",  5.9722e-5
"ICE", "lprec",              "lp",     "INPUT/ERA5_lp_${fyear}_padded.nc",           "bilinear", 0.277777778
"ICE", "fprec",              "sf",     "INPUT/ERA5_sf_${fyear}_padded.nc",           "bilinear", 0.277777778
# Interpolation is none for runoff because the data is already on the model tracer grid.
"ICE", "runoff",             "runoff", "INPUT/glofas_runoff_${fyear}.nc",            "none",      1.0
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
# Concentrations of various BGC tracers in river runoff (already on model grid)
"OCN", "runoff_no3_flux_ice_ocn",   "NO3_CONC",     "./INPUT/RiverNutrients_Integrated_NWA12_GLOFAS_RC4US1990to2022_2023_04_v2.nc", "none",      1.0e-3
"OCN", "runoff_ldon_flux_ice_ocn",  "LDON_CONC",    "./INPUT/RiverNutrients_Integrated_NWA12_GLOFAS_RC4US1990to2022_2023_04_v2.nc", "none",      1.0e-3
"OCN", "runoff_sldon_flux_ice_ocn", "SLDON_CONC",   "./INPUT/RiverNutrients_Integrated_NWA12_GLOFAS_RC4US1990to2022_2023_04_v2.nc", "none",      1.0e-3
"OCN", "runoff_srdon_flux_ice_ocn", "SRDON_CONC",   "./INPUT/RiverNutrients_Integrated_NWA12_GLOFAS_RC4US1990to2022_2023_04_v2.nc", "none",      1.0e-3
"OCN", "runoff_ndet_flux_ice_ocn",  "NDET_CONC",    "./INPUT/RiverNutrients_Integrated_NWA12_GLOFAS_RC4US1990to2022_2023_04_v2.nc", "none",      1.0e-3
"OCN", "runoff_po4_flux_ice_ocn",   "PO4_CONC",     "./INPUT/RiverNutrients_Integrated_NWA12_GLOFAS_RC4US1990to2022_2023_04_v2.nc", "none",      1.0e-3
"OCN", "runoff_ldop_flux_ice_ocn",  "LDOP_CONC",    "./INPUT/RiverNutrients_Integrated_NWA12_GLOFAS_RC4US1990to2022_2023_04_v2.nc", "none",      1.0e-3
"OCN", "runoff_sldop_flux_ice_ocn", "SLDOP_CONC",   "./INPUT/RiverNutrients_Integrated_NWA12_GLOFAS_RC4US1990to2022_2023_04_v2.nc", "none",      1.0e-3
"OCN", "runoff_srdop_flux_ice_ocn", "SRDOP_CONC",   "./INPUT/RiverNutrients_Integrated_NWA12_GLOFAS_RC4US1990to2022_2023_04_v2.nc", "none",      1.0e-3
"OCN", "runoff_pdet_flux_ice_ocn",  "PDET_CONC",    "./INPUT/RiverNutrients_Integrated_NWA12_GLOFAS_RC4US1990to2022_2023_04_v2.nc", "none",      1.0e-3
"OCN", "runoff_fed_flux_ice_ocn",   "FED_CONC",     "./INPUT/RiverNutrients_Integrated_NWA12_GLOFAS_RC4US1990to2022_2023_04_v2.nc", "none",      1.0e-3
"OCN", "runoff_alk_flux_ice_ocn",   "ALK_CONC",     "./INPUT/RiverNutrients_Integrated_NWA12_GLOFAS_RC4US1990to2022_2023_04_v2.nc", "none",      1.0e-3
"OCN", "runoff_dic_flux_ice_ocn",   "DIC_CONC",     "./INPUT/RiverNutrients_Integrated_NWA12_GLOFAS_RC4US1990to2022_2023_04_v2.nc", "none",      1.0e-3
"OCN", "runoff_nh4_flux_ice_ocn",   "NH4_CONC",     "./INPUT/RiverNutrients_Integrated_NWA12_GLOFAS_RC4US1990to2022_2023_04_v2.nc", "none",      1.0e-3
"OCN", "runoff_fedet_flux_ice_ocn", "FEDET_CONC",   "./INPUT/RiverNutrients_Integrated_NWA12_GLOFAS_RC4US1990to2022_2023_04_v2.nc", "none",      1.0e-3
"OCN", "runoff_o2_flux_ice_ocn",    "O2_CONC",      "./INPUT/RiverNutrients_Integrated_NWA12_GLOFAS_RC4US1990to2022_2023_04_v2.nc", "none",      1.0e-3
"OCN", "runoff_sio4_flux_ice_ocn",  "SI_CONC",      "./INPUT/RiverNutrients_Integrated_NWA12_GLOFAS_RC4US1990to2022_2023_04_v2.nc", "none",      1.0e-3
"OCN", "runoff_lith_flux_ice_ocn",  "",             "",                                                                             "none",     13.0e-3
# Deposition of various BGC tracers to ocean
"OCN", "dry_dep_fed_flux_ice_ocn",  "dryfe",        "./INPUT/esm4_dryfe_climo_1993-2014.nc",                                 "bilinear",     -1.0
"OCN", "wet_dep_fed_flux_ice_ocn",  "wetfe",        "./INPUT/esm4_wetfe_climo_1993-2014.nc",                                 "bilinear",     -1.0
"OCN", "dry_dep_lith_flux_ice_ocn", "drydust",      "./INPUT/esm4_drydust_climo_1993-2014.nc",                               "bilinear",     -1.0
"OCN", "wet_dep_lith_flux_ice_ocn", "wetdust",      "./INPUT/esm4_wetdust_climo_1993-2014.nc",                               "bilinear",     -1.0
"OCN", "dry_dep_po4_flux_ice_ocn",  "drydust",      "./INPUT/esm4_drydust_climo_1993-2014.nc",                               "bilinear",     -4.0e-6
"OCN", "wet_dep_no3_flux_ice_ocn",  "wetnoy",       "./INPUT/esm4_wetnoy_climo_1993-2014.nc",                                "bilinear",     -1.0
"OCN", "dry_dep_no3_flux_ice_ocn",  "drynoy",       "./INPUT/esm4_drynoy_climo_1993-2014.nc",                                "bilinear",     -1.0
"OCN", "wet_dep_nh4_flux_ice_ocn",  "wetnh4",       "./INPUT/esm4_wetnh4_climo_1993-2014.nc",                                "bilinear",     -1.0
"OCN", "dry_dep_nh4_flux_ice_ocn",  "drynh4",       "./INPUT/esm4_drynh4_climo_1993-2014.nc",                                "bilinear",     -1.0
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
        netcdf_default_format = 'netcdf4'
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
        debug = .false.
        imbalance_tolerance = 1.0e-8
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
        max_fields = 400
/

 &xgrid_nml
        make_exchange_reproduce = .true.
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


          
set restart_flag = 'r'
#Because of a technical issue FRE does not delete old uncombined restarts before copying the new ones for the next segment
#The INPUT/ ends up with inconsistent restart files which at best cause the model to crash right away.
if(-e $work/INPUT/MOM.res.nc.0000 ) \rm -rf $work/INPUT/MOM.res*.nc
         
      
         
ln -s $work/INPUT/ocean_topog.nc $work/INPUT/topog.nc

touch $work/INPUT/MOM_override
touch $work/INPUT/SIS_override
touch $work/INPUT/MOM_layout
touch $work/INPUT/SIS_layout
touch $work/INPUT/COBALT_input
touch $work/INPUT/COBALT_override

# Record the job stdout location for later use timings database
cat >> /ncrc/home2/Andrew.C.Ross/frejobs_stdout <<EOF_frejobs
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

truncate -s 0 $work/INPUT/COBALT_input
cat > $work/INPUT/COBALT_input << COBALT_INPUT_EOF
! Put the contents of your COBALT_input file here
do_case2_mod = True		   
z_burial = 20.0
z_denit = 20.0
scale_burial = 1.0   
frac_mu_stress_Sm = 0.4
frac_mu_stress_Md = 0.4
frac_mu_stress_Lg = 0.4
frac_mu_stress_Di = 0.4
COBALT_INPUT_EOF

# When starting a new run from a repeating year restart tar file,
# delete coupler.res so the time from the restart isn't used.
if ($currentSeg == 1) then
  if (-e $work/INPUT/coupler.res) then
    rm -rf $work/INPUT/coupler.res
  endif
  module load nco
  foreach file ($work/INPUT/ocean_cobalt_airsea_flux.res*)
    chmod u+w $file
    ncatted -O -a checksum,,d,, $file
  end
endif
       
      
         
truncate -s 0 $work/INPUT/MOM_override
cat > $work/INPUT/MOM_override << MOM_OVERRIDE_EOF
#override USE_generic_tracer = True
#override TIDE_NODAL_REF_DATE = ${fyear},7,2
DT_OBC_SEG_UPDATE_OBGC = 1800
#override CHL_FROM_FILE = False
#override VISC_REM_BUG = False
#override VISC_REM_TIMESTEP_BUG = False
#override VISC_REM_BT_WEIGHT_BUG = False
#override EPBL_MLD_ITER_BUG = False
#override RHO_PGF_REF_BUG = False    
MOM_OVERRIDE_EOF
         
      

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
         git -C /gpfs/f6/ira-cefi/scratch/Andrew.C.Ross/fre/NWA/2025_04/FMS2_MOM6_SIS2_COBALT_compile_symm/src/mom6 submodule status --recursive > metadata.out/git_submodule_status
         # Archive a copy of the xml used to run the model and the run script (fre sets these)
         cp $rtsxml metadata.out/
         cp $scriptName metadata.out/runscript.csh
         # When the ocean uses a mask_table the ocean_static.nc file produced by the model run has holes in coordinates (geolon,geolat)
         # This causes problems for ferret and python tools for analysis.
         # Copy a non-masked version of ocean_static.nc to be saved as a history file to be used by the analysis scripts.
         cp $work/INPUT/ocean_static_no_mask_table.nc $work/ocean_static.nc
      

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
