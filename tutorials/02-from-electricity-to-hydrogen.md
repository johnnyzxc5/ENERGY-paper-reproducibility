# Lesson 2. How much hydrogen comes out?

Code for this lesson: [lesson02_from_electricity_to_hydrogen.m](lesson02_from_electricity_to_hydrogen.m)

Put a small cup under a tap. If you open the tap a little, the cup takes all the water. If you open it completely, most of the water ends up in the sink.

In this lesson the tap is the turbine and the cup is the **electrolyzer**, the machine that uses electricity to split water into hydrogen and oxygen. The one in the study can take up to 39 kW, and it needs 50 kWh to make one kilogram of hydrogen.

## A month with too much and a month with too little

The rule is short. The electrolyzer takes what it can, and what is left over is sold to the electrical grid:

```matlab
used = min(turbine, fits);
sold = turbine - used;
hydrogen = used / d.kwh_per_kg;
```

In January, 39 kW × 744 hours = 29,016 kWh fit in the electrolyzer, and the small turbine gives a bit more than that. In October there is less wind and everything fits:

```text
Jan: the turbine gives 32208 kWh and the electrolyzer can take 29016
     29016 kWh make 580.3 kg of hydrogen and 3192 kWh are sold
Oct: the turbine gives 19433 kWh and the electrolyzer can take 29016
     19433 kWh make 388.7 kg of hydrogen and 0 kWh are sold
```

![Electricity of each month in region 1, split into what makes hydrogen and what is sold](images/lesson02_months.png)

The black line is the edge of the cup. It goes up and down a little because the months do not have the same number of days.

```text
In a year: 6269.29 kg of hydrogen (the study says 6269.29)
           139352 kWh sold      (the study says 139352)
```

## A bigger tap and the same cup

Now we change the turbine for the large one and leave the electrolyzer as it was:

```text
The large turbine gives 5.4 times the electricity
and 9 % more hydrogen: 6832.8 kg
The most that this electrolyzer can make in a year is 6832.8 kg
```

![Electricity of the two turbines in a year. The part that makes hydrogen is almost the same](images/lesson02_two_turbines.png)

The cup was almost full already. The large turbine fills it to the edge in five of the six regions, and nearly all the extra electricity is sold. The exception is region 2, because of the three months without electricity that we saw in lesson 1.

## What the calculation simplifies

It compares whole months: what the turbine gives in a month with what the electrolyzer can take in that month. Real days are less regular. On a calm day the electrolyzer would not have enough, and on a windy day it would have too much. So, for the same electricity, a real electrolyzer would make this much hydrogen or less, unless it also bought electricity from the grid.

## Try it yourself

1. We buy an electrolyzer twice as big, 78 kW. Do we get twice as much hydrogen with the small turbine?
   <details><summary>Answer</summary>

   No. We get 8,293 kg instead of 6,269, which is 32 % more. The cup is bigger, but the tap is the same, and now the electrolyzer works at 61 % of its capacity. After you run the lesson, you can check it with `sum(min(turbine, 78*d.hours)) / 50`.
   </details>

2. And with the large turbine?
   <details><summary>Answer</summary>

   Yes, exactly twice: 13,665.6 kg. There was electricity to spare. Try it in the window: type `play_with_the_plant`, choose the large turbine and move the first slider.
   </details>

Next: [what does a kilogram cost?](03-what-does-a-kilogram-cost.md)
