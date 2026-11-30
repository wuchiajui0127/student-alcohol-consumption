/*sex*/
proc sgplot data=student;
	vbar sex;
run;
proc sgplot data=student;
	hbox g3 /group =sex;
run;
proc ttest data=student;
	var g3;
	class sex;
run;
