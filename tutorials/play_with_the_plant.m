function fig = play_with_the_plant()
%PLAY_WITH_THE_PLANT Change the plant and watch how much hydrogen it makes.
%   Choose a region and a turbine, then drag the sliders. The window starts
%   with the numbers of the study.
d = wind_data();
blue = [.145 .490 .878]; orange = [.957 .447 .188];
fig = figure('Name', 'Play with the plant', 'NumberTitle', 'off', 'MenuBar', 'none', ...
    'Position', [80 80 1200 640]);
ax = axes(fig, 'Position', [.07 .10 .52 .80]);
panel = uipanel(fig, 'Position', [.63 .04 .35 .92], 'BorderType', 'none');
region = menu([0 .93 .44 .05], "Region " + (1:6), 'region');
turbine = menu([.48 .93 .47 .05], ["Small turbine, 50 m" "Large turbine, 100 m"], 'turbine');

% What the sliders change: text, lowest value, highest value, value in the study
sliders = {
    'Size of the electrolyzer: %.0f kW',            5,   700, d.electrolyzer
    'Price of the machines: %.0f USD per kW',     200,  2500, d.usd_per_kw
    'Interest: %.1f %% a year',                    .5,    15, 100*d.interest
    'Sold electricity: %.3f USD per kWh',           0,   .15, d.selling_price};
label = gobjects(4, 1); slider = gobjects(4, 1);
for i = 1:4
    top = .87 - .125*i;
    label(i) = uicontrol(panel, 'Style', 'text', 'Units', 'normalized', 'Position', [0 top+.045 1 .045], ...
        'HorizontalAlignment', 'left', 'FontSize', 11);
    slider(i) = uicontrol(panel, 'Style', 'slider', 'Units', 'normalized', 'Position', [0 top .95 .04], ...
        'Min', sliders{i,2}, 'Max', sliders{i,3}, 'Value', sliders{i,4}, 'Tag', sprintf('slider%d', i), ...
        'Callback', @refresh);
    addlistener(slider(i), 'ContinuousValueChange', @refresh);       % also while dragging
end
result = uicontrol(panel, 'Style', 'text', 'Units', 'normalized', 'Position', [0 .02 1 .28], ...
    'HorizontalAlignment', 'left', 'FontSize', 12, 'FontWeight', 'bold', 'Tag', 'result');
refresh();

    function h = menu(position, options, tag)
        h = uicontrol(panel, 'Style', 'popupmenu', 'Units', 'normalized', 'Position', position, ...
            'String', cellstr(options), 'FontSize', 11, 'Tag', tag, 'Callback', @refresh);
    end

    function refresh(~, ~)
        x = arrayfun(@(s) s.Value, slider);
        for j = 1:4, label(j).String = sprintf(sliders{j,1}, x(j)); end
        if turbine.Value == 1, plant = d.small; wind = d.wind50; else, plant = d.large; wind = d.wind100; end

        % Lessons 1 and 2: electricity of each month, and how much of it makes hydrogen
        made = power_from_wind(wind(region.Value,:), plant) .* d.hours;
        fits = x(1) * d.hours;
        used = min(made, fits);
        kilos = sum(used) / d.kwh_per_kg;

        % Lesson 3: what a kilogram costs
        rate = x(3)/100; growth = (1 + rate)^d.years;
        yearly = rate*growth/(growth - 1) + d.maintenance;
        kwh_cost = plant.size * x(2) * yearly / sum(made);
        cost = d.kwh_per_kg*kwh_cost + (x(1)*x(2)*yearly - sum(made - used)*x(4))/kilos;

        b = bar(ax, [used; made - used]'/1000, .6, 'stacked', 'EdgeColor', 'w');
        b(1).FaceColor = blue; b(2).FaceColor = orange;
        hold(ax, 'on');
        limit = stairs(ax, .5:12.5, [fits fits(end)]/1000, 'Color', [.15 .15 .15], 'LineWidth', 1.5);
        hold(ax, 'off'); box(ax, 'off');
        set(ax, 'XTick', 1:12, 'XTickLabel', d.months, 'FontSize', 12, 'TickLength', [0 0], 'YGrid', 'on');
        xlim(ax, [.4 12.6]); ylim(ax, [0 1.3*max([made fits])/1000]);
        ylabel(ax, 'Thousands of kWh');
        title(ax, 'Where the electricity goes');
        legend(ax, [b(2) b(1) limit], {'Sold to the grid', 'Used to make hydrogen', ...
            'The most that the electrolyzer can take'}, 'Location', 'northwest', 'Box', 'off');
        result.String = {sprintf('%.0f kg of hydrogen in a year', kilos)
            sprintf('%.0f kWh sold in a year', sum(made - used))
            sprintf('The electrolyzer works at %.0f %% of its capacity', 100*sum(used)/sum(fits))
            sprintf('One kilogram costs %.2f USD', cost)
            char(extractBefore("(below zero? Lesson 3 explains it) ", 1 + 34*(cost < 0)))};
    end
end
