proc sql;
create table in_data as
select *
from &in_data.
where GROUP_TYPE=&re_char1.;
quit;
/*第一步，获取数据集的文本变量各个值的频度*/
proc means data=in_data noprint nway;
   class &re_char.;
   var &y_char.;
   output out=level mean=prop;
run;

/*proc print data=level;run;*/

/*第二步 */
ods listing close;
ods output clusterhistory=cluster;

/*采用ward最小方差法*/
proc cluster data=level method=ward
     outtree=fortree;
   freq _freq_;
   var prop; /*此处为聚类的变量*/
   id &re_char.; /*此处为在输出集中展示该字段*/
run;

ods listing;

/*proc print data=cluster;*/
/*run;*/

/*卡方检验，主要检验re_char所有类型变量是否存在显著性差异
K^2 = n (ad - bc) ^ 2 / [(a+b)(c+d)(a+c)(b+d)] 其中n=a+b+c+d为样本容量
K^2的值越大，说明“XY有关系”成立的可能性越大。
*/

proc freq data=in_data noprint;
   tables &re_char.* &y_char. / chisq;
   output out=chi(keep=_pchi_) chisq;
run;

/*proc print data=chi;run;*/

data cutoff;
   if _n_ = 1 then set chi;
   set cluster;
   chisquare=_pchi_*rsquared;
   degfree=numberofclusters-1;
   logpvalue=logsdf('CHISQ',chisquare,degfree); /*logsdf计算生存函数的对数值*/
run;

/*通过取logpvalue的最小值来判断选择模型*/

/*proc plot data=cutoff;*/
/*   plot logpvalue*numberofclusters/vpos= 30;*/
/*run; quit;*/

/*proc sql;*/
/*   select NumberOfClusters into :ncl*/
/*   from cutoff*/
/*   having logpvalue=min(logpvalue);*/
/*quit;*/
/**/
/*%put &ncl;*/

proc tree data=fortree h=rsq
          nclusters=&num_char. out=clus;
   id &re_char.;
run;
