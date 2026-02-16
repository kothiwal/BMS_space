function out = computeRequirements(mission, eff, Safety_Factor)
% Time conversion
t_orbit_hr = mission.orbital_period_min / 60;
t_eclipse_hr = mission.eclipse_min / 60;

cycles_per_day = 24 / t_orbit_hr;

% Energy
E_eclipse = mission.power_w * t_eclipse_hr;
E_required = (E_eclipse * Safety_Factor) / eff;

% Capacity
C_usable = E_required / mission.voltage_v;

% Current
I_avg = mission.power_w / mission.voltage_v;

% SOC window + DoD
[DoD, soc_window] = recommendSOCwindow(mission.type);

C_installed = C_usable / DoD;
C_rate_avg = I_avg / C_installed;

% Output structure
out.Mission = mission.name;
out.Cycles_per_day = cycles_per_day;
out.Eclipse_energy_Wh = E_eclipse;
out.Required_energy_Wh = E_required;
out.Usable_capacity_Ah = C_usable;
out.Installed_capacity_Ah = C_installed;
out.Avg_current_A = I_avg;
out.Avg_C_rate = C_rate_avg;
out.SOC_window_percent = soc_window;

end
