/* Sample rows stand in for the CUSP workbook and the CRDT csv that the
   original proc import steps read; the cleanup and join are the original code. */
data cusptemp;
  length state $20 postcode $2;
  input state & $20. postcode $ clschool :mmddyy10. stayhome :mmddyy10.;
  format clschool stayhome mmddyy10.;
  datalines;
Alaska  AK 03/16/2020 03/28/2020
Alabama  AL 03/19/2020 04/04/2020
Arkansas  AR 03/17/2020 .
Arizona  AZ 03/16/2020 03/31/2020
California  CA . 03/19/2020
Colorado  CO 03/23/2020 03/26/2020
 .  ZZ . .
;
run;

data CRDT;
  input state $ cases_total deaths_total;
  datalines;
AK 400 10
AL 9000 400
AZ 20000 900
CA 90000 3500
CO 12000 700
;
run;

data cusp;
set cusptemp;
if state ne '';
run;

proc sql;
create table CRDT_CUSP as
select a.*,b.*
from cusp a left join CRDT b 
on a.POSTCODE=b.STATE
;
quit;

proc print data=CRDT_CUSP;
run;
