###########################################################################
####Script: resets.csh
####Type: C-shell
####Date: 6/10/97
####Author: Claire Swanson
####Notes: This script is an updated version of "ploop" first written on Tues 24th Dec 1996
####It reads a file of acoustic reset time and produces an output file containing time with
####postition data and must be saved in the directory /users/mlsd/pesto/exec/. 
####It requires the SAS programs resets.sas and resets1.sas and the nawk
####script resets.awk in order to run. The reset times files must be in a directory mounted as
####/data/krilltimes with read and write permission for both pesto and the krill group. The pesto
####users area should be set up to contain the directory /users/mlsd/pesto/SAS containing the
####files resets.sas and resets1.sas and the directory /users/mlsd/pesto/awk/ containing the file
####resets.awk. The input files of reset times should be in the format yymmdd hhmmss.
##############################################################################

#!/bin/csh
####set the list of files to be processed to all the files in the directory /data/krilltimes
set reslist=`ls /data/krilltimes/*.claire_time`
####for each file in the directory, check if the processed file already exists
foreach resitem ($reslist)
  set resf=$resitem
  setenv RESFILE $resitem
  set resbase=`basename $resf .claire_time`
####if it doesn't exist.....
    if ( ! -e /data/krilltimes/$resbase".latlon" ) then
      ####Run SAS script to read in reset file and covert dates into Julian days for
      ####matching with dates in the GPS data file
      setup sas
      sas /users/mlsd/pesto/SAS/resets.sas -print /data/krilltimes/$resbase".1latlon" -log
/data/krilltimes/$resbase".1log"
      ####Set the shell variable $days to a list of Julain days covering the period on the reset times
file 
      set days = `nawk -f /users/mlsd/pesto/awk/resets.awk /data/krilltimes/$resbase".1latlon"`
      ####Search for BSN files covering the corresponding period (by searching filenames)
      set files = ""
      set bsnfile = "" 

      foreach day ($days)
         set files = `find /data/pesto/JR25/ProcessedData/NAV/BSN/ -name "25bsn$day.pro*"
-print`
           if ( ! -e /data/pesto/JR25/ProcessedData/NAV/BSN/25bsn$day.pro.gz ) then
              echo "The bestnav data haven't been done yet for day $day."
           endif
         set bsnfile = "$bsnfile $files"
      end
      ####Set the environment variable $BSNFILE to a list of the BSN files found
      setenv BSNFILE "$bsnfile"
      ####Run SAS script to read in resets file and GPS files listed in $NAVFILE, interpolate to
fill in
      ####missing GPS records and print records with matching times
      sas /users/mlsd/pesto/SAS/resets1.sas -print /data/krilltimes/$resbase".2latlon" -log
/data/krilltimes/$resbase".2log"
      ####Put the date field back into the same format as in the original resets file
      sed 's/://g; s/-//; s/-//' /data/krilltimes/$resbase".2latlon" | nawk '{ if ( NR > 4 ) {printf
("%s\t%06d\t%s\t%s\n", $3, $4, $5, $6) }}' >> /data/krilltimes/$resbase".temp"
      mv /data/krilltimes/$resbase".temp" /data/krilltimes/$resbase".latlon"
    endif
end
####tidy up
rm -f /data/krilltimes/*.1latlon /data/krilltimes/*.1log /data/krilltimes/*.2latlon
/data/krilltimes/*.2log
