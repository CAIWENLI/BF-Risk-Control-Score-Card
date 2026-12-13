/* cap input rows for the captured run */
options obs=100;

/* mock stand-ins for the wilson library: one text variable (CITY) with 4 values and a 0/1 target */
libname wilson '.';

data wilson.SCO_char_pre_clus;
  length GROUP_TYPE $60 testname $40;
  do i = 1 to 96;
    GROUP_TYPE = 'CITY';
    k = mod(i, 4) + 1;
    testname = scan('Beijing Shanghai Chengdu Wuhan', k, ' ');
    def = (mod(i * 13, 10) < 2 * k);
    output;
  end;
  drop i k;
run;

/* arguments the char_reduce macro takes, supplied as global macro variables */
%let in_data   = wilson.SCO_char_pre_clus;
%let y_char    = def;
%let re_char   = testname;
%let re_char1  = 'CITY';
%let num_char  = 3;
