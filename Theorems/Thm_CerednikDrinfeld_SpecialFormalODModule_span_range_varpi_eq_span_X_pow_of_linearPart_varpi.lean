module
public import Mathlib
public import Definitions.Def_MvFormalGroup_NegV2
public import Definitions.Def_MvFormalGroup_TwoCocycle
public import Definitions.Def_CerednikDrinfeld_SpecialFormalModule
public import P2M.Util
public import P2M.Sol.S_CerednikDrinfeld_SpecialFormalODModule_span_range_varpi_eq_span_X_pow_of_linearPart_varpi
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
attribute [-instance] instTopologicallyFGOfFiniteType
attribute [-simp] MvPowerSeries.kw_coeff_pderiv FormalGroup.nthSeries_zero FormalGroup.evalNSMul_zero

set_option autoImplicit false

universe u

open CerednikDrinfeld CerednikDrinfeld.SpecialFormal in

theorem CerednikDrinfeld.SpecialFormalODModule.span_range_varpi_eq_span_X_pow_of_linearPart_varpi
    {q : ℕ} [Fact q.Prime] {k : Type u} [Field k] [CharP k q] [IsAlgClosed k]
    {j₀ : Zp2 q →+* k} (X₀ : SpecialFormalODModule q j₀)
    (hnode₀ : ∀ m ∈ X₀.toFormalODModule.lieZero j₀, Matrix.mulVecLin (MvFormalGroup.linearPart X₀.varpi) m = 0)
    (hnode₁ : ∀ m ∈ X₀.toFormalODModule.lieOne j₀, Matrix.mulVecLin (MvFormalGroup.linearPart X₀.varpi) m = 0) :
    Ideal.span (Set.range X₀.varpi) =
      Ideal.span (Set.range fun i : Fin 2 => (MvPowerSeries.X i : MvPowerSeries (Fin 2) k) ^ q) := by p2m_exact_reverting @_root_.P2MW.S_CerednikDrinfeld_SpecialFormalODModule_span_range_varpi_eq_span_X_pow_of_linearPart_varpi.solution
