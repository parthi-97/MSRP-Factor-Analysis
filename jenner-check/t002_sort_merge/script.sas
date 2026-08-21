/* Adapted from myproject.sas — allregion/carspec are rebuilt here as small
   inline samples (same columns as the repo's Excel imports) so the PROC
   SORT + one-to-one MERGE logic below runs unmodified from the source
   script. */

data allregion;
	length MAKE $13 MODEL $39 TYPE $8 Origin $6 DriveTrain $5;
	input MAKE $ MODEL $ TYPE $ Origin $ DriveTrain $ MSRP;
	datalines;
Acura MDX SUV Asia All 36945
Acura TSX_4dr Sedan Asia Front 26990
Honda Civic_Hybrid_4dr Hybrid Asia Front 20140
Audi A4_1.8T_4dr Sedan Europe Front 25940
BMW 325i_4dr Sedan Europe Rear 30795
Buick Rainier SUV USA All 37895
Chevrolet Malibu_4dr Sedan USA Front 20305
;
run;

data carspec;
	length MAKE $13 MODEL $39;
	input MAKE $ MODEL $ EngineSize Cylinders Horsepower MPG_City MPG_Highway Weight Wheelbase Length;
	datalines;
Acura MDX 3.5 6 265 17 23 4451 106 189
Acura TSX_4dr 2.4 4 200 22 29 3230 105 183
Honda Civic_Hybrid_4dr 1.3 4 85 46 51 2732 103 175
Audi A4_1.8T_4dr 1.8 4 170 22 31 3252 104 179
BMW 325i_4dr 2.5 6 184 19 27 3179 107 176
Buick Rainier 4.2 6 275 15 21 4693 113 191
Chevrolet Malibu_4dr 2.2 4 145 24 32 3040 106 187
;
run;

* ------------------------------------------------- Merge-----------------------------------------------------;
proc sort data=allregion;
	by MAKE MODEL;
run;

proc sort data=carspec;
	by MAKE MODEL;
run;

data cars;
	merge allregion carspec;
	by MAKE MODEL;
run;

proc print data=cars noobs;
run;
