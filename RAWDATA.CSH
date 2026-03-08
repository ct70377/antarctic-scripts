#!/bin/csh
##############################################################################
####Script: rawdata.csh
####Type: C-shell
####Date: 3/10/97
####Author: Claire Swanson
####GENERAL NOTES
####This script (rawdata.csh) is a c-shell script intended for daily data management on the RRS
James Clark Ross. It must be run on a machine running the Research Vessel Services ABC
system. The script uses RVS commands to create ASCII text listing of data for an entire day from
midnight (00:00:00) to one second before the following midnight (23:59:59) GMT. It must
therefore be run retrospectively on the previous day's data and not on the current day. A separate
file is created for each day and for each instrument logged, and the files are named according to
the PES file naming conventions.
####EDITING THIS SCRIPT
####1) The "-" at the end of the RVS command for each instrument tells the RVS system to
output data for all the varaibles logged by that instrument, no matter how many there are or what
they are called. This means that there is no need edit this script if the variables logged by an
instrument change during or between cruises. 
####2) If there are any new instruments logging to the RVS system during JR25, JR26 and JR28
which do not appear below, another "listit" command must be added and the /data/pesto directory
structure extended. Follow the format of all the other listit commands and include an echo before
and after the listit just to check on the progress of the script as it is running. 
####3) The year part of the "listit" commands will need to be changed to 98 for JR28.
####4) The cruise directory to which each listit command is piped, must be set to the correct
cruise.
####BEFORE RUNNING daily_data.csh
####1) Make sure the /data/pesto area has been set up according to the directory structure
described in Figure 1.
####2) Do the edits described above to ensure that the script will work for this specific cruise.
####3) Make sure this script has executable permission.
####4) The last RVS stream to be listed is "bestnav". This stream combines data from all the
navigational instruments to give an acurate latitiude and longitude. Bestnav data are not logged
automatically but are derived once the days navigation data has been logged. Make sure that the
bestnav processing has been done for the day that you are processing. It may be that no-one will
take responsibility for doing bestnav processing during any one cruise and if this is the case,
delete the bestnav lines from this script.
############################################################################## 
####THE SCRIPT
####setup the rvs system
setup rvs
####prompt the user for the three digit day of year
echo -n "Enter Julian Day: "
set jday=$<
echo $jday
####Create an ASCII text file of data from the RVS system logged by the GPS Ashtech for the
relevant day.
echo "processing ashtech data....."
listit -s 97"$jday"000000 -e 97"$jday"235959 gps_ash - >
/data/pesto/JR25/RawDataArchive/NAV/ASH/25ash"$jday".pro
echo "done ashtech data."
####Ditto GPS Trimble
echo "processing trimble data....."
listit -s 97"$jday"000000 -e 97"$jday"235959 gps_trim - >
/data/pesto/JR25/RawDataArchive/NAV/GPS/25gps"$jday".pro
echo "done trimble data."
####Ditto Anemometer
echo "processing anemometer data....."
listit -h -s 97"$jday"000000 -e 97"$jday"235959 anemom - >
/data/pesto/JR25/RawDataArchive/ANE/25ane"$jday".pro
echo "done anemometer data."
####Ditto Heave, pitch, roll sensors
echo "processing tsshrp data....."
listit -h -s 97"$jday"000000 -e 97"$jday"235959 tsshrp - >
/data/pesto/JR25/RawDataArchive/TSS/25tss"$jday".pro
echo "done tsshrp data."
####Ditto Doppler log
echo "processing doppler log data....."
listit -h -s 97"$jday"000000 -e 97"$jday"235959 dop_log - >
/data/pesto/JR25/RawDataArchive/NAV/DOP/25dop"$jday".pro
echo "done doppler log data."
####Ditto Electromagnetic log
echo "processing em log data....."
listit -h -s 97"$jday"000000 -e 97"$jday"235959 em_log - >
/data/pesto/JR25/RawDataArchive/NAV/EML/25eml"$jday".pro
echo "done em log data."
####Ditto Glonass
echo "processing glonass data....."
listit -h -s 97"$jday"000000 -e 97"$jday"235959 gps_glos - >
/data/pesto/JR25/RawDataArchive/NAV/GLO/25glo"$jday".pro
echo "done glonass data."
####Ditto Oceanlogger
echo "processing oceanlogger data....."
listit -h -s 97"$jday"000000 -e 97"$jday"235959 oceanlog atemp mstemp sstemp hum par tir
fluor flow press cond tstemp > /data/pesto/JR25/RawDataArchive/OCE/25oce"$jday".pro
echo "done oceanlogger data."
####Ditto Gyro compass
echo "processing gyro compass data....."
listit -h -s 97"$jday"000000 -e 97"$jday"235959 gyro - >
/data/pesto/JR25/RawDataArchive/NAV/GYR/25gyr"$jday".pro
echo "done gyro compass data."
####Ditto Acoustic doppler current profiler
echo "processing ADCP data....."
listit -h -s 97"$jday"000000 -e 97"$jday"235959 adcp - >
/data/pesto/JR25/RawDataArchive/ADP/25adp"$jday".pro
echo "done ADCP data."
####Ditto EA500 echosounder
echo "processing EA500 data....."
listit -h -s 97"$jday"000000 -e 97"$jday"235959 sim500 - >
/data/pesto/JR25/RawDataArchive/ACOUSTICS/EA5/25ea5"$jday".pro
echo "done EA500 data."
####Ditto Bestnav (you may have to delete the following three lines if no-one is doing bestnav
processing daily)
echo "processing bestnav data....."
listit -h -s 97"$jday"000000 -e 97"$jday"235959 bestnav - >
/data/pesto/JR25/ProcessedData/NAV/BSN/25bsn"$jday".pro
echo "done bestnav data."
####Finished!
echo "done all RVS data for $jday"
####Compress all the files in the pesto data area recursively
echo "compressing all data in /data/pesto/JR25/ProcessedData"
gzip -r /data/pesto/JR25/ProcessedData/*
echo "compressing all data in /data/pesto/JR25/RawDataArchive"
gzip -r /data/pesto/JR25/RawDataArchive/*
echo "done compression"
####Then unzip the eventlog!
echo "unzipping eventlog"
gunzip /data/pesto/JR25/ProcessedData/EVENTLOG/*
echo "eventlog unzipped"
####The next lines carries out some data processing for the acoustics team. Delete if not
required.
~/exec/resets.csh
echo "done resests"







