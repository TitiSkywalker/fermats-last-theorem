module
public import Definitions.Def_ModularCurve_EichlerShimuraData
public import Definitions.Def_ModularCurve_ArithmeticGalois
public import Definitions.Def_AlgebraicCurve_Repartitions
public import P2M.Util
public import P2M.Sol.S_ModularCurve_JZero_finite_torsion_pow_of_cardinalityAJ
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open AlgebraicCurve ModularCurve

theorem ModularCurve.JZero.finite_torsion_pow_of_cardinalityAJ (N : ℕ) [NeZero N] (p : ℕ) [Fact p.Prime]
    (hK1 : CardinalityAJ p (JZero N) (genusFF (AlgebraicClosure ℚ) (modularFunctionFieldBar N)))
    (k : ℕ) : Finite (Pic0.torsion (AlgebraicClosure ℚ) (modularFunctionFieldBar N) (p ^ k)) := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_JZero_finite_torsion_pow_of_cardinalityAJ.solution
