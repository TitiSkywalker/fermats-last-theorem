module
public import Mathlib
public import Definitions.Def_LanglandsTunnell_CubicInduction_GodementSection
public import P2M.Util
public import P2M.Sol.S_LanglandsTunnell_CubicInduction_isSchwartzBruhat_matFourier22
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

p2m_open "MeasureTheory IsDedekindDomain NumberField AutomorphicForm LanglandsTunnell.TateLocal LanglandsTunnell.CubicInduction~isSchwartzBruhat_colFourier23"

theorem LanglandsTunnell.CubicInduction.isSchwartzBruhat_matFourier22
    (v : HeightOneSpectrum (𝓞 ℚ)) (η : AddChar (v.adicCompletion ℚ) ℂ) (n : ℤ)
    (hηn : ∀ x : v.adicCompletion ℚ, Valued.v x ≤ WithZero.exp n → η x = 1)
    (hηn' : ∃ x : v.adicCompletion ℚ, Valued.v x ≤ WithZero.exp (n + 1) ∧ η x ≠ 1)
    (φ : Matrix (Fin 2) (Fin 2) (v.adicCompletion ℚ) → ℂ) (hφ : IsSchwartzBruhat φ) :
    IsSchwartzBruhat (matFourier22 v η φ) := by p2m_exact_reverting @_root_.P2MW.S_LanglandsTunnell_CubicInduction_isSchwartzBruhat_matFourier22.solution
