# Three-Axiom Superfluid Vortex-Sphere Mechanics (`v2.2.0`)

> **"Just three short equations—yet every property of light, inertia, bonding, folding life, and cosmic structure comes directly out of its mathematical character."**

![Three Short Equations. Every Scale of Reality.](./figures/three_equations_to_cosmos.png)

---

## Zero-Parameter Predictions Across 47 Octaves (Verify Live in 1 Second)

Starting from **only three inviscid fluid equations `(F1)–(F3)`**, **one Unit Pearl** (proton base radius `r₀ = 0.84075 fm`, mass `M₀ = 938.272 MeV`), and **light speed `c`**—with **zero adjustable parameters, zero electron orbitals, and zero dark particles**—the same mechanical geometry predicts measured benchmarks from subatomic quarks to the cosmic horizon. Every row below can be audited in `< 1 second` using standard Python 3 (`0` external libraries):

| Scale / Domain | Physical Quantity | Closed-Form 3-Axiom Formula (`0` Fitted Knobs) | Predicted | Measured | Agreement | Paper & Live Python Proof |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Quantum / QED** | Fine-Structure Constant `α⁻¹` | `140,373 / 1,024` (`K = 4` throat-to-shell impedance + Kelvin/cavitation) | **`137.083`** | `137.036` | **`99.97%`** | [PDF](./docs/THE_MYSTERY_OF_137_SOLVED_MECHANICALLY.pdf) · [`verify_137`](./verify_137_and_pearl_units.py) |
| **Quantum Spin** | Proton Spin-`½` Angular Momentum | `M₀ · c · r_seed` (`1 : 8` inner Seed lever arm `r_seed = r₀ / 8`) | **`98.61 MeV·fm`** | `98.66 MeV·fm` (`½ħc`) | **`99.94%`** | [PDF](./docs/THE_MYSTERY_OF_137_SOLVED_MECHANICALLY.pdf) · [`verify_137`](./verify_137_and_pearl_units.py) |
| **Particle Families** | Hard `3`-Generation Ceiling & Leptons | `1 Pearl = 2³ Seeds` (`3` binary steps to `p = 0`); 3-axis wake `Q = 2/3` | **`N = 3`**; `0.508`, `105.6`, `1754 MeV` | **`N = 3`**; `0.511`, `105.7`, `1777 MeV` | **`98.7–99.9%`** | [PDF](./docs/THREE_GENERATIONS_AND_PARTICLE_MASSES.pdf) · [`verify_masses`](./verify_three_generations_and_masses.py) |
| **Electroweak Scale** | Top Quark, `W±`, & `Z⁰` Masses | `512 H₀ / √2` (Top); `(1/3)·512 H₀` (`W±`); `(3/8)·512 H₀` (`Z⁰`) | **`169.9`**, **`80.1`**, **`90.1 GeV`** | `172.7`, `80.4`, `91.2 GeV` | **`98.4–99.6%`** | [PDF](./docs/THREE_GENERATIONS_AND_PARTICLE_MASSES.pdf) · [`verify_masses`](./verify_three_generations_and_masses.py) |
| **Strong / Yang–Mills** | Pion (`π⁰ / π±`) & `0⁺⁺` Glueball Gaps | `(2/7) H₀`; `2 α⁻¹ m_e`; pure 3-axis loop `[7/2, 11/3] H₀` | **`134.0 / 139.1 MeV`**; **`1.681 GeV`** | `135.0 / 139.6 MeV`; `1.691 GeV` | **`99.3–99.7%`** | [PDF](./docs/YANG_MILLS_MASS_GAP_MECHANICALLY.pdf) · [`verify_ym`](./verify_yang_mills_mass_gap.py) |
| **Nuclear Scattering** | Rutherford `Au-197` Foil (`5°–150°`) | `350`-bond `Au-197` vault across nested `M = 0..5` spin shells | **`3,002×`** (`15°/150°`); **`29.3 MeV`** cliff | `3,005×`; `~27–29 MeV` barrier | **`99.89%`** (`R²`) | [PDF](./docs/RUTHERFORD_GOLD_FOIL_SIMULATION.pdf) · [`verify_foil`](./verify_rutherford_gold_foil_scattering.py) |
| **Atomic Chemistry** | Closed Hydrogen Rim & Rydberg Spectrum | `2 R₅ = 0.551 Å`; `E_Ryd = ½ E₄ √(128/α⁻¹)` (Lyman/Balmer) | **`13.51 eV`**; **`660.7 nm`** (`H-α`) | `13.60 eV`; `656.3 nm` (`NIST`) | **`99.32–99.35%`** | [PDF](./docs/HYDROGEN_SPECTRUM_AND_DOUBLE_SLIT.pdf) · [`verify_h_slits`](./verify_hydrogen_and_double_slit.py) |
| **3D Elements & Phase** | Water (`H₂O`) Angle & Gold vs. Mercury | `arccos(−2/7)`; `Au-197` (`350B` alcove) vs. `Hg-200` (`356B` drum) | **`106.60°`**; solid `Au` / liquid `Hg` | `104.5–106.0°`; `1,064 °C` vs `−39 °C` | **`98.0–99.4%`** | [PDF](./docs/PERIODIC_TABLE_AND_PHASES_OF_MATTER.pdf) · [`verify_table`](./verify_periodic_table_and_phases.py) |
| **Navier–Stokes Fluid** | Pure Liquid Water Kinematic Viscosity | `3 (2 R₆)² / τ₆ = (12 / π) r₀ c` (`M = 6` H-bond cage hop; `8¹²/64⁶ = 1`) | **`0.9628 mm²/s`** | `0.9630 mm²/s` (`NIST`, `21.8 °C`) | **`99.98%`** | [PDF](./docs/NAVIER_STOKES_EXPLAINED_MECHANICALLY.pdf) · [`verify_ns`](./verify_navier_stokes_mechanics.py) |
| **Gas Kinetics** | Dry Air Kinematic Viscosity (`300 K`) | Chapman–Enskog on isotropic `M = 6` shell `d = (2 R₆)√(2/3) = 3.60 Å` | **`16.33 mm²/s`** | `15.89 mm²/s` (`NIST`, `1 atm`) | **`97.3%`** | [PDF](./docs/NAVIER_STOKES_EXPLAINED_MECHANICALLY.pdf) · [`verify_ns`](./verify_navier_stokes_mechanics.py) |
| **Light & Biology** | Visible Spectrum & Neural Octave Clocks | `4..7 E₅` (`E₅ = 0.437 eV`); `M = 11` soma & `M = 12` minicolumn beats | **`405–709 nm`**; **`0.65 ms`** / **`24.0 Hz`** | `400–700 nm`; `~0.7 ms` / `~24 Hz` | **`~99%`** | [PDF](./docs/REALTIME_LIFE_SIMULATION_ROADMAP.pdf) · [`verify_life`](./verify_realtime_biological_simulation.py) |
| **Gravity & Relativity** | Newton's Constant `G`, GPS & Solar Lensing | `G = 2⁻¹²⁹ c² r₀ / M_p` (`127` bits); `n(r) = 1 + 2GM/(rc²)` | **`6.638×10⁻¹¹`**; **`+38.44 µs`**; **`1.751"`** | `6.674×10⁻¹¹`; `~+38.5 µs`; `1.751"` | **`99.46–99.99%`** | [PDF](./docs/GRAVITY_AND_RELATIVITY_MECHANICALLY.pdf) · [`verify_grav`](./verify_gravity_and_relativity.py) |
| **Galactic Rotation** | Galactic Acceleration Floor `a₀` & Curves | `c² / (2π R_cos cos 39.66°)` ⟹ flat `v⁴ = G M_b a₀` (`3D → 2D` flux) | **`1.198 × 10⁻¹⁰ m/s²`** | `1.20 × 10⁻¹⁰ m/s²` (`SPARC` `95–102%`) | **`99.80%`** | [PDF](./docs/DARK_MATTER_SOLVED_MECHANICALLY.pdf) · [`verify_dm`](./verify_dark_matter_vortex_mechanics.py) |
| **Cosmic Partition** | CMB Dark-to-Baryon Ratio & Energy Split | `(2π − 1)` (`5.28:1`) / `5.5:1` shell inertia; `2/3 : 1/3` steady flow loop | **`5.28–5.50 : 1`**; **`66.7% / 33.3%`** | `5.37 : 1`; `68.5% / 31.5%` (`Planck`) | **`97.4–98.4%`** | [PDF](./docs/DARK_MATTER_SOLVED_MECHANICALLY.pdf) · [`verify_cosmo`](./verify_cosmological_constant.py) |
| **Cosmology (`10¹²²`)** | Cosmological Constant `Λ` (`Octave 46`) | `Λ · r₀² = 3 · 4^(−140,373 / 1,024)` (`1-Seed` `p = 0` cavitation floor) | **`1.25 × 10⁻⁵² m⁻²`** | `1.11 × 10⁻⁵² m⁻²` (fixes `10¹²²` gap) | **`Within 12.7%`** | [PDF](./docs/THE_COSMOLOGICAL_CONSTANT_SOLVED_MECHANICALLY.pdf) · [`verify_cosmo`](./verify_cosmological_constant.py) |

---

## Understand the Whole System in 5 Plain-English Steps

You do not need probability clouds, virtual messenger particles, or dozens of tuned constants to understand how matter works. Everything in this repository grows step by step out of **one frictionless fluid filling space**:

1. **Space Is a Pressurized, Frictionless Fluid ("The Superfluid Ocean"):**
   Unperturbed space is not empty—it is an incompressible ($\nabla\cdot\mathbf{u}=0$), zero-viscosity ($\nu = 0$) fluid held under steady background pressure $p_\infty = \tfrac{1}{2}\rho_0 c^2$.
2. **Light Is Where Fast Swirl Drops Pressure to Zero (`K = 1` Seed-Pearl):**
   Fast flow lowers fluid pressure (Bernoulli's law). When a localized swirl hits speed $c$, pressure at its center hits zero ($p = 0$), opening a tiny hollow vortex eye—a packet of **Light** flying straight at speed $c$ through a wave-free ocean.
3. **Matter Is Light Folded 4 Layers Deep (`K = 4` Unit Pearl, Exact `1 : 8` Ratio):**
   Folding one Seed-Pearl inside four perpendicular `1 : 2 : 4 : 8` tumbles lets it orbit in place while keeping **`39.66°` polar intake drains** open (**Cyan `IN`** at `2×` speed $\to$ **Gold equatorial disc `OUT`** at `1×` speed). Pushing surrounding fluid aside creates **mass and inertia**.
4. **One `90°` Bond Is a Frictionless `360°` Swivel; Multi-Bonds Are Rigid Bricks:**
   When one pearl's Gold equator (`OUT`) feeds another pearl's Cyan pole (`IN`) at `90°`, low-pressure suction clamps them flush. Because polar drains are round, **1 single bond swivels `360°` with zero friction** (creating liquids like `106.60°` `H₂O` and fast-folding proteins), while **2+ bonds lock rigid** (creating `He-4` nuclear bricks, solid `350`-bond Gold-197, and diamond).
5. **Atoms Close Their Own Flow Loops at `0.551 Å` — Repeating Across 47 Octaves:**
   Nuclear spin magnifies outward in `1 : 8` octave shells ($R_M = 8^M r_0$) until room-temperature thermal jostling closes the return loop at **`M = 5` (`0.551 Å`, `0.437 eV`)**—projecting nuclear geometry directly out to chemistry (`C-12` cancels self-repulsion to exact `Q = (0,0,0)`), and repeating across **47 octaves** up to living cells, stars, bipolar-jet galaxies, and the closed **Cosmic Pearl**.

---

## Guided Reading Path — Illustrated Papers

Each paper is written in plain, step-by-step English with dark-field 3D diagrams, defining every concept from scratch and pairing every claim with an executable standard-Python verification script.

### I. Start Here — Core Mechanics & Nature's `1 : 8` Octave Ruler

| Paper | Format | What You Will Learn |
| :--- | :--- | :--- |
| **1. One-Page Visual Reference Sheet** | [PDF](./docs/ONE_PAGE_REFERENCE_SHEET.pdf) | Single-page visual map of the 3 fluid equations, the `1 : 8` Seed-to-Pearl ratio, the `90°` Venturi bond lock, and the `M = 0..5` atomic shells. |
| **2. Step-by-Step Illustrated Monograph** | [PDF](./docs/ILLUSTRATED_MONOGRAPH.pdf) · [Markdown](./docs/ILLUSTRATED_MONOGRAPH.md) | Complete 8-chapter visual book building light, mass, nuclear architecture (`He-4` to `350`-bond `Au-197`), `106.60°` water, `CHNOPS` life, and cosmic structure. |
| **3. Octaves, Crowns, Tiers & Pearl Units** | [PDF](./docs/OCTAVES_TIERS_AND_PEARL_UNITS.pdf) · [Markdown](./docs/OCTAVES_TIERS_AND_PEARL_UNITS.md) | Nature's intrinsic `1 : 8` scale ruler where Planck's constant equals `1` at every scale and atomic light (`Crown 1`) lands directly on living cells (`Crown 2`). |

### II. Subatomic, Nuclear & Atomic Mysteries Solved Without Free Parameters

| Paper | Format & Live Verifier | Mystery Solved |
| :--- | :--- | :--- |
| **4. The Mystery of `137` Solved Mechanically** | [PDF](./docs/THE_MYSTERY_OF_137_SOLVED_MECHANICALLY.pdf) · [MD](./docs/THE_MYSTERY_OF_137_SOLVED_MECHANICALLY.md) · [`verify_137.py`](./verify_137_and_pearl_units.py) | Why `α⁻¹ ≈ 137.036` appears across quantum physics—derived directly (`140,373 / 1,024 = 137.083`) from `1 : 8` throat-to-shell fluid impedance. |
| **5. Three Generations & Particle Masses** | [PDF](./docs/THREE_GENERATIONS_AND_PARTICLE_MASSES.pdf) · [MD](./docs/THREE_GENERATIONS_AND_PARTICLE_MASSES.md) · [`verify_masses.py`](./verify_three_generations_and_masses.py) | Why `3` particle generations is a hard `p = 0` cavitation ceiling, and why masses span `> 10¹²×` from `M = 6` neutrinos (`6.8 meV`) to the `169.9 GeV` Top shock. |
| **6. The Yang–Mills Mass Gap Explained** | [PDF](./docs/YANG_MILLS_MASS_GAP_MECHANICALLY.pdf) · [MD](./docs/YANG_MILLS_MASS_GAP_MECHANICALLY.md) · [`verify_ym.py`](./verify_yang_mills_mass_gap.py) | Why `1`-axis light is massless while `3`-axis non-commuting vortex loops enforce Helmholtz confinement, `1.68 fm` nuclear range, and pion / `1.68 GeV` glueball mass gaps. |
| **7. Simulated Rutherford Gold-Foil Scattering** | [PDF](./docs/RUTHERFORD_GOLD_FOIL_SIMULATION.pdf) · [MD](./docs/RUTHERFORD_GOLD_FOIL_SIMULATION.md) · [`verify_foil.py`](./verify_rutherford_gold_foil_scattering.py) | Trajectory-by-trajectory scattering across `M = 0..5` shells around `Au-197`, matching Geiger & Marsden (`5°–150°`, `99.89%` log-`R²`) and the `~27–29 MeV` nuclear cliff. |
| **8. Hydrogen Spectrum & Double-Slit Interference** | [PDF](./docs/HYDROGEN_SPECTRUM_AND_DOUBLE_SLIT.pdf) · [MD](./docs/HYDROGEN_SPECTRUM_AND_DOUBLE_SLIT.md) · [`verify_h_slits.py`](./verify_hydrogen_and_double_slit.py) | Zero-parameter `13.51 eV` Rydberg floor & Lyman/Balmer rainbow via Kelvin vortex harmonics, plus `12,000`-photon single-slit core / two-slit Venturi interference without wavefunctions. |
| **9. A New 3D Periodic Table & Phases of Matter** | [PDF](./docs/PERIODIC_TABLE_AND_PHASES_OF_MATTER.pdf) · [MD](./docs/PERIODIC_TABLE_AND_PHASES_OF_MATTER.md) · [`verify_table.py`](./verify_periodic_table_and_phases.py) | Machine-audited 3D nuclear trusses (`H-1` to `Hg-200`), natural element colors (`4..7 E₅`), why `Au-197` (`350B`) is solid while `Hg-200` (`+3` pearls, `356B`) is liquid, and how `106.60°` water dissolves `801 °C` `NaCl`. |

### III. Everyday Fluids, Gravity, Relativity & the `10¹²²` Cosmic Horizon

| Paper | Format & Live Verifier | Mystery Solved |
| :--- | :--- | :--- |
| **10. The Navier–Stokes Equation Explained** | [PDF](./docs/NAVIER_STOKES_EXPLAINED_MECHANICALLY.pdf) · [MD](./docs/NAVIER_STOKES_EXPLAINED_MECHANICALLY.md) · [`verify_ns.py`](./verify_navier_stokes_mechanics.py) | How water's exact viscosity `(12/π) r₀ c = 0.9628 mm²/s` emerges from `ν₀ = 0` superfluid space, why `p ≥ 0` cavitation prevents physical 3D blowup, and why Kolmogorov `-5/3` turbulence is binary (`1/2`, `1/4`, `1/32`) in `1 : 8` octaves. |
| **11. Gravity, Newton's `G` & Einstein's Relativity** | [PDF](./docs/GRAVITY_AND_RELATIVITY_MECHANICALLY.pdf) · [MD](./docs/GRAVITY_AND_RELATIVITY_MECHANICALLY.md) · [`verify_grav.py`](./verify_gravity_and_relativity.py) | How isotropic `1/r²` Bernoulli suction derives `G = 2⁻¹²⁹ c² r₀ / M_p` (`99.5%`), why `E = M c²` is fluid added mass, and how graded plenum refraction yields GPS `+38.44 µs/day`, `2×` Solar lensing (`1.751"`), and Mercury's `42.98"/cy` precession. |
| **12. Dark Matter Solved Mechanically** | [PDF](./docs/DARK_MATTER_SOLVED_MECHANICALLY.pdf) · [MD](./docs/DARK_MATTER_SOLVED_MECHANICALLY.md) · [`verify_dm.py`](./verify_dark_matter_vortex_mechanics.py) | Why WIMP detectors found zero particles in 45+ years, and how 3D-to-2D superfluid continuity derives `a₀ = 1.198×10⁻¹⁰ m/s²`, flat rotation `v⁴ = G M_b a₀`, Bullet Cluster lensing, and the CMB `5.37 : 1` ratio. |
| **13. The Cosmological Constant Solved** | [PDF](./docs/THE_COSMOLOGICAL_CONSTANT_SOLVED_MECHANICALLY.pdf) · [MD](./docs/THE_COSMOLOGICAL_CONSTANT_SOLVED_MECHANICALLY.md) · [`verify_cosmo.py`](./verify_cosmological_constant.py) | How `(F2)` pressure-gradient dynamics (`−∇p_∞ = 0`) and the `1-Seed` cavitation cutoff dissolve the `10¹²²` vacuum catastrophe into `Λ · r₀² = 3 · 4^(−1/α)` at `Octave 46`. |

---

## Engineering Spotlight · True `1 : 1` Real-Time Simulation of Living Systems

> 📄 **Featured Engineering Roadmap:** **[Real-Time Simulation of Living Systems (`docs/REALTIME_LIFE_SIMULATION_ROADMAP.pdf`)](./docs/REALTIME_LIFE_SIMULATION_ROADMAP.pdf)** · [Read in Markdown](./docs/REALTIME_LIFE_SIMULATION_ROADMAP.md) · [Run `verify_realtime_biological_simulation.py`](./verify_realtime_biological_simulation.py)

Conventional molecular dynamics is trapped behind the **femtosecond Coulomb wall**: all-to-all long-range electrostatics and stiff bond springs force `1 fs` (`10⁻¹⁵ s`) global timesteps, requiring months of supercomputer runtime to simulate milliseconds of a single protein.

In **Three-Axiom Mechanics**, atomic spin loops close strictly at **`M = 5` (`0.551 Å`, `U_spin = 0` outside)**, single `90°` bonds act as analytic **`360°` `SO(2)` swivels**, and nested biological structures step up exact **`1 : 64` octave clocks** (`M = 8` enzyme `2.48 ns` $\to$ `M = 10` bacterium `10.16 µs` $\to$ `M = 11` neuron `0.65 ms` $\to$ `M = 12` minicolumn `41.6 ms / 24 Hz`). Because every interaction is strictly local (`O(N)`), **true `1 : 1` wall-clock digital biology** becomes a tractable hardware roadmap:

- **`$1M–$5M` (`COTS GPU Cluster`):** Live minimal cell (`M = 9`) or whole `302`-neuron *C. elegans* organism in `1 : 1` real time (`63 TFLOPS` sustained).
- **`$30M–$100M` (`25 ns Custom ASIC Mesh`):** Whole living *E. coli* bacterium (`3,000,000` active `M = 8` proteins folding & catalyzing live) or *Drosophila* fly brain (`24 PFLOPS`).
- **`$500M–$2B` (`Low-Latency Wafer Mesh`):** Sub-cellular live human neuron (`42,000,000` proteins) or whole mouse brain (`336 PFLOPS`).
- **`$5B–$10B` (`Dedicated Exascale Wafer Facility`):** Full `86B`-neuron human brain + `37T`-cell physiological digital twin running at `1 : 1` wall-clock speed (`46.3 EFLOPS`).

---

## Import & Start Using Right Away (60 Seconds)

### 1. Drop Into Any AI Chat (ChatGPT, Claude, Gemini, Grok, Perplexity)
Attach or paste the single self-contained file **[`IMPORT_INTO_ANY_AI.md`](./IMPORT_INTO_ANY_AI.md)** into any AI chat and prompt:
> *"Use this Three-Axiom Superfluid Vortex-Sphere Mechanics specification (`v2.2.0`) to model, explain, and verify 3D structures using its embedded Python kernel."*

### 2. Install in AI Coding IDEs (Antigravity, Claude Code, Cursor, Codex, Windsurf)
- **Google Antigravity:** Copy `plugins/antigravity/superfluid-sphere-mechanics/` into `%USERPROFILE%\.gemini\config\plugins\` (Windows) or `~/.gemini/config/plugins/` (macOS/Linux).
- **Claude Code / Cursor / Codex:** Copy `plugins/CLAUDE.md`, `plugins/.cursorrules`, or `plugins/AGENTS.md` + `axiomatic_kernel.py` into your project folder.

### 3. Run the Zero-Dependency Python Verification Suite & Offline Lean 4 Proofs
Requires **only standard Python 3** (`0` third-party packages):

```bash
# Verify all 120 file SHA-256 checksums + audit 3D nuclear/chemical structures & M=0..5 shells:
python verify_integrity.py

# Run every cross-scale derivation & simulation verifier (< 1 second each):
python axiomatic_kernel.py
python verify_137_and_pearl_units.py
python verify_three_generations_and_masses.py
python verify_yang_mills_mass_gap.py
python verify_rutherford_gold_foil_scattering.py
python verify_hydrogen_and_double_slit.py
python verify_periodic_table_and_phases.py
python verify_navier_stokes_mechanics.py
python verify_gravity_and_relativity.py
python verify_dark_matter_vortex_mechanics.py
python verify_cosmological_constant.py
python verify_realtime_biological_simulation.py
```

Machine-check the **100% offline, zero-`sorry` Lean `4.37.1` formal proofs** (`lean4_proofs/`, `15/15` modules):

```bash
powershell -ExecutionPolicy Bypass -File ./lean4_proofs/verify_offline.ps1   # Windows
bash ./lean4_proofs/verify_offline.sh                                        # Linux / macOS
```

---

## Core Code, Formal Proofs & Cryptographic Integrity

| File / Folder | Purpose |
| :--- | :--- |
| **[`IMPORT_INTO_ANY_AI.md`](./IMPORT_INTO_ANY_AI.md)** | Single-file universal AI drop-in specification + embedded Python 3D kernel (`v2.2.0`) |
| **[`AXIOMS.txt`](./AXIOMS.txt)** | Canonical plain-ASCII axiom specification (`SHA-256: f97e4187e86137d7...`) |
| **[`axiomatic_kernel.py`](./axiomatic_kernel.py)** | Zero-dependency Python 3D coordinate/bond auditor (`check_continuous_3d`) & structure builders |
| **[`verify_*.py`](./verify_integrity.py)** | `12` standalone zero-dependency Python verification scripts covering every paper & `SHA-256` manifest |
| **[`docs/`](./docs/)** | `14` illustrated dark-field vector PDFs + companion GitHub Markdown editions |
| **[`figures/`](./figures/)** | Overview poster + `53` high-resolution dark-field 3D plates (zero embedded metadata) |
| **[`lean4_proofs/`](./lean4_proofs/)** | Offline zero-`sorry` **Lean `4.37.1`** formal proof suite (`15/15` proved modules) |
| **[`plugins/`](./plugins/)** | Ready-to-copy drop-in plugins/rules for **Antigravity**, **Claude Code**, **Cursor**, & **Codex** |
| **[`AUTHORSHIP_PROOF.md`](./AUTHORSHIP_PROOF.md)** | Zero-knowledge cryptographic origin commitment (`6118e54ba034a74d...`) |
| **[`CHECKSUMS_SHA256.txt`](./CHECKSUMS_SHA256.txt)** | Complete `120`-file `SHA-256` integrity manifest verified by `python verify_integrity.py` |
