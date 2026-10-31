# Replication: The Role of Representational and Computational Complexity in Belief Formation

Cuimin Ba, J. Aislinn Bohren, and Alex Imas — AEA Papers and Proceedings (2025).

This repository is an adaptation of the paper's official replication package for
[stats.camp](https://stats.camp), so the analysis can be run directly in the
browser.

**Open in stats.camp:**
[data_processing.do](https://stats.camp/app?open=https%3A%2F%2Fgithub.com%2Fstats-camp%2Freplication-belief-formation.git&file=data_processing.do) ·
[analysis.do](https://stats.camp/app?open=https%3A%2F%2Fgithub.com%2Fstats-camp%2Freplication-belief-formation.git&file=analysis.do)

## The experiment

Participants observed a signal and reported posterior beliefs over which "bag"
generated it. The SIMPLE treatment has two states; the COMPLEX treatment has
five. The paper studies how representational and computational complexity shape
over- and underreaction to information, using reported posteriors and the order
in which participants clicked on states.

## Contents

| Path | Description |
| --- | --- |
| `data_processing.do` | Cleans the raw data into analysis datasets |
| `analysis.do` | Figures and statistical tests |
| `data/raw/v14.csv` | Reported posteriors, SIMPLE treatment |
| `data/raw/v14_timing.xls` | Click order, SIMPLE treatment |
| `data/clean/simple.dta`, `simple.xls` | Authors' cleaned SIMPLE dataset |
| `figures/` | The authors' figure outputs, with neutral SVG descriptions, for comparison |
| `matlab/` | Structural estimation code (MATLAB, not runnable in stats.camp) |
| `docs/readme.txt` | Package README adapted for stats.camp |
| `docs/experimental_instruction_example.png` | Example experimental instructions |

## What runs

- The SIMPLE-treatment pipeline runs end to end in stats.camp:
  `data_processing.do` section 2 imports the raw CSV and Excel files, applies
  the pre-registered sample restrictions, computes the overreaction ratio,
  merges in the click data and rebuilds `data/clean/simple.dta`; `analysis.do`
  draws the SIMPLE histogram and the overreaction-ratio figure and writes the
  SVG files. On 2026-10-15 both scripts were run in the native engine on
  scratch copies and compared with a reference run.
- The rebuilt `simple.dta` differs from the reference run and deposited file
  in `ba`, `bb` (66 rows, e.g. `60` versus `60.000004`) and `ratio` (25 rows)
  because the engine's `import delimited` stores decimal columns as `double`
  and integers as `long`, while the reference import uses `float` and `byte`.
  The reference run's regenerated file equals the deposit exactly.
- The auxiliary `export excel` to `.xls` errors (the engine writes `.xlsx`
  only).
- The COMPLEX raw data (`v8.dta`, `v8_timing.dta`) is **not yet public** — the
  authors state it is in use by an ongoing project and will be added to the
  package in a future update. Sections that read `complex.dta` or
  `all_data.dta` therefore fail in the reference run as well. After `clear all`
  the reference run keeps an empty 0-observation dataset and saves an empty `complex.dta`, whereas the
  engine reports `No dataset loaded` and keeps the previous data, so the two
  programs run the final `regress` lines on different artefact data; the
  engine then prints `-0` for an exactly zero coefficient and aborts the
  cluster-robust fit with `Submatrix is not invertible`.
- Figures: since 2026-10-15 the histogram draws `barwidth(0.3)` bars in x
  units with the reference `ylabel(#5)` labels (0 to 80 by 20), the ratio figure
  renders `{&omega}{subscript:N}` as ω with a subscript and keeps its legend
  inside at `position(2) ring(0)`; both match the reference renderings. The authors'
  figure graphics are in `figures/` and the three renderings are compared in
  `aea_replication/figure_comparison.html` in the main repository.

## Changes from the original package

- Data and figure paths were rewritten relative to the repository root
  (the original package used `../raw data/…` and `../analysis data/…`).
- Files were reorganized into `data/raw`, `data/clean`, `figures/`, `matlab/`,
  and `docs/`; the two `.do` files moved to the repository root.
- SVG metadata descriptions were made neutral; figure graphics are unchanged.
- The package README was adapted as `docs/readme.txt` for stats.camp. The
  original PDF is preserved in the maintainer's external preparation archive.
- `import delimited using "<file>"` became `import delimited "<file>"` and
  `export excel <name>` became `export excel using "<file>"` (the forms the
  engine parses today; the command semantics are unchanged).
- The deprecated `cluster(id)` regression option was modernized to
  `vce(cluster id)`.
- No analysis code was changed.

## Source and attribution

Ba, Cuimin, J. Aislinn Bohren, and Alex Imas. 2025. "Data and Code for: The
Role of Representational and Computational Complexity in Belief Formation."
American Economic Association [publisher], Inter-university Consortium for
Political and Social Research [distributor].
[https://doi.org/10.3886/E228941V1](https://doi.org/10.3886/E228941V1)

All data and code are © the original authors and are redistributed here, with
adaptations described above, from the AEA Data and Code Repository deposit.
Please cite the paper and the replication package if you use these materials.
