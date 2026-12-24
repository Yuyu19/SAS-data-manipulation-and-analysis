/* cap input rows for the captured run */
options obs=100;

/* sample stand-in for prg1.test_answers (course library not available) */
libname prg1 '.';
data prg1.test_answers;
  length id 8 Q1-Q10 $1;
  input id Q1-Q10;
  datalines;
1 A C C B E E D B B A
2 A C B B E E D B A A
3 B A C C E D D A B B
4 A C C B E E D B B B
5 C C A B A E D B C A
6 A B C B E E A B B A
;
run;
