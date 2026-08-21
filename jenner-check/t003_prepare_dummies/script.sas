/* Adapted from myproject.sas — "cars" is rebuilt here as a small inline
   sample standing in for the merged allregion+carspec dataset. The
   "prepare" DATA step below — the door-count extraction via FIND/SUBSTR/
   INPUT, the Fuel_eco blend, and the four dummy-variable arrays (make,
   type, origin, drivetrain) — is unchanged from the source script. */

data cars;
	length MAKE $13 MODEL $39 TYPE $8 Origin $6 DriveTrain $5;
	infile datalines dlm='|';
	input MAKE $ MODEL $ TYPE $ Origin $ DriveTrain $ MSRP MPG_City MPG_Highway;
	datalines;
Acura|RSX Type S 2dr|Sedan|Asia|Front|23820|24|31
Acura|TL 4dr|Sedan|Asia|Front|33195|20|28
Audi|A4 3.0 Quattro 4dr|Sedan|Europe|All|33430|19|27
BMW|325i 4dr|Sedan|Europe|Rear|30795|19|27
Volvo|S40 4dr|Sedan|Europe|Front|24425|22|29
Buick|Century Custom 4dr|Sedan|USA|Front|22180|20|29
Cadillac|CTS 4dr|Sedan|USA|Rear|30545|18|27
;
run;

data prepare;
	set cars;
* extract the number of doors;
	label Noofdr = "Number of doors";
	* method 1;
	/*if find(MODEL, "1dr") then Noofdr = 1;
	else if find(MODEL, "2dr") then Noofdr = 2;
	else if find(MODEL, "3dr") then Noofdr = 3;
	else if find(MODEL, "4dr") then Noofdr = 4;
	else if find(MODEL, "5dr") then Noofdr = 5;*/
	* method 2;
	if find(MODEL, "dr") and not find(MODEL, "dra") then do;
		Noofdr = input(substr(MODEL, find(MODEL, "dr") - 2, 2), best.);
	end;
* Fuel economy;
	Fuel_eco = MPG_City * .55 + MPG_Highway * .45;


*  ------------------ Make dummies for each make - This is only when you want to account for the make, because there are so many makes and makes the regression complex;
	array _charval (38) $200 _temporary_ ("Acura" "Audi" "BMW" "Buick" "Cadillac" "Chevrolet" "Chrysler" "Dodge" "Ford" "GMC"
						"Honda" "Hummer" "Hyundai" "Infiniti" "Isuzu" "Jaguar" "Jeep" "Kia" "Land Rover"
						"Lexus" "Lincoln" "MINI" "Mazda" "Mercedes-B" "Mercury" "Mitsubishi" "Nissan"
						"Oldsmobile" "Pontiac" "Porsche" "Saab" "Saturn" "Scion" "Subaru" "Suzuki" "Toyota"
						"Volkswagen" "Volvo");

	array _var (*) Acura Audi BMW Buick Cadillac Chevrolet Chrysler Dodge Ford GMC
					Honda Hummer Hyundai Infiniti Isuzu Jaguar Jeep Kia Land_Rover
					Lexus Lincoln MINI Mazda Mercedes Mercury Mitsubishi Nissan
					Oldsmobile Pontiac Porsche Saab Saturn Scion Subaru Suzuki Toyota
					Volkswagen Volvo;

	do i = 1 to dim(_var);
		if MAKE = _charval(i) then _var(i) = 1;
		else _var(i) = 0;
	end;

*  ------------------------------------------ Make dummies for Type -----------------------------------------------;
	array _type (6) $200 _temporary_ ("Hybrid" "SUV" "Sedan" "Sports" "Truck" "Wagon");
	array _typevar (6) Hybrid SUV Sedan Sports Truck Wagon;
	do i = 1 to 6;
		if TYPE = _type(i) then _typevar(i) = 1;
		else _typevar(i) = 0;
	end;

* ----------------------------------------- Make dummies for origin ---------------------------------------------;
	array _origin (3) $200 _temporary_ ("Asia" "Euro" "USA");
	array _origvar (3) Asia Euro USA;
	do i = 1 to 3;
		if ORIGIN = _origin(i) then _origvar(i) = 1;
		else _origvar(i) = 0;
	end;

* -------------------------------------------- Make dummies for DriveTrain -------------------------------------;
	array _DriveTrain (3) $200 _temporary_ ("All" "Front" "Rear");
	array _DTvar (3) ALL FRONT REAR;
	do i = 1 to 3;
		if DriveTrain = _DriveTrain(i) then _DTvar(i) = 1;
		else _DTvar(i) = 0;
	end;
	drop i;
run;

proc print data=prepare noobs;
	var MAKE MODEL MSRP Noofdr Fuel_eco Acura Audi BMW Sedan Asia Euro USA FRONT REAR;
run;
