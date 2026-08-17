/* Adapted from UPdated.sas (lines 76-101): the repo's own %totobs macro
 * (uses OPEN/ATTRN/CLOSE to report row counts without a full data pass),
 * a missing-value count via NMISS, and PROC FREQ / PROC FREQ ... table
 * Category /missing on the merged sales records.
 *
 * Original:
 *   %macro totobs(mydata);
 *       %let mydataID=%sysfunc(OPEN(&mydata.,IN));
 *       %let NOBS=%sysfunc(ATTRN(&mydataID,NOBS));
 *       %let RC=%sysfunc(CLOSE(&mydataID));
 *       &NOBS
 *   %mend;
 *   %put %totobs(k.MergedRecords);
 *   data k.missing_values; set k.MergedRecords (keep= _numeric_);
 *   cnt_missing_numeric = nmiss(of Price); run;
 *   proc freq data=k.MergedRecords; run;
 *   proc freq data=k.MergedRecords; table Category /missing; run;
 * Rewritten against a small inline sample of the repo's actual merged
 * sales rows (CustomerID, Category, Price, Quantity, Source), including
 * a couple of rows with a missing Price so /missing and NMISS have
 * something real to report, exactly as the source data contains gaps.
 */
data MergedRecords;
  length Category $2 Source $10;
  input CustomerID Category $ Price Quantity Source $;
  datalines;
7236714    B 79.99   9 WEB
24020034   C 49.99   6 IVR
6990246    F   .    18 WEB
10382729   E 569.95  2 REGULAR
1174637528 H 74.91   1 REGULAR
21497664   B   .     3 REGULAR
24342966   K 229.83  2 REGULAR
3692266    J 80.45   1 WEB
;
run;

/* the macro this repo wrote to report NOBS via OPEN/ATTRN/CLOSE */
%macro totobs(mydata);
    %let mydataID=%sysfunc(OPEN(&mydata.,IN));
    %let NOBS=%sysfunc(ATTRN(&mydataID,NOBS));
    %let RC=%sysfunc(CLOSE(&mydataID));
    &NOBS
%mend;
%put %totobs(MergedRecords);

/*MISSING VALUES*/
data missing_values;
set MergedRecords (keep= _numeric_);
cnt_missing_numeric = nmiss(of Price);
run;
proc print data=missing_values;
run;

proc freq data=MergedRecords;
run;

proc freq data=MergedRecords;
table Category /missing;
run;
