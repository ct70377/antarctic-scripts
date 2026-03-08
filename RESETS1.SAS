/*
####Script: resets1.sas
####Type: SAS
####Date: Dec 1996
####Author: Claire Swanson
####Notes: Reads in acoustic reset times data and navigation data, and creates a file
####combining both datasets. The script is run by the C-shell script resets.csh
*/
/*#################Read in acoustic reset times data file################*/
data resdata;
   infile RESFILE delimiter=' '':''/';
    input year $ 1-2 month $ 3-4 day $ 5-6 hour $ 8-9 minute $ 10-11 second $ 12-13;
options nodate nonumber pagesize=32767;
A=MDY (month, day, year);
DtTm=DHMS (A, hour, minute, second);
Date=DATEPART (DtTm);
Time=TIMEPART (DtTm);
run;
/*################Read in navigation file######################*/
/*data nav;
  filename navs pipe 'cat ${NAVFILE}';
   infile navs delimiter=' '':';
      length Yr $ 2 Dy $ 3 Hr $ 2 Mn $ 2 Sc $ 2;
   input Yr $ Dy $ Hr $ Mn $ Sc $ lat slat lon slon;
        if slat<50 then lat=.;
        if slon<50 then lon=.;
A=Yr||Dy;
B=DATEJUL (A);
DtTm=DHMS (B, Hr, Mn, Sc);
drop Yr Dy Hr Mn Sc slat slon A B;
format DtTm datetime16.;*/
/*##############Fill in nav gaps##############################*/
/*proc expand data=nav
     out=work.navint
     from=second;
     id DTTM;
     convert
     LAT=LAT
     LON=LON
     / method=SPLINE
     observed=( BEGINNING , BEGINNING );*/
/*##############Read in glonass file##########################*/
/*data glo;
  filename glos pipe 'cat ${GLOFILE}';
   infile glos delimiter=' '':';
      length Yr $2 Dy $ 3 Hr $ 2 Mn $ 2 Sc $ 2;
   input Yr $ Dy $ Hr $ Mn $ Sc $ utc sutc type stype svc ssvc lat slat lon slon alt salt cmg scmg
vvel svvel pdop spdop hdop shdop vdop svdop tdop stdop;
     if lat=0 then lat=.;
     if lon=0 then lon=.;
     if slat<50 then lat=.;
     if slon<50 then lon=.;
A=Yr||Dy;
B=DATEJUL (A);
DtTm=DHMS (B, Hr, Mn, Sc);
drop Yr Dy Hr Mn Sc slat slon A B utc sutc type stype svc ssvc alt salt cmg scmg vvel svvel pdop
spdop hdop shdop vdop svdop tdop stdop;*/
/*#############Fill in glonass gaps###################################*/
/*proc expand data=glo
     out=work.gloint
     from=second;
     id DTTM;
     convert
     LAT=LAT
     LON=LON
     / method=SPLINE
     observed=( BEGINNING , BEGINNING );*/
/*################Read in bestnav file######################*/
data bsn;
  filename bsns pipe 'cat ${BSNFILE} | gunzip -c';
   infile bsns delimiter=' '':';
      length Yr $ 2 Dy $ 3 Hr $ 2 Mn $ 2 Sc $ 2;
   input Yr $ Dy $ Hr $ Mn $ Sc $ lat slat lon slon vn svn ve sve cmg scmg smg ssmg dist sdist
hdg shdg;
        if slat<50 then lat=.;
        if slon<50 then lon=.;
A=Yr||Dy;
B=DATEJUL (A);
DtTm=DHMS (B, Hr, Mn, Sc);
drop Yr Dy Hr Mn Sc slat slon A B vn svn ve sve cmg scmg smg ssmg dist sdist hdg shdg;
format DtTm datetime16.;
/*##############Fill in nav gaps##############################*/
proc expand data=bsn
     out=work.bsnint
     from=second;
     id DTTM;
     convert
     LAT=LAT
     LON=LON
     / method=SPLINE
     observed=( BEGINNING , BEGINNING );
/*############Print matching record from bne and instrument data files####*/
proc sql;
   create table summary as
     select
       resdata.dttm,
       resdata.date,
       resdata.time,
       bsnint.lat,
       bsnint.lon
     from work.bsnint, work.resdata
     where bsnint.dttm eq resdata.dttm;
proc print data=summary;
format DtTm datetime16.;
format date YYMMDD.;
format time TIME.;
drop DtTm;
run;




