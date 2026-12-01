options obs=100; /* cap input rows for the captured run */

/* stand-in for the project's VG1 dataset (cleaned vgsales rows) */
libname mylib ".";
data mylib.VG1;
  input Genre :$14. NA_Sales EU_Sales JP_Sales Other_Sales;
  datalines;
Sports 41.49 29.02 3.77 8.46
Platform 29.08 3.58 6.81 0.77
Racing 15.85 12.88 3.79 3.31
Sports 15.75 11.01 3.28 2.96
Role-Playing 11.27 8.89 10.22 1.0
Puzzle 23.2 2.26 4.22 0.58
Platform 11.38 9.23 6.5 2.9
Misc 14.03 9.2 2.93 2.85
Shooter 26.93 0.63 0.28 0.47
Action 7.01 9.27 0.97 4.14
Action 9.43 5.31 0.1 1.28
Racing 9.03 3.07 0.0 1.23
;
run;
