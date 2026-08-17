/* Adapted from UPdated.sas (lines 109-123): PROC UNIVARIATE with a
 * HISTOGRAM statement on Price, then PROC FREQ + PROC SGPLOT VBAR on
 * Source - the repo's first univariate-analysis pass over
 * transaction_history before it moves on to Category.
 *
 * Original:
 *   PROC UNIVARIATE Data=k.transaction_history;
 *    VAR Price;
 *   TITLE2 " HISTOGRAM for Price in PROC UNIVARIATE";
 *   HISTOGRAM / NORMAL (COLOR=RED W=5) NROWS=2;
 *   RUN;
 *   proc freq data = k.MergedRecords; tables Source; run;
 *   PROC SGPLOT DATA=k.MergedRecords;
 *    VBAR Source / GROUP=Source DATALABEL FILL GROUPDISPLAY=Cluster;
 *   RUN;
 * Rewritten against an inline sample of the repo's actual
 * transaction_history rows (CustomerID, Price, Source) instead of the
 * two Windows-path CSV imports; PROC/statement options kept as written.
 */
data transaction_history;
  length Source $10;
  input CustomerID Price Source $;
  datalines;
19651652   54.50  WEB
35880574   41.50  REGULAR
24020034  129.99  IVR
35456540  699.99  WEB
1228511323 99.00  REGULAR
32035487   22.49  WEB
21084686   29.92  WEB
19651652   99.99  WEB
22481519   57.00  WEB
35456540  799.99  WEB
24020034   45.90  IVR
6990246    79.50  WEB
6990246    45.00  WEB
32645053   49.99  WEB
22894182   23.96  IVR
21516281  249.96  REGULAR
24415143   22.96  WEB
24020034   69.82  IVR
32262842   69.96  REGULAR
6990246    19.96  WEB
;
run;

/*UNIVARIATE ANALYSIS*/
/*PRICE*/
PROC UNIVARIATE Data=transaction_history;
 VAR Price;
TITLE2 " HISTOGRAM for Price in PROC UNIVARIATE";
HISTOGRAM / NORMAL (COLOR=RED W=5) NROWS=2;
RUN;

/*SOURCE*/
proc freq data = transaction_history;
tables Source;
run;

PROC SGPLOT DATA=transaction_history;
 VBAR Source / GROUP=Source
 DATALABEL
 FILL
 GROUPDISPLAY=Cluster;
RUN;
/*CONCLUSION : Top 3  sources Regular, Web, IVR*/
