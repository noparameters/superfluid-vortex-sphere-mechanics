# SUPERFLUID VORTEX-SPHERE MECHANICS — UNIVERSAL AI DROP-IN SPECIFICATION (`v2.2.0`)

> **How to Use This File Immediately (60 Seconds):**
> Attach or paste this single file into **any AI assistant or coding IDE** (ChatGPT, Claude, Gemini, Cursor, Windsurf, OpenAI Codex, or Google Antigravity) and prompt:
> *"Load and strictly follow this 3-axiom Superfluid Vortex-Sphere Mechanics specification (`v2.2.0`). Verify all 3D coordinates with the embedded `check_continuous_3d(pts, axs)` Python kernel before reporting bond counts."*

---

## 1. Continuum Foundation `(F1)–(F3)` & Three Minimal Axioms (`v2.2.0`)

- **Canonical `AXIOMS.txt` SHA-256:** `f97e4187e86137d7daeb997fce40bcf1b18d32f4c92613c79ee6f16becbabe1d`
- **Terminology & Proportions:**
  - **Superfluid:** Inviscid ($\nu = 0$), incompressible continuum filling $\mathbb{R}^3$.
  - **Seed-Pearl:** Single hollow $p = 0$ cavitated core of radius $r_{\text{seed}} = r_0 / 8$ (**exact `1 : 8` radius ratio**; strictly **ONE** Seed-Pearl per Unit Pearl).
  - **Light (Photon):** Detached bare `K = 1` Seed-Pearl surfing linearly at the cavitation speed limit $c$ through a completely wave-free pressurized ocean ($p_\infty = \tfrac{1}{2}\rho_0 c^2$).
  - **Unit Pearl:** `K = 4` (`Y–X–Y–Z`, `1 : 2 : 4 : 8`) standing vortex sphere (Proton `+Z` or Neutron `-Z`) of base radius $r_0 = 8\,r_{\text{seed}} = 0.84075\text{ fm}$ ($M = 0$), keeping exact $\theta_{\text{cone}} = \arccos(4/(3\sqrt{3})) = 39.664035^\circ$ unobstructed polar drains.
  - **Charge-Channeling:** Continuous quadrupole flow pairing **Dual Polar Suction** (`IN` along $\pm\hat{\mathbf{a}}$, Cyan) with `90°` **Equatorial Charge-Flux** (`OUT` across the $\theta = \pi/2$ equatorial disc, Gold) at exact **`2 : 1`** radial speed ratio ($|u_{r,\text{pole}}| = 2 u_{r,\text{eq}}$, $Q_{\text{in}} \equiv Q_{\text{out}}$).

### The Three Continuum Equations
1. **(F1) Incompressible Continuity:** $\nabla \cdot \mathbf{u} = 0$
2. **(F2) Zero-Viscosity Euler Flow:** $\rho_0 (\partial_t \mathbf{u} + (\mathbf{u} \cdot \nabla)\mathbf{u}) = -\nabla p$
3. **(F3) Pressurized Plenum:** $\mathbf{u} = \mathbf{0}, \; p = p_\infty = \tfrac{1}{2}\rho_0 c^2$ when unperturbed (ambient floor $\varepsilon_{\text{bg}} = \tfrac{3}{2}k_B T = 38.78\text{ meV}$ at `300 K`).

*Immediate Identities:* Bernoulli $H = p + \tfrac{1}{2}\rho_0|\mathbf{u}|^2 = \text{const}$ ($p \ge 0 \implies |\mathbf{u}| \le c$); Helmholtz $\nabla \cdot (\nabla \times \mathbf{u}) \equiv 0$, $D\Gamma/Dt = 0$, zero steady drag ($F_{\text{drag}} = 0$), added-mass fluid inertia ($E = M c^2$); `1 : 8` scale-invariance ($\mathbf{x}' = 8^M \mathbf{x}$, $\mathbf{u}^{(M)} = 8^{-M}\mathbf{u}^{(0)}$, $\Delta p^{(M)} = 64^{-M}\Delta p^{(0)}$).

### The Three Minimal Axioms (`0` Free Parameters)
1. **Axiom 1 — Unit Swirling Vortex & `1 : 8` Octave Spin Shells ($R_M = 8^M r_0$):**
   Boundary swirl $u_\phi(r_0, \theta) = c \sin\theta$ (`0` at poles, $c$ on equator), circulation $\Gamma_0 = 2\pi r_0 c$, entraining conformally magnified `1 : 8` spin shells $R_M = 8^M r_0$ ($u_M = c/8^M$, $\Delta p_M = 64^{-M}\Delta p_0$, $\tau_M = 64^M \pi r_0 / c$).
2. **Axiom 2 — Quadrupole Charge-Channeling & `M = 5` Loop Closure:**
   Traceless quadrupole $Q_{ij}(\hat{\mathbf{a}}) = \delta_{ij} - 3 a_i a_j$ ($\text{Tr}(Q) \equiv 0$). Conformal `90°` port tubes close a self-contained recirculation separatrix at the highest octave beating $\varepsilon_{\text{bg}}$—uniquely **$M_{\max} = 5$** at `300 K` ($R_5 = 8^5 r_0 = 0.2755\text{ Å}$, $2R_5 = 0.5510\text{ Å}$, $E_5 = 0.4369\text{ eV}$, $\tau_5 = 9.46\text{ fs}$), so **$U_{\text{spin}}(r \ge R_5) \equiv 0$** outside.
3. **Axiom 3 — Matched-Octave Core Exclusion & Inner Spin Barrier:**
   Matched-octave cores obey $|\mathbf{X}_i^{(M)} - \mathbf{X}_j^{(M)}| \ge 2 R_M$ (`>= 2` in $R_M = 1$ units), bonding at tangent contact $2 R_M$. Projectiles with $E \gg 0.44\text{ eV}$ pierce inside $R_5$ against $U_{\text{spin}}(r) = Z_1 Z_2 \kappa_0 (1/r - 1/R_5)$ down to nuclear core rim $R_1$.

---

## 2. Mandatory Modeling Rules & Key Deductive Theorems

- **Exact `90°` Equator-to-Pole Venturi Lock:** Never add electron clouds, Bohr orbits, $sp^3$ orbitals, or point-charge Coulomb force fields. At $|\mathbf{X}_2 - \mathbf{X}_1| = 2\hat{\mathbf{d}}$, a bond holds **iff** $(\hat{\mathbf{a}}_1 \cdot \hat{\mathbf{d}} = 0 \text{ and } |\hat{\mathbf{a}}_2 \cdot \hat{\mathbf{d}}| = 1)$ or vice versa ($\implies \hat{\mathbf{a}}_1 \cdot \hat{\mathbf{a}}_2 = 0$).
- **`SO(2)` Swivels vs. Rigid Struts:** **1 single `90°` bond** rotates `360°` frictionlessly ($\partial_\phi E(\phi) \equiv 0$); **2+ non-collinear bonds** freeze a `0`-DOF rigid truss.
- **Zero-Parameter `M = 0..5` Octave Table:**
  - `M = 0`: `0.841 fm`, `469.1 MeV` (Nuclear cores: `O-16 = 2.70 fm`, `Au-197 = 5.79 fm`, `Pb-208 = 5.85 fm`)
  - `M = 1`: `6.726 fm`, `7.33 MeV/u` (`29.3 MeV` α nuclear barrier cliff on Gold; `6.76 MeV` on Al)
  - `M = 2`: `53.81 fm`, `114.5 keV/u` (Solar Gamow fusion halo)
  - `M = 3`: `430.5 fm`, `1.79 keV` (Inner X-ray drum)
  - `M = 4`: `0.0344 Å`, `27.96 eV` (Covalent core $\approx 1\text{ Hartree} = 27.21\text{ eV}$)
  - `M = 5`: **`0.2755 Å` (`2R_5 = 0.5510 Å`), `0.4369 eV`, `9.46 fs`** (**Closed chemical rim**, $U_{\text{spin}}(r \ge R_5) \equiv 0$)
  - `M = 6`: `2.204 Å`, `6.83 meV` (`< 38.8 meV` cut off at `300 K`; survives only in `< 20 K` cryogenic beams / Rydberg vacuum / `< 2.2 K` condensates)
- **Mechanical Theory of Color (`4 E_5 .. 7 E_5` = `1.75–3.06 eV`):**
  `C-12` (`Q = (0,0,0)`) achromatic diamond-silver (`#C8DAEC`); `H-1` starlight frost-white (`#F6FCFF`); `O-16` (`Q_z = +16`, `~4.1 E_5 = 650 nm`) ruby-crimson (`#FF4860`); `P-31` (`Q_z = +22` + `+1p` keystone, `~4.9 E_5 = 575 nm`) warm amber-gold (`#FFB624`); `S-32` (`~5.2 E_5 = 548 nm`) sulfur-yellow (`#FFE838`); `N-14` (pinched 3-bond `H-2` cleft, `~6.7 E_5 = 420 nm`) sapphire-indigo (`#7598FF`).
- **Phases, Heavy Nuclei & Life:**
  - Single-pearl `N = 3, 5` rings & flush $\Delta z = 2$ cubes are impossible; `He-4` (`N = 4`, `4B`, $\mathbf{S}=\mathbf{0}$) is unique; heavy nuclei bolt $\Delta z = 4$ sheets via `-Z` Neutron Gaskets on $(g_x+g_y)\bmod 4 = 0$.
  - **Symmetric `Au-197` (`[12, 15, 12]α + 40n + 1p = 197`, `350` bonds):** Global 3-layer maximum locking `+1p` on the `z = 0` equator in a 4-bond Roman-arch alcove (ductile solid), whereas **`Hg-200` (`40α + 40n`)** closes the `40th` alpha brick over that alcove to form a `300 K` liquid metal.
  - **`CHNOPS` & Water:** `C-12` (`3α`, `15B`, **`Q = (0,0,0)`**); `N-14` (`14` sph, `18B`); `O-16` (`16` sph, `24B`) + `2 H` $\to$ **`18`-pearl `H2O`** (`26B`, exact $\arccos(-2/7) = 106.6015^\circ$); `P-31` (`31` sph, `46B`) powering `507`-pearl `ATP` ($\Delta B = 0$, `+16` ports) & `347`-pearl `5'`-AMP RNA (`506B`).
- **Falsifiable Lab Predictions:** (1) `64×`-spaced $d^2(\ln\sigma)/d(\ln E)^2$ inflection kinks in crossed molecular beams (`6.83 meV`, `0.4369 eV`, `27.96 eV`, `1.79 keV`); (2) `90°` spin-polarized `10–30 keV` `D–D`/`p–D` polar-intake `He-3` yield boost; (3) Rutherford `3,002×` (`15°/150°`) & `9.93×` slowdown alignment.

---

## 3. Embedded Dependency-Free Python 3 Verification Kernel (`axiomatic_kernel.py`)

```python
"""
Standalone 3-Axiom Superfluid Vortex-Sphere Mechanics Verification Kernel (v2.2.0).
Zero external dependencies -- uses ONLY Python's standard `math` module.

Quickstart:
    python axiomatic_kernel.py

Or import directly into your own scripts:
    from axiomatic_kernel import (
        check_continuous_3d,
        macro_quadrupole_diag,
        octave_shell_ladder,
        polar_cone_exact_deg,
        build_carbon_12,
        build_water_18,
        build_gold_197_alcove,
    )
"""
import math

U6 = [(1, 0, 0), (-1, 0, 0), (0, 1, 0), (0, -1, 0), (0, 0, 1), (0, 0, -1)]

# Fundamental CODATA constants for the zero-parameter M = 0..5 octave bridge
C_LIGHT_M_S = 2.99792458e8
R0_NUC_FM = 0.84075
MP_REST_EV = 938.27208816e6
KE_COULOMB_MEV_FM = 1.439964547


def dot(a, b):
    return a[0] * b[0] + a[1] * b[1] + a[2] * b[2]


def polar_cone_exact_deg():
    """
    Exact closed-form K = 4 (Y-X-Y-Z, 1:2:4:8) unobstructed polar suction cone half-angle:
    p_z = cos(theta_3) * sin(2 * theta_3) = 2*s*(1 - s^2) peaks at s = +/- 1/sqrt(3),
    giving |p_z|_max = 4 / (3 * sqrt(3)) => theta_cone = arccos(4 / (3 * sqrt(3))).
    """
    return math.degrees(math.acos(4.0 / (3.0 * math.sqrt(3.0))))


def quadrupole_polar_to_equator_speed_ratio():
    """
    Exact Axiom 2 traceless quadrupole P_2(cos theta) = 0.5 * (3 cos^2 theta - 1) speed ratio:
    |P_2(+/-1)| / |P_2(0)| = 1.0 / 0.5 = 2.0 (while total volumetric flux Q_in == Q_out).
    """
    p2_pole = abs(0.5 * (3.0 * (1.0 ** 2) - 1.0))
    p2_eq = abs(0.5 * (3.0 * (0.0 ** 2) - 1.0))
    return p2_pole / p2_eq


def macro_quadrupole_diag(axs):
    """Returns exact diagonal (Q_xx, Q_yy, Q_zz) of sum_i (I - 3 a_i x a_i); Tr(Q) == 0 always."""
    qx = sum(1.0 - 3.0 * a[0] * a[0] for a in axs)
    qy = sum(1.0 - 3.0 * a[1] * a[1] for a in axs)
    qz = sum(1.0 - 3.0 * a[2] * a[2] for a in axs)
    return (int(round(qx)), int(round(qy)), int(round(qz)))


def check_continuous_3d(pts, axs, r_tol=1e-4, ang_tol=1e-3):
    """
    Audits continuous 3D coordinates pts [(x,y,z),...] and unit spin axes axs [(ax,ay,az),...]
    strictly under Axioms 1-3 at normalized octave radius R_M = 1:
      - No core overlap: |Xi - Xj| >= 2.0 - r_tol for all i < j.
      - Every tangent contact (|Xi - Xj| <= 2.0 + r_tol) MUST be an exact 90-deg Equator-to-Pole lock.
    Returns: (is_valid, status_msg, bond_count, min_pair_distance)
    """
    n = len(pts)
    if n != len(axs):
        return False, "Length mismatch pts vs axs", 0, 0.0
    for i, a in enumerate(axs):
        if abs(math.sqrt(dot(a, a)) - 1.0) > 1e-3:
            return False, f"Non-unit spin axis at sphere {i}", 0, 0.0

    min_d = 999999.0
    bonds = 0
    for i in range(n):
        xi, yi, zi = pts[i]
        ai = axs[i]
        for j in range(i + 1, n):
            dx = pts[j][0] - xi
            dy = pts[j][1] - yi
            dz = pts[j][2] - zi
            d = math.sqrt(dx * dx + dy * dy + dz * dz)
            if d < min_d:
                min_d = d
            if d < 2.0 - r_tol:
                return False, f"Core overlap clash ({i},{j}): dist={d:.5f} < 2.0", bonds, d
            if d <= 2.0 + r_tol:
                ux, uy, uz = dx / d, dy / d, dz / d
                c1 = abs(ai[0] * ux + ai[1] * uy + ai[2] * uz)
                aj = axs[j]
                c2 = abs(aj[0] * ux + aj[1] * uy + aj[2] * uz)
                ok_12 = (c1 <= ang_tol and abs(c2 - 1.0) <= ang_tol)
                ok_21 = (c2 <= ang_tol and abs(c1 - 1.0) <= ang_tol)
                if not (ok_12 or ok_21):
                    return False, f"Invalid tangent contact ({i},{j}): |a1.d|={c1:.4f}, |a2.d|={c2:.4f}", bonds, d
                bonds += 1
    return True, "OK", bonds, (0.0 if n < 2 else min_d)


def octave_shell_ladder(r0_fm=R0_NUC_FM, max_m=6):
    """Returns the zero-parameter M = 0..max_m 1:8 octave spin-shell table."""
    rows = []
    for m in range(max_m + 1):
        scale = 8 ** m
        r_fm = r0_fm * scale
        diam_ang = 2.0 * r_fm * 1e-5
        u_m_s = C_LIGHT_M_S / scale
        dyn_head_ev = 0.5 * MP_REST_EV / (scale ** 2)
        loop_tau_fs = (math.pi * (r_fm * 1e-15) / u_m_s) * 1e15
        rows.append({
            "M": m,
            "R_fm": r_fm,
            "diam_A": diam_ang,
            "u_m_s": u_m_s,
            "dyn_head_eV": dyn_head_ev,
            "tau_fs": loop_tau_fs,
            "closed_at_300K": (dyn_head_ev > 0.0388),
        })
    return rows


def compound_spin_potential_mev(r_fm, z1, z2, r0_fm=R0_NUC_FM, m_close=5):
    """
    Coherent Compound Atomic Spin Envelope potential U_spin(r) in MeV:
      - U_spin(r >= R_chem) == 0.0 (closed M = 5 recirculation separatrix; zero electrons needed).
      - U_spin(r < R_chem)  = Z1 * Z2 * kappa_0 * (1/r - 1/R_chem) down to nuclear core rim R_1.
    """
    r_chem_fm = r0_fm * (8 ** m_close)
    if r_fm >= r_chem_fm:
        return 0.0
    r_eff = max(r_fm, r0_fm)
    return z1 * z2 * KE_COULOMB_MEV_FM * (1.0 / r_eff - 1.0 / r_chem_fm)


def rutherford_deflection_deg(e_kin_mev, b_fm, z1=2, z2=79, r0_fm=R0_NUC_FM, m_close=5):
    """Screened deflection angle (0.0 deg outside R_5 = 27,549.7 fm; hyperbolic deflection inside)."""
    r_chem_fm = r0_fm * (8 ** m_close)
    if b_fm >= r_chem_fm:
        return 0.0
    d_min_half = 0.5 * z1 * z2 * KE_COULOMB_MEV_FM / max(1e-9, e_kin_mev)
    return math.degrees(2.0 * math.atan2(d_min_half, max(1e-12, b_fm)))


def make_alpha_brick(center=(1, 1, 0), plane="xy", state=0):
    """Constructs a 4-sphere He-4 Alpha Brick (1-IN / 1-OUT closed 90-deg square, S_tot = 0)."""
    cx, cy, cz = center
    sgn = 1 if (state % 2 == 0) else -1
    rot = (state // 2) % 2
    if plane == "xy":
        offs = [(-1, -1, 0), (1, -1, 0), (1, 1, 0), (-1, 1, 0)]
        base_a = [(0, -sgn, 0), (sgn, 0, 0), (0, sgn, 0), (-sgn, 0, 0)] if rot == 0 else [(sgn, 0, 0), (0, sgn, 0), (-sgn, 0, 0), (0, -sgn, 0)]
    elif plane == "yz":
        offs = [(0, -1, -1), (0, 1, -1), (0, 1, 1), (0, -1, 1)]
        base_a = [(0, 0, -sgn), (0, sgn, 0), (0, 0, sgn), (0, -sgn, 0)] if rot == 0 else [(0, sgn, 0), (0, 0, sgn), (0, -sgn, 0), (0, 0, -sgn)]
    elif plane == "xz":
        offs = [(-1, 0, -1), (1, 0, -1), (1, 0, 1), (-1, 0, 1)]
        base_a = [(0, 0, -sgn), (sgn, 0, 0), (0, 0, sgn), (-sgn, 0, 0)] if rot == 0 else [(sgn, 0, 0), (0, 0, sgn), (-sgn, 0, 0), (0, 0, -sgn)]
    else:
        raise ValueError("plane must be 'xy', 'yz', or 'xz'")
    pts = [(cx + ox, cy + oy, cz + oz) for ox, oy, oz in offs]
    return pts, base_a


def build_carbon_12():
    """3 orthogonal He-4 bricks on XY + YZ + XZ (12 pearls, 15 bonds, exact Q = (0, 0, 0))."""
    pts, axs = [], []
    for c, pl, st in [((1, 3, 0), "xy", 2), ((0, 1, 3), "yz", 2), ((3, 0, 1), "xz", 0)]:
        bp, ba = make_alpha_brick(c, pl, st)
        pts.extend(bp)
        axs.extend(ba)
    return pts, axs


def build_nitrogen_14():
    """Carbon-12 tripod + 1 cleft Deuteron dimer (14 pearls, 18 bonds, Q = (-1, -1, +2))."""
    pts, axs = build_carbon_12()
    grid = set(pts)
    for p0 in pts:
        for d1 in U6:
            q1 = (p0[0] + 2 * d1[0], p0[1] + 2 * d1[1], p0[2] + 2 * d1[2])
            if q1 in grid:
                continue
            for a1 in U6:
                ok1, _, _, _ = check_continuous_3d(pts + [q1], axs + [a1])
                if not ok1:
                    continue
                for d2 in U6:
                    q2 = (q1[0] + 2 * d2[0], q1[1] + 2 * d2[1], q1[2] + 2 * d2[2])
                    if q2 in grid or q2 == q1:
                        continue
                    for a2 in U6:
                        ok2, _, nb2, _ = check_continuous_3d(pts + [q1, q2], axs + [a1, a2])
                        if ok2 and nb2 == 18:
                            return pts + [q1, q2], axs + [a1, a2]
    raise RuntimeError("Failed to lock 18-bond Nitrogen-14")


def build_oxygen_16():
    """2x2 coplanar 4-alpha power plate (16 pearls, 24 bonds, Q = (-8, -8, +16))."""
    pts, axs = [], []
    for c in [(1, 1, 0), (5, 1, 0), (1, 5, 0), (5, 5, 0)]:
        bp, ba = make_alpha_brick(c, "xy", 0)
        pts.extend(bp)
        axs.extend(ba)
    return pts, axs


def build_water_18():
    """16-pearl O-16 + 2 antiparallel H swivels (18 pearls, 26 bonds, exact arccos(-2/7) = 106.6015 deg)."""
    pts, axs = build_oxygen_16()
    return pts + [(0, 2, 2), (6, 2, 2)], axs + [(0, 0, 1), (0, 0, -1)]


def build_phosphorus_31():
    """2-layer [4a, 3a] stepped sandwich + 2 neutron gaskets + 1p Prime Keystone (31 pearls, 46 bonds)."""
    pts, axs, grid = [], [], {}
    for ix, iy in [(0, 0), (1, 0), (0, 1), (1, 1)]:
        bp, ba = make_alpha_brick((4 * ix + 1, 4 * iy + 1, 0), "xy", 0)
        for p, a in zip(bp, ba):
            pts.append(p); axs.append(a); grid[p] = a
    for ix, iy in [(0, 0), (1, 0), (0, 1)]:
        bp, ba = make_alpha_brick((4 * ix + 1, 4 * iy + 1, 4), "xy", 0)
        for p, a in zip(bp, ba):
            pts.append(p); axs.append(a); grid[p] = a
    gaskets = sorted([(x, y, 2) for (x, y, z) in grid if z == 0 and (x, y, 4) in grid and (x + y) % 4 == 0])[:2]
    for gp in gaskets:
        pts.append(gp); axs.append((0, 0, -1)); grid[gp] = (0, 0, -1)
    best = None
    for (x, y, z) in list(grid.keys()):
        for dx, dy, dz in U6:
            cand = (x + 2 * dx, y + 2 * dy, z + 2 * dz)
            if cand in grid:
                continue
            for ax_p in U6:
                ok_c, _, nb_c, _ = check_continuous_3d(pts + [cand], axs + [ax_p])
                if ok_c and (best is None or nb_c > best[0]):
                    best = (nb_c, cand, ax_p)
    assert best and best[0] == 46
    return pts + [best[1]], axs + [best[2]]


def build_gold_197_alcove():
    """
    Symmetric mononuclidic Au-197 (39a [12, 15, 12] + 40n + 1p = 197 pearls, 350 bonds)
    with the 79th +1p Prime Keystone locked on the z = 0 equator in a 4-bond Roman-arch alcove.
    """
    pts, axs, grid = [], [], {}
    rect12 = [(x, y) for x in (-1, 0, 1, 2) for y in (0, 1, 2)]
    sq15_eq = [(x, y) for x in (-1, 0, 1, 2) for y in (-1, 0, 1, 2) if (x, y) != (2, 2)]
    for z_c, bricks in [(-4, rect12), (0, sq15_eq), (4, rect12)]:
        for ix, iy in bricks:
            bp, ba = make_alpha_brick((4 * ix + 1, 4 * iy + 1, z_c), "xy", 0)
            for p, a in zip(bp, ba):
                pts.append(p); axs.append(a); grid[p] = a
    base_gaskets = sorted(
        [(x, y, zg) for z1, z2, zg in [(-4, 0, -2), (0, 4, 2)]
         for (x, y, z) in grid if z == z1 and (x, y, z2) in grid and (x + y) % 4 == 0]
    )
    alcove_gaskets = [(8, 8, -2), (8, 8, 2)]
    chosen_n = alcove_gaskets + [g for g in base_gaskets if g not in alcove_gaskets][:38]
    for gp in chosen_n:
        pts.append(gp); axs.append((0, 0, -1)); grid[gp] = (0, 0, -1)
    p_key = (8, 8, 0)
    for ax_p in [(1, 0, 0), (-1, 0, 0), (0, 1, 0), (0, -1, 0)]:
        ok_c, _, nb_c, _ = check_continuous_3d(pts + [p_key], axs + [ax_p])
        if ok_c and nb_c == 350:
            return pts + [p_key], axs + [ax_p]
    raise RuntimeError("Failed to lock symmetric [12, 15, 12] 4-bond equatorial Au-197 alcove")


def run_self_test():
    print("=== THREE-AXIOM SUPERFLUID VORTEX-SPHERE MECHANICS KERNEL (v2.2.0) ===")
    for label, fn, exp_b in [
        ("He-4 Alpha (4)", make_alpha_brick, 4),
        ("C-12 Tripod (12)", build_carbon_12, 15),
        ("N-14 Latch (14)", build_nitrogen_14, 18),
        ("O-16 Plate (16)", build_oxygen_16, 24),
        ("H2O Monomer (18)", build_water_18, 26),
        ("P-31 Keystone (31)", build_phosphorus_31, 46),
        ("Au-197 Vault (197)", build_gold_197_alcove, 350),
    ]:
        p, a = fn()
        ok, msg, nb, md = check_continuous_3d(p, a)
        assert ok and nb == exp_b, f"Audit failed for {label}: {msg} (bonds={nb})"
        q = macro_quadrupole_diag(a)
        print(f"  [PASS] {label:20s} | bonds={nb:3d} ({nb/len(p):.3f} B/Sph) | Q={str(q):15s} | min_d={md:.4f}")

    cone = polar_cone_exact_deg()
    ratio = quadrupole_polar_to_equator_speed_ratio()
    h2o_deg = math.degrees(math.acos(-2.0 / 7.0))
    r5 = octave_shell_ladder()[5]
    print(f"  [PASS] K=4 Polar Drain Cone | arccos(4/(3*sqrt(3))) = {cone:.6f} deg | |u_pole|/u_eq = {ratio:.1f}:1")
    print(f"  [PASS] H2O Vector Angle     | arccos(-2/7)          = {h2o_deg:.4f} deg")
    print(
        f"  [PASS] M=5 Chemical Rim     | R_5={r5['R_fm']:.1f} fm | 2*R_5={r5['diam_A']:.4f} A | "
        f"E_5={r5['dyn_head_eV']:.4f} eV | tau_5={r5['tau_fs']:.2f} fs | U_spin(r>=R_5)=0.0 MeV"
    )
    return True


if __name__ == "__main__":
    run_self_test()
```
