/* cap input rows for the captured run */
options obs=100;

/* mock stand-in for the chlg2 library: coded categorical features and a 0/1 target */
libname chlg2 '.';

%macro mk(ds, n, offset);
data &ds;
  seed = 12345 + &offset;
  do i = 1 to &n;
    contract_no = i + &offset;
    seed = mod(seed * 1103515245 + 12345, 2147483648); inner_code        = mod(floor(seed/65536), 2);
    seed = mod(seed * 1103515245 + 12345, 2147483648); is_dd             = mod(floor(seed/65536), 2);
    seed = mod(seed * 1103515245 + 12345, 2147483648); amount_x_initpay  = mod(floor(seed/65536), 3) + 1;
    seed = mod(seed * 1103515245 + 12345, 2147483648); cert_4_inital     = mod(floor(seed/65536), 3) + 1;
    seed = mod(seed * 1103515245 + 12345, 2147483648); certf_exp_year    = mod(floor(seed/65536), 3) + 1;
    seed = mod(seed * 1103515245 + 12345, 2147483648); city              = mod(floor(seed/65536), 3) + 1;
    seed = mod(seed * 1103515245 + 12345, 2147483648); sex_x_familystate = mod(floor(seed/65536), 3) + 1;
    seed = mod(seed * 1103515245 + 12345, 2147483648); income_x_age      = mod(floor(seed/65536), 3) + 1;
    seed = mod(seed * 1103515245 + 12345, 2147483648); goods_info1       = mod(floor(seed/65536), 3) + 1;
    seed = mod(seed * 1103515245 + 12345, 2147483648); prod_code         = mod(floor(seed/65536), 4) + 1;
    seed = mod(seed * 1103515245 + 12345, 2147483648); u = mod(floor(seed/65536), 100);
    def_fpd30 = (u < 15 + 15*(amount_x_initpay = 3) + 10*(income_x_age = 1));
    output;
  end;
  drop i seed u;
run;
%mend;
%mk(chlg2.jn_chlg2_train, 90, 0);
%mk(chlg2.jn_chlg2_test, 40, 1000);
%mk(chlg2.jn_chlg2_outofvalid, 40, 2000);
