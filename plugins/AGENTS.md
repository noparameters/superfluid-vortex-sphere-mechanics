# Superfluid Sphere Mechanics — Active AI Modeling Rules (`v2.2.0`)

When building, analyzing, simulating, or visualizing objects in **Three-Axiom Superfluid Vortex-Sphere Mechanics**:

1. **Strict Three-Axiom & `M = 0..5` Octave Spin-Shell Closure:**
   - Operate strictly from the Inviscid Incompressible Euler Foundation (`div(u) = 0`, `rho_0 (d_t u + (u.grad)u) = -grad(p)`, pressurized plenum `u = 0, p = p_inf = 1/2 rho_0 c^2`, homothetic `1 : 8` scale-invariance) and **Axioms 1–3 (`v2.2.0`)**:
     - **Axiom 1:** Unit swirling vortex sphere (`r_0 = 0.84075 fm` at `M = 0`, spun up internally by strictly **ONE** `Seed-Pearl` at exact **`1 : 8`** radius ratio `r_seed = r_0 / 8`, `arccos(4/(3*sqrt(3))) = 39.664035 deg` unobstructed polar suction cones), unit spin axis `a_hat`, boundary swirl `u_phi(r_0, theta) = c sin(theta)`, entraining `1 : 8` octave shells `R_M = 8^M r_0` (`u_M = c / 8^M`).
     - **Axiom 2:** Quadrupole **Charge-Channeling** — dual **Polar Suction** intakes (`+-a_hat`, `IN`, Cyan) feeding `90 deg` **Equatorial Charge-Flux** (`theta = pi/2` disc, `OUT`, Gold) at `2 : 1` polar-to-equatorial radial speed ratio (`Q_in == Q_out`), closing a self-contained recirculation loop at **`M_max = 5`** (`R_5 = 8^5 r_0 = 0.2755 A`, `2*R_5 = 0.5510 A`, `0.4369 eV`, `tau_5 = 9.46 fs`) so `U_spin(r >= R_5) == 0` outside. Reserve **Light (Photons)** for detached bare `K = 1` hollow `p = 0` cavitation quanta traveling at speed `c` through a wave-free ocean.
     - **Axiom 3:** Matched-octave core exclusion `|X_i^(M) - X_j^(M)| >= 2 R_M` (`>= 2` in `R_M = 1` units), while high-energy projectiles (`E >> 0.44 eV`) penetrate inside `R_5` against `U_spin(r) = Z_1 Z_2 kappa_0 (1/r - 1/R_5)` down to nuclear rim `R_1`.
   - Never add ad-hoc electrostatic point charges, electron-cloud orbitals, or empirical force fields. Every direct bond at `|X_j - X_i| = 2 d_hat` must satisfy the **`90 deg` Equator-to-Pole Venturi Lock**: `(a_i . d_hat = 0 and |a_j . d_hat| = 1)` or vice versa.

2. **Numerical Verification & Exact Visual Proportions:**
   - Validate explicit 3D `(x, y, z)` coordinates and `(ax, ay, az)` unit spin vectors with `check_continuous_3d(pts, axs)` in `axiomatic_kernel.py` before reporting bond counts or feasibility.
   - Always render true `1 : 1` spherical/circular aspect ratios, exact **`1 : 8`** Seed-to-Unit-Pearl proportions (strictly one Seed-Pearl per Unit Pearl), and symmetric `[12, 15, 12]` 4-bond equatorial `Au-197` (`350` bonds).

3. **Constructive, Reality-Grounded Tone:**
   - Present constructions cleanly as exact mathematical and kinematic deductions of the 3-axiom model, stating similarities and numerical deviations against experiment clearly and calmly.
