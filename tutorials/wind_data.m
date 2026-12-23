function d = wind_data()
%WIND_DATA The numbers that the study starts from, copied from code/ESP2.m.
%   In the wind tables there is one row per region (R1 to R6) and one column
%   per month (January to December).
d.months = ["Jan" "Feb" "Mar" "Apr" "May" "Jun" "Jul" "Aug" "Sep" "Oct" "Nov" "Dec"];
d.hours = 24*[31 28 31 30 31 30 31 31 30 31 30 31];

% Average wind speed of each month, in m/s, 50 m above the ground
d.wind50 = [
    4.75 4.63 4.72 4.72 4.46 6.19 5.86 5.51 4.92 4.26 4.34 4.40
    5.27 4.94 4.76 4.11 4.11 5.24 4.72 4.25 3.73 3.54 3.54 3.54
    4.17 4.62 4.65 4.45 4.21 5.11 4.78 4.41 4.05 4.00 3.96 3.96
    5.24 5.47 5.54 4.72 4.24 4.56 4.96 4.77 4.24 4.10 4.53 4.81
    5.01 5.06 5.25 4.67 4.10 4.62 5.74 4.96 4.53 4.36 4.29 4.39
    4.76 5.13 5.13 5.37 4.61 4.87 5.00 4.78 4.24 4.21 4.39 4.32];

% The same at 100 m
d.wind100 = [
    5.24 5.11 5.21 5.21 4.92 6.83 6.47 6.08 5.43 4.71 4.79 4.86
    5.82 5.45 5.26 4.54 4.54 5.78 5.21 4.70 4.12 3.91 3.91 3.91
    4.60 5.10 5.13 4.91 4.65 5.64 5.28 4.87 4.47 4.42 4.38 4.38
    5.78 6.04 6.11 5.21 4.68 5.04 5.48 5.27 4.68 4.53 5.01 5.31
    5.53 5.59 5.79 5.16 4.52 5.10 6.34 5.47 5.01 4.81 4.74 4.84
    5.26 5.67 5.67 5.93 5.09 5.38 5.52 5.28 4.68 4.65 4.84 4.77];

% The two turbines. "curve" has wind speeds in the first row (m/s) and the
% power that the turbine gives with each of them in the second (kW).
d.small = struct('name', "600 kW turbine at 50 m", 'size', 600, 'starts_at', 3, 'curve', [
    3.0 4.26 4.34 4.40 4.46 4.63 4.72 4.75 4.92 5.51 5.86 6.19
    0.0 26.12 28.65 30.62 32.65 38.73 42.13 43.29 50.13 77.04 95.09 113.35]);
d.large = struct('name', "2300 kW turbine at 100 m", 'size', 2300, 'starts_at', 4, 'curve', [
    4.0 4.71 4.79 4.86 4.92 5.11 5.21 5.24 5.43 6.08 6.47 6.83
    0.0 115.45 130.91 144.91 157.25 198.30 221.04 228.00 273.59 445.92 558.70 667.13]);

% The machine that makes the hydrogen, and the money
d.electrolyzer = 39;           % kW
d.kwh_per_kg = 50;             % electricity needed for one kilogram of hydrogen
d.usd_per_kw = 1000;           % price of the turbine and of the electrolyzer
d.interest = 0.08;             % per year
d.years = 25;                  % how long the machines last
d.maintenance = 0.015;         % share of the price spent every year
d.selling_price = 0.03;        % USD for each kWh sold to the grid
end
