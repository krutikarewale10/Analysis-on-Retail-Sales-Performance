/* Adapted from UPdated.sas (lines 127-139): the repo's "test of
 * independency" pass - PROC FREQ on Category, then two PROC ANOVA calls
 * testing whether Price differs by Source and by Category.
 *
 * Original:
 *   proc freq data = k.MergedRecords; tables Category; run;
 *   proc anova data = k.MergedRecords; class Source; model Price = Source; run;
 *   proc anova data = k.MergedRecords; class Category; model Price = Category; run;
 * Rewritten against an inline sample of the repo's actual merged-sales
 * rows (CustomerID, Price, Source, Category) instead of the Windows-path
 * CSV imports; PROC statements kept as written.
 */
data MergedRecords;
  length Source $10 Category $2;
  input CustomerID Price Source $ Category $;
  datalines;
1107688689   22.66 WEB     F
7236714      32.99 WEB     K
6990246      69.99 WEB     C
2417566     521.98 WEB     M
27776871     65.00 WEB     F
7236714      19.31 WEB     M
21597760     69.87 REGULAR B
13976717     39.96 REGULAR K
28763019    199.99 REGULAR J
12897575      4.99 REGULAR C
4382545      29.99 REGULAR C
1174154060   26.24 REGULAR H
24020034    214.96 IVR     K
24020034    299.99 IVR     E
24020034     49.90 IVR     C
4202206     899.99 IVR     J
24020034    129.92 IVR     F
1275774279   34.99 IVR     K
;
run;

/*CATTEGORY*/
proc freq data = MergedRecords;
tables Category;
run;

/*TEST OF INDEPENDENCY*/
proc anova data = MergedRecords;
class Source;
model Price = Source;
run;
proc anova data = MergedRecords;
class Category;
model Price = Category;
run;
