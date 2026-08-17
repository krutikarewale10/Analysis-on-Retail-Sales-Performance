/* Adapted from UPdated.sas (lines 34-70): inner join transaction_history
 * to transaction on CustomerID with PROC SQL, then derive Date/Month/Year
 * fields from the order datetime with DATEPART / INTNX / YEAR - the exact
 * sequence the repo uses to prep MergedRecords for its EDA and modeling
 * steps further down the same script.
 *
 * Original:
 *   proc sql;
 *   create table k.MergedRecords as
 *     select * from k.transaction_history a inner join k.transaction b
 *      on a.CustomerID = b.CustomerID; quit;
 *   data k.MergedRecords; set k.MergedRecords;
 *   Date = datepart(OrderDate); format Date date9.; run;
 *   ...Month = intnx('month', Date, 0); format Month monname3.;...
 *   ...Year = year(Date); run;
 * Rewritten against a small inline sample of the repo's actual
 * transaction/history rows (CustomerID, Source, Category, Price,
 * Quantity, City, Prov) instead of the two Windows-path CSV imports,
 * with an OrderDate datetime column added so the date derivations run
 * unmodified.
 */
data transaction_history;
  length OrderNumber $10 Source $10 Category $2 City $20 Prov $2;
  input CustomerID OrderNumber $ Source $ Category $ Price Quantity City $20. Prov $ OrderDate :datetime20.;
  format OrderDate datetime20.;
  datalines;
7236714    R4338593 WEB     B 79.99   9 HAMILTON            ON 01JAN2008:00:00:00
24020034   X6611370 IVR     C 49.99   6 MISSISSAUGA         ON 15MAR2007:00:00:00
6990246    R4338460 WEB     F 33.00  18 BELLEVILLE          ON 20NOV2007:00:00:00
10382729   R4335022 REGULAR E 569.95  2 OAKVILLE            ON 05MAY2008:00:00:00
1174637528 R4337017 REGULAR H 74.91   1 OTTAWA              ON 11NOV2007:00:00:00
21497664   R4338020 REGULAR B 79.87   3 BARRIE              ON 22NOV2008:00:00:00
24342966   R4337709 REGULAR K 229.83  2 STONY_PLAIN         AB 09SEP2008:00:00:00
3692266    X6611461 WEB     J 80.45   1 PICTURE_BUTTE       AB 14MAY2007:00:00:00
;
run;

data transaction;
  length OrderNumber $10 Source $10 Category $2;
  input CustomerID OrderNumber $ Source $ Category $ Price Quantity;
  datalines;
7236714    X6612539 WEB     B 79.99   9
24020034   X6611370 IVR     C 49.99   6
6990246    R4338460 WEB     F 33.00  18
10382729   R4335022 REGULAR E 569.95  2
1174637528 R4337017 REGULAR H 74.91   1
21497664   R4338020 REGULAR B 79.87   3
24342966   R4337709 REGULAR K 229.83  2
3692266    X6611461 WEB     J 80.45   1
;
run;

/*PROC SQL JOIN*/
proc sql;
create table MergedRecords as
  select * from transaction_history a inner join transaction b
   on a.CustomerID = b.CustomerID; quit;

/*ADDING COLUMNS BASED ON DATE*/
/*ORDERDATE*/
data MergedRecords;
set MergedRecords;
Date = datepart(OrderDate);
format Date date9.;
run;

proc print data = MergedRecords;run;
quit;

/*ORDERDATE MONTH*/
data MergedRecords;
set MergedRecords;
Month = intnx('month', Date, 0);
format Month monname3.;
run;

proc print data = MergedRecords(obs=100);run;

/*ORDERDATE YEAR*/
data MergedRecords;
set MergedRecords;
Year = year(Date);
run;

proc print data = MergedRecords;run;
