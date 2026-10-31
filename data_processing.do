* ------------------------------------------
* ------------------------------------------
* Cleaning up datasets for the two treatments
* simple.dta: Treatment SIMPLE
*  - v8.dta: reported posteriors
*  - v8_timing.dta: clicks
* complex.dta: Treatment COMPLEX
*  - v14.csv: reported posteriors
*  - v14_timing.xls: clicks
* all_data.dta: Two treatments combined
* Date: 01/10/2025
* Created by Cuimin Ba
* ------------------------------------------
* Paths adapted for stats.camp: data lives in
* data/raw and data/clean relative to the
* repository root. The COMPLEX raw files
* (v8.dta, v8_timing.dta) are not part of the
* public replication package yet, so section 1
* and 3 cannot run; section 2 (SIMPLE) runs
* end-to-end. See README.md.
* ------------------------------------------

* ------------------
* 1. COMPLEX data
* ------------------

clear all
use "data/raw/v8.dta",clear

// drop wrong direction updates - per pre-registration
gen b_exp = (ba*da+bb*db+bc*dc+bd*dd+be*de)/100
gen exp = (pa*da+pb*db+pc*dc+pd*dd+pe*de)/100
gen pr_exp = (pra*da+prb*db+prc*dc+prd*dd+pre*de)/100
gen wrong = 1 if (exp-pr_exp)*(b_exp-pr_exp)<0
replace wrong = 0 if wrong == .
drop if wrong == 1

// compute overreaction ratio
gen ratio = (exp-b_exp)/(b_exp-pr_exp)


// merge with clicks data
save "data/clean/complex.dta", replace
use "data/raw/v8_timing.dta", clear
keep id da db col click1
rename click1 click
replace col = "Red" if col=="red"
replace col = "Blue" if col=="blue"
gen click_num = 0 // first_clicked state, if signal is "Blue", state ABCDE correspond to 12345; if signal is "Red", state ABCDE correspond to 54321
replace click_num = 1 if (click == "A"&col=="Blue")|(click == "E"&col=="Red")
replace click_num = 2 if (click == "B"&col=="Blue")|(click == "D"&col=="Red")
replace click_num = 3 if click == "C"
replace click_num = 4 if (click == "D"&col=="Blue")|(click == "B"&col=="Red")
replace click_num = 5 if (click == "E"&col=="Blue")|(click == "A"&col=="Red")
merge m:1 id da db col using "data/clean/complex.dta"
drop if _merge!=3
keep ratio pa pb pc pd pe da db dc dd de col ba bb bc bd be col click click_num wrong id
save "data/clean/complex.dta", replace
export excel using "data/clean/complex.xls", replace firstrow(variables)


* ------------------
* 2. SIMPLE data
* ------------------

clear all
import delimited "data/raw/v14.csv", clear

// keep information structures that share the same extreme states as COMPLEX
drop if da==0|da==100|da==50

// make sure Bayesian beliefs are also in percentages
replace ba = ba*100
replace bb = bb*100

// drop wrong direction updates - per pre-registration
gen b_exp = (ba*da+bb*db)/100
gen exp = (pa*da+pb*db)/100
gen pr_exp = (pra*da+prb*db)/100
gen wrong = 0
replace wrong = 1 if (exp-pr_exp)*(b_exp-pr_exp)<0
drop if wrong == 1

// compute overreaction ratio
gen ratio = (exp-b_exp)/(b_exp-pr_exp)


// merge with clicks data
save "data/clean/simple.dta", replace
import excel using "data/raw/v14_timing.xls",clear firstrow
keep id da db col click1
rename click1 click
replace col = "Red" if col == "red"
replace col = "Blue" if col == "blue"
gen click_num = 0 // first_clicked state
replace click_num = 1 if click == "A"
replace click_num = 2 if click == "B"
replace click_num = 2 if (click == "A"&col == "Red"&da>50)|(click == "A"&col == "Blue"&da<50)
replace click_num = 1 if (click == "B"&col == "Red"&da>50)|(click == "B"&col == "Blue"&da<50)
merge m:1 id da db col using "data/clean/simple.dta"
drop if _merge != 3
drop _merge
keep id ratio da db pa pb ba bb col wrong click click_num
save "data/clean/simple.dta", replace
export excel using "data/clean/simple.xls", replace firstrow(variables)

* ------------------
* 3. Combine data
* ------------------

// combine all data
use "data/clean/complex.dta", clear
append using "data/clean/simple.dta", gen(two)
gen whichdata = 1 if two == 1
replace whichdata = 2 if two == 0
label define condition 1 "simple" 2 "complex"
label values whichdata condition
save "data/clean/all_data.dta", replace
