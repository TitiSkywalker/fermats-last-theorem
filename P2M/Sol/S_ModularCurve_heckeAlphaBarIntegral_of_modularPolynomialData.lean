module
public import Mathlib.RingTheory.IntegralClosure.Algebra.Basic
public import Definitions.Def_ModularCurve_HeckeOperator
public import Theorems.Thm_ModularCurve_finiteAlong_heckeAlphaBar_of_modularPolynomialData
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_ModularCurve_heckeAlphaBarIntegral_of_modularPolynomialData
attribute [-simp] ModularCurve.jqNModC_one

open ModularCurve AlgebraicCurve IntermediateField Polynomial

theorem solution (L : Type*) [Field L] [Algebra ℚ L] {ℓ : ℕ} [NeZero ℓ] (data : ModularCurve.ModularPolynomialData ℓ) (hℓ : ℓ.Prime) (N : ℕ) [NeZero N] : ModularCurve.HeckeAlphaBarIntegral L N ℓ := by
  letI : Algebra (laurentBaseChange L (modularFunctionFieldFull N))
      (laurentBaseChange L (modularFunctionFieldFull (N * ℓ))) := (heckeAlphaBar L N ℓ).toRingHom.toAlgebra
  letI : Module (laurentBaseChange L (modularFunctionFieldFull N))
      (laurentBaseChange L (modularFunctionFieldFull (N * ℓ))) := Algebra.toModule
  haveI : Module.Finite (laurentBaseChange L (modularFunctionFieldFull N))
      (laurentBaseChange L (modularFunctionFieldFull (N * ℓ))) :=
    finiteAlong_heckeAlphaBar_of_modularPolynomialData L data hℓ N
  haveI : Algebra.IsIntegral (laurentBaseChange L (modularFunctionFieldFull N))
      (laurentBaseChange L (modularFunctionFieldFull (N * ℓ))) := Algebra.IsIntegral.of_finite _ _
  exact fun x => Algebra.IsIntegral.isIntegral (R := laurentBaseChange L (modularFunctionFieldFull N)) x
