%% Case #2 (Triangular VG) — Requirements 2, 3, 4 & Mesh Independence Plots
% Place this script in ...\dp0\FFF-4\Fluent alongside:
%   1) local_Ts_20kmh_clean.xy  (copied from ...\dp0\FFF\Fluent)
%   2) local_Ts_20kmh_VG.xy
%   3) local_tauw_x_20kmh_VG.xy

clear; clc; close all;

%% 1. Physical Properties & Verified CFD Sweep Data (20-140 km/h)
q_flux = 200.0;        % W/m^2
T_inf  = 20.0;         % deg C
k_air  = 0.02514;      % W/(m.K)

V_kmh  = [20, 40, 60, 80, 100, 120, 140];

% Case #1: Clean Flat Plate (Medium Mesh: 36,550 cells)
Ts_clean = [33.875, 27.797, 25.554, 24.363, 23.616, 23.101, 22.722];
h_clean  = q_flux ./ (Ts_clean - T_inf);
Ff_clean = [1.3023, 4.6491, 9.8043, 16.660, 25.146, 35.209, 46.811];
Cf_clean = [0.003505, 0.003128, 0.002931, 0.002802, 0.002707, 0.002632, 0.002571];

% Case #2: Single Triangular VG at x = 2 m (Medium Mesh: 174,739 cells)
Ts_vg    = [33.7444, 27.7170, 25.4938, 24.3115, 23.5719, 23.0594, 22.6850];
h_vg     = q_flux ./ (Ts_vg - T_inf);
Fp_vg    = [0.7273,  3.0452,  7.0000, 12.6151, 19.9093, 28.8912, 39.5764];
Fv_vg    = [1.0391,  3.6745,  7.7168, 13.0850, 19.7162, 27.5979, 36.6596];
Ft_vg    = [1.7664,  6.7197, 14.7168, 25.7001, 39.6255, 56.4891, 76.2360];
Cv_vg    = [0.002796, 0.002472, 0.002307, 0.002201, 0.002122, 0.002063, 0.002013];
Ct_vg    = [0.004753, 0.004521, 0.004400, 0.004322, 0.004265, 0.004223, 0.004187];

% Muted Professional Engineering Palette
c_navy  = [0.11, 0.31, 0.45];  % Temperature / Force primary
c_red   = [0.72, 0.22, 0.18];  % VG highlight / Pressure
c_teal  = [0.07, 0.47, 0.39];  % Convection / Coefficient
c_slate = [0.35, 0.40, 0.45];  % Clean reference
c_amber = [0.80, 0.45, 0.10];  % Total drag coefficient

set(0, 'DefaultAxesFontName', 'Arial', 'DefaultAxesFontSize', 11);

%% ========================================================================
%  GRAPH 1 (Case #2 Req 2): Ts,avg and h_avg vs. Velocity (Clean vs. VG)
%  ========================================================================
fig1 = figure('Color', 'w', 'Position', [100, 100, 920, 540]);

yyaxis left
p1 = plot(V_kmh, Ts_clean, '--o', 'Color', c_navy, 'LineWidth', 1.8, ...
    'MarkerSize', 6.5, 'MarkerFaceColor', 'w'); hold on;
p2 = plot(V_kmh, Ts_vg, '-s', 'Color', c_red, 'LineWidth', 2.0, ...
    'MarkerSize', 6.5, 'MarkerFaceColor', c_red);
ylabel('Average Surface Temperature, T_{s,avg} (^\circC)', 'FontWeight', 'bold');
ylim([21 36]);
ax1 = gca; ax1.YColor = c_navy;

yyaxis right
p3 = plot(V_kmh, h_clean, '--^', 'Color', c_slate, 'LineWidth', 1.8, ...
    'MarkerSize', 6.5, 'MarkerFaceColor', 'w');
p4 = plot(V_kmh, h_vg, '-d', 'Color', c_teal, 'LineWidth', 2.0, ...
    'MarkerSize', 6.5, 'MarkerFaceColor', c_teal);
ylabel('Average Convection Coefficient, h_{avg} (W/m^2\cdotK)', 'FontWeight', 'bold');
ylim([10 82]);
ax1.YColor = c_teal;

xlabel('Truck Velocity, U (km/h)', 'FontWeight', 'bold');
xlim([15 145]); xticks(V_kmh);
title('Case #2 (Req. 2): Surface Temperature and Heat Transfer Coefficient — Clean vs. VG', ...
    'FontWeight', 'bold', 'FontSize', 12);
grid on; ax1.GridAlpha = 0.25; box on;

legend([p1 p2 p3 p4], ...
    {'T_{s,avg} — Clean Plate', 'T_{s,avg} — With VG', ...
     'h_{avg} — Clean Plate',   'h_{avg} — With VG (+0.95% to +1.38%)'}, ...
    'Location', 'north', 'NumColumns', 2, 'Box', 'on');

save_fig(fig1, 'Case2_Graph1_Ts_and_h_vs_U.png');

%% ========================================================================
%  GRAPH 2 (Case #2 Req 3): Drag Force & Friction/Drag Coeff. (Clean vs. VG)
%  ========================================================================
fig2 = figure('Color', 'w', 'Position', [120, 120, 960, 560]);

yyaxis left
q1 = plot(V_kmh, Ff_clean, '--o', 'Color', c_slate, 'LineWidth', 1.8, ...
    'MarkerSize', 6.5, 'MarkerFaceColor', 'w'); hold on;
q2 = plot(V_kmh, Fv_vg, '-^', 'Color', c_navy, 'LineWidth', 1.9, ...
    'MarkerSize', 6.5, 'MarkerFaceColor', c_navy);
q3 = plot(V_kmh, Ft_vg, '-s', 'Color', c_red, 'LineWidth', 2.2, ...
    'MarkerSize', 7.0, 'MarkerFaceColor', c_red);
ylabel('Axial Drag / Friction Force, F (N)', 'FontWeight', 'bold');
ylim([0 85]);
ax2 = gca; ax2.YColor = c_navy;

yyaxis right
q4 = plot(V_kmh, Cf_clean*1e3, ':o', 'Color', c_slate, 'LineWidth', 1.7, ...
    'MarkerSize', 5.5, 'MarkerFaceColor', 'w');
q5 = plot(V_kmh, Cv_vg*1e3, '-.^', 'Color', c_teal, 'LineWidth', 1.8, ...
    'MarkerSize', 5.5, 'MarkerFaceColor', c_teal);
q6 = plot(V_kmh, Ct_vg*1e3, '--d', 'Color', c_amber, 'LineWidth', 2.0, ...
    'MarkerSize', 6.0, 'MarkerFaceColor', c_amber);
ylabel('Drag / Skin-Friction Coefficient (\times 10^{-3})', 'FontWeight', 'bold');
ylim([1.5 5.9]);
ax2.YColor = c_teal;

xlabel('Truck Velocity, U (km/h)', 'FontWeight', 'bold');
xlim([15 145]); xticks(V_kmh);
title('Case #2 (Req. 3): Aerodynamic Drag and Friction Coefficients — Clean vs. VG', ...
    'FontWeight', 'bold', 'FontSize', 12);
grid on; ax2.GridAlpha = 0.25; box on;

legend([q1 q2 q3 q4 q5 q6], ...
    {'F_f — Clean Plate', 'F_{visc} — VG (Skin Friction)', 'F_{total} — VG (Viscous + Pressure)', ...
     'C_{f,avg} — Clean', 'C_{f,visc} — VG',               'C_{d,total} — VG'}, ...
    'Location', 'northwest', 'NumColumns', 2, 'Box', 'on');

save_fig(fig2, 'Case2_Graph2_Drag_and_Cf_vs_U.png');

%% ========================================================================
%  GRAPH 3 (Case #2 Req 4): Local Nu(x) (Clean vs. VG) & X-Wall Shear Stress
%  ========================================================================
[x_c, T_c_raw]  = read_fluent_xy('local_Ts_20kmh_clean.xy');
[x_v, T_v_raw]  = read_fluent_xy('local_Ts_20kmh_VG.xy');
[x_t, tau_x_vg] = read_fluent_xy('local_tauw_x_20kmh_VG.xy');

% Auto-convert Kelvin to Celsius if needed
if mean(T_c_raw) > 150, T_c = T_c_raw - 273.15; else, T_c = T_c_raw; end
if mean(T_v_raw) > 150, T_v = T_v_raw - 273.15; else, T_v = T_v_raw; end

% Keep roof region (0.01 <= x <= 8.0) and compute local Nu(x) = h(x)*x/k
m_c = (x_c >= 0.01) & (x_c <= 8.0);
x_c = x_c(m_c);  T_c = T_c(m_c);
h_c_loc  = q_flux ./ (T_c - T_inf);
Nu_c_loc = h_c_loc .* x_c ./ k_air;

m_v = (x_v >= 0.01) & (x_v <= 8.0);
x_v = x_v(m_v);  T_v = T_v(m_v);
h_v_loc  = q_flux ./ (T_v - T_inf);
Nu_v_loc = h_v_loc .* x_v ./ k_air;

% Insert NaN across the VG base (2.00 < x < 2.05) so curves break cleanly
[x_v_plt, Nu_v_plt]  = break_across_vg(x_v, Nu_v_loc, 2.00, 2.05);
[x_t_plt, tau_v_plt] = break_across_vg(x_t, tau_x_vg, 2.00, 2.05);

% Print exact quantitative comparison at reattachment
Nu_c_at_reatt = interp1(x_c, Nu_c_loc, 2.370, 'linear');
Nu_v_at_reatt = interp1(x_v(x_v >= 2.05), Nu_v_loc(x_v >= 2.05), 2.370, 'linear');
fprintf('--- Req #4 Quantitative Check (20 km/h) ---\n');
fprintf('At reattachment (x = 2.370 m): Clean Nu_x = %.1f | VG Nu_x = %.1f (Change = %+.1f%%)\n', ...
    Nu_c_at_reatt, Nu_v_at_reatt, (Nu_v_at_reatt/Nu_c_at_reatt - 1)*100);

fig3 = figure('Color', 'w', 'Position', [80, 50, 1020, 740]);

% Top Panel: Full-Length Local Nu(x) (Clean vs. VG)
subplot(2, 1, 1); hold on;
patch([2.00 2.05 2.05 2.00], [0 0 5000 5000], [0.85 0.85 0.85], 'EdgeColor', 'none');
h1 = plot(x_c, Nu_c_loc, '--', 'Color', c_navy, 'LineWidth', 1.8);
h2 = plot(x_v_plt, Nu_v_plt, '-', 'Color', c_red, 'LineWidth', 1.8);
xline(2.370, ':', 'Color', c_teal, 'LineWidth', 1.5);
text(2.45, 2650, 'Reattachment (x = 2.37 m)', 'Color', c_teal, 'FontWeight', 'bold', 'FontSize', 9.5);
ylabel('Local Nusselt Number, Nu_x', 'FontWeight', 'bold');
xlabel('Axial Position along Cartage Roof, x (m)', 'FontWeight', 'bold');
title('Case #2 (Req. 4): Local Nusselt Number Nu(x) at 20 km/h — Clean vs. VG', 'FontWeight', 'bold');
xlim([0 8]); ylim([0 4600]); grid on; box on;
legend([h1 h2], {'Clean Flat Plate', 'With Triangular VG (x = 2.00–2.05 m)'}, 'Location', 'northwest');

% Zoomed Inset in open lower-right corner of top panel (1.7 to 3.2 m)
ax_in = axes('Position', [0.59, 0.62, 0.30, 0.15]); hold on;
patch([2.00 2.05 2.05 2.00], [0 0 2600 2600], [0.85 0.85 0.85], 'EdgeColor', 'none');
plot(x_c, Nu_c_loc, '--', 'Color', c_navy, 'LineWidth', 1.5);
plot(x_v_plt, Nu_v_plt, '-', 'Color', c_red, 'LineWidth', 1.6);
xline(2.370, ':', 'Color', c_teal, 'LineWidth', 1.3);
text(1.74, 2220, 'Zoomed Wake (1.7–3.2 m)', 'FontSize', 8.5, 'FontWeight', 'bold');
xlim([1.7 3.2]); ylim([400 2450]);
grid on; box on; set(ax_in, 'FontSize', 8.5);

% Bottom Panel: Zoomed X-Wall Shear Stress to Identify Separation & Reattachment
subplot(2, 1, 2); hold on;
patch([2.00 2.05 2.05 2.00], [-0.08 -0.08 0.08 0.08], [0.82 0.82 0.82], 'EdgeColor', 'none');
patch([2.066 2.370 2.370 2.066], [-0.08 -0.08 0 0], [0.95 0.86 0.85], 'EdgeColor', 'none');
yline(0, '-k', 'LineWidth', 1.1);
plot(x_t_plt, tau_v_plt, '-', 'Color', c_navy, 'LineWidth', 1.9);
plot([1.963, 2.370], [0, 0], 'o', 'MarkerSize', 7, 'MarkerEdgeColor', c_red, 'MarkerFaceColor', c_red);
text(1.79, -0.025, {'Upstream Sep.', '(x = 1.963 m)'}, ...
    'Color', c_red, 'FontSize', 9, 'HorizontalAlignment', 'center');
text(2.22, -0.060, {'Primary Recirculation (\tau_{w,x} < 0)', 'L_r = 0.320 m (12.8 h)'}, ...
    'Color', c_red, 'FontSize', 9, 'FontWeight', 'bold', 'HorizontalAlignment', 'center');
text(2.43, -0.020, {'Reattachment', '(x = 2.370 m)'}, ...
    'Color', c_teal, 'FontSize', 9, 'FontWeight', 'bold');
xlabel('Axial Position Around VG, x (m)', 'FontWeight', 'bold');
ylabel('X-Wall Shear Stress, \tau_{w,x} (Pa)', 'FontWeight', 'bold');
title('Identification of Separation and Reattachment Zones via \tau_{w,x} = 0 (20 km/h)', 'FontWeight', 'bold');
xlim([1.6 3.2]); ylim([-0.075 0.075]); grid on; box on;

save_fig(fig3, 'Case2_Graph3_Local_Nu_and_Tau_20kmh.png');

%% ========================================================================
%  GRAPH 4 (Case #2 Mesh Study): 3-Level Grid Independence at 140 km/h
%  ========================================================================
N_cells = [86595, 174739, 339687] / 1e3;  % in thousands
h_mesh  = [73.94, 74.49, 75.16];
Ft_mesh = [76.033, 76.236, 76.702];

fig4 = figure('Color', 'w', 'Position', [160, 160, 860, 480]);

yyaxis left
m1 = plot(N_cells, h_mesh, '-o', 'Color', c_teal, 'LineWidth', 2.0, ...
    'MarkerSize', 7.5, 'MarkerFaceColor', c_teal);
ylabel('Average Convection Coeff., h_{avg} (W/m^2\cdotK)', 'FontWeight', 'bold');
ylim([72.5 76.5]); ax4 = gca; ax4.YColor = c_teal;

yyaxis right
m2 = plot(N_cells, Ft_mesh, '--s', 'Color', c_red, 'LineWidth', 2.0, ...
    'MarkerSize', 7.5, 'MarkerFaceColor', c_red);
ylabel('Total Axial Drag Force, F_{total} (N)', 'FontWeight', 'bold');
ylim([75.0 78.0]); ax4.YColor = c_red;

xline(174.739, ':', 'Color', c_slate, 'LineWidth', 1.4);
text(182, 75.35, {'Selected Medium Mesh (174.7k cells)', '< 0.9% diff vs. Fine (339.7k)'}, ...
    'FontSize', 9.5, 'Color', c_slate, 'FontWeight', 'bold');

xlabel('Number of Mesh Elements (\times 10^3)', 'FontWeight', 'bold');
xlim([50 380]); xticks([86.6, 174.7, 339.7]);
xticklabels({'86.6k (Coarse)', '174.7k (Medium)', '339.7k (Fine)'});
title('Case #2: Mesh Independence Study at 140 km/h', 'FontWeight', 'bold', 'FontSize', 12);
grid on; ax4.GridAlpha = 0.25; box on;
legend([m1 m2], {'h_{avg} (W/m^2\cdotK)', 'F_{total} (N)'}, 'Location', 'northwest');

save_fig(fig4, 'Case2_Graph4_MeshIndependence_140kmh.png');
fprintf('All 4 Case #2 figures saved successfully.\n');

%% ========================================================================
%  HELPER FUNCTIONS
%  ========================================================================
function [x_out, y_out] = read_fluent_xy(filename)
    fid = fopen(filename, 'r');
    if fid == -1
        error('File not found: %s (make sure it is inside the current folder)', filename);
    end
    xs = []; ys = [];
    while ~feof(fid)
        ln = strtrim(fgetl(fid));
        if isempty(ln) || ln(1) == '(' || ln(1) == ')'
            continue;
        end
        vals = sscanf(ln, '%f %f');
        if numel(vals) == 2
            xs(end+1, 1) = vals(1); %#ok<AGROW>
            ys(end+1, 1) = vals(2); %#ok<AGROW>
        end
    end
    fclose(fid);
    [x_sorted, idx] = sort(xs);
    y_sorted = ys(idx);
    [x_out, uniq_idx] = unique(x_sorted);
    y_out = y_sorted(uniq_idx);
end

function [x_brk, y_brk] = break_across_vg(x, y, x1, ~)
    idx = find(x <= x1 + 1e-4, 1, 'last');
    if isempty(idx) || idx == numel(x)
        x_brk = x; y_brk = y;
    else
        x_brk = [x(1:idx); NaN; x(idx+1:end)];
        y_brk = [y(1:idx); NaN; y(idx+1:end)];
    end
end

function save_fig(fig_handle, filename)
    try
        exportgraphics(fig_handle, filename, 'Resolution', 300);
    catch
        print(fig_handle, filename, '-dpng', '-r300');
    end
end