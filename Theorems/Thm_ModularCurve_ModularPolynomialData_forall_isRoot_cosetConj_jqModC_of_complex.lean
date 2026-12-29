module
public import Mathlib
public import Definitions.Def_ModularCurve_X0
public import Definitions.Def_ModularCurve_JqCoeff
public import Definitions.Def_ModularCurve_PrimCosetReps
public import P2M.Util
public import P2M.Sol.S_ModularCurve_ModularPolynomialData_forall_isRoot_cosetConj_jqModC_of_complex
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem ModularCurve.ModularPolynomialData.forall_isRoot_cosetConj_jqModC_of_complex
    (N : ℕ) [NeZero N] (data : ModularCurve.ModularPolynomialData N)
    (hC : ∃ ζ : ℂˣ, IsPrimitiveRoot ζ N ∧ ∀ t ∈ ModularCurve.primCosetReps N,
      (data.Φ.map (Polynomial.eval₂RingHom (Int.castRingHom (LaurentSeries ℂ))
        (ModularCurve.qExpand ℂ N (ModularCurve.jqModC ℂ)))).IsRoot
        (ModularCurve.cosetConj ζ (ModularCurve.jqModC ℂ) t))
    (K : Type*) [Field K] (ζ : Kˣ) (hζ : IsPrimitiveRoot ζ N) :
    ∀ t ∈ ModularCurve.primCosetReps N,
      (data.Φ.map (Polynomial.eval₂RingHom (Int.castRingHom (LaurentSeries K))
        (ModularCurve.qExpand K N (ModularCurve.jqModC K)))).IsRoot
        (ModularCurve.cosetConj ζ (ModularCurve.jqModC K) t) := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_ModularPolynomialData_forall_isRoot_cosetConj_jqModC_of_complex.solution
