proc glm data=student plots=all;
	class sex;
	model dalc=sex age famrel goout absences gavg/solution;
run;
/*rsq=0.1763*/
