# Lesson 1. How much electricity does the wind give?

Code for this lesson: [lesson01_from_wind_to_electricity.m](lesson01_from_wind_to_electricity.m)

Put your hand out of the window of a car at 30 km/h and you feel the air. At 90 km/h it pushes your arm back. The energy that the wind carries grows very fast with its speed: when it blows twice as fast, it carries eight times more.

A wind turbine lives from that, and it explains almost everything in this lesson.

## One month by hand

The study starts from a table with the average wind of each month. In January, in region 1 and 50 m above the ground, it is 4.75 m/s, which is about 17 km/h.

The turbine has a table too, called its **power curve**. It says how much power the turbine gives with each wind speed. For 4.75 m/s, the small turbine gives 43.29 kW.

January has 31 × 24 = 744 hours, so we only have to multiply:

```text
43.29 kW x 744 hours = 32208 kWh
```

Do the same with the other eleven months, add them up, and you have the year:

```text
The twelve months add up to 452817 kWh (the study says 452817)
```

This is a turbine of 600 kW, and in January it gives 43. The 600 are for a strong wind. With a gentle one it gives much less, and we can see how much in its curve.

## A little more wind, a lot more power

![Power of the two turbines for each wind speed, with one dot per month of region 1](images/lesson01_curves.png)

The curves start at zero and climb faster and faster. That is why a small change in the wind matters so much:

```text
June has 30 % more wind than January
and the turbine gives 2.6 times more power: 113.35 kW
```

![Average wind and electricity in region 1, month by month](images/lesson01_months.png)

In the top chart the months look alike. In the bottom one they do not. June, July and August give 46 % of the electricity of the whole year.

## With too little wind, nothing

Each turbine needs some wind to start: 3 m/s the small one and 4 m/s the large one. Below that speed it gives nothing. This happens to the large turbine in region 2 at the end of the year:

```text
Region 2, large turbine:
  Aug: 4.70 m/s, 113.6 kW
  Sep: 4.12 m/s,  16.9 kW
  Oct: 3.91 m/s,   0.0 kW
  Nov: 3.91 m/s,   0.0 kW
  Dec: 3.91 m/s,   0.0 kW
```

## What an average hides

An average of 3.91 m/s does not mean that the wind blows at 3.91 m/s all month. There are calm hours and windy hours, and the windy ones count for much more. Compare two months with the same average:

```text
Steady wind of 3.91 m/s:                  0.0 kW
Half the time 3.01, the other half 4.81:  67.4 kW on average
```

The study uses one number per month, so it cannot see this difference. It is a common simplification, and it is good to remember it when you look at the results. To do better, you would need the wind hour by hour.

## Try it yourself

1. How much electricity does the small turbine give in region 1 in June?
   <details><summary>Answer</summary>

   June has 720 hours: 113.35 × 720 = 81,612 kWh, two and a half times more than January.
   </details>

2. What is the best month for the small turbine in region 4?
   <details><summary>Answer</summary>

   March, with 58,411 kWh. You can ask for it like this:

   ```matlab
   d = wind_data();
   [most, month] = max(power_from_wind(d.wind50(4,:), d.small) .* d.hours)
   ```
   </details>

3. In these tables the wind at 100 m is always about 10 % faster than at 50 m. How much more energy does it carry?
   <details><summary>Answer</summary>

   1.1 × 1.1 × 1.1 = 1.33, a third more. This is one of the reasons why turbines are so tall.
   </details>

Next: [from electricity to hydrogen](02-from-electricity-to-hydrogen.md)
