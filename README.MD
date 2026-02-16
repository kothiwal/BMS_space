This small MATLAB project estimates basic battery sizing and operating requirements for a satellite operating in low Earth orbit.
The goal is to demonstrate how mission-level parameters can be translated into preliminary BMS requirements.

The program evaluates two example mission cases:
Short-lived high-power mission
Long-lived low-power mission
For each case, the script computes required energy during eclipse, battery capacity, average discharge C-rate, and a recommended SOC operating window.

Project Structure
main.m
computeRequirements.m
recommendSOCwindow.m

main.m
Defines mission cases and calls the calculation function.

computeRequirements.m
Performs all calculations for a single mission case.

recommendSOCwindow.m
Returns a recommended SOC window and depth of discharge based on mission type.

Inputs
Each mission case uses:

Orbital period (minutes)
Eclipse duration (minutes)
Average payload power (W)
Nominal battery voltage (V)

Global assumptions:

Powertrain efficiency = 0.90
Factor of Safety = 1.20

Calculations
Main equations used:

![Formulas](Formula_Sheet.jpg)

SOC Window Selection
A simple rule-based approach is used:
Short-lived high-power → 20–90 % SOC (DoD ≈ 70%)
Long-lived low-power → 40–80 % SOC (DoD ≈ 40%)
This reflects the trade-off between performance and battery lifetime.

Possible Extensions
Include temperature-dependent limits
Add Simple battery aging model
Use current, voltage and temperature-dependent model to build an algorithm that can estimate
the SoC of the battery using kalman filtration (ongoing self-initiated project)

I chose MATLAB because:
I already use it regularly for engineering work (signals, control, modeling), so I can implement and validate formulas quickly.
It's common in battery/BMS and aerospace workflows, and it's easy to extend this demo into simulation work later (e.g., Simulink battery/electrical blocks).
MATLAB makes it straightforward to work with arrays, units/time conversions, and to print/format results cleanly for a small tool.