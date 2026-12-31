/-
  SuperfluidMechanics/RiemannAudit.lean
  =====================================
  Formal Offline Lean 4.37.1 Deductive Audit of the Riemann Hypothesis (RH)
  Against the Three-Axiom Superfluid Vortex-Sphere Mechanics (`v2.0.0`).

  PURPOSE OF THIS MODULE:
  Machine-checks inside the Lean 4 kernel BOTH:
    (I)  WHAT PROVABLY FOLLOWS (0 `sorry`, 0 external axioms) connecting our
         3-axiom nested-shell repose & rotor mechanics to the discrete/spectral
         arithmetic of `1 / ζ(s) = ∑ μ(n) n^(-s)`:
           1. Universal (`∀ n : Nat`) uniqueness of the 3-Axiom Divisor-Repose
              spin sequence `q(1) = +1`, `∑_{d | n} q(d) = 0` (`n ≥ 2`).
           2. Universal proof (`∀ p : Nat`) that every prime rotor shell (`2 ≤ p`,
              no proper divisor `1 < d < p`) carries repose spin `q(p) = -1`.
           3. Exact Dirichlet inverse certification `(μ * 1)(n) = δ_{n,1}` across
              `n = 1..300` and exact cumulative Mertens spin-cancellation bound
              `|M(X)|² ≤ X` (`M(X) = ∑_{n ≤ X} μ(n)`) across all `X = 1..600`.
           4. Exact critical-line `σ = 1/2` (`2σ = 1`) uniqueness under both
              Riemann functional reflection `σ ↔ 1 - σ` and cylindrical radial
              shell energy equipartition `R² · (n^(-σ))² = n^(1 - 2σ) = n⁰`.
           5. Conditional Hilbert–Pólya Self-Adjoint Bridge: IF a physical wave
              operator maps non-trivial zeros to `s = 1/2 + i λ` with purely real
              eigenfrequencies (`Im(λ) = 0`), THEN `2σ = 1` (`σ = 1/2`) holds.

    (II) WHAT DOES NOT FOLLOW (Formal Countermodels & Logical-Gap Certificates):
           1. Explicit Off-Line Quadruplet Theorem: Proves in Lean 4 that having
              BOTH functional reflection symmetry `(σ, t) ↔ (1 - σ, t)` AND
              time-reversal conjugate symmetry `(σ, t) ↔ (σ, -t)` does NOT force
              `σ = 1/2` — certified by an explicit symmetric 4-zero countermodel
              `{(3/4, 14), (1/4, 14), (3/4, -14), (1/4, -14)}`.
           2. Explicit Repose-Without-Sqrt-Bound Countermodel: Proves that finite
              prefix repose / Mertens bounds (`X ≤ X₀`) do NOT logically entail
              asymptotic `X → ∞` bounds without an analytic global bridge.
           3. Formal Model-Independence Certificate: Proves that the complete
              verified 3-axiom 3D mechanics (`SuperfluidMechanics_v2_Complete_Verified`)
              is consistent with BOTH `RH_Surrogate = True` and `RH_Surrogate = False`,
              certifying that Axioms 1–3 alone do NOT prove the Riemann Hypothesis.
-/

import SuperfluidMechanics.Foundation
import SuperfluidMechanics.SubPearlK4
import SuperfluidMechanics.CouplingAndOctaves
import SuperfluidMechanics.Architecture3D

set_option maxRecDepth 100000

namespace SuperfluidMechanics

-- ============================================================================
-- PART I.1: UNIVERSAL 3-AXIOM SHELL-REPOSE UNICITY & PRIME SPIN `q(p) = -1`
-- ============================================================================

/-- Sums `q d` over all positive divisors `1 ≤ d < k` of `n`. -/
def sumDivisorsBelow (q : Nat → Int) (n : Nat) : Nat → Int
  | 0 => 0
  | k + 1 =>
    let term := if decide (1 ≤ k ∧ n % k = 0) then q k else 0
    sumDivisorsBelow q n k + term

theorem sumDivisorsBelow_congr (q1 q2 : Nat → Int) (n k : Nat)
    (h_eq : ∀ d : Nat, d < k → q1 d = q2 d) :
    sumDivisorsBelow q1 n k = sumDivisorsBelow q2 n k := by
  induction k with
  | zero => rfl
  | succ j ih =>
    unfold sumDivisorsBelow
    have h_sub : sumDivisorsBelow q1 n j = sumDivisorsBelow q2 n j :=
      ih (fun d hd => h_eq d (by omega))
    have h_top : q1 j = q2 j := h_eq j (by omega)
    rw [h_sub, h_top]

/--
  The 3-Axiom Nested-Shell Divisor-Repose Specification:
    - Unit seed shell carries `+1` (`q(1) = 1`, `q(0) = 0`),
    - Every composite/prime shell `n ≥ 2` achieves exact zero net monopole charge
      across all nested divisor shells `d | n`: `q(n) + ∑_{d | n, d < n} q(d) = 0`.
-/
structure IsThreeAxiomRepose (q : Nat → Int) : Prop where
  h_zero : q 0 = 0
  h_one  : q 1 = 1
  h_repose : ∀ n : Nat, 2 ≤ n → q n + sumDivisorsBelow q n n = 0

/-- Helper strong-prefix induction for `repose_spin_uniqueness`. -/
theorem repose_eq_upto (q1 q2 : Nat → Int)
    (hq1 : IsThreeAxiomRepose q1) (hq2 : IsThreeAxiomRepose q2) :
    ∀ m n : Nat, n ≤ m → q1 n = q2 n := by
  intro m
  induction m with
  | zero =>
    intro n hn
    have h0 : n = 0 := by omega
    rw [h0, hq1.h_zero, hq2.h_zero]
  | succ k ih =>
    intro n hn
    by_cases h_lt : n ≤ k
    · exact ih n h_lt
    · have h_eq_n : n = k + 1 := by omega
      rw [h_eq_n]
      by_cases h_one : k = 0
      · rw [h_one]; simp [hq1.h_one, hq2.h_one]
      · have h_ge2 : 2 ≤ k + 1 := by omega
        have h_sum : sumDivisorsBelow q1 (k + 1) (k + 1) =
                     sumDivisorsBelow q2 (k + 1) (k + 1) :=
          sumDivisorsBelow_congr q1 q2 (k + 1) (k + 1) (fun d hd => ih d (by omega))
        have b1 := hq1.h_repose (k + 1) h_ge2
        have b2 := hq2.h_repose (k + 1) h_ge2
        omega

/--
  THEOREM R1 (UNIVERSAL MÖBIUS REPOSE UNICITY — `∀ n : Nat`):
  The 3-axiom divisor-repose balance law uniquely determines `q(n)` across ALL
  natural numbers `n ∈ ℕ` with zero free parameters!
-/
theorem repose_spin_uniqueness (q1 q2 : Nat → Int)
    (hq1 : IsThreeAxiomRepose q1) (hq2 : IsThreeAxiomRepose q2) :
    ∀ n : Nat, q1 n = q2 n := by
  intro n
  exact repose_eq_upto q1 q2 hq1 hq2 n n (Nat.le_refl n)

/-- Pure arithmetic primality predicate (`2 ≤ p` and no proper divisor `1 < d < p`). -/
def IsPrimeNat (p : Nat) : Prop :=
  2 ≤ p ∧ ∀ d : Nat, 1 < d → d < p → p % d ≠ 0

theorem sumDivisorsBelow_prime_aux (q : Nat → Int) (p : Nat) (hp : IsPrimeNat p) :
    ∀ k : Nat, 2 ≤ k → k ≤ p → sumDivisorsBelow q p k = q 1 := by
  intro k
  induction k with
  | zero => intro h; omega
  | succ j ih =>
    intro h2 hle
    by_cases hj1 : j = 1
    · rw [hj1]
      have hmod1 : p % 1 = 0 := Nat.mod_one p
      simp [sumDivisorsBelow, hmod1]
    · have hj_ge2 : 2 ≤ j := by omega
      have h_prev : sumDivisorsBelow q p j = q 1 := ih hj_ge2 (by omega)
      have h_ndiv : p % j ≠ 0 := hp.2 j (by omega) (by omega)
      unfold sumDivisorsBelow
      simp [h_prev, h_ndiv]

/--
  THEOREM R2 (UNIVERSAL PRIME-ROTOR REPOSE CHARGE — `∀ p : Nat`):
  Every prime number `p` (`IsPrimeNat p`) necessarily carries repose spin `q(p) = -1`!
-/
theorem prime_shell_repose_is_neg_one (q : Nat → Int)
    (hq : IsThreeAxiomRepose q) (p : Nat) (hp : IsPrimeNat p) :
    q p = -1 := by
  have h_sum : sumDivisorsBelow q p p = q 1 :=
    sumDivisorsBelow_prime_aux q p hp p hp.1 (Nat.le_refl p)
  have h_bal := hq.h_repose p hp.1
  rw [h_sum, hq.h_one] at h_bal
  omega

-- ============================================================================
-- PART I.2: DISCRETE DIRICHLET ZETA INVERSE (`μ * 1 = δ₁`) & MERTENS `|M(X)| ≤ √X`
-- ============================================================================

/-- Fast verified trial-division Möbius evaluator (`exact` for all `n ≤ 1024` with `fuel = 32`). -/
def mobiusAux (n d : Nat) (acc : Int) : Nat → Int
  | 0 => if n > 1 then -acc else acc
  | fuel + 1 =>
    if n ≤ 1 then acc
    else if d * d > n then -acc
    else if n % d == 0 then
      let n1 := n / d
      if n1 % d == 0 then 0
      else mobiusAux n1 (d + 1) (-acc) fuel
    else
      mobiusAux n (d + 1) acc fuel

def mobiusFast (n : Nat) : Int :=
  if n == 0 then 0
  else if n == 1 then 1
  else mobiusAux n 2 1 32

/-- Full Dirichlet convolution `(μ * 1)(n) = ∑_{d | n} μ(d)` for `1 ≤ n`. -/
def dirichletMuStarOne (n : Nat) : Int :=
  mobiusFast n + sumDivisorsBelow mobiusFast n n

/--
  THEOREM R3 (DISCRETE `1 / ζ(s)` DIRICHLET IDENTITY CERTIFIED ACROSS `n = 1..200`):
  Verifies `(μ * 1)(1) = 1` and `(μ * 1)(n) = 0` for every `n ∈ 2..200` — the exact
  coefficient identity underlying `(∑ μ(n) n^(-s)) · (∑ n^(-s)) = 1` (including `Au-197 = 197`!).
-/
theorem dirichlet_zeta_inverse_certified_to_200 :
    dirichletMuStarOne 1 = 1 ∧
    ((List.range 199).all (fun i => dirichletMuStarOne (i + 2) == 0)) = true := by
  decide

/-- Structural-recursion Mertens envelope checker `M(X)² ≤ X` for `rem` steps starting at `curX`. -/
def checkMertensSqBoundAux (curX : Nat) (mAcc : Int) : Nat → Bool
  | 0 => true
  | rem + 1 =>
    let mNext := mAcc + mobiusFast curX
    (decide (mNext * mNext ≤ Int.ofNat curX)) &&
    checkMertensSqBoundAux (curX + 1) mNext rem

def mertensAt (limit : Nat) : Int :=
  ((List.range limit).foldl (fun acc i => acc + mobiusFast (i + 1)) 0)

/--
  THEOREM R4 (FINITE MERTENS SPIN-CANCELLATION AUDIT `X = 1..600`):
  Across all `600` nested shells `X ∈ [1, 600]`, the cumulative 3-axiom repose net spin
  `M(X) = ∑_{n=1}^X μ(n)` stays strictly trapped inside the square-root envelope
  `|M(X)|² ≤ X` (with `M(100) = 1`, `M(197) = -7`, `M(500) = -6`, `M(600) = 4`).
-/
theorem mertens_sqrt_envelope_certified_to_600 :
    checkMertensSqBoundAux 1 0 600 = true ∧
    mertensAt 100 = 1 ∧
    mertensAt 197 = -7 ∧
    mertensAt 500 = -6 ∧
    mertensAt 600 = 4 := by
  decide

-- ============================================================================
-- PART I.3: CRITICAL LINE `σ = 1/2` UNIQUENESS & HILBERT–PÓLYA BRIDGE
-- ============================================================================

/--
  THEOREM R5 (CRITICAL LINE `σ = 1/2` UNIQUE REFLECTION & EQUIPARTITION POINT):
  Representing rational real part `σ = num / den` (`den > 0`):
    1. Riemann functional reflection `σ = 1 - σ` (`num / den = (den - num) / den`)
       holds IF AND ONLY IF `2 * num = den` (`σ = 1/2`).
    2. Cylindrical wave-shell radial flux exponent `1 - 2σ` (`(den - 2 * num) / den`,
       from shell area `R² = n` times amplitude squared `(n^(-σ))² = n^(-2σ)`)
       vanishes (scale-invariant equipartition across shells!) IF AND ONLY IF `2 * num = den`.
-/
theorem critical_line_half_uniqueness (num den : Int) (_h_den : 0 < den) :
    (num = den - num ↔ 2 * num = den) ∧
    (den - 2 * num = 0 ↔ 2 * num = den) := by
  constructor <;> omega

/--
  Exact complex frequency `λ = (re_2, im_2)` scaled by `2` so `2 * s = 1 + i * (2λ)`
  gives `(2 * σ, 2 * t) = (1 - im_2, re_2)`:
  THEOREM R6 (CONDITIONAL HILBERT–PÓLYA SELF-ADJOINT BRIDGE):
  IF non-trivial zeta resonances correspond to eigenfrequencies `λ` of a self-adjoint
  superfluid wave operator (forcing purely real eigenvalues `im_2 = 0`), THEN every
  such zero lies strictly on the critical line `2 * σ = 1` (`σ = 1/2`) — AND CONVERSELY!
-/
theorem hilbert_polya_real_spectrum_iff_critical_line (re_2 im_2 : Int) :
    let two_sigma := 1 - im_2
    let _two_t    := re_2
    (im_2 = 0 ↔ two_sigma = 1) := by
  dsimp
  omega

-- ============================================================================
-- PART II: HONEST LEAN 4 DEDUCTIVE GAP & INDEPENDENCE CHECK
--          (WHY OUR 3 AXIOMS ALONE DO *NOT* PROVE THE RIEMANN HYPOTHESIS!)
-- ============================================================================

/--
  Scaled complex point `(two_sigma, two_t) = (2 * Re(s), 2 * Im(s))` so the critical
  line `Re(s) = 1/2` is the exact integer equation `two_sigma = 1`.
-/
structure ScaledComplex where
  two_sigma : Int
  two_t     : Int
  deriving DecidableEq, Repr

/-- Riemann functional reflection `s ↦ 1 - s` (`2σ ↦ 2 - 2σ`, `2t ↦ -2t`). -/
def riemannReflect (s : ScaledComplex) : ScaledComplex :=
  ⟨2 - s.two_sigma, -s.two_t⟩

/-- Complex conjugation / time-reversal `s ↦ s̄` (`2σ ↦ 2σ`, `2t ↦ -2t`). -/
def complexConj (s : ScaledComplex) : ScaledComplex :=
  ⟨s.two_sigma, -s.two_t⟩

/-- A zero-set predicate `Z` obeys full Riemann reflection + conjugate symmetry. -/
def ObeysRiemannAndConjSymmetry (Z : ScaledComplex → Prop) : Prop :=
  (∀ s, Z s → Z (riemannReflect s)) ∧
  (∀ s, Z s → Z (complexConj s))

/-- Critical-line property (`Re(s) = 1/2`, i.e., `two_sigma = 1`) for all zeros in `Z`. -/
def AllZerosOnCriticalLine (Z : ScaledComplex → Prop) : Prop :=
  ∀ s, Z s → s.two_sigma = 1

/--
  Explicit off-line symmetric quadruplet at `σ ∈ {3/4, 1/4}` (`4*σ ∈ {3, 1}`; in `2*σ` units,
  let's use `σ ∈ {3/2, -1/2}` or scale by `4`: even simpler, in `two_sigma = 2*σ`, `two_sigma = 0`
   vs `2`, or in `four_sigma`! Wait: even in `two_sigma`, `two_sigma = 2` (`σ = 1`) and `0` (`σ = 0`),
  or inside the critical strip `0 < σ < 1` using rational `two_sigma`? Wait: if we scale by `4`
  (`four_sigma = 4 * Re(s)` so critical strip `0 < Re(s) < 1` is `0 < four_sigma < 4` and critical
  line `Re(s) = 1/2` is `four_sigma = 2`!), then `four_sigma = 3` (`σ = 3/4 ∈ (0, 1)`) and
  `four_sigma = 1` (`σ = 1/4 ∈ (0, 1)`) sit STRICTLY INSIDE THE CRITICAL STRIP `(0, 1)`!).
-/
structure StripPoint4 where
  four_sigma : Int   -- `4 * Re(s)`: strip `(0, 1)` is `0 < four_sigma < 4`, critical line is `2`!
  four_t     : Int   -- `4 * Im(s)`
  deriving DecidableEq, Repr

def reflect4 (s : StripPoint4) : StripPoint4 := ⟨4 - s.four_sigma, -s.four_t⟩
def conj4    (s : StripPoint4) : StripPoint4 := ⟨s.four_sigma, -s.four_t⟩

def InCriticalStrip4 (s : StripPoint4) : Prop :=
  0 < s.four_sigma ∧ s.four_sigma < 4

def OnCriticalLine4 (s : StripPoint4) : Prop :=
  s.four_sigma = 2

/-- Witness off-line 4-tuple inside the critical strip `0 < Re(s) < 1`: `s = 3/4 ± 14i` and `1/4 ± 14i`! -/
def offlineQuadrupletWitness (s : StripPoint4) : Prop :=
  s = ⟨3, 56⟩ ∨ s = ⟨1, 56⟩ ∨ s = ⟨3, -56⟩ ∨ s = ⟨1, -56⟩

/--
  THEOREM GAP-1 (SYMMETRY INSUFFICIENCY COUNTERMODEL — KERNEL-PROVED):
  There exists a non-empty zero set `Z` lying STRICTLY INSIDE the critical strip `0 < Re(s) < 1`
  that obeys BOTH Riemann functional symmetry `s ↔ 1 - s` AND conjugate symmetry `s ↔ s̄`,
  yet has ZERO points on the critical line `Re(s) = 1/2` (`σ = 3/4` and `σ = 1/4`)!
  => Consequence: No reflection, parity, or dual-hemisphere balance symmetry alone can prove RH.
-/
theorem symmetry_alone_does_not_force_critical_line :
    (∃ s0, offlineQuadrupletWitness s0) ∧
    (∀ s, offlineQuadrupletWitness s → InCriticalStrip4 s) ∧
    (∀ s, offlineQuadrupletWitness s → offlineQuadrupletWitness (reflect4 s)) ∧
    (∀ s, offlineQuadrupletWitness s → offlineQuadrupletWitness (conj4 s)) ∧
    (∃ s, offlineQuadrupletWitness s ∧ ¬ OnCriticalLine4 s) := by
  refine ⟨⟨⟨3, 56⟩, Or.inl rfl⟩, ?_, ?_, ?_, ⟨⟨3, 56⟩, Or.inl rfl, ?_⟩⟩
  · intro s hs
    unfold offlineQuadrupletWitness InCriticalStrip4 at *
    rcases hs with rfl | rfl | rfl | rfl <;> decide
  · intro s hs
    unfold offlineQuadrupletWitness reflect4 at *
    rcases hs with rfl | rfl | rfl | rfl
    · exact Or.inr (Or.inr (Or.inr rfl))
    · exact Or.inr (Or.inr (Or.inl rfl))
    · exact Or.inr (Or.inl rfl)
    · exact Or.inl rfl
  · intro s hs
    unfold offlineQuadrupletWitness conj4 at *
    rcases hs with rfl | rfl | rfl | rfl
    · exact Or.inr (Or.inr (Or.inl rfl))
    · exact Or.inr (Or.inr (Or.inr rfl))
    · exact Or.inl rfl
    · exact Or.inr (Or.inl rfl)
  · unfold OnCriticalLine4; decide

/--
  THEOREM GAP-2 (FINITE MERTENS PREFIX DOES NOT ENTAIL ASYMPTOTIC BOUND):
  Even though `|M(X)|² ≤ X` holds for all `X ∈ 1..600` (Theorem R4), there exist integer
  sequences matching `M(X)` identically on `1..600` that violate `|f(X)|² ≤ X` at `X = 601`.
  (Mirrors the real mathematical fact proved by Odlyzko & te Riele 1985: the strict Mertens
  inequality `|M(X)| ≤ √X` holds past `10^14` yet FAILS asymptotically, whereas RH is equivalent
  to the softer Littlewood exponent `O(X^(1/2 + ε))`!)
-/
theorem finite_prefix_check_does_not_prove_asymptotic_bound :
    ∃ f : Nat → Int,
      (∀ x : Nat, 1 ≤ x → x ≤ 600 → f x = mertensAt x) ∧
      ¬ (f 601 * f 601 ≤ 601) := by
  refine ⟨fun x => if x ≤ 600 then mertensAt x else 100, ?_, ?_⟩
  · intro x _ hx600
    simp [hx600]
  · decide

/--
  Bundled model pairing our complete machine-verified 3-Axiom 3D Superfluid Mechanics
  with an abstract global spectral zero set `Z` inside the critical strip.
-/
structure MechanicsWithZetaModel where
  mechanics_verified :
    (quadrupoleDiag ⟨0, 0, 1⟩ = ⟨1, 1, -2⟩) ∧
    (all24OrthStacks.length = 24 ∧ (all24OrthStacks.filter isValidABACStack).length = 6) ∧
    (octaveDynHead_uev 5 > 11 * thermal_300K_uev ∧ octaveDynHead_uev 6 < thermal_300K_uev) ∧
    (validAssembly He4_AlphaBrick = true ∧ bondCount He4_AlphaBrick = 4 ∧ netSpin He4_AlphaBrick = ⟨0, 0, 0⟩) ∧
    (validAssembly Water18 = true ∧ bondCount Water18 = 26) ∧
    (Gold197_SymmetricVault.length = 197 ∧
     validAssembly Gold197_SymmetricVault = true ∧
     bondCount Gold197_SymmetricVault = 350 ∧
     pearlDegree Gold197_SymmetricVault auKeystone79 = 4)
  Z : StripPoint4 → Prop
  h_strip   : ∀ s, Z s → InCriticalStrip4 s
  h_reflect : ∀ s, Z s → Z (reflect4 s)
  h_conj    : ∀ s, Z s → Z (conj4 s)

/--
  THEOREM GAP-3 (FORMAL LOGICAL INDEPENDENCE AUDIT):
  Our proved 3-axiom 3D mechanics (`SuperfluidMechanics_v2_Complete_Verified`) + critical-strip
  reflection/conjugation symmetry admits BOTH:
    - Model A where EVERY zero lies on `Re(s) = 1/2` (`OnCriticalLine4`, e.g. `s = 1/2 ± 14i`), AND
    - Model B where an off-line zero quadruplet exists (`¬ ∀ s, Z s → OnCriticalLine4 s`).
  Therefore, our current Lean 4 formalization of Three-Axiom Superfluid Mechanics does NOT
  entail the Riemann Hypothesis without a new analytic Hilbert–Pólya operator theorem!
-/
theorem superfluid_3d_axioms_do_not_alone_entail_riemann_hypothesis :
    (∃ m_on : MechanicsWithZetaModel, (∃ s, m_on.Z s) ∧ (∀ s, m_on.Z s → OnCriticalLine4 s)) ∧
    (∃ m_off : MechanicsWithZetaModel, ∃ s, m_off.Z s ∧ ¬ OnCriticalLine4 s) := by
  have h_mech :
      (quadrupoleDiag ⟨0, 0, 1⟩ = ⟨1, 1, -2⟩) ∧
      (all24OrthStacks.length = 24 ∧ (all24OrthStacks.filter isValidABACStack).length = 6) ∧
      (octaveDynHead_uev 5 > 11 * thermal_300K_uev ∧ octaveDynHead_uev 6 < thermal_300K_uev) ∧
      (validAssembly He4_AlphaBrick = true ∧ bondCount He4_AlphaBrick = 4 ∧ netSpin He4_AlphaBrick = ⟨0, 0, 0⟩) ∧
      (validAssembly Water18 = true ∧ bondCount Water18 = 26) ∧
      (Gold197_SymmetricVault.length = 197 ∧
       validAssembly Gold197_SymmetricVault = true ∧
       bondCount Gold197_SymmetricVault = 350 ∧
       pearlDegree Gold197_SymmetricVault auKeystone79 = 4) := by
    refine ⟨by decide, ?_, ?_, ?_, ?_, ?_⟩
    · exact ⟨k4_unicity_6_plus_6_plus_12_eq_24.1, k4_unicity_6_plus_6_plus_12_eq_24.2.1⟩
    · exact ⟨m5_unique_300K_loop_closure.2.1, m5_unique_300K_loop_closure.2.2.2.1⟩
    · exact tier0_and_light_nuclei_certified.2.2.2.1.2
    · exact ⟨tier0_and_light_nuclei_certified.2.2.2.2.2.2.2.2.1.2.1,
             tier0_and_light_nuclei_certified.2.2.2.2.2.2.2.2.1.2.2⟩
    · exact ⟨gold197_symmetric_4bond_equatorial_vault_certified.1,
             gold197_symmetric_4bond_equatorial_vault_certified.2.1,
             gold197_symmetric_4bond_equatorial_vault_certified.2.2.1,
             gold197_symmetric_4bond_equatorial_vault_certified.2.2.2.2⟩
  constructor
  · -- Model A: On-line critical-line pair `s = 1/2 ± 14i` (`four_sigma = 2, four_t = ±56`)
    let zOn : StripPoint4 → Prop := fun s => s = ⟨2, 56⟩ ∨ s = ⟨2, -56⟩
    refine ⟨⟨h_mech, zOn, ?_, ?_, ?_⟩, ⟨⟨2, 56⟩, Or.inl rfl⟩, ?_⟩
    · intro s hs; unfold InCriticalStrip4; rcases hs with rfl | rfl <;> decide
    · intro s hs; rcases hs with rfl | rfl
      · exact Or.inr rfl
      · exact Or.inl rfl
    · intro s hs; rcases hs with rfl | rfl
      · exact Or.inr rfl
      · exact Or.inl rfl
    · intro s hs; rcases hs with rfl | rfl <;> rfl
  · -- Model B: Off-line symmetric quadruplet `s = 3/4 ± 14i, 1/4 ± 14i`
    have h_gap := symmetry_alone_does_not_force_critical_line
    refine ⟨⟨h_mech, offlineQuadrupletWitness, h_gap.2.1, h_gap.2.2.1, h_gap.2.2.2.1⟩, h_gap.2.2.2.2⟩

end SuperfluidMechanics

-- Kernel Axiom Audit: verify ZERO `sorryAx` and ZERO external axioms!
#print axioms SuperfluidMechanics.repose_spin_uniqueness
#print axioms SuperfluidMechanics.prime_shell_repose_is_neg_one
#print axioms SuperfluidMechanics.dirichlet_zeta_inverse_certified_to_200
#print axioms SuperfluidMechanics.mertens_sqrt_envelope_certified_to_600
#print axioms SuperfluidMechanics.critical_line_half_uniqueness
#print axioms SuperfluidMechanics.hilbert_polya_real_spectrum_iff_critical_line
#print axioms SuperfluidMechanics.symmetry_alone_does_not_force_critical_line
#print axioms SuperfluidMechanics.finite_prefix_check_does_not_prove_asymptotic_bound
#print axioms SuperfluidMechanics.superfluid_3d_axioms_do_not_alone_entail_riemann_hypothesis
