proc sort data=chlg2.jn_challenger2_pre ;by def_Fpd30;run;
/*训练集*/
proc surveyselect data=chlg2.jn_challenger2_pre 
     method=srs rate=0.7 out=chlg2.jn_challenger2_train(drop=SelectionProb SamplingWeight);
	 strata def_Fpd30;
run;

proc sort data =chlg2.jn_challenger2_pre ;by  contract_no;run;
proc sort data =chlg2.jn_challenger2_train out=tag(keep= contract_no);by   contract_No;run;
/*验证集*/
data chlg2.jn_challenger2_test;
	merge chlg2.jn_challenger2_pre tag(in=a);
	by   contract_No;
	if ^a then output;
run;
