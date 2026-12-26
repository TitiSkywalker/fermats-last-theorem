module
public import Mathlib
public import Definitions.Def_ModularCurve_JZeroNeronObjectAtP
public import Definitions.Def_ModularCurve_JZeroNeronAtPData
public import Definitions.Def_AlgebraicCurve_Repartitions
public import P2M.Sol.S_ModularCurve_JZeroNeronObjectAtP_toricPts_mul_le_sup_of_coprime
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

attribute [local instance] ModularCurve.instDecidableEqResidueFieldSemistable
  ModularCurve.instAlgebraResidueFieldModularFunctionFieldCSemistable

open CategoryTheory AlgebraicGeometry NeronModelInfra GoodReductionJacobian ModularCurve IsLocalRing
  AlgebraicCurve ModularCurve.JZeroNeronObjectAtP

theorem ModularCurve.JZeroNeronObjectAtP.toricPts_mul_le_sup_of_coprime
    (N₀ p : ℕ) [NeZero N₀] [Fact p.Prime] [NeZero p] (hpN₀ : ¬ p ∣ N₀)
    (A : ValuationSubring (AlgebraicClosure ℚ)) (hA : A.LiesOverPrime p)
    (Λ : JZeroNeronObjectAtP.LevelData N₀ p A) (hΛ : Λ.IsJacobian)
    (O : JZeroNeronObjectAtP N₀ p hpN₀ A hA Λ) (a b : ℕ) (ha : 0 < a) (hb : 0 < b) (hab : a.Coprime b) :
    O.toricPts (a * b) ≤ O.toricPts a ⊔ O.toricPts b := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_JZeroNeronObjectAtP_toricPts_mul_le_sup_of_coprime.solution
