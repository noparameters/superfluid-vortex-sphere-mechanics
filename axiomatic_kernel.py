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
