/* create a libname for the course (read only) shared folder  */
LIBNAME classlib ".";
/* create a libname for my own created folder  */
LIBNAME mylib ".";
/* create a libname for my formats, and tell SAS to search for formats there */
LIBNAME myfmts ".";
options fmtsearch = (myfmts);

PROC IMPORT DATAFILE="vgsales.csv"
	DBMS=CSV
	OUT=mylib.videogames;
	GETNAMES=YES;
RUN;

PROC CONTENTS DATA=mylib.videogames; RUN;
