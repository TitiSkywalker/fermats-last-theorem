module
public import Mathlib.RingTheory.IntegralClosure.Algebra.Basic
public import Definitions.Def_ModularCurve_HeckeOperator
public import Definitions.Def_ModularCurve_PhiGen
public import Theorems.Thm_ModularCurve_finiteAlong_heckeBetaBar_of_modularPolynomialData
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_ModularCurve_heckeBetaBarIntegral_of_modularPolynomialData
attribute [-simp] ModularCurve.jqNModC_one

open ModularCurve AlgebraicCurve IntermediateField Polynomial

theorem solution (L : Type*) [Field L] [Algebra ℚ L] {ℓ : ℕ} [NeZero ℓ] (data : ModularCurve.ModularPolynomialData ℓ) (hsymm : ModularCurve.EvalSymm data.Φ) (hℓ : ℓ.Prime) (N : ℕ) [NeZero N] : ModularCurve.HeckeBetaBarIntegral L N ℓ := by
  letI : Algebra (laurentBaseChange L (modularFunctionFieldFull N))
      (laurentBaseChange L (modularFunctionFieldFull (N * ℓ))) := (heckeBetaBar L N ℓ).toRingHom.toAlgebra
  letI : Module (laurentBaseChange L (modularFunctionFieldFull N))
      (laurentBaseChange L (modularFunctionFieldFull (N * ℓ))) := Algebra.toModule
  haveI : Module.Finite (laurentBaseChange L (modularFunctionFieldFull N))
      (laurentBaseChange L (modularFunctionFieldFull (N * ℓ))) :=
    finiteAlong_heckeBetaBar_of_modularPolynomialData L data hsymm hℓ N
  haveI : Algebra.IsIntegral (laurentBaseChange L (modularFunctionFieldFull N))
      (laurentBaseChange L (modularFunctionFieldFull (N * ℓ))) := Algebra.IsIntegral.of_finite _ _
  exact fun x => Algebra.IsIntegral.isIntegral (R := laurentBaseChange L (modularFunctionFieldFull N)) x
