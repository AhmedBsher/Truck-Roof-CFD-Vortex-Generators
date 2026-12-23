%% Case #1 (Extra): Local Distributions, Self-Similar Profiles & Grid Convergence
clear; clc; close all;

% Problem constants & air properties at 20 C
L = 8.0; W = 2.5; q_flux = 200.0; T_inf = 20.0;
U_140 = 140 / 3.6;
rho = 1.204; mu = 1.825e-5; nu = mu / rho;
k = 0.02514; cp = 1007.0; Pr = mu * cp / k;
q_dyn = 0.5 * rho * U_140^2;

% Helper function to read Fluent .xy files cleanly
read_xy = @(fname) read_fluent_xy(fname);

% Load exported .xy files (update filenames if yours differ slightly)
ts_data  = read_xy('local_Ts_140kmh.xy');
tau_data = read_xy('local_tau_140kmh.xy');
yp_data  = read_xy('local_yplus_140kmh.xy');

%% FIGURE 4: 4-Panel Local Distributions Along Cartage at 140 km/h
fig4 = figure('Color', 'w', 'Position', [80, 60, 1050, 720]);

% Auto-convert Fluent Static Temperature from Kelvin to Celsius if needed
if ~isempty(ts_data) && mean(ts_data(:,2)) > 200
    ts_data(:,2) = ts_data(:,2) - 273.15;
end

% Panel 1: Local Surface Temperature Ts(x)
subplot(2,2,1);
x_th = linspace(0.05, L, 300);
Re_x = (rho .* U_140 .* x_th) ./ mu;
Nu_x_th = 0.0296 .* (Re_x.^0.8) .* (Pr^(1/3)); % Incropera Eq. 7.36
hx_th   = Nu_x_th .* k ./ x_th;
Ts_th   = T_inf + q_flux ./ hx_th;

plot(x_th, Ts_th, 'k--', 'LineWidth', 1.6, 'DisplayName', 'Analytical Turbulent'); hold on;
if ~isempty(ts_data)
    plot(ts_data(:,1), ts_data(:,2), 'r-', 'LineWidth', 2, 'DisplayName', 'ANSYS Fluent');
end
xlabel('Distance x [m]'); ylabel('T_s(x) [^\circC]');
title('(a) Local Surface Temperature Distribution');
xlim([0 L]); ylim([20 26]); grid on; legend('Location', 'southeast');

% Panel 2: Local Nusselt Number Nu_x(x)
subplot(2,2,2);
plot(x_th, Nu_x_th, 'k--', 'LineWidth', 1.6, 'DisplayName', 'Incropera (0.0296 Re_x^{0.8} Pr^{1/3})'); hold on;
if ~isempty(ts_data)
    valid = ts_data(:,1) > 0.05 & ts_data(:,2) > (T_inf + 0.1);
    xv = ts_data(valid, 1);
    hx_cfd = q_flux ./ (ts_data(valid, 2) - T_inf);
    Nux_cfd = hx_cfd .* xv ./ k;
    plot(xv, Nux_cfd, 'b-', 'LineWidth', 2, 'DisplayName', 'ANSYS Fluent');
end
xlabel('Distance x [m]'); ylabel('Local Nusselt Number Nu_x [-]');
title('(b) Local Nusselt Number Growth Along Roof');
xlim([0 L]); grid on; legend('Location', 'northwest');

% Panel 3: Local Skin Friction Coefficient Cf,x(x)
subplot(2,2,3);
Cfx_th = 0.0592 .* (Re_x.^(-0.2)); % Incropera Eq. 7.34
plot(x_th, Cfx_th * 1e3, 'k--', 'LineWidth', 1.6, 'DisplayName', 'Analytical (0.0592 Re_x^{-1/5})'); hold on;
if ~isempty(tau_data)
    valid_t = tau_data(:,1) > 0.02;
    Cfx_cfd = abs(tau_data(valid_t, 2)) ./ q_dyn;
    plot(tau_data(valid_t,1), Cfx_cfd * 1e3, 'g-', 'LineWidth', 2, 'DisplayName', 'ANSYS Fluent');
end
xlabel('Distance x [m]'); ylabel('Local C_{f,x} \times 10^3 [-]');
title('(c) Local Skin Friction Coefficient');
xlim([0 L]); ylim([0 6]); grid on; legend('Location', 'northeast');

% Panel 4: Wall y+(x) Verification
subplot(2,2,4);
if ~isempty(yp_data)
    plot(yp_data(:,1), yp_data(:,2), 'm-', 'LineWidth', 2, 'DisplayName', 'Fluent Wall y^+'); hold on;
end
yline(1.0, 'r--', 'LineWidth', 1.5, 'DisplayName', 'Viscous Sublayer Limit (y^+ = 1)');
xlabel('Distance x [m]'); ylabel('Wall y^+ [-]');
title('(d) Near-Wall Mesh Resolution at 140 km/h');
xlim([0 L]); ylim([0 1.2]); grid on; legend('Location', 'northeast');

sgtitle('Case #1 Local Boundary-Layer Validation at U = 140 km/h', 'FontSize', 13, 'FontWeight', 'bold');
exportgraphics(fig4, 'Graph4_Local_Distributions_140kmh.png', 'Resolution', 300);

%% FIGURE 5: Self-Similar Velocity Profiles & Mesh Independence Curve
fig5 = figure('Color', 'w', 'Position', [120, 100, 1000, 440]);

% Left Subplot: Dimensionless u/U_inf vs y/delta at x = 1, 4, 7 m
subplot(1,2,1);
eta_th = linspace(0, 1, 100);
plot(eta_th.^(1/7), eta_th, 'k--', 'LineWidth', 2, 'DisplayName', '1/7th Power Law (y/\delta)^{1/7}'); hold on;

if isfile('bl_profiles_140kmh.xy')
    rakes = read_fluent_xy_sections('bl_profiles_140kmh.xy');
    labels = {'Fluent (x = 1 m)', 'Fluent (x = 4 m)', 'Fluent (x = 7 m)'};
    cols   = {'r', 'b', 'g'};
    for idx = 1:min(numel(rakes), 3)
        prof = sortrows(rakes{idx}, 2); % sort by y
        u_norm = prof(:,1) ./ U_140;
        i99 = find(u_norm >= 0.99, 1, 'first');
        if ~isempty(i99) && i99 > 2
            delta99 = prof(i99, 2);
            plot(u_norm(1:i99), prof(1:i99, 2) ./ delta99, '-', 'Color', cols{idx}, ...
                'LineWidth', 1.7, 'DisplayName', labels{idx});
        end
    end
end
xlabel('Dimensionless Velocity u / U_\infty [-]');
ylabel('Dimensionless Wall Distance y / \delta [-]');
title('(a) Turbulent Boundary-Layer Self-Similarity');
xlim([0 1.05]); ylim([0 1.05]); grid on; legend('Location', 'southeast');

% Right Subplot: Mesh Independence Convergence Curve
subplot(1,2,2);
cells = [13750, 36550, 71300];
Ts_grid = [22.762, 22.722, 22.707];
Ff_grid = [46.119, 46.811, 47.079];

yyaxis left
plot(cells/1e3, Ts_grid, '-o', 'Color', [0.85 0.15 0.15], 'LineWidth', 2, 'MarkerSize', 7, 'MarkerFaceColor', 'w');
ylabel('T_{s,avg} [^\circC]'); ax = gca; ax.YColor = [0.85 0.15 0.15];
ylim([22.65 22.80]);

yyaxis right
plot(cells/1e3, Ff_grid, '-s', 'Color', [0.10 0.55 0.25], 'LineWidth', 2, 'MarkerSize', 7, 'MarkerFaceColor', 'w');
ylabel('Friction Force F_f [N]'); ax.YColor = [0.10 0.55 0.25];
ylim([45.8 47.4]);

xlabel('Total Mesh Elements [\times 10^3 cells]');
title('(b) Grid Independence Convergence (140 km/h)');
xticks([13.75, 36.55, 71.30]);
xticklabels({'13.8k (Coarse)', '36.6k (Medium)', '71.3k (Fine)'});
grid on;

exportgraphics(fig5, 'Graph5_Profiles_and_GridConvergence.png', 'Resolution', 300);

%% Local Helper Functions
function pts = read_fluent_xy(fname)
    pts = [];
    if ~isfile(fname), return; end
    fid = fopen(fname, 'r');
    while ~feof(fid)
        vals = sscanf(strtrim(fgetl(fid)), '%f %f');
        if numel(vals) == 2
            pts(end+1, :) = vals'; %#ok<AGROW>
        end
    end
    fclose(fid);
    if ~isempty(pts), pts = sortrows(pts, 1); end
end

function sections = read_fluent_xy_sections(fname)
    sections = {}; cur = [];
    fid = fopen(fname, 'r');
    while ~feof(fid)
        line = strtrim(fgetl(fid));
        vals = sscanf(line, '%f %f');
        if numel(vals) == 2
            cur(end+1, :) = vals'; %#ok<AGROW>
        elseif ~isempty(cur)
            sections{end+1} = cur; %#ok<AGROW>
            cur = [];
        end
    end
    if ~isempty(cur), sections{end+1} = cur; end
    fclose(fid);
end