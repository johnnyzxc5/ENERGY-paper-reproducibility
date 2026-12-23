# From wind to a kilogram of hydrogen, step by step

Three short lessons that follow the whole calculation of the study. Each one starts with a question, answers it with a few lines of MATLAB that you can run, and ends with something to try on your own.

| | Question | What you will see |
|---|---|---|
| 1 | [How much electricity does the wind give?](01-from-wind-to-electricity.md) | With 30 % more wind, a turbine gives 2.6 times more power |
| 2 | [How much hydrogen comes out?](02-from-electricity-to-hydrogen.md) | Five times more electricity gives only 9 % more hydrogen |
| 3 | [What does a kilogram cost?](03-what-does-a-kilogram-cost.md) | Why one of the answers is below zero |

You can read them without running anything: every step is a multiplication or a division that you can check with a calculator. To run them you need MATLAB (we used R2026a) and no toolboxes.

## How to run them

Open MATLAB in the main folder of the repository and type `setup_tutorials` once. It tells MATLAB where the files are. Then open a lesson and run it one block at a time with **Ctrl+Enter**:

```matlab
setup_tutorials
edit lesson01_from_wind_to_electricity
```

If you would rather start by playing, type `play_with_the_plant`. Choose a region and a turbine, drag the sliders, and watch how much hydrogen you get and what it costs.

![A window with a chart of the twelve months on the left and four sliders on the right](images/play_with_the_plant.png)

## Words you will meet

| Word | What it means here |
|---|---|
| m/s | Meters per second. 5 m/s is 18 km/h |
| kW | How fast energy is being used or produced. A small heater uses 2 kW |
| kWh | An amount of energy. The same heater uses 6 kWh in three hours |
| Electrolyzer | A machine that uses electricity to split water into hydrogen and oxygen |
| Small and large turbine | One of 600 kW, 50 m above the ground, and one of 2300 kW, at 100 m |
| Region 1 to region 6 | The six places in Saudi Arabia that the study compares. The files call them R1 to R6 |

The numbers that the study starts from (the wind of each month, the two turbines and the prices) are all in [wind_data.m](wind_data.m). They are the same ones that the [original program](../code/ESP2.m) uses.

The pictures are made by the lessons themselves. `make_images` draws them again.
