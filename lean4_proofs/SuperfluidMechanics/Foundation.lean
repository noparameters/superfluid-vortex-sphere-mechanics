/-
  SuperfluidMechanics/Foundation.lean
  ===================================
  Zero-Dependency Core Lean 4 Formalization of the Three-Axiom Superfluid
  Vortex-Sphere Mechanics (v2.0.0):
    - Exact 3D Integer/Lattice Vector Algebra (`Vec3`)
    - Inviscid Incompressible Euler Bernoulli & Continuity Invariants (`F1-F3`)
    - Axiom 1: Unit Swirling Spherical Vortex (`1 : 8` Single Seed-Pearl, `u_φ = c sin θ`)
    - Axiom 2: Quadrupole Charge-Channeling (`Q_OUT = Q_IN_N + Q_IN_S`, Traceless `Q_ij`)
    - Axiom 3: Matched-Octave Vortex-Core Exclusion (`|X_i - X_j|² ≥ 4`) & `90°` Venturi Lock
-/

namespace SuperfluidMechanics

/-- Constructive proof that every integer square is non-negative (`0 ≤ z²`). -/
theorem int_sq_nonneg (z : Int) : 0 ≤ z * z := by
  by_cases h : 0 ≤ z
  · exact Int.mul_nonneg h h
  · have hn : 0 ≤ -z := by omega
    have hm := Int.mul_nonneg hn hn
    rw [Int.neg_mul_neg] at hm
    exact hm

/-- Exact 3D Euclidean coordinate / spin vector over `Int` (in normalized `R_M = 1` units). -/
structure Vec3 where
  x : Int
  y : Int
  z : Int
  deriving DecidableEq, Repr

namespace Vec3

def zero : Vec3 := ⟨0, 0, 0⟩

def add (u v : Vec3) : Vec3 := ⟨u.x + v.x, u.y + v.y, u.z + v.z⟩

def sub (u v : Vec3) : Vec3 := ⟨u.x - v.x, u.y - v.y, u.z - v.z⟩

def neg (u : Vec3) : Vec3 := ⟨-u.x, -u.y, -u.z⟩

def scale (k : Int) (u : Vec3) : Vec3 := ⟨k * u.x, k * u.y, k * u.z⟩

def dot (u v : Vec3) : Int := u.x * v.x + u.y * v.y + u.z * v.z

def normSq (u : Vec3) : Int := dot u u

def distSq (u v : Vec3) : Int := normSq (sub v u)

theorem dot_comm (u v : Vec3) : dot u v = dot v u := by
  unfold dot
  grind

theorem distSq_symm (u v : Vec3) : distSq u v = distSq v u := by
  unfold distSq normSq dot sub
  dsimp
  grind

/-- The 6 cardinal unit vectors in `ℤ³` (`‖a‖² = 1`). -/
def cardinalUnits : List Vec3 :=
  [⟨1, 0, 0⟩, ⟨-1, 0, 0⟩, ⟨0, 1, 0⟩, ⟨0, -1, 0⟩, ⟨0, 0, 1⟩, ⟨0, 0, -1⟩]

theorem normSq_nonneg (u : Vec3) : 0 ≤ normSq u := by
  unfold normSq dot
  have hx := int_sq_nonneg u.x
  have hy := int_sq_nonneg u.y
  have hz := int_sq_nonneg u.z
  omega

end Vec3

-- ============================================================================
-- FOUNDATION (F1-F3): INVISCID INCOMPRESSIBLE EULER & BERNOULLI IDENTITIES
-- ============================================================================

/--
  Scaled Bernoulli streamline invariant (`2 * H = 2 * p + rho0 * uSq`):
  Along any steady inviscid incompressible Euler streamline (`ν = 0`, `∇·u = 0`),
  `2 * p₁ + rho0 * u₁² = 2 * p₂ + rho0 * u₂²`.
  Proves that accelerating fluid through a Venturi throat (`u₂² > u₁²`) STRICTLY
  lowers local pressure (`p₂ < p₁`), while head-on jet stagnation (`u₂² = 0 < u₁²`)
  STRICTLY raises pressure (`p₂ > p₁`, causing repulsion).
-/
theorem bernoulli_venturi_suction
    (rho0 p1 p2 u1Sq u2Sq : Int)
    (h_rho : 0 < rho0)
    (h_bern : 2 * p1 + rho0 * u1Sq = 2 * p2 + rho0 * u2Sq)
    (h_fast : u1Sq < u2Sq) :
    p2 < p1 := by
  have h_diff : 0 < rho0 * (u2Sq - u1Sq) := Int.mul_pos h_rho (by omega)
  grind

theorem bernoulli_stagnation_repulsion
    (rho0 p_inf p_stag cSq : Int)
    (h_rho : 0 < rho0)
    (h_c : 0 < cSq)
    (h_bern : 2 * p_inf + rho0 * cSq = 2 * p_stag + rho0 * 0) :
    p_inf < p_stag := by
  have h_pos : 0 < rho0 * cSq := Int.mul_pos h_rho h_c
  omega

-- ============================================================================
-- AXIOM 1: UNIT SWIRLING VORTEX SPHERE & EXACT `1 : 8` SINGLE SEED-PEARL
-- ============================================================================

/--
  Axiom 1 internal proportion specification:
  Each Unit Pearl contains strictly ONE Seed-Pearl (`seedCount = 1`) at exact
  `1 : 8` radius ratio (`r_unit = 8 * r_seed`).
-/
structure Axiom1Proportion where
  r_seed : Nat
  r_unit : Nat
  seedCount : Nat
  h_pos : 0 < r_seed
  h_one_seed : seedCount = 1
  h_ratio_1_to_8 : r_unit = 8 * r_seed

/--
  Axiom 1 boundary tangential swirl squared `u_φ(r₀, n̂)² = c² (1 - (â · n̂)²)`
  for unit spin axis `â` and boundary normal `n̂` (`‖â‖² = 1`, `‖n̂‖² = 1`):
    - At North/South Poles (`n̂ = ±â`, `(â · n̂)² = 1`): `u_φ² = 0` (`0c` stationary pivot!).
    - On the Equator (`â · n̂ = 0`): `u_φ² = c²` (`1c` maximum rim speed!).
-/
def boundarySwirlSq (cSq : Int) (a n : Vec3) : Int :=
  cSq * (1 - (Vec3.dot a n) * (Vec3.dot a n))

theorem polar_swirl_is_zero (cSq : Int) (a : Vec3) (ha : Vec3.normSq a = 1) :
    boundarySwirlSq cSq a a = 0 ∧ boundarySwirlSq cSq a (Vec3.neg a) = 0 := by
  unfold boundarySwirlSq Vec3.normSq Vec3.dot Vec3.neg at *
  dsimp
  grind

theorem equatorial_swirl_is_max (cSq : Int) (a n : Vec3) (h_eq : Vec3.dot a n = 0) :
    boundarySwirlSq cSq a n = cSq := by
  unfold boundarySwirlSq
  rw [h_eq]
  grind

-- ============================================================================
-- AXIOM 2: QUADRUPOLE CHARGE-CHANNELING & TRACELESS CHARGE TENSOR
-- ============================================================================

/--
  Axiom 2 Incompressible Flux Continuity (`∇·u = 0` integrated across the sphere):
  Dual Polar Suction (`Q_half` IN at `+â` and `Q_half` IN at `-â`) feeds equal
  `90°` Equatorial Charge-Flux (`Q_eq = 2 * Q_half` OUT), forcing net monopole
  flux to vanish identically (`Q_out - Q_in_north - Q_in_south = 0`).
-/
structure QuadrupoleFluxBalance where
  q_polar_half : Int
  q_equator_out : Int
  h_active : 0 < q_polar_half
  h_continuity : q_equator_out = q_polar_half + q_polar_half

theorem no_monopole_charge (f : QuadrupoleFluxBalance) :
    f.q_equator_out - f.q_polar_half - f.q_polar_half = 0 := by
  have hc := f.h_continuity
  omega

/-- Diagonal of the single-pearl quadrupole pumping tensor `Q_diag(â) = (1 - 3a_x², 1 - 3a_y², 1 - 3a_z²)`. -/
def quadrupoleDiag (a : Vec3) : Vec3 :=
  ⟨1 - 3 * (a.x * a.x), 1 - 3 * (a.y * a.y), 1 - 3 * (a.z * a.z)⟩

/-- Every Unit Pearl has a strictly traceless quadrupole charge tensor (`Q_xx + Q_yy + Q_zz = 0`)! -/
theorem quadrupole_is_traceless (a : Vec3) (ha : Vec3.normSq a = 1) :
    (quadrupoleDiag a).x + (quadrupoleDiag a).y + (quadrupoleDiag a).z = 0 := by
  unfold quadrupoleDiag Vec3.normSq Vec3.dot at *
  dsimp
  omega

theorem z_pearl_quadrupole_is_1_1_neg2 :
    quadrupoleDiag ⟨0, 0, 1⟩ = ⟨1, 1, -2⟩ ∧ quadrupoleDiag ⟨0, 0, -1⟩ = ⟨1, 1, -2⟩ := by
  decide

-- ============================================================================
-- AXIOM 3: MATCHED-OCTAVE VORTEX-CORE EXCLUSION & `90°` VENTURI LOCK
-- ============================================================================

/-- Raw pearl state `(X, â)` in normalized `R_M = 1` coordinates. -/
structure RawPearl where
  pos : Vec3
  spin : Vec3
  deriving DecidableEq, Repr

/-- Valid Unit Pearl predicate (`|â|² = 1`). -/
def isUnitPearl (p : RawPearl) : Bool :=
  Vec3.normSq p.spin == 1

/-- Axiom 3 matched-octave core exclusion (`|X₂ - X₁| ≥ 2` <==> `distSq ≥ 4`). -/
def satisfiesExclusion (p1 p2 : RawPearl) : Bool :=
  decide (4 ≤ Vec3.distSq p1.pos p2.pos)

/--
  Derived Theorem 1 / Canonical `90°` Equator-to-Pole Venturi Lock Predicate:
  At tangent contact `|X₂ - X₁| = 2` (`distSq = 4`), `d = X₂ - X₁` has `|d|² = 4`.
    - `â₁ · d = 0` means `X₂` touches `p₁`'s `90°` Equator (`OUT`).
    - `(â₂ · d)² = 4` means `|â₂ · d̂| = 1`, so `X₁` touches `p₂`'s `±â₂` Pole (`IN`).
-/
def isVenturiBond90 (p1 p2 : RawPearl) : Bool :=
  (Vec3.normSq (Vec3.sub p2.pos p1.pos) == 4) &&
  (((Vec3.dot p1.spin (Vec3.sub p2.pos p1.pos) == 0) &&
    (Vec3.dot p2.spin (Vec3.sub p2.pos p1.pos) * Vec3.dot p2.spin (Vec3.sub p2.pos p1.pos) == 4)) ||
   ((Vec3.dot p2.spin (Vec3.sub p2.pos p1.pos) == 0) &&
    (Vec3.dot p1.spin (Vec3.sub p2.pos p1.pos) * Vec3.dot p1.spin (Vec3.sub p2.pos p1.pos) == 4)))

theorem isVenturiBond90_symm (p1 p2 : RawPearl) :
    isVenturiBond90 p1 p2 = isVenturiBond90 p2 p1 := by
  unfold isVenturiBond90
  have hd : Vec3.normSq (Vec3.sub p2.pos p1.pos) = Vec3.normSq (Vec3.sub p1.pos p2.pos) :=
    Vec3.distSq_symm p1.pos p2.pos
  have hc1 : Vec3.dot p1.spin (Vec3.sub p1.pos p2.pos) = - Vec3.dot p1.spin (Vec3.sub p2.pos p1.pos) := by
    unfold Vec3.dot Vec3.sub; dsimp; grind
  have hc2 : Vec3.dot p2.spin (Vec3.sub p1.pos p2.pos) = - Vec3.dot p2.spin (Vec3.sub p2.pos p1.pos) := by
    unfold Vec3.dot Vec3.sub; dsimp; grind
  have sq1 (z : Int) : (-z) * (-z) = z * z := Int.neg_mul_neg z z
  have zr1 (z : Int) : (-z == 0) = (z == 0) := by grind
  rw [hd, hc1, hc2, sq1, sq1, zr1, zr1]
  grind

end SuperfluidMechanics
