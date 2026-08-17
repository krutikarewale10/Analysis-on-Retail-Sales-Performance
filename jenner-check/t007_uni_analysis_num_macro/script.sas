/* Adapted from univariate_analysis.sas + its call site in UPdated.sas
 * (line 152). The repo defines %UNI_ANALYSIS_NUM as a reusable macro
 * (histogram + density overlay + horizontal boxplot + PROC MEANS) in a
 * separate file, %includes it, then calls it against Price:
 *
 *   %include ".../univariate_analysis.sas";
 *   %UNI_ANALYSIS_NUM(k.MergedRecords,Price)
 *
 * The macro body below is copied verbatim from univariate_analysis.sas;
 * the %include (a Windows absolute path) is replaced by inlining the
 * macro definition directly, since the runner uploads one script's text
 * with no filesystem to %include from. The call itself - macro name,
 * argument shape - is unchanged, run against an inline sample of the
 * repo's actual Price values from transaction_history.
 */
%MACRO UNI_ANALYSIS_NUM(DATA,VAR);
 TITLE "THIS IS HISTOGRAM FOR &VAR";
 PROC SGPLOT DATA=&DATA;
  HISTOGRAM &VAR;
  DENSITY &VAR;
  DENSITY &VAR/type=kernel ;
    STYLEATTRS
    BACKCOLOR=DARKGREY
    WALLCOLOR=LIGHTGREY
     ;
  keylegend / location=inside position=topright;
 RUN;
 QUIT;
 TITLE "THIS IS HORIZONTAL BOXPLOT FOR &VAR";
 PROC SGPLOT DATA=&DATA;
  HBOX &VAR;
    STYLEATTRS
    BACKCOLOR=DARKGREY
    WALLCOLOR=LIGHTPINK
     ;
 RUN;
TITLE "THIS IS UNIVARIATE ANALYSIS FOR &VAR IN &DATA";
proc means data=&DATA  N NMISS MIN Q1 MEDIAN MEAN Q3 MAX qrange cv clm maxdec=2 ;
var &var;
run;
%MEND;

data MergedRecords;
  input Price Quantity;
  datalines;
79.99 9
49.99 6
33.00 18
569.95 2
74.91 1
79.87 3
229.83 2
80.45 1
129.99 1
699.99 4
;
run;

%UNI_ANALYSIS_NUM(MergedRecords,Price)
%UNI_ANALYSIS_NUM(MergedRecords,Quantity)
