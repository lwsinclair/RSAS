/* Restricted Cubic Spline (RCS) linear regression
   Derived from: XiangfengCong/RSAS - RCS_Reg v1.50.sas

   This script implements the core RCS spline formula and linear regression
   from the RCS_Reg macro, using 3 knots at ages 28, 50, and 75.
   The macro generates variable names with the _RCS_lin and _RCS_S1 convention;
   this caller applies that same approach with explicit (AVK_MSV=1) knot values.

   Reference: Desquilbet & Mariotti (2010), Statistics in Medicine. */

/* RCS knot locations (explicit values matching macro AVK_MSV=1 mode) */
%let knot1 = 28;
%let knot2 = 50;
%let knot3 = 75;

/* Step 1: Create RCS spline variables (matches macro output in study_RCS) */
data study_RCS;
set study;
/* Linear term */
age_RCS_lin = age;
/* Nonlinear spline term S1 (formula from RCS_Reg v1.50.sas, lines 1261-1264) */
age_RCS_S1 =
    (age > &knot1.) * (age - &knot1.)**3
  - (age > &knot2.) * ((&knot3. - &knot1.) / (&knot3. - &knot2.)) * (age - &knot2.)**3
  + (age > &knot3.) * ((&knot2. - &knot1.) / (&knot3. - &knot2.)) * (age - &knot3.)**3;
run;

/* Step 2: Descriptive statistics on the spline components */
proc means data=study_RCS n mean std min max;
  var age age_RCS_lin age_RCS_S1;
  title "RCS spline components: age with 3 knots at 28, 50, 75";
run;

/* Step 3: Linear regression (matches macro TYP_REG=lin via PROC GENMOD) */
proc genmod data=study_RCS;
  model score = age_RCS_lin age_RCS_S1 sex / dist=normal link=identity;
  title "Linear regression: score ~ RCS(age, 3 knots) + sex";
run;

/* Step 4: Print first 10 rows showing spline variables */
proc print data=study_RCS(obs=10);
  var age age_RCS_lin age_RCS_S1 score;
  title "Observations with RCS spline variables";
run;
