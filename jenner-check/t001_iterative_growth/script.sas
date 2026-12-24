/* Hw7 Processing Data Iteratively */
/* Yuyu Fan */
/* 1 */
data work.future_costs;
wages = 12874000;
retire = 1765000;
medicine= 649000;
year=2019;
 do i= 1 to 10;
   year=year+1;
   wages =  wages* 1.03;
   retire=  retire*1.014;
   medicine= medicine*1.095;
   totalcost= wages+retire+medicine;
   output;
  end;
Run;

PROC PRINT data = work.future_costs;
Run;

data work.future_costs;
wages = 12874000;
retire = 1765000;
medicine= 649000;
income = 50000000;
year=2019;
 do until (totalcost>income);
   year=year+1;
   wages =  wages* 1.03;
   retire=  retire*1.014;
   medicine= medicine*1.095;
   income = income * 1.01;
   totalcost= wages+retire+medicine;
   output;
  end;
Run;
/*takes 42 or in 2061 years when total cost exceeds income*/

/* 2 */
data work.expenses;
income = 50000000;
expenses = 38750000;
year= 0;
 do until (expenses>income or year >30);
  income = income * 1.01;
  expenses = expenses * 1.02;
   year = year+1;
  output;
 end;
Run;

 PROC PRINT data =work.expenses; 
 format Income dollar14.2 Expenses dollar14.2 ;
 Run;

/* 3 */ 
data work.income;
  income = 50000000; 
  expenses = 38750000;
 do year=1 to 75;
  income = income * 1.01;
  expenses = expenses * 1.02;
  if expenses > income then leave;
  output;
 end;
Run;

Proc print data = work.income;
format Income dollar14.2 Expenses dollar14.2 ;
Run;
