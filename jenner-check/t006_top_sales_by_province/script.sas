/* Adapted from UPdated.sas (lines 188-204): "TOP 10 PROVINCE WITH
 * HIGHEST SALES" - PROC SQL outobs=10 aggregation followed by a
 * PROC SGPLOT hbar ranking chart, the repo's bivariate sales-by-region
 * view.
 *
 * Original:
 *   PROC SQL outobs=10;
 *   create table k.Sales_Province as
 *   SELECT Prov, SUM(Price) AS SALES
 *   FROM k.MergedRecords
 *   group by Prov
 *   ORDER BY  SALES DESC;;
 *   QUIT;
 *   title'TOP 10 PROVINCE WITH HIGHEST SALES';
 *   proc sgplot data=k.Sales_Province;
 *    hbar Prov / response= Sales dataskin=matt datalabel
 *    baselineattrs=(thickness=0) fillattrs=(color= 'green');
 *    xaxis grid display=(nolabel); yaxis grid discreteorder=data display=(nolabel);
 *   run;
 * Rewritten against an inline sample of the repo's actual merged-sales
 * rows (CustomerID, Price, Prov) spanning five real provinces from the
 * data (ON, BC, AB, QC, MB) instead of the Windows-path CSV import;
 * PROC SQL / PROC SGPLOT statements kept as written.
 */
data MergedRecords;
  length Prov $2;
  input CustomerID Price Prov $;
  datalines;
2749224      46.89 ON
24054710      9.99 ON
6990246     144.09 ON
24020034    199.96 ON
7236714      59.94 ON
31073398     25.00 BC
2190643      75.00 BC
2659811      19.99 BC
1263661868   99.99 BC
2659811      34.20 BC
29315868      0.00 AB
27454701    119.22 AB
32734444     89.99 AB
34441956     39.96 AB
4839866      29.00 AB
23064025     48.74 QC
34697771     19.99 QC
23064025     29.98 QC
34697771     22.96 QC
23064025    232.99 QC
4313110      39.99 MB
4313110      99.98 MB
1251564892   19.99 MB
1251564892   59.96 MB
1251564892  599.99 MB
;
run;

/*TOP 10 PROVINCE WITH HIGHEST SALES*/
PROC SQL outobs=10;
create table Sales_Province as
SELECT Prov, SUM(Price) AS SALES
FROM MergedRecords
group by Prov
ORDER BY  SALES DESC;;
QUIT;
title 'TOP 10 PROVINCE WITH HIGHEST SALES';
proc sgplot data=Sales_Province;
 hbar Prov / response= Sales
 dataskin=matt datalabel
 baselineattrs=(thickness=0)
 fillattrs=(color= 'green');
 xaxis grid display=(nolabel);
 yaxis grid discreteorder=data display=(nolabel);
 run;
