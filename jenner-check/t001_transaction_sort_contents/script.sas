/* Adapted from UPdated.sas (lines 1-14): load the EC90 transaction
 * extract, inspect it with PROC PRINT / PROC CONTENTS, then PROC SORT
 * by CustomerID ahead of the merge step later in the pipeline.
 *
 * The original read the file with PROC IMPORT against a Windows path:
 *   libname k 'C:\Users\praka\OneDrive\Desktop\METRO\KRUTIKA_SAS_PROJECT\UPDATED';
 *   PROC IMPORT DATAFILE = 'C:\...\ec90 data.csv' out = k.transaction dbms=csv replace;
 * The runner here uploads only script text (no data files), so the same
 * rows from the repo's actual ec90 data.csv are inlined below via
 * DATALINES instead of PROC IMPORT — same columns (CustomerID, City,
 * Prov, OrderFirstTime, Source, Price, ItemCode, Category, Quantity),
 * same PROC PRINT / PROC CONTENTS / PROC SORT sequence as the original.
 */
data transaction;
  length OrderNumber $10 City $20 Prov $2 OrderFirstTime $1 Source $10 ItemCode $10 Category $4;
  input OrderNumber $ CustomerID City $ Prov $ OrderFirstTime $ Source $ Price ItemCode $ Category $ Quantity;
  datalines;
X6612539 7236714 HAMILTON             ON N WEB     1299.99 601535 EC90 1
X6612217 25800277 TORONTO             ON N WEB     1299.99 601535 EC90 1
X6611391 25222613 STONEY_CREEK        ON N WEB     1299.99 601535 EC90 1
X6612192 36341568 SCARBOROUGH         ON Y WEB     1299.99 601535 EC90 1
X6611464 30008726 RED_DEER            AB N WEB     1599.99 601535 EC90 1
R4335156 4630885  RICHMOND_HILL       ON N REGULAR 1299.99 601535 EC90 1
R4335223 543215   VICTORIA            BC N REGULAR 1299.99 601535 EC90 1
R4335134 36155893 SCARBOROUGH         ON Y REGULAR 1299.99 601535 EC90 1
R4336813 2749224  SMITHS_FALLS        ON N REGULAR 1299.99 601535 EC90 1
X6611370 24020034 MISSISSAUGA         ON N IVR     5199.96 601535 EC90 4
X6611965 1135188728 WINNIPEG          MB N IVR     1299.99 601535 EC90 1
X6612178 4839866  CALGARY             AB N IVR     1299.99 601535 EC90 1
;
run;

proc print data=transaction(obs=100);
run;

PROC CONTENTS DATA=transaction;
RUN;

proc sort data=transaction;
   by CUSTOMERID;
run;

proc print data=transaction(obs=100);
run;
