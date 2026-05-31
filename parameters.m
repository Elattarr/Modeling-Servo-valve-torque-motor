clear; clc; close all;


%% Torque Motor Parameters
Ki = 0.556; % Current gain (Nm/A)
fth = 0.002; % Armature damping coefficient (Nms)
J = 5e-7; % Moment of inertia of rotor (kg·m²)
Kth = 9.45e-4; % Armature rotational angle torque gain
Kfb = 1; % Servoactuator feedback gain (A/m)
%% Flapper Valve Parameters
Lf = 9e-3; % Flapper length (m)
Ls = 30e-3; % Mechanical feedback spring length (m)
xi = 30e-6; % Flapper limiting displacement (m)
df = 0.5e-3; % Flapper diameter (m)
Rs = 5000; % Equivalent flapper seat material damping coefficient (N·s/m)
KLf = 5e6; % Flapper seat equivalent stiffness (N/m)
dfn = 0.5e-3; % Hydraulic amplifier nozzle diameters (m)
d5 = 0.6e-3; % Diameter of return orifice (m)
Af = pi * df^2 / 4; % Flapper nozzle area (m²)
AN = pi * dfn^2 / 4; % Flapper valve nozzle area (m²)

%% Hydraulic Oil Properties
Ro = 867; % Oil density (kg/m³)
B = 1.5e9; % Bulk modulus of oil (Pa)

%% Spool Valve Parameters
ds = 4.6e-3; % Spool diameter (m)
Vo = 2e-6; % Initial oil volume in spool side chamber (m³)
V3 = 5e-6; % Initial volume of oil in return chamber (m³)
ms = 0.02; % Spool mass (kg)
Omiga = 2e-3; % Spool port width (m)
c = 2e-6; % Spool radial clearance (m)
fs = 2; % Spool damping coefficient (Ns/m)
Ks = 900; % Feedback spring stiffness (N/m)
As = pi * ds^2 / 4; % Spool area (m²)

%% System Pressures
Ps = 290e5; % Supply pressure (Pa)
Pt = 0; % Return pressure (Pa)

%% Hydraulic Cylinder Parameters
Ap = 12.5e-4; % Piston area (m²)
Vc = 100e-6; % Initial volume of oil in cylinder chamber (m³)
mp = 10; % Piston mass (kg)
fp = 1000; % Friction coefficient on piston (Ns/m)
Ky = 0; % Piston loading coefficient

%% Internal Leakage Resistance 
Ri = 10e14; % Resistance to internal leakage (Pa·s/m³)

%% Flexible Tube Rotational Stiffness
KT = 15; % Flexible tube rotational stiffness

%% Flow Coefficients
CD = 0.611; % Discharge coefficient0.55
Cd = 0.611; % Discharge coefficient0.55
Cdro = CD * sqrt(2 / Ro);
C12 = Cdro * AN;
C34 = Cdro * pi * dfn;
C5 = Cdro * pi * d5^2 / 4;
Af=pi/4*df^2;
