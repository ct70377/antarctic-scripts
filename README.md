# Antarctic Pelagic Ecosystem Survey Scripts

Shell scripts and data processing tools written for Antarctic research cruise data management aboard the **RRS James Clark Ross**, British Antarctic Survey (BAS), 1996–1997.

## Author

**Claire Tancell** (née Swanson)

Claire is Principal Advisor at [Verna Earth Solutions](https://verna.earth), a nature tech company, where she works on ecology, policy, product development and data insights. She was among the first women to go to sea with the British Antarctic Survey. She participated in cruises **JR06** and **JR11**, and managed data for **JR17**. In this role she was responsible for the daily data management pipeline for the ship's scientific instrument systems.

## Background

These scripts were written as part of the **BAS Pelagic Ecosystem Survey programme**, which studied Antarctic krill and the wider Southern Ocean ecosystem aboard the RRS James Clark Ross. The ship logged continuous data from a suite of scientific instruments including GPS navigation systems, acoustic Doppler current profilers (ADCP), echosounders, and oceanographic sensors.

This disk was prepared in 1997 as a **handover package** when Claire left the programme. The scripts are documented for future data managers and reference upcoming cruises JR25, JR26, and JR28.

## DataSearch

Alongside these cruise scripts, Claire designed and built **DataSearch** — one of the first scientific data access intranets at BAS, providing data discovery and access both at the Headquarters in Cambridge and onboard the vessel. The more extensive scripts underpinning DataSearch are unfortunately lost, making the scripts preserved here a rare surviving record of this work.

## Scripts

### `RAWDATA.CSH`
A C-shell script for **daily data management** aboard the RRS James Clark Ross. Run retrospectively each day, it extracted a full 24-hour record from the ship's Research Vessel Services (RVS) system for every logged instrument, including:

- GPS (Ashtech and Trimble)
- Glonass
- Gyrocompass
- Anemometer
- Heave/pitch/roll sensors (TSS)
- Doppler log and electromagnetic log
- ADCP (Acoustic Doppler Current Profiler)
- EA500 echosounder
- Oceanlogger (temperature, salinity, fluorescence, PAR, humidity, pressure)
- Bestnav (combined best-estimate navigation)

Output files were saved to an organised directory archive and compressed. The script then called `resets.csh` to process acoustic data for the krill team.

### `RESETS.CSH`
A C-shell script (originally written December 1996 as "ploop") that **geolocates acoustic reset events** from krill surveys. For each reset times file, it:

1. Converts dates to Julian days (via `resets.sas`)
2. Locates the corresponding bestnav GPS files for those days
3. Interpolates missing GPS records and matches position to each reset time (via `resets1.sas`)
4. Outputs a clean file of reset times with latitude and longitude

### `RESETS.AWK`
A short `nawk` script that extracts the list of unique Julian days from an intermediate file, used by `resets.csh` to identify which navigation files to retrieve.

### `RESETS.SAS` and `RESETS1.SAS`
SAS statistical analysis scripts that handle date conversion and GPS interpolation for the acoustic reset geolocation pipeline.

### `RAWDATA.WPD`
A WordPerfect document, likely documentation associated with the data management system.

## Historical Note

These scripts represent scientific computing infrastructure from a period before modern data management frameworks. Written in C-shell, `nawk`, and SAS on UNIX workstations, they formed part of a real operational pipeline processing data from one of the world's most active Antarctic research vessels. They are preserved here as a record of that work.

---

*Uploaded to GitHub 2026 — nearly 30 years after they were written.*
