# External Forced Convection & Vortex Generator CFD Analysis — Commercial Truck Cartage Roof

![ANSYS Fluent](https://img.shields.io/badge/ANSYS%20Fluent-2024%20R1-00549F?style=flat-square)
![MATLAB](https://img.shields.io/badge/MATLAB-Post--Processing-E16737?style=flat-square)
![Turbulence Model](https://img.shields.io/badge/Model-k--%CF%89%20SST%20(y%E2%81%BA%20%3C%201)-0E6B5E?style=flat-square)
![Status](https://img.shields.io/badge/Status-Completed-brightgreen?style=flat-square)

A comprehensive **2D & 3D Computational Fluid Dynamics (CFD)** and analytical heat transfer investigation evaluating external forced convection, aerodynamic drag penalties, and vortex-generator (VG) performance over the top roof of a commercial truck cartage (`8.0 m × 2.5 m`) under solar thermal loading across driving speeds from **20 to 140 km/h** ($\text{Re}_L = 2.93 \times 10^6$ to $2.05 \times 10^7$).

<p align="center">
  <img src="Figures/Bonus_3D_DeltaWinglet/7.png" width="49%" alt="3D Helical Streamwise Pathlines" />
  <img src="Figures/Bonus_3D_DeltaWinglet/6.png" width="49%" alt="Cross-Stream Vortex Vectors at x = 2.25 m" />
</p>
<p align="center">
  <em>Left: 3D helical tip-vortex roll-up shedding from the 30°-yawed delta-winglet. Right: In-plane velocity vectors on the YZ slice at x = 2.25 m (10h downstream) capturing a coherent longitudinal streamwise vortex above the roof.</em>
</p>

---

## Executive Highlights

| Study Stage | Key Finding |
| :--- | :--- |
| **Case #1 — Clean Flat Plate** | Validated within **2.08%–3.67%** for $h_{\text{avg}}$ and **3.59%–4.93%** for $F_f$ vs. Incropera mixed correlations across 40–140 km/h ($y^+ < 0.85$ everywhere). |
| **Case #2 — 2D Triangular VG** | **+37.1% peak local $Nu_x$** boost at reattachment ($x = 2.370\text{ m}$, $L_r = 12.8\,h$), but only **+0.95% to +1.38%** global $h_{\text{avg}}$ gain against **+35.6% to +62.9%** total drag ($\text{PEC} = 0.862\text{–}0.912 < 1$). |
| **Case #2 — Parametric Shape Study** | Triangular VG strictly outperformed a bluff Rectangular VG of identical height and base—delivering higher $h_{\text{avg}}$ with **8.0%–9.3% lower pressure drag** by avoiding a **1.7× wider** upstream separation zone. |
| **Bonus — 3D Delta-Winglet (20 km/h)** | Resolved longitudinal streamwise vorticity ($\omega_x \neq 0$), carved a **6–9 K local cooling streak**, **slashed pressure drag by 94.3%** (down to 3.57% of total drag), and cut overall $C_d$ by **33.9%** vs. the 2D rib. |

---

## Problem Statement & Numerical Setup

### Geometry & Operating Conditions
- **Truck Cartage Roof:** Length $L = 8.0\text{ m}$, width $W = 2.5\text{ m}$, convective area $A = 20.0\text{ m}^2$.
- **Thermal Load:** Uniform solar heat flux $q'' = 200\text{ W/m}^2$ (20% absorbed from $1000\text{ W/m}^2$ irradiance); ambient air $T_\infty = 20\ ^\circ\text{C}$ ($293.15\text{ K}$, $1\text{ atm}$).
- **Air Properties (constant at $20\ ^\circ\text{C}$):** $\rho = 1.204\text{ kg/m}^3$, $\mu = 1.825 \times 10^{-5}\text{ Pa}\cdot\text{s}$, $k = 0.02514\text{ W/(m}\cdot\text{K)}$, $c_p = 1007\text{ J/(kg}\cdot\text{K)}$, $\Pr = 0.7310$.
- **Velocity Sweep:** $U = 20, 40, 60, 80, 100, 120, 140\text{ km/h}$ ($5.56\text{–}38.89\text{ m/s}$).
- **Turbulent Flow Fraction:** Across 20–140 km/h, **82.9% to 97.6%** of the roof is turbulent (assuming $\text{Re}_{x,c} = 5 \times 10^5$), rigorously justifying the **$k\text{-}\omega$ SST** turbulence model over laminar or wall-function $k\text{-}\varepsilon$ formulations.

### ANSYS Fluent 2024 R1 Solver Configuration
| Parameter | Setting |
| :--- | :--- |
| Solver | Pressure-Based, Steady, Double Precision |
| Turbulence Model | $k\text{-}\omega$ SST (viscous-sublayer resolved, $y^+ < 1$ for 2D) |
| Pressure–Velocity Coupling | Coupled (Pseudo-Transient enabled) |
| Spatial Discretization | Second-Order Upwind (Momentum, Energy, $k$, $\omega$) |
| Gradient Reconstruction | Least Squares Cell-Based |
| Convergence | Residuals $< 10^{-6}$ (Energy $< 10^{-8}$) & flat $T_{s,\text{avg}}$ / drag monitors |

---

## Key Results Summary

### 1. Case #1 — Clean Flat-Plate Baseline Validation
A 3-level structured quadrilateral mesh study at `140 km/h` (`13,750` / **`36,550`** / `71,300` cells) verified grid independence (`Δh = −0.55%`, `ΔFf = −0.57%` between Medium and Fine).

| $U$ (km/h) | $\text{Re}_L$ | $T_{s,\text{CFD}}$ (°C) | $h_{\text{mix}}$ (W/m²·K) | $h_{\text{CFD}}$ (W/m²·K) | Err. vs. Mixed | $F_{f,\text{CFD}}$ (N) | $C_{f,\text{CFD}} \times 10^3$ |
| :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| 20 | $2.93 \times 10^6$ | 33.875 | 13.16 | 14.41 | +9.52%* | 1.302 | 3.505 |
| 40 | $5.86 \times 10^6$ | 27.797 | 24.74 | 25.65 | +3.67% | 4.649 | 3.128 |
| 60 | $8.80 \times 10^6$ | 25.554 | 35.17 | 36.01 | +2.40% | 9.804 | 2.931 |
| 80 | $1.17 \times 10^7$ | 24.363 | 44.91 | 45.84 | +2.08% | 16.660 | 2.802 |
| 100 | $1.47 \times 10^7$ | 23.616 | 54.16 | 55.31 | +2.12% | 25.146 | 2.707 |
| 120 | $1.76 \times 10^7$ | 23.101 | 63.06 | 64.50 | +2.28% | 35.209 | 2.632 |
| 140 | $2.05 \times 10^7$ | 22.722 | 71.66 | 73.48 | +2.54% | 46.811 | 2.571 |

*\*At 20 km/h, standard $k\text{-}\omega$ SST activates turbulence near the leading edge, placing CFD between the mixed (`13.16`) and fully turbulent (`15.63 W/m²·K`) Incropera bounds.*

- **Boundary Layer Thickness (20 km/h):** $\delta_{\text{CFD}} = 3.34\text{ cm}$ at $x = 2.0\text{ m}$ ($h_{\text{VG}}/\delta_{\text{CFD}} = 0.75$), $6.05\text{ cm}$ at $x = 4.0\text{ m}$, and $10.77\text{ cm}$ at $x = 8.0\text{ m}$.

---

### 2. Case #2 — 2D Triangular VG ($h = 2.5\text{ cm}$, $b = 5.0\text{ cm}$, $x = 2.0\text{ m}$)
- **Thermal BC Assumption:** VG walls (`vg_wall`) are modeled as **adiabatic** ($q'' = 0$) to isolate hydrodynamic mixing from extended-surface fin conduction.
- **Mesh & ASME GCI (140 km/h):** Coarse `86,595`, **Medium `174,739` (selected)**, Fine `339,687` cells → $\text{GCI}_{21} = 1.18\%$ ($h_{\text{avg}}$) and $0.80\%$ ($F_{\text{total}}$) with $p = 2, F_s = 1.25$.
- **Wake Physics (20 km/h):** Upstream separation at $x = 1.963\text{ m}$; primary recirculation bubble spanning $x = 2.066\text{–}2.370\text{ m}$ ($L_r = 0.320\text{ m} = 12.8\,h$); **+37.1% peak local $Nu_x$** jump at reattachment (`1976` vs. `1441`). At `140 km/h`, wake turbulent kinetic energy peaks near $k \approx 88\text{ m}^2/\text{s}^2$.

<p align="center">
  <img src="Figures/Case2_2D_VG/Case2_Graph3_Local_Nu_and_Tau_20kmh.png" width="49%" alt="Local Nusselt Number and Wall Shear Stress" />
  <img src="Figures/Case2_2D_VG/Case2_Graph5_Parametric_Shape.png" width="49%" alt="Triangular vs Rectangular Parametric Comparison" />
</p>

### 3. Parametric Shape Study — Triangular vs. Rectangular VG
Matched hybrid meshes (`174,739` Triangular vs. `177,788` Rectangular, Min Orthogonal Quality `0.33607`):

| $U$ (km/h) | Geometry | $h_{\text{avg}}$ (W/m²·K) | $\Delta h$ vs. Clean | $F_{\text{visc}}$ (N) | $F_{\text{press}}$ (N) | $F_{\text{total}}$ (N) | PEC |
| :---: | :--- | :---: | :---: | :---: | :---: | :---: | :---: |
| 20 | **Triangular VG** | **14.55** | **+0.95%** | 1.039 | **0.727** | **1.766** | **0.912** |
| 20 | Rectangular VG | 14.53 | +0.80% | 1.021 | 0.786 | 1.806 | 0.904 |
| 80 | **Triangular VG** | **46.39** | **+1.19%** | 13.085 | **12.615** | **25.700** | **0.876** |
| 80 | Rectangular VG | 46.29 | +0.97% | 12.853 | 13.770 | 26.623 | 0.864 |
| 140 | **Triangular VG** | **74.49** | **+1.38%** | 36.660 | **39.576** | **76.236** | **0.862** |
| 140 | Rectangular VG | 74.28 | +1.10% | 36.011 | 43.261 | 79.272 | 0.848 |

- The bluff 90° rectangular step triggers upstream separation at $x = 1.936\text{ m}$ (**1.73× wider** than the triangular ramp's $1.963\text{ m}$), raising pressure drag by **+8.0% to +9.3%** with virtually unchanged reattachment ($x = 2.369\text{ m}$ vs. $2.370\text{ m}$).

---

### 4. Bonus Study — Simplified 3D Yawed Delta-Winglet ($U = 20\text{ km/h}$)
Because 2D planar models enforce $\partial/\partial z \equiv 0$ and $w \equiv 0$, streamwise vorticity is mathematically forbidden ($\omega_x \equiv 0$). A 3D periodic symmetry strip ($\Delta z = 0.25\text{ m}$, $A_{\text{3D}} = 2.0\text{ m}^2$) with a single $30^\circ$-yawed delta-winglet ($b = 5.0\text{ cm}$, $h = 2.5\text{ cm}$, $t = 2.0\text{ mm}$) was meshed with **465,521 cells** (10 continuous prism inflation layers, Min Orthogonal Quality `0.10026`, Avg `0.79124`) and converged to iteration `426`.

| Metric (20 km/h) | 2D Clean Plate | 2D Triangular VG | 3D Delta-Winglet (`0.25 m` strip) | 3D vs. 2D Tri. |
| :--- | :---: | :---: | :---: | :---: |
| Pressure (Form) Drag $F_{\text{press}}$ | 0.0000 N | 0.7273 N | 0.00417 N (`0.0417 N` full width) | **−94.3%** |
| Viscous Friction $F_{\text{visc}}$ | 1.3023 N | 1.0391 N | 0.11265 N (`1.1265 N` full width) | +8.4% |
| Total Drag Force $F_{\text{total}}$ | 1.3023 N | 1.7664 N | 0.11682 N (`1.1682 N` full width) | **−33.9%** |
| Total Drag Coefficient $C_d$ | 0.003505 | 0.004753 | **0.003143** | **−33.9%** |
| Pressure Share of Total Drag | 0.0% | 41.2% | **3.57%** | **−37.6 pts** |

<p align="center">
  <img src="Figures/Bonus_3D_DeltaWinglet/8.png" width="85%" alt="3D Roof Static Temperature Cooling Footprint" />
</p>
<p align="center">
  <em>Static temperature contour on the 3D heated cartage roof showing the elongated asymmetric ~6–9 K cooling streak driven by streamwise vortex downwash. (Note: mean 3D roof temperature of 36.16 °C reflects the coarser 25 mm surface triangulation outside the wake strip required to keep the 3D mesh under 500k cells.)</em>
</p>

---

## Repository Structure

```text
Truck-Roof-CFD-Vortex-Generators/
├── README.md
├── Report/
│   └── Heat_Transfer_CFD_Project_Report.pdf     # Full technical report (all tables, equations & visuals)
├── MATLAB_Scripts/
│   ├── Case1_Analysis_and_Plots.m               # Case #1 analytical Incropera validation & 7-speed plots
│   ├── Case1_Local_and_Grid_Plots.m             # Case #1 local profiles, y+ & 3-level mesh convergence
│   └── Case2_Reqs2to4_Plots.m                   # Case #2 thermal/drag sweeps, wake shear & GCI plots
├── Fluent_Data_XY/                              # Exported ASCII .xy datasets for full reproducibility
│   ├── bl_thickness_20kmh.xy
│   ├── bl_profiles_140kmh.xy
│   ├── local_Ts_140kmh.xy
│   ├── local_tau_140kmh.xy
│   ├── local_yplus_140kmh.xy
│   ├── local_Ts_20kmh_clean.xy
│   ├── local_Ts_20kmh_VG.xy
│   ├── local_tauw_x_20kmh_VG.xy
│   └── local_tauw_x_20kmh_Rect.xy
└── Figures/
    ├── Case1_Clean_Plate/                       # Meshes, velocity contour & Graphs 1–5
    ├── Case2_2D_VG/                             # Tri/Rect meshes, contours, pathlines, TKE & Graphs 1–6
    └── Bonus_3D_DeltaWinglet/                   # 3D mesh, swirl vectors, helical pathlines & cooling streak
```

> **Note:** Full ANSYS Workbench project archives (`.wbpj`, `.cas.h5`, `.dat.h5`) are excluded due to GitHub file-size limits and are available upon request.

---

## How to Reproduce the MATLAB Plots

1. Clone the repository:
   ```bash
   git clone [https://github.com/ahmedbsher/Truck-Roof-CFD-Vortex-Generators.git](https://github.com/ahmedbsher/Truck-Roof-CFD-Vortex-Generators.git)
   ```
2. Copy the relevant `.xy` files from `Fluent_Data_XY/` into the same working directory as the `.m` script you want to run (or add `Fluent_Data_XY/` to your MATLAB path).
3. Run `Case1_Analysis_and_Plots.m`, `Case1_Local_and_Grid_Plots.m`, or `Case2_Reqs2to4_Plots.m` in MATLAB to regenerate the 300-DPI figures and quantitative verification tables.

---

## Engineering Takeaways

- **Avoid continuous 2D transverse ribs** for roof cooling: they generate high frontal form drag (`PEC < 1`) for minimal area-averaged thermal gain.
- **Deploy multi-row 3D delta-winglet arrays** (yawed $\beta = 25^\circ\text{–}35^\circ$, height $h \approx 0.5\text{–}0.8\,\delta$, repeated axially every $\sim 40\text{–}60\,h$) to harness low-drag longitudinal downwash vortices with pressure drag kept below 5% of total resistance.

---

## References

1. Bergman, T. L., Lavine, A. S., Incropera, F. P., & DeWitt, D. P. (2017). *Fundamentals of Heat and Mass Transfer* (8th ed.). John Wiley & Sons.
2. Menter, F. R. (1994). Two-equation eddy-viscosity turbulence models for engineering applications. *AIAA Journal*, 32(8), 1598–1605.
3. Celik, I. B., Ghia, U., Roache, P. J., & Freitas, C. J. (2008). Procedure for estimation and reporting of uncertainty due to discretization in CFD applications. *ASME J. Fluids Eng.*, 130(7), 078001.
4. Fiebig, M. (1998). Vortices, generators and heat transfer. *Chem. Eng. Res. Des.*, 76(2), 108–123.
5. ANSYS, Inc. (2024). *ANSYS Fluent Theory Guide, Release 2024 R1*.

---

## Acknowledgments & Author

Completed as part of the Heat Transfer course at the **Faculty of Engineering, Alexandria University** (Mechanical Engineering Department), with guidance from **Dr. Wael El-Maghlany** and **Dr. Mohamed Abd Elkader**.

**Ahmed Bsher** — Mechanical Engineering Undergraduate, Alexandria University  
[LinkedIn](https://www.linkedin.com/in/ahmed-bsher-921242232/) • [Portfolio](https://ahmedbsher.github.io/My-Portfolio/)
