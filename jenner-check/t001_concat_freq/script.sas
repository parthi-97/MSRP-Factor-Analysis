/* Adapted from myproject.sas — region imports replaced with a small inline
   sample of the same shape (Make, Model, Type, Origin, DriveTrain, MSRP)
   in place of the three PROC IMPORT xlsx reads. The concatenation and
   PROC FREQ statements below are unchanged from the source script. */

data asia;
	length MAKE $13 MODEL $39 TYPE $8 Origin $6 DriveTrain $5;
	input MAKE $ MODEL $ TYPE $ Origin $ DriveTrain $ MSRP;
	datalines;
Acura MDX SUV Asia All 36945
Acura NSX_coupe_2dr_manual_S Sports Asia Rear 89765
Honda Civic_Hybrid_4dr Hybrid Asia Front 20140
Honda CR-V_LX SUV Asia All 19860
Toyota Camry_4dr Sedan Asia Front 22030
;
run;

data europe;
	length MAKE $13 MODEL $39 TYPE $8 Origin $6 DriveTrain $5;
	input MAKE $ MODEL $ TYPE $ Origin $ DriveTrain $ MSRP;
	datalines;
Audi A4_1.8T_4dr Sedan Europe Front 25940
BMW 325i_4dr Sedan Europe Rear 30795
Volkswagen Golf_GLS_4dr Sedan Europe Front 19110
Volvo S40_4dr Sedan Europe Front 24425
;
run;

data usa;
	length MAKE $13 MODEL $39 TYPE $8 Origin $6 DriveTrain $5;
	input MAKE $ MODEL $ TYPE $ Origin $ DriveTrain $ MSRP;
	datalines;
Buick Rainier SUV USA All 37895
Chevrolet Malibu_4dr Sedan USA Front 20305
Ford Focus_ZX3_2dr Sedan USA Front 12585
Cadillac CTS_4dr Sedan USA Rear 30545
;
run;

* -------------------------------------------- Concatenation -------------------------------------------------;
data allregion;
	length MAKE $13 MODEL $39;
	set asia europe usa;
run;

* --------------------------------------- investigate the categorical variables ------------------------------;
proc freq data=allregion;
	tables MAKE TYPE Origin DriveTrain;
run;
