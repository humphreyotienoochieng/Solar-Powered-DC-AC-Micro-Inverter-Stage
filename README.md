☀️ Solar-Powered DC-AC Micro-Inverter Stage (300W)

This repository hosts a high-fidelity power electronics simulation of a two-stage inverter system designed for solar energy conversion.

The project was developed exclusively in PLECS to leverage its superior piecewise linear (PWL) modeling, ensuring high computational efficiency and precise switching-cycle analysis.

🚀 Project Overview

The objective of this design is to convert a variable 24V DC input (typical of a battery bank or solar PV string) into a stable, grid-standard 230V AC RMS output.

The architecture utilizes:

A high-frequency DC-DC Boost Converter

A single-phase Full-Bridge (H-Bridge) inverter

Sinusoidal Pulse Width Modulation (SPWM) control

🛠 Technical Specifications
Parameter	Value
Input Voltage ($V_{in}$)	24V DC
Output Voltage ($V_{out}$)	230V AC (RMS)
Rated Power	300W
DC-DC Switching Frequency	100 kHz
Inverter Switching Frequency	20 kHz
Efficiency Target	90%

🏗 System Architecture
1️⃣ High-Frequency Boost Stage

To achieve a 90% efficiency target at 100 kHz, the boost stage operates in Continuous Conduction Mode (CCM).

Key Design Elements:

Input Pi ($\pi$) Filter
A dual-capacitor inductor network ($C-L-C$) prevents 100 kHz switching noise from propagating back to the DC source.

Inductor Design
Calculated at 55 µH to maintain a 30% current ripple ratio.

DC Bus Regulation
Boosted and regulated to 380V DC, providing sufficient headroom for the AC peak voltage.

2️⃣ Full-Bridge Inverter & SPWM Control

The H-Bridge converts the 380V DC bus into a sinusoidal AC waveform.

Control & Filtering:

Modulation Technique
Sinusoidal PWM compares:

A 50 Hz sinusoidal reference

A 20 kHz triangular carrier

Output Filter
A high-order LC low-pass filter:

$L = 12.8 \text{ mH}$

$C = 2.2 \mu \text{F}$

Cutoff Frequency ≈ 1 kHz

This effectively eliminates switching harmonics and delivers a clean sine wave.

📈 Why PLECS?

This project was implemented in PLECS because it is widely regarded as an industry-standard tool for system-level power electronics simulation.

⚡ Speed

PLECS models switching events as ideal instantaneous transitions, enabling:

Fast simulation of 50 Hz cycles

Accurate 100 kHz switching resolution

🎯 Accuracy

Reliable verification of control logic

Accurate filter performance validation

Avoids convergence issues common in SPICE-based simulators

📊 Clarity

Simulation results clearly demonstrate:

Startup transient behavior

DC bus stabilization

Steady-state AC waveform generation

📊 Simulation Results

The PLECS simulation demonstrates:

The inverter reaches steady-state operation within 50 ms, with stable 380V DC bus regulation and clean 230V RMS sinusoidal output.

Clean startup sequence

Steady-state reached within 50 ms

Minimal Total Harmonic Distortion (THD)

Properly tuned LC filter and SPWM logic

Stable performance under high-power AC loading conditions.