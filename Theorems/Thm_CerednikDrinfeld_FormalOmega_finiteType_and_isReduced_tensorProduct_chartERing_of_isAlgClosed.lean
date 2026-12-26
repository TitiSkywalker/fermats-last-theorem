module
public import Mathlib
public import Definitions.Def_CerednikDrinfeld_SpecialFormalModule
public import Definitions.Def_CerednikDrinfeld_FormalUpperHalfPlaneDatum
public import Definitions.Def_CerednikDrinfeld_FormalUpperHalfPlanePoints
public import Definitions.Def_CerednikDrinfeld_FormalUpperHalfPlaneChartRings
public import Definitions.Def_CerednikDrinfeld_SchemeNilpPoints
public import P2M.Util
public import P2M.Sol.S_CerednikDrinfeld_FormalOmega_finiteType_and_isReduced_tensorProduct_chartERing_of_isAlgClosed
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open CerednikDrinfeld.FormalOmega

open scoped PadicInt Padic TensorProduct

open CategoryTheory AlgebraicGeometry

theorem CerednikDrinfeld.FormalOmega.finiteType_and_isReduced_tensorProduct_chartERing_of_isAlgClosed
    (p : ℕ) [Fact p.Prime] (k : Type) [Field k] [CharP k p] [IsAlgClosed k]
    [Algebra ℤ_[p] (WittVector p k ⧸ CerednikDrinfeld.SpecialFormal.pIdeal p (WittVector p k))] :
    Algebra.FiniteType (WittVector p k ⧸ CerednikDrinfeld.SpecialFormal.pIdeal p (WittVector p k))
        ((WittVector p k ⧸ CerednikDrinfeld.SpecialFormal.pIdeal p (WittVector p k)) ⊗[ℤ_[p]]
          chartERing ℤ_[p] (p : ℤ_[p]) p) ∧
      IsReduced ((WittVector p k ⧸ CerednikDrinfeld.SpecialFormal.pIdeal p (WittVector p k)) ⊗[ℤ_[p]]
          chartERing ℤ_[p] (p : ℤ_[p]) p) := by p2m_exact_reverting @_root_.P2MW.S_CerednikDrinfeld_FormalOmega_finiteType_and_isReduced_tensorProduct_chartERing_of_isAlgClosed.solution
