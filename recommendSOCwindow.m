function [DoD, soc_window] = recommendSOCwindow(type)

type = lower(type);

if type == "short_high_power"
    
    DoD = 0.70;
    soc_window = [20 90];

elseif type == "long_low_power"
    
    DoD = 0.40;
    soc_window = [40 80];

else
    
    DoD = 0.50;
    soc_window = [30 80];

end

end
