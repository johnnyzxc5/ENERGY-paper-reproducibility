# Lesson 3. What does a kilogram cost?

Code for this lesson: [lesson03_what_does_a_kilogram_cost.m](lesson03_what_does_a_kilogram_cost.m)

How much does it cost to wash your clothes once? You would take the price of the washing machine, divide it by all the washes it will do in its life, and add the electricity. We do the same here with a wind turbine and an electrolyzer. There is only one complication: you do not have the money today, and money has a price too.

## Paying for a machine during 25 years

The study assumes that both machines cost 1000 USD for each kW, last 25 years, and are paid with money at 8 % a year. As with the loan for a house, you pay the same amount every year. This is the part of the price that you pay each time, with $i = 0.08$ and $n = 25$:

```math
\frac{i\,(1+i)^n}{(1+i)^n - 1} = 0.0937
```

```text
For every 1000 USD of machine you pay 93.68 USD a year,
and 15.00 USD more to maintain it: 108.68 USD
```

After 25 years you have paid 2,342 USD for a machine of 1000.

## What does one kWh cost?

The wind is free, so the electricity costs what the turbine costs:

```text
The small turbine costs 65207 USD a year and gives 452817 kWh
Each kWh costs 0.144 USD (the study says 0.144)
```

If you read about this elsewhere, you will find it as the *levelized cost of electricity*.

## What does one kilogram cost?

There are three pieces. We pay for the 50 kWh that the kilogram needs. We pay for the electrolyzer, shared among all the kilograms of the year. And we subtract the money that comes from selling the leftover electricity, at 0.03 USD per kWh:

```text
Region 1, small turbine:
  electricity          7.200 USD
  electrolyzer         0.676 USD
  electricity sold    -0.667 USD
  one kilogram         7.209 USD
```

Almost all the cost is electricity.

## A cost below zero

With the large turbine, the same three pieces give this:

```text
Region 1, large turbine:
  electricity          5.088 USD
  electrolyzer         0.620 USD
  electricity sold    -9.284 USD
  one kilogram        -3.576 USD
```

![The three pieces of the cost with each turbine](images/lesson03_pieces.png)

A negative cost looks strange. It comes from the way this calculation shares the costs and the income. The hydrogen pays only for the electricity that it uses, and it receives all the money from the electricity that is sold. What it cost to produce the electricity that is sold is not part of the sum.

With the large turbine, 86 % of the electricity is sold, so the income is larger than the costs charged to the hydrogen. Keep this in mind if you compare these numbers with those of another study, which may share the costs in a different way.

## One assumption that changes the answer

How much depends on the price at which we sell the electricity? With the large turbine, a lot:

```text
Selling at 0.03 USD per kWh, one kilogram costs  -3.58 USD
Selling at 0.02 USD per kWh, one kilogram costs  -0.48 USD
Selling at 0.01 USD per kWh, one kilogram costs   2.61 USD
Selling at 0.00 USD per kWh, one kilogram costs   5.71 USD
```

All the prices on this page are assumptions of the study. They are not what these machines or this electricity cost today.

## The six regions

![Cost of a kilogram of hydrogen in the six regions with each turbine](images/cost_by_region.png)

The wind of lesson 1 explains the differences. In region 1 it blows the most, so each kWh is cheaper and there is more left over to sell.

## Try it yourself

1. What would a kilogram cost with the small turbine in region 1 if the interest were 4 % instead of 8 %?
   <details><summary>Answer</summary>

   5.06 USD instead of 7.21. There is no fuel to pay, so almost all the cost is paying for the machines, and that depends on the interest. You can see it with the third slider of `play_with_the_plant`.
   </details>

2. At what price would we have to sell the electricity for the hydrogen of the large turbine to cost exactly zero?
   <details><summary>Answer</summary>

   At 0.0184 USD per kWh. In a year, the electricity and the electrolyzer cost 39,006 USD, and there are 2,114,565 kWh to sell. Divide one by the other.
   </details>

You have reached the end. If you want to check every number of the study, go back to the main folder and run `run_reproduction`. [This page](../docs/REPRODUCTION.md) explains what it does.
