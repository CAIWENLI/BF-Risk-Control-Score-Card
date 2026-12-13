/* cap input rows for the captured run */
options obs=100;

/* mock stand-in for the challenger2 "pre" table: 80 contracts, 0/1 default flag */
libname chlg2 '.';
data chlg2.jn_challenger2_pre;
  do i = 1 to 80;
    contract_no = 5000 + i;
    def_fpd30 = (mod(i, 5) = 0);
    amount = 1000 + mod(i * 37, 900);
    output;
  end;
  drop i;
run;
