clc; clear;

% Global assumptions
efficiency = 0.90;
Safety_Factor = 1.20;

% Mission Cases
cases(1).name = "Short-lived High-Power";
cases(1).orbital_period_min = 95;
cases(1).eclipse_min = 35;
cases(1).power_w = 250;
cases(1).voltage_v = 28;
cases(1).type = "short_high_power";

cases(2).name = "Long-lived Low-Power";
cases(2).orbital_period_min = 95;
cases(2).eclipse_min = 35;
cases(2).power_w = 80;
cases(2).voltage_v = 28;
cases(2).type = "long_low_power";

% Run 
for k = 1:length(cases)
    result = computeRequirements(cases(k), efficiency, Safety_Factor);
    disp("_____________________________________________________________")
    disp(result)
end
