Package documentation adapted for stats.camp.

The Role of Representational and Computational Complexity in Belief Formation
Cuimin Ba, J. Aislinn Bohren, and Alex Imas
AEA Papers and Proceedings (2025)

This package contains all code and part of the data used in the paper.
Please contact the authors with questions about the data or code.

Data and code availability

The authors collected the SIMPLE-treatment datasets via Prolific. Raw and
cleaned SIMPLE data are included. At the time of the deposit, the COMPLEX
raw datasets were being used by the same team in a separate ongoing project
and were not included; the authors planned to upload them in a future update.
All analysis and estimation code is supplied. The analysis uses .do scripts;
structural estimation uses MATLAB. No proprietary data or non-public tools
are required for the SIMPLE treatment.

Raw data (data/raw/)

The SIMPLE raw data were minimally processed: variable names were adjusted
for clarity; structure and content otherwise match the Prolific downloads.
- v14.csv: information structures and reported posteriors, SIMPLE treatment.
- v14_timing.xls: click order, SIMPLE treatment.

COMPLEX raw data, not included in the deposit:
- v8.dta: information structures and reported posteriors.
- v8_timing.dta: click order.

Clean data and scripts

- data_processing.do: cleans and transforms raw data.
- data/clean/simple.dta and simple.xls: cleaned SIMPLE data.
- analysis.do: figures and statistical analyses.

Variables in simple.dta:
- id: participant ID.
- da, db: fraction of red balls in bags A and B.
- col: color of the ball drawn.
- click: first bag clicked.
- click_num: first state clicked. State 1 is less representative than state 2.
  Bag A is state 1 if da < (>) 50 and col = Red (Blue); bag B is state 1 if
  db < (>) 50 and col = Red (Blue).
- pa, pb: reported posterior that bag A/B was drawn.
- ba, bb: Bayesian posterior that bag A/B was drawn.
- wrong: indicator (=1) for updating in the wrong direction.
- ratio: overreaction computed from reported and Bayesian posteriors,
  using a uniform prior.

Described for completeness but not included in the deposit:
- complex.dta and complex.xls: cleaned COMPLEX data.
- all_data.dta: cleaned data from both treatments combined.

Variables in complex.dta:
- id: participant ID.
- da-de: fraction of red balls in bags A through E.
- col: color of the ball drawn.
- click: first bag clicked.
- click_num: first state clicked, with states 1-5 ordered by representativeness.
  For Blue, bags A, B, C, D, E correspond to states 1, 2, 3, 4, 5. For Red,
  bags A, B, C, D, E correspond to states 5, 4, 3, 2, 1.
- pa-pe: reported posterior that bag A-E was drawn.
- ba-be: Bayesian posterior that bag A-E was drawn.
- wrong: indicator (=1) for updating in the wrong direction.
- ratio: overreaction computed from reported and Bayesian posteriors,
  using a uniform prior.

all_data.dta additionally contains:
- two: indicator (=1) for a SIMPLE-treatment observation.
- whichdata: alternative treatment indicator.

Computational requirements and scope

Open data_processing.do and analysis.do in stats.camp from the repository
root. No additional analysis packages are required for the .do workflow.
The original authors ran the analysis on a standard personal computer;
their estimates were about 1-2 minutes for cleaning and figure generation,
and less than 1 minute per parameter-grid point for structural estimation.
These are estimates from their original environment, not browser benchmarks.

Structural estimation requires MATLAB R2022b and the Optimization Toolbox.
This part is separate from the browser workflow.

Instructions to replicators

1. Open data_processing.do in stats.camp and run the SIMPLE section to rebuild
   data/clean/simple.dta from v14.csv and the timing data. COMPLEX sections
   require the unavailable v8.dta and v8_timing.dta; their combined analyses
   cannot be replicated from this deposit. The optional .xls export is not
   supported by the engine, which writes .xlsx files.
2. Run the SIMPLE sections of analysis.do for its figures and the available
   statistical analyses in the First Clicks and Over- and Underreaction
   sections. The original figure names are first_click_2.png,
   first_click_5.png and ratio_all.png; reference SVG outputs are also retained
   in figures/. Outputs requiring COMPLEX data remain unavailable.
3. For structural estimation, open MATLAB and set its working directory to
   matlab/. Run ParameterEstimate_click.m to estimate attention and cognitive
   precision parameters. findbest_click.m is an auxiliary function called
   by the main script. Data requirements still apply.

Experimental instructions

docs/experimental_instruction_example.png shows instructions for the COMPLEX
condition. The SIMPLE condition uses similar instructions with fewer states.

Adapted from the authors' readme.pdf in official AEA deposit 228941, V1.
The original PDF is preserved in the maintainer's external preparation archive.
