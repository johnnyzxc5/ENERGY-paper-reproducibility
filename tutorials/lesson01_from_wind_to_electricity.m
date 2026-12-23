%% Lesson 1. From wind to electricity
% Read it next to the page 01-from-wind-to-electricity.md.
% Run it one block at a time with Ctrl+Enter.
d = wind_data();
blue = [.145 .490 .878]; orange = [.957 .447 .188];

%% Step 1. One month by hand
% January in region 1, with the small turbine.
wind = d.wind50(1, 1);
power = power_from_wind(wind, d.small);
energy = power * d.hours(1);
fprintf('January in region 1: %.2f m/s of wind on average\n', wind);
fprintf('With that wind the turbine gives %.2f kW\n', power);
fprintf('%.2f kW x %d hours = %.0f kWh\n\n', power, d.hours(1), energy);

%% Step 2. The whole year
year = power_from_wind(d.wind50(1,:), d.small) .* d.hours;
stored = readtable('annual_energy.csv');
fprintf('The twelve months add up to %.0f kWh (the study says %.0f)\n\n', ...
    sum(year), stored.energy_50m_kwh(1));

%% Step 3. A little more wind, a lot more power
june = d.wind50(1, 6);
fprintf('June has %.0f %% more wind than January\n', 100*(june/wind - 1));
fprintf('and the turbine gives %.1f times more power: %.2f kW\n\n', ...
    power_from_wind(june, d.small)/power, power_from_wind(june, d.small));

%% Step 4. With too little wind, nothing
fprintf('Region 2, large turbine:\n');
for k = 8:12
    fprintf('  %s: %.2f m/s, %5.1f kW\n', d.months(k), d.wind100(2,k), ...
        power_from_wind(d.wind100(2,k), d.large));
end

%% Step 5. What an average hides
% Two months with the same average wind. In the first one it never changes. In
% the second one it blows harder for half of the time and softer for the other half.
steady = power_from_wind(3.91, d.large);
half_and_half = mean(power_from_wind([3.01 4.81], d.large));
fprintf('\nSteady wind of 3.91 m/s:                  %.1f kW\n', steady);
fprintf('Half the time 3.01, the other half 4.81:  %.1f kW on average\n', half_and_half);

%% Figure: the curves of the two turbines
f = figure('Name', 'lesson01_curves', 'Position', [100 100 900 480]);
ax = axes(f); hold(ax, 'on');
v = linspace(2, 6.83, 400);
inside = v <= 6.19;
a = plot(ax, v(inside), power_from_wind(v(inside), d.small), 'Color', blue, 'LineWidth', 2);
b = plot(ax, v, power_from_wind(v, d.large), 'Color', orange, 'LineWidth', 2);
plot(ax, d.wind50(1,:), power_from_wind(d.wind50(1,:), d.small), 'o', 'MarkerSize', 8, ...
    'MarkerFaceColor', blue, 'MarkerEdgeColor', 'w');
plot(ax, d.wind100(1,:), power_from_wind(d.wind100(1,:), d.large), 'o', 'MarkerSize', 8, ...
    'MarkerFaceColor', orange, 'MarkerEdgeColor', 'w');
grid(ax, 'on'); box(ax, 'off'); xlim(ax, [2 7]); ylim(ax, [0 700]);
xlabel(ax, 'Wind speed (m/s)'); ylabel(ax, 'Power (kW)');
title(ax, 'A little more wind, a lot more power');
subtitle(ax, 'Each dot is one month of region 1');
legend(ax, [b a], [d.large.name, d.small.name], 'Location', 'northwest', 'Box', 'off');
set(ax, 'FontSize', 13);

%% Figure: wind and electricity month by month
f = figure('Name', 'lesson01_months', 'Position', [100 100 900 560]);
t = tiledlayout(f, 2, 1, 'TileSpacing', 'compact');
ax = nexttile(t);
bar(ax, d.wind50(1,:), .6, 'FaceColor', blue, 'EdgeColor', 'none');
title(ax, 'Average wind in region 1, 50 m above the ground (m/s)');
ax(2) = nexttile(t);
bar(ax(2), year/1000, .6, 'FaceColor', orange, 'EdgeColor', 'none');
title(ax(2), 'Electricity from the small turbine (thousands of kWh)');
for a = ax
    set(a, 'XTick', 1:12, 'XTickLabel', d.months, 'FontSize', 13, 'TickLength', [0 0], 'XGrid', 'off', 'YGrid', 'on');
    box(a, 'off');
end
ylim(ax(1), [0 7]);
