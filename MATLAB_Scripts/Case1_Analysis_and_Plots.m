%% Case #1: External Forced Convection Over Truck Cartage (MATLAB Analysis)
clear; clc; close all;

% =========================================================================
% 1. PASTE YOUR 7 ANSYS FLUENT VALUES HERE
% =========================================================================
U_kmh = [20, 40, 60, 80, 100, 120, 140];
U_ms  = U_kmh / 3.6;

% recorded Fluent numbers:
cfd_Ts = [33.875, 27.797, 25.554, 24.363, 23.616, 23.101, 22.722];   % ts-avg-mon [C]
cfd_Ff = [1.3023, 4.6491, 9.8043, 16.66, 25.146, 35.209, 46.811];   % ff-mon [N]
cfd_Cf = [0.003505, 0.003127731, 0.0029314944, 0.0028019797, 0.0027067621, 0.0026318883, 0.0025708131]; % Forces -> Viscous Coeff [-]

% Fluent exported XY boundary layer file at 20 km/h (leave '' if not exported yet)
cfd_bl_file = 'bl_thickness_20kmh.xy';

% =========================================================================
% 2. PROBLEM CONSTANTS & AIR PROPERTIES AT 20 C (1 atm)
% =========================================================================
L = 8.0;            % Cartage length [m]
W = 2.5;            % Cartage width [m]
A = L * W;          % Top surface area [m^2]
q_flux = 200.0;     % Net absorbed solar heat flux (0.20 * 1000) [W/m^2]
T_inf = 20.0;       % Ambient air temperature [C]

rho = 1.204;        % Density [kg/m^3]
mu  = 1.825e-5;     % Dynamic viscosity [Pa.s]
nu  = mu / rho;     % Kinematic viscosity [m^2/s]
k   = 0.02514;      % Thermal conductivity [W/(m.K)]
cp  = 1007.0;       % Specific heat [J/(kg.K)]
Pr  = mu * cp / k;  % Prandtl number [-]
Re_xc = 5e5;        % Critical Reynolds number [-]

% =========================================================================
% 3. ANALYTICAL CORRELATIONS (INCROPERA)
% =========================================================================
Re_L = (rho .* U_ms .* L) ./ mu;
x_c  = (Re_xc * nu) ./ U_ms;

% Mixed boundary layer correlations (Incropera Eqs. 7.38 & 7.40)
Nu_mix = (0.037 .* (Re_L.^0.8) - 871.0) .* (Pr^(1/3));
h_mix  = Nu_mix .* k ./ L;
Ts_mix = T_inf + q_flux ./ h_mix;
Cf_mix = 0.074 .* (Re_L.^(-0.2)) - 1742.0 ./ Re_L;
Ff_mix = Cf_mix .* 0.5 .* rho .* (U_ms.^2) .* A;

% Fully turbulent reference (matches standard k-omega SST from x = 0)
Nu_turb = 0.037 .* (Re_L.^0.8) .* (Pr^(1/3));
h_turb  = Nu_turb .* k ./ L;
Ts_turb = T_inf + q_flux ./ h_turb;
Cf_turb = 0.074 .* (Re_L.^(-0.2));
Ff_turb = Cf_turb .* 0.5 .* rho .* (U_ms.^2) .* A;

% Energy-consistent CFD average convection coefficient
cfd_h = q_flux ./ (cfd_Ts - T_inf);

% Percentage errors vs. Mixed analytical correlation
err_h  = abs(cfd_h - h_mix) ./ h_mix .* 100;
err_Ff = abs(cfd_Ff - Ff_mix) ./ Ff_mix .* 100;

% Display formatted summary table in Command Window
T_summary = table(U_kmh', round(U_ms', 2), Re_L', round(x_c', 3), ...
    round(Ts_mix', 2), round(cfd_Ts', 2), round(h_mix', 2), round(cfd_h', 2), round(err_h', 2), ...
    round(Ff_mix', 2), round(cfd_Ff', 2), round(err_Ff', 2), round(Cf_mix', 5), round(cfd_Cf', 5), ...
    'VariableNames', {'U_kmh', 'U_ms', 'Re_L', 'xc_m', ...
    'Ts_Mix_C', 'Ts_CFD_C', 'h_Mix', 'h_CFD', 'h_Err_pct', ...
    'Ff_Mix_N', 'Ff_CFD_N', 'Ff_Err_pct', 'Cf_Mix', 'Cf_CFD'});

disp('=== CASE #1: ANALYTICAL vs. ANSYS FLUENT SUMMARY ===');
disp(T_summary);

% =========================================================================
% 4. GRAPH 1: T_s,avg and h_avg vs. U (Dual Y-Axis on Same Graph)
% =========================================================================
fig1 = figure('Color', 'w', 'Position', [100, 100, 880, 520]);

yyaxis left
p1 = plot(U_kmh, Ts_mix, '-o', 'Color', [0.85 0.15 0.15], 'LineWidth', 2, 'MarkerSize', 6); hold on;
p2 = plot(U_kmh, cfd_Ts, '--s', 'Color', [0.85 0.15 0.15], 'LineWidth', 1.8, 'MarkerSize', 7, 'MarkerFaceColor', 'w');
ylabel('Average Surface Temperature T_{s,avg} [^\circC]', 'FontSize', 11, 'FontWeight', 'bold');
ax = gca; ax.YColor = [0.85 0.15 0.15];

yyaxis right
p3 = plot(U_kmh, h_mix, '-^', 'Color', [0.10 0.35 0.80], 'LineWidth', 2, 'MarkerSize', 6); hold on;
p4 = plot(U_kmh, cfd_h, '--d', 'Color', [0.10 0.35 0.80], 'LineWidth', 1.8, 'MarkerSize', 7, 'MarkerFaceColor', 'w');
ylabel('Average Convection Coefficient h_{avg} [W/(m^2\cdotK)]', 'FontSize', 11, 'FontWeight', 'bold');
ax.YColor = [0.10 0.35 0.80];

xlabel('Truck Velocity U [km/h]', 'FontSize', 11, 'FontWeight', 'bold');
title('Case #1 (1): Average Surface Temperature and Convection Coefficient vs. Velocity', 'FontSize', 12);
xticks(U_kmh);
grid on;
legend([p1, p2, p3, p4], ...
    {'Analytical (Mixed) T_{s,avg}', 'ANSYS Fluent T_{s,avg}', ...
     'Analytical (Mixed) h_{avg}', 'ANSYS Fluent h_{avg}'}, ...
    'Location', 'east', 'FontSize', 9.5);
exportgraphics(fig1, 'Graph1_Ts_and_h_vs_U.png', 'Resolution', 300);

% =========================================================================
% 5. GRAPH 2: F_f and C_f,avg vs. U (Dual Y-Axis on Same Graph)
% =========================================================================
fig2 = figure('Color', 'w', 'Position', [140, 140, 880, 520]);

yyaxis left
p1 = plot(U_kmh, Ff_mix, '-o', 'Color', [0.10 0.60 0.25], 'LineWidth', 2, 'MarkerSize', 6); hold on;
p2 = plot(U_kmh, cfd_Ff, '--s', 'Color', [0.10 0.60 0.25], 'LineWidth', 1.8, 'MarkerSize', 7, 'MarkerFaceColor', 'w');
ylabel('Total Friction Force F_f [N]', 'FontSize', 11, 'FontWeight', 'bold');
ax = gca; ax.YColor = [0.10 0.60 0.25];

yyaxis right
p3 = plot(U_kmh, Cf_mix * 1e3, '-^', 'Color', [0.55 0.15 0.65], 'LineWidth', 2, 'MarkerSize', 6); hold on;
p4 = plot(U_kmh, cfd_Cf * 1e3, '--d', 'Color', [0.55 0.15 0.65], 'LineWidth', 1.8, 'MarkerSize', 7, 'MarkerFaceColor', 'w');
ylabel('Average Skin Friction Coefficient C_{f,avg} \times 10^3 [-]', 'FontSize', 11, 'FontWeight', 'bold');
ax.YColor = [0.55 0.15 0.65];

xlabel('Truck Velocity U [km/h]', 'FontSize', 11, 'FontWeight', 'bold');
title('Case #1 (2): Friction Force and Skin Friction Coefficient vs. Velocity', 'FontSize', 12);
xticks(U_kmh);
grid on;
legend([p1, p2, p3, p4], ...
    {'Analytical (Mixed) F_f', 'ANSYS Fluent F_f', ...
     'Analytical (Mixed) C_{f,avg} \times 10^3', 'ANSYS Fluent C_{f,avg} \times 10^3'}, ...
    'Location', 'east', 'FontSize', 9.5);
exportgraphics(fig2, 'Graph2_Ff_and_Cf_vs_U.png', 'Resolution', 300);

% =========================================================================
% 6. GRAPH 3: Viscous Boundary Layer Thickness delta(x) at 20 km/h
% =========================================================================
U_20 = 20.0 / 3.6;
x_arr = linspace(0.01, L, 400);
Re_x = (rho .* U_20 .* x_arr) ./ mu;
xc_20 = (Re_xc * nu) / U_20;

delta_lam   = 5.0 .* x_arr ./ sqrt(Re_x);
delta_turb  = 0.37 .* x_arr ./ (Re_x.^0.2);
delta_mixed = delta_turb;
delta_mixed(x_arr <= xc_20) = delta_lam(x_arr <= xc_20);

fig3 = figure('Color', 'w', 'Position', [180, 180, 880, 500]);
plot(x_arr, delta_turb * 100, 'b-', 'LineWidth', 2, 'DisplayName', 'Analytical Turbulent (\delta = 0.37x Re_x^{-1/5})'); hold on;
plot(x_arr, delta_mixed * 100, 'k--', 'LineWidth', 1.8, 'DisplayName', 'Analytical Mixed (Transition at x_c = 1.36 m)');

% Read Fluent .xy file safely (ignores text headers/parentheses)
if ~isempty(cfd_bl_file) && isfile(cfd_bl_file)
    fid = fopen(cfd_bl_file, 'r');
    pts = [];
    while ~feof(fid)
        line = strtrim(fgetl(fid));
        vals = sscanf(line, '%f %f');
        if numel(vals) == 2 && vals(1) >= 0 && vals(1) <= L
            pts(end+1, :) = vals'; %#ok<SAGROW>
        end
    end
    fclose(fid);
    if ~isempty(pts)
        pts = sortrows(pts, 1);
        plot(pts(:, 1), pts(:, 2) * 100, 'r-', 'LineWidth', 2.2, 'DisplayName', 'ANSYS Fluent (u = 0.99 U_\infty)');
    end
else
    fprintf('Note: "%s" not found yet — plotting analytical boundary layer curves only.\n', cfd_bl_file);
end

xlabel('Distance Along Cartage x [m]', 'FontSize', 11, 'FontWeight', 'bold');
ylabel('Viscous Boundary Layer Thickness \delta(x) [cm]', 'FontSize', 11, 'FontWeight', 'bold');
title('Case #1 (3): Viscous Boundary Layer Thickness Along Cartage at U = 20 km/h', 'FontSize', 12);
xlim([0, L]);
ylim([0, inf]);
grid on;
legend('Location', 'northwest', 'FontSize', 10);
exportgraphics(fig3, 'Graph3_BoundaryLayer_20kmh.png', 'Resolution', 300);