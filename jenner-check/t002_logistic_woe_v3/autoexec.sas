/* cap input rows for the captured run */
options obs=100;

/* mock stand-in for the chlg2 library: WOE-transformed features and a 0/1 target */
libname chlg2 '.';

%macro mk(ds, n, offset);
data &ds;
  seed = 777 + &offset;
  do i = 1 to &n;
    contract_no = i + &offset;
    array w{10} woe_inner_code woe_is_dd woe_amount_x_initpay woe_cert_4_inital woe_certf_exp_year
                woe_city woe_sex_x_familystate woe_income_x_age woe_goods_info1 woe_prod_code;
    do j = 1 to 10;
      seed = mod(seed * 1103515245 + 12345, 2147483648);
      w{j} = round((mod(floor(seed/65536), 2001) - 1000) / 1000, 0.001);
    end;
    seed = mod(seed * 1103515245 + 12345, 2147483648);
    u = mod(floor(seed/65536), 1000) / 1000;
    def_fpd30 = (u < 0.25 + 0.2*woe_amount_x_initpay + 0.1*woe_income_x_age);
    output;
  end;
  drop i j seed u;
run;
%mend;
%mk(chlg2.jn_chlg2_train_v3, 90, 0);
%mk(chlg2.jn_chlg2_test_v3, 40, 1000);
%mk(chlg2.jn_chlg2_outofvalid_v3, 40, 2000);
