/*
####Script: resets.sas
####Type: SAS
####Date: Dec 1996
####Author: Claire Swanson
####Notes: Script reads in reset times file from the acoustics group. The script is run by the 
####C-shell script resets.csh
*/
data resdata;
   infile RESFILE delimiter=' '':''/';
    input year $ 1-2 month $ 3-4 day $ 5-6 hour $ 8-9 minute $ 10-11 second $ 12-13;
options nodate nonumber pagesize=32767;
A=MDY (month, day, year);
DtTm=DHMS (A, hour, minute, second);
format A JULIAN.;
proc print data=resdata;
run;
