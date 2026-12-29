module
public import Definitions.Def_ModularCurve_X0
public import Definitions.Def_ModularCurve_LaurentCoeff
public import Mathlib.Algebra.Algebra.Subalgebra.Lattice
public import Mathlib.LinearAlgebra.Finsupp.LinearCombination
public import Mathlib.LinearAlgebra.Dual.Lemmas
public import Mathlib.Data.Complex.Basic
public import P2M.Util
public import P2M.Sol.S_ModularCurve_mem_of_coeffEmb_mem_laurentBaseChange
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem ModularCurve.mem_of_coeffEmb_mem_laurentBaseChange (L : Type*) [Field L] [Algebra ℚ L]
    (F₀ : IntermediateField ℚ (LaurentSeries ℚ)) (x : LaurentSeries ℚ)
    (hx : ModularCurve.coeffEmb L x ∈ ModularCurve.laurentBaseChange L F₀) : x ∈ F₀ := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_mem_of_coeffEmb_mem_laurentBaseChange.solution
