* ------------------------------------------
* ------------------------------------------
* Analyzing overreaction raio and first clicks
*  - simple.dta: Treatment SIMPLE
*  - complex.dta: Treatment COMPLEX
*  - all_data.dta: Two treatments combined
* Date: 01/10/2025
* Created by Cuimin Ba
* ------------------------------------------
* Paths adapted for stats.camp: cleaned data is
* read from data/clean and figures are written
* to figures/. complex.dta and all_data.dta are
* not in the public package yet (see README.md),
* so only the SIMPLE sections run today.
* ------------------------------------------

clear all

// Complex: first clicks figure
use "data/clean/complex.dta", clear
hist click_num, percent barwidth(0.3)  graphregion(color(white)) ytitle("Percent First Click",height(6)) xtitle("") color("26 71 111") yscale(range(0 30)) ylabel(#5) xlabel(1.09 "state 1" 1.99 "state 2" 3 "state 3" 4.05 "state 4" 4.95 "state 5")
graph export "figures/first_click_5.svg", replace


// Simple: first clicks figure
use "data/clean/simple.dta", clear
hist click_num, percent barwidth(0.3)  graphregion(color(white)) ytitle("Percent First Click",height(6)) xtitle("") color("26 71 111") yscale(range(0 70)) ylabel(#5) xlabel(1.04 "state 1" 1.98 "state 2") xscale(range(0.5 2.5))
graph export "figures/first_click_2.svg", replace

// Complex and Simple: overreaction ratio figure
use "data/clean/all_data.dta", clear
replace da = 100 - da if da<50 // combining symmetric information structures
replace da = da / 100
collapse (mean) ratio (semean) seratio=ratio, by(da whichdata)
gen ratio_lb = ratio-1*seratio
gen ratio_ub = ratio+1*seratio
twoway (connected ratio da if whichdata == 1)(rcap ratio_lb ratio_ub da if whichdata == 1)(connected ratio da if whichdata == 2)(rcap ratio_lb ratio_ub da if whichdata == 2), yline(0, lcolor(black) lwidth(thin) lpattern(dash)) xtitle("Highest state {&omega}{subscript:N}") ytitle("Overreaction ratio (r)") graphregion(color(white)) legend(order(1 "Simple" 3 "Complex") position(2) ring(0)) ysize(5) xsize(6.1) xscale(range(0.55,0.95)) ylabel(-0.6(0.2)0.3)
graph export "figures/ratio_all.svg", replace


// Statistical tests
use "data/clean/all_data.dta", clear
gen overreact = 1 if ratio>0
replace overreact = -1 if ratio<0
replace overreact = 0 if ratio == 0
gen complex = 1 if whichdata == 2
replace complex = 0 if whichdata == 1
regress ratio complex, vce(cluster id)
regress overreact complex, vce(cluster id) // the average ratio and overreact-underreact fraction can be computed by running ttest ratio, by(complex) and ttest over, by(complex)
