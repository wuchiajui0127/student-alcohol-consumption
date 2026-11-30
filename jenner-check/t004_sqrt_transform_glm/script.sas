/*transfer model with square root*/
data student_sqrt;
	set student;
	sqrage=sqrt(age);
	sqrfamrel=sqrt(famrel);
	sqrgoout=sqrt(goout);
	sqrabsences=sqrt(absences);
	sqrgavg=sqrt(gavg);
run;
/*model with sqrt*/
proc glm data=student_sqrt plots=all;
	class sex;
	model dalc=sex sqrage sqrfamrel sqrgoout sqrabsences sqrgavg/solution;
run;
/*rsq=0.1715*/
/*model with sqr+intercept*/
proc glm data=student_sqrt plots=all;
	class sex;
	model dalc= sex*sqrgoout sqrage*sqrgoout sqrage*sqrabsences sqrfamrel*sqrgavg /solution;
run;
/*rsq=0.1841*/

