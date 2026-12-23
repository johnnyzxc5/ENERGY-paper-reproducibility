# From wind to hydrogen in Saudi Arabia

Put a wind turbine next to a machine that splits water into hydrogen. How much hydrogen do you get in a year? And what does each kilogram cost?

This repository has the calculation for six regions of Saudi Arabia and two turbines. It is the code behind the study **Techno-Economic Feasibility of Wind-Powered Hydrogen Production in Saudi Arabia: A Multi-Regional Assessment**, by Uriel Isaac Castilla Batun and Johnny Adrian Garcia Betancourt.

This is the whole idea, with the numbers of one year in region 1 and the smaller turbine:

```mermaid
flowchart LR
    A["<b>Wind</b><br>4.3 to 6.2 m/s,<br>depending on the month"] --> B["<b>Turbine</b>, 600 kW<br>gives 452,817 kWh"]
    B -- "313,465 kWh" --> C["<b>Electrolyzer</b>, 39 kW<br>needs 50 kWh<br>per kilogram"]
    C --> D["<b>6,269 kg of hydrogen</b><br>at 7.21 USD<br>per kilogram"]
    B -- "139,352 kWh<br>left over" --> E["<b>Sold to the grid</b><br>at 0.03 USD per kWh"]
```

## Learn how it works

Three short [tutorials](tutorials/README.md) follow the calculation from the wind to the price. You can read them with a calculator at hand, or run them in MATLAB.

1. [How much electricity does the wind give?](tutorials/01-from-wind-to-electricity.md)
2. [How much hydrogen comes out?](tutorials/02-from-electricity-to-hydrogen.md)
3. [What does a kilogram cost?](tutorials/03-what-does-a-kilogram-cost.md)

## Try it in two minutes

[Download the repository](https://github.com/johnnyzxc5/ENERGY-paper-reproducibility/archive/refs/heads/main.zip) or clone it, open MATLAB in its folder, and type:

```matlab
setup_tutorials          % tells MATLAB where the files are
play_with_the_plant      % opens a window with sliders
```

Choose a region and a turbine. Then change the size of the electrolyzer, the price of the machines, the interest or the price of the electricity, and see what happens to the hydrogen.

![A window with a chart of the twelve months on the left and four sliders on the right](tutorials/images/play_with_the_plant.png)

## Results of the study

| | Small turbine: electricity (kWh a year) | hydrogen (kg a year) | cost (USD per kg) | Large turbine: electricity (kWh a year) | hydrogen (kg a year) | cost (USD per kg) |
|---|---:|---:|---:|---:|---:|---:|
| Region 1 | 452,817 | 6,269 | 7.209 | 2,456,205 | 6,833 | -3.576 |
| Region 2 | 273,054 | 4,424 | 12.547 | 1,287,295 | 4,793 | 4.035 |
| Region 3 | 268,664 | 5,006 | 12.872 | 1,250,214 | 6,833 | 6.628 |
| Region 4 | 397,418 | 6,089 | 8.442 | 2,111,812 | 6,833 | -1.234 |
| Region 5 | 392,561 | 6,066 | 8.563 | 2,076,782 | 6,833 | -0.980 |
| Region 6 | 382,353 | 6,124 | 8.846 | 2,021,281 | 6,833 | -0.571 |

The small turbine is one of 600 kW, 50 m above the ground. The large one is of 2300 kW, at 100 m. The full tables are in [results/reference](results/reference/).

The large turbine gives about five times the electricity and hardly more hydrogen, because the electrolyzer is already full ([lesson 2](tutorials/02-from-electricity-to-hydrogen.md) shows why). Some costs are below zero because of the way the calculation shares the costs and the income between the hydrogen and the electricity that is sold ([lesson 3](tutorials/03-what-does-a-kilogram-cost.md#a-cost-below-zero) explains it).

## What to keep in mind

* The model uses one average wind speed per month. It does not see calm and windy hours.
* The prices, the 8 % interest and the 25 years are assumptions of the study, not current market prices.
* These are calculations. No plant was built or measured, and the repository does not include the original wind measurements.

## Check the numbers yourself

```matlab
run_reproduction
```

It repeats the calculation with the original program, compares every annual result with the stored tables, and ends with `PASS` if they match. It needs MATLAB and no toolboxes. [Reproducing the numbers](docs/REPRODUCTION.md) explains what it writes and how it compares, and [VALIDATION.md](VALIDATION.md) records our own run.

## Where things are

| Path | Contents |
|---|---|
| `tutorials/` | The three lessons, their code and their pictures |
| [`code/ESP2.m`](code/ESP2.m) | The original program of the study, unchanged |
| [`run_reproduction.m`](run_reproduction.m) | Runs the original program and checks its results |
| [`results/reference/`](results/reference/) | The tables and figures of the study |
| [`docs/REPRODUCTION.md`](docs/REPRODUCTION.md) | The details of the model and of the checks |
| [`provenance/source_manifest.json`](provenance/source_manifest.json) | Where each file comes from |

The article itself is not in this repository.

## License and citation

The code is under the [MIT license](LICENSE). The results, the figures and the article have separate rights: see [LICENSING.md](LICENSING.md) and [RIGHTS.md](RIGHTS.md). To cite this work, use [CITATION.cff](CITATION.cff).
