/*internet & studytime*/
proc freq data=student;
	table internet*studytime/chisq;
run;
proc ttest data=student;
	var studytime;
	class internet;
run;
/*studytime & failures*/
proc freq data=student;
	table studytime*failures/chisq;
run;
proc anova data=student;
	class failures;
	model studytime=failures;
	means failures/ tukey;
run;
/*studytime & higher*/
proc freq data=student;
	table higher*studytime/chisq;
run;
proc ttest data=student;
	var studytime;
	class higher;
run;
/*fqilures & absences*/
proc freq data=student;
	table absences*failures/chisq;
run;
proc anova data=student;
	class failures;
	model absences=failures;
	means failures/tukey;
run;
/* freetime & goout*/
proc freq data=student;
	table freetime*goout/chisq;
run;
proc anova data=student;
	class freetime;
	model goout=freetime;
	means freetime/tukey;
run;
/*goout & absences*/
proc freq data=student;
	table goout*absences/chisq;
run;
proc anova data=student;
	class goout;
	model absences=goout;
	means goout/tukey;
run;
/*goout & dalc*/
proc freq data=student;
	table goout*dalc/chisq;
run;
proc anova data=student;
	class goout;
	model dalc=goout;
	means goout/tukey;
run;
/*goout & walc*/
