%% Lesson 3. What does a kilogram cost?
% Read it next to the page 03-what-does-a-kilogram-cost.md.
% Run it one block at a time with Ctrl+Enter.
d = wind_data();
blue = [.145 .490 .878]; orange = [.957 .447 .188]; aqua = [0 .722 .580];
energy = readtable('annual_energy.csv');                 % results of the study, one row per region
gas = readtable('annual_hydrogen_surplus.csv');
money = readtable('economic_results.csv');

%% Step 1. A machine that you pay for during 25 years
growth = (1 + d.interest)^d.years;
payment = d.interest*growth/(growth - 1);                % share of the price paid every year
yearly = payment + d.maintenance;
fprintf('For every 1000 USD of machine you pay %.2f USD a year,\n', 1000*payment);
fprintf('and %.2f USD more to maintain it: %.2f USD\n\n', 1000*d.maintenance, 1000*yearly);

%% Step 2. What does one kWh cost?
turbine = d.small.size * d.usd_per_kw * yearly;          % USD per year
kwh_cost = turbine / energy.energy_50m_kwh(1);
fprintf('The small turbine costs %.0f USD a year and gives %.0f kWh\n', turbine, energy.energy_50m_kwh(1));
fprintf('Each kWh costs %.3f USD (the study says %.3f)\n\n', kwh_cost, money.electricity_50m_usd_per_kwh(1));

%% Step 3. What does one kilogram cost?
kilos = gas.hydrogen_50m_kg(1);
electricity = d.kwh_per_kg * kwh_cost;
machine = d.electrolyzer * d.usd_per_kw * yearly / kilos;
sales = gas.surplus_50m_kwh(1) * d.selling_price / kilos;
small = [electricity, machine, -sales, electricity + machine - sales];
show = @(c) fprintf(['  electricity        %7.3f USD\n  electrolyzer       %7.3f USD\n' ...
    '  electricity sold   %7.3f USD\n  one kilogram       %7.3f USD\n'], c);
fprintf('Region 1, small turbine:\n'); show(small)
fprintf('  (the study says    %7.3f)\n\n', money.hydrogen_50m_usd_per_kg(1));

%% Step 4. The same with the large turbine
kilos = gas.hydrogen_100m_kg(1);
kwh_cost = d.large.size * d.usd_per_kw * yearly / energy.energy_100m_kwh(1);
electricity = d.kwh_per_kg * kwh_cost;
machine = d.electrolyzer * d.usd_per_kw * yearly / kilos;
sales = gas.surplus_100m_kwh(1) * d.selling_price / kilos;
large = [electricity, machine, -sales, electricity + machine - sales];
fprintf('Region 1, large turbine:\n'); show(large)
fprintf('  (the study says    %7.3f)\n\n', money.hydrogen_100m_usd_per_kg(1));

%% Step 5. What if the electricity sells for less?
for price = [0.03 0.02 0.01 0]
    fprintf('Selling at %.2f USD per kWh, one kilogram costs %6.2f USD\n', price, ...
        electricity + machine - gas.surplus_100m_kwh(1)*price/kilos);
end

%% Figure: what the price is made of
f = figure('Name', 'lesson03_pieces', 'Position', [100 100 1000 360]);
t = tiledlayout(f, 1, 2, 'TileSpacing', 'compact');
rows = ["electricity" "electrolyzer" "electricity sold" "one kilogram"];
both = {small, large}; names = [d.small.name d.large.name];
for k = 1:2
    ax = nexttile(t); hold(ax, 'on');
    c = both{k};
    b = barh(ax, c, .55, 'EdgeColor', 'none', 'FaceColor', 'flat');
    b.CData = [blue; blue; orange; .35 .35 .35];
    for j = 1:4
        side = {'left', 'right'}; gap = [.25 -.25];
        text(ax, c(j) + gap(1 + (c(j) < 0)), j, sprintf('%.2f', c(j)), 'FontSize', 13, ...
            'HorizontalAlignment', side{1 + (c(j) < 0)});
    end
    set(ax, 'YDir', 'reverse', 'YTick', 1:4, 'YTickLabel', rows, 'FontSize', 13, 'TickLength', [0 0], 'XGrid', 'on');
    xlim(ax, [-12.5 10.5]); xlabel(ax, 'USD per kilogram of hydrogen');
    title(ax, "Region 1, " + names(k)); box(ax, 'off'); xline(ax, 0, 'Color', [.4 .4 .4]);
    if k == 2, ax.YTickLabel = []; end
end

%% Figure: the six regions
f = figure('Name', 'cost_by_region', 'Position', [100 100 900 440]);
ax = axes(f); hold(ax, 'on');
b = bar(ax, [money.hydrogen_50m_usd_per_kg money.hydrogen_100m_usd_per_kg], .75, 'EdgeColor', 'w', 'LineWidth', 1.5);
b(1).FaceColor = blue; b(2).FaceColor = orange;
for k = 1:2
    y = b(k).YEndPoints; up = y >= 0;
    text(ax, b(k).XEndPoints(up), y(up) + .3, compose('%.1f', y(up)), 'FontSize', 12, ...
        'HorizontalAlignment', 'center', 'VerticalAlignment', 'bottom');
    text(ax, b(k).XEndPoints(~up), y(~up) - .3, compose('%.1f', y(~up)), 'FontSize', 12, ...
        'HorizontalAlignment', 'center', 'VerticalAlignment', 'top');
end
set(ax, 'XTick', 1:6, 'XTickLabel', "region " + (1:6), 'FontSize', 13, 'TickLength', [0 0], 'YGrid', 'on');
ylim(ax, [-6 17]); box(ax, 'off'); yline(ax, 0, 'Color', [.4 .4 .4]);
ylabel(ax, 'USD per kilogram'); title(ax, 'Cost of a kilogram of hydrogen in the model');
legend(ax, b, [d.small.name d.large.name], 'Location', 'north', 'Orientation', 'horizontal', 'Box', 'off');
