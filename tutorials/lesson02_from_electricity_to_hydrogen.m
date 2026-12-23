%% Lesson 2. From electricity to hydrogen
% Read it next to the page 02-from-electricity-to-hydrogen.md.
% Run it one block at a time with Ctrl+Enter.
d = wind_data();
blue = [.145 .490 .878]; orange = [.957 .447 .188];
turbine = power_from_wind(d.wind50(1,:), d.small) .* d.hours;      % kWh of each month, region 1

%% Step 1. A month with more electricity than the electrolyzer can take
fits = d.electrolyzer * d.hours;                                   % the most it can use
used = min(turbine, fits);
sold = turbine - used;
hydrogen = used / d.kwh_per_kg;
report = @(k) fprintf(['%s: the turbine gives %.0f kWh and the electrolyzer can take %.0f\n' ...
    '     %.0f kWh make %.1f kg of hydrogen and %.0f kWh are sold\n'], ...
    d.months(k), turbine(k), fits(k), used(k), hydrogen(k), sold(k));
report(1)

%% Step 2. A month with less
report(10)

%% Step 3. The whole year
stored = readtable('annual_hydrogen_surplus.csv');
fprintf('\nIn a year: %.2f kg of hydrogen (the study says %.2f)\n', sum(hydrogen), stored.hydrogen_50m_kg(1));
fprintf('           %.0f kWh sold      (the study says %.0f)\n', sum(sold), stored.surplus_50m_kwh(1));

%% Step 4. A turbine that gives five times more electricity
big = power_from_wind(d.wind100(1,:), d.large) .* d.hours;
big_used = min(big, fits);
fprintf('\nThe large turbine gives %.1f times the electricity\n', sum(big)/sum(turbine));
fprintf('and %.0f %% more hydrogen: %.1f kg\n', 100*(sum(big_used)/sum(used) - 1), sum(big_used)/d.kwh_per_kg);
fprintf('The most that this electrolyzer can make in a year is %.1f kg\n', sum(fits)/d.kwh_per_kg);

%% Figure: where the electricity of each month goes
f = figure('Name', 'lesson02_months', 'Position', [100 100 900 460]);
ax = axes(f); hold(ax, 'on');
b = bar(ax, [used; sold]'/1000, .6, 'stacked', 'EdgeColor', 'w', 'LineWidth', 1);
b(1).FaceColor = blue; b(2).FaceColor = orange;
limit = stairs(ax, .5:12.5, [fits fits(end)]/1000, 'Color', [.15 .15 .15], 'LineWidth', 1.5);
set(ax, 'XTick', 1:12, 'XTickLabel', d.months, 'FontSize', 13, 'TickLength', [0 0], 'YGrid', 'on');
xlim(ax, [.4 12.6]); ylim(ax, [0 100]); box(ax, 'off');
ylabel(ax, 'Thousands of kWh');
title(ax, 'Region 1, small turbine');
legend(ax, [b(2) b(1) limit], ["Sold to the grid" "Used to make hydrogen" "The most that the electrolyzer can take"], ...
    'Location', 'northeast', 'Box', 'off');

%% Figure: the two turbines in a year
f = figure('Name', 'lesson02_two_turbines', 'Position', [100 100 900 300]);
ax = axes(f); hold(ax, 'on');
parts = [sum(used) sum(sold); sum(big_used) sum(big - big_used)]/1000;
b = barh(ax, parts, .5, 'stacked', 'EdgeColor', 'w', 'LineWidth', 1.5);
b(1).FaceColor = blue; b(2).FaceColor = orange;
set(ax, 'YDir', 'reverse', 'YTick', 1:2, 'YTickLabel', ["small turbine" "large turbine"], ...
    'FontSize', 13, 'TickLength', [0 0], 'XGrid', 'on');
kilos = [sum(used) sum(big_used)]/d.kwh_per_kg;
for k = 1:2
    text(ax, sum(parts(k,:)) + 25, k, compose("%s kg of hydrogen", addcomma(kilos(k))), 'FontSize', 13);
end
xlim(ax, [0 3400]); ylim(ax, [.4 2.6]); box(ax, 'off');
xlabel(ax, 'Electricity in a year (thousands of kWh)');
legend(ax, ["Used to make hydrogen" "Sold to the grid"], 'Location', 'northoutside', 'Orientation', 'horizontal', 'Box', 'off');

function s = addcomma(x)
% 6269 -> "6,269"
s = string(regexprep(sprintf('%.0f', x), '(\d)(?=(\d{3})+$)', '$1,'));
end
