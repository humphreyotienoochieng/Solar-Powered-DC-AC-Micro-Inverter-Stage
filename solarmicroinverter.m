%% Power Inverter Design Script (Solar Micro-Inverter Stage)
% Targeted for 300W, 230V AC Output
clear; clc;

%% 1. Global Specifications
P_out = 300;             % Rated Output Power (Watts)
V_in_nom = 24;           % Nominal Input DC Voltage (Volts)
V_out_rms = 230;         % Target AC Output (Volts RMS)
V_bus = 380;             % DC Bus Voltage (Volts)
eta = 0.90;              % Efficiency Target (90%)
f_ac = 50;               % AC Frequency (Hz)

%% 2. DC-DC Boost Converter Stage
f_sw_boost = 100e3;      % Switching Frequency (100 kHz)
ripple_i_ratio = 0.30;   % 30% Inductor Current Ripple
ripple_v_bus = 0.01;     % 1% DC Bus Voltage Ripple

% Calculations
P_in = P_out / eta;
I_in_avg = P_in / V_in_nom;
Duty_boost = 1 - (V_in_nom * eta / V_bus);

delta_i_L = ripple_i_ratio * I_in_avg;
L_boost = (V_in_nom * Duty_boost) / (f_sw_boost * delta_i_L); % ~55uH

I_out_dc = P_out / V_bus;
C_bus = (I_out_dc * Duty_boost) / (f_sw_boost * (V_bus * ripple_v_bus));

%% 3. Input Pi Filter (EMI/Transient Management)
% Targeted to attenuate 100kHz switching noise
f_cut_pi = 7e3;          % Cutoff frequency (~7kHz)
L_pi = 4.7e-6;           % Standard Value 4.7uH

% Calculate required capacitance for the Pi filter cutoff
C_pi = 1 / (L_pi * (2 * pi * f_cut_pi)^2); % Resulting bulk capacitance

%% 4. Full-Bridge Inverter & Output LC Filter
f_sw_inv = 20e3;         % Switching Frequency (20 kHz)
f_cut_inv = 1e3;         % Output Filter Cutoff (1 kHz)
ripple_i_out = 0.20;     % 20% Ripple on Output Inductor

% Peak values for filter sizing
V_peak = V_out_rms * sqrt(2);
I_peak = (P_out * sqrt(2)) / V_out_rms;

% Output Inductor (L_f)
delta_i_f = ripple_i_out * I_peak;
L_filter = V_bus / (4 * f_sw_inv * delta_i_f); % ~12.8mH

% Output Capacitor (C_f)
C_filter = 1 / (L_filter * (2 * pi * f_cut_inv)^2); % ~2uF

%% 5. Display Results for PLECS
fprintf('--- Boost Stage ---\n');
fprintf('Duty Cycle: %.3f\n', Duty_boost);
fprintf('Boost Inductor: %.2f uH\n', L_boost * 1e6);
fprintf('DC Bus Capacitor: %.2f uF\n\n', C_bus * 1e6);

fprintf('--- Input Pi Filter ---\n');
fprintf('Filter Inductor: %.2f uH\n', L_pi * 1e6);
fprintf('Required Bulk Cap: %.2f uF\n\n', C_pi * 1e6);

fprintf('--- Output LC Filter ---\n');
fprintf('Filter Inductor (Lf): %.2f mH\n', L_filter * 1e3);
fprintf('Filter Capacitor (Cf): %.2f uF\n', C_filter * 1e6);