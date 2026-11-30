run;
proc print data=student;
run;

/*job & edu*/
proc tabulate data=student;
	class mjob fjob medu fedu;
	table medu , mjob n;
run;

proc freq data=student;
	table fjob*fedu/chisq;
run;
/*guardian*/
proc sort data=student;
	by guardian;
run;
data guard_f;
	set student;
	if guardian^="father" then  delete;
run;
proc freq data=guard_f;
	table fedu*studytime/chisq;
run;
proc freq data=guard_f;
	table medu*studytime/chisq;
run;
data guard_m;
	set student;
	if guardian^="mother" then  delete;
run;
proc freq data=guard_m;
	table medu*studytime/chisq;
run;
proc freq data=guard_m;
	table fedu*studytime/chisq;
run;
data guard_o;
	set student;
	if guardian^="other" then  delete;
run;
proc freq data=guard_o;
	table medu*studytime/chisq;
run;
proc freq data=guard_o;
	table fedu*studytime/chisq;
run;

proc freq data=student;
	table medu*studytime/chisq;
run;
proc freq data=student;
	table fedu*studytime/chisq;
run;
