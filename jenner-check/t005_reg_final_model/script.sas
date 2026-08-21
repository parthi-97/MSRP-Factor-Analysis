/* Adapted from myproject.sas — "prepare" is rebuilt here as a small inline
   sample with the numeric predictors the source script's final model
   settles on. The PROC REG statement below (model MSRP = EngineSize --
   Horsepower Noofdr Fuel_eco) is unchanged from the source script's last
   "Try out the large parameter estimates" step, the model the author
   reports landing on with an adjusted R-sq of 0.7549 after dropping the
   make/type/origin/drivetrain dummies and the low-impact specs. */

data prepare;
	input MSRP EngineSize Cylinders Horsepower Noofdr Fuel_eco;
	datalines;
36945 3.5 6 265 4 19.4
23820 2.0 4 200 2 27.15
33195 3.2 6 270 4 23.6
25940 1.8 4 170 4 26.05
30795 2.5 6 184 4 22.6
37895 4.2 6 275 4 17.55
20305 2.2 4 145 4 27.2
12585 2.0 4 130 2 33.5
20140 1.3 4 85 4 48.5
89765 3.2 6 290 2 20.05
24425 1.9 4 170 4 25.15
;
run;

* --------------------------------------- Try out the large parameter estimates -----------------------------------;
proc reg data=prepare;
model MSRP = EngineSize -- Horsepower Noofdr Fuel_eco;
run;
quit;
* Now we have a model with a few variables that will give a decent estimate of the MSRP;
