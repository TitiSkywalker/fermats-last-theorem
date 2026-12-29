module
public import Definitions.Def_ModularCurve_DegeneracyTower
public import P2M.Util
public import P2M.Sol.S_ModularCurve_towerInclBar_surjective_of_dvd_dvd
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open ModularCurve AlgebraicCurve
theorem ModularCurve.towerInclBar_surjective_of_dvd_dvd (L : Type*) [Field L] [Algebra ℚ L] {N M : ℕ} [NeZero N] [NeZero M] (h : N ∣ M) (h' : M ∣ N) : Function.Surjective (towerInclBar L h) := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_towerInclBar_surjective_of_dvd_dvd.solution
