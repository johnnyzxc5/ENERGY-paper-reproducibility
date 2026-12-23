function kw = power_from_wind(wind, turbine)
%POWER_FROM_WIND Power that a turbine gives (kW) with a steady wind (m/s).
%   It joins the known points of the turbine with a smooth curve, as the study does.
kw = interp1(turbine.curve(1,:), turbine.curve(2,:), wind, 'pchip', 0);
kw(wind < turbine.starts_at) = 0;          % with too little wind the turbine does not turn
end
