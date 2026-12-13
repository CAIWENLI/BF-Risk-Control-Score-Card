proc logistic data= chlg2.jn_chlg2_train_v3 outmodel = Chlg2.final_model_v3 descending simple ;
model DEF_FPD30=
 woe_INNER_CODE
 woe_IS_DD
 woe_AMOUNT_X_INITPAY
 woe_CERT_4_INITAL
 woe_CERTF_EXP_YEAR
 woe_CITY
 woe_SEX_X_FAMILYSTATE
 woe_INCOME_X_AGE
/* GOODS_INFO*/
 woe_GOODS_INFO1
 woe_PROD_CODE
/ rsq cl rl selection=none;
output out=Chlg2.model_result_v3 pred=predvar;
ods output close ;
ods output ParameterEstimates=Chlg2.model_coef_v3;
run; 



/*计算测试集，训练集，样本外的分数*/
proc logistic inmodel=chlg2.final_model_v3;
		score data=chlg2.jn_chlg2_train_v3 out=train_v3_score;
	run;


proc logistic inmodel=chlg2.final_model_v3;
		score data=chlg2.jn_chlg2_test_v3 out=valid_v3_score;
	run;


proc logistic inmodel=chlg2.final_model_v3;
		score data=chlg2.jn_chlg2_outofvalid_v3 out=outofvalid_v3_score;
	run;



/*放到work里头*/ 
