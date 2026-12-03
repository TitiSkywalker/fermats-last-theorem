import Mathlib.AlgebraicGeometry.Geometrically.Connected
import Mathlib.AlgebraicGeometry.Group.Affine
import Mathlib.AlgebraicGeometry.QuasiAffine
import Mathlib.AlgebraicGeometry.ValuativeCriterion
import Mathlib.CategoryTheory.Groupoid.Discrete
import Mathlib.CategoryTheory.Groupoid.Grpd.Basic
import Mathlib.CategoryTheory.Groupoid.VertexGroup
import Mathlib.CategoryTheory.Limits.SmallComplete
import Mathlib.CategoryTheory.Monoidal.Cartesian.Normal
import Mathlib.CategoryTheory.Sites.Coherent.CoherentTopology
import Mathlib.Computability.Primrec.Basic
import Mathlib.NumberTheory.LocalField.Basic
import Mathlib.Topology.Algebra.Nonarchimedean.TotallyDisconnected
import Mathlib.Topology.Compactness.Paracompact
import Mathlib.Topology.Connected.Separation
import Mathlib.Topology.ExtremallyDisconnected
import Mathlib.Topology.MetricSpace.Ultra.TotallySeparated
import Mathlib.Topology.Order.LawsonTopology
import Mathlib.Topology.Order.Priestley
import Mathlib.Topology.Separation.AlexandrovDiscrete
import Mathlib.Topology.Separation.Lemmas
import Mathlib.Topology.Separation.LinearUpperLowerSetTopology
import Mathlib.Topology.UniformSpace.Uniformizable
import Mathlib
import Definitions.Def_ModularCurve_XHDRModelAtP
import Definitions.Def_ModularCurve_JZeroNeronObjectAtP
import Definitions.Def_GoodReductionJacobian_RelativeGroupLawBaseChange
import Definitions.Def_JacJ1Iface
import Definitions.Def_ModularCurve_JZeroNeronIdentityComponent
import Definitions.Def_ModularCurve_JZeroSemistableSpecialization
import Definitions.Def_ModularCurve_ReductionOfPointsAgreesModL
import Definitions.Def_ModularCurve_SupersingularNodePlaces
import Definitions.Def_ModularCurve_ToricDescentData
import Definitions.Def_AlgebraicGeometry_RelativePicardFunctor
import Definitions.Def_AlgebraicGeometry_SmoothProperCurveBase
namespace P2MW.S_ModularCurve_XHDRModelAtP_existsUnique_hom_comp_toBase_eq_and_specMap_comp_eq_of_point

set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry NeronModelInfra GoodReductionJacobian AlgebraicCurve IsLocalRing ModularCurve ModularCurve.XHDRLevel ModularCurve.JZeroNeronObjectAtP AlgebraicGeometry.RelPicard AlgebraicGeometry.SmoothProperCurve

open scoped MatrixGroups

theorem solution
    (p M : ℕ) [Fact p.Prime] [NeZero M] (H : Subgroup (ZMod M)ˣ) (hpM : p ∣ M)
    (hj : jqModC ℚ ∈ qExpFunctionFieldC ℚ (⊤ : Subgroup SL(2, ℤ)))
    (𝔛 : XHDRModelAtP p M H hpM hj)
    (A : ValuationSubring (AlgebraicClosure ℚ))
    (ρ : R p →+* ↥A) (hρ : A.subtype.comp ρ = algebraMap (R p) (AlgebraicClosure ℚ))
    (x : Spec (CommRingCat.of (AlgebraicClosure ℚ)) ⟶ X p (ΓM M H) hj)
    (hx : x ≫ toBase p (ΓM M H) hj = Spec.map (CommRingCat.ofHom (algebraMap (R p) (AlgebraicClosure ℚ)))) :
    ∃! s : Spec (CommRingCat.of ↥A) ⟶ X p (ΓM M H) hj,
      s ≫ toBase p (ΓM M H) hj = Spec.map (CommRingCat.ofHom ρ) ∧
        Spec.map (CommRingCat.ofHom A.subtype) ≫ s = x := by

  haveI := 𝔛.isProper
  have hval : ValuativeCriterion (toBase p (ΓM M H) hj) := by
    have h := (congrFun (congrFun (congrFun AlgebraicGeometry.IsProper.eq_valuativeCriterion
      (X p (ΓM M H) hj)) (Spec (CommRingCat.of (R p)))) (toBase p (ΓM M H) hj))
    have hP : IsProper (toBase p (ΓM M H) hj) := inferInstance
    rw [h] at hP
    exact hP.1.1.1

  have halg : algebraMap ↥A (AlgebraicClosure ℚ) = A.subtype := rfl
  have hsq : CommSq x (Spec.map (CommRingCat.ofHom (algebraMap ↥A (AlgebraicClosure ℚ))))
      (toBase p (ΓM M H) hj) (Spec.map (CommRingCat.ofHom ρ)) := ⟨by
    rw [hx, ← Spec.map_comp, ← CommRingCat.ofHom_comp, halg, hρ]⟩
  let S : ValuativeCommSq (toBase p (ΓM M H) hj) :=
    { R := ↥A, K := AlgebraicClosure ℚ, i₁ := x, i₂ := Spec.map (CommRingCat.ofHom ρ), commSq := hsq }
  obtain ⟨huniq⟩ := hval S
  let l := (default : S.commSq.LiftStruct)
  refine ⟨l.l, ⟨l.fac_right, ?_⟩, ?_⟩
  · exact l.fac_left
  · rintro s ⟨hs₁, hs₂⟩
    have hs₂' : Spec.map (CommRingCat.ofHom (algebraMap ↥A (AlgebraicClosure ℚ))) ≫ s = x := hs₂
    have : (⟨s, hs₂', hs₁⟩ : S.commSq.LiftStruct) = l := Subsingleton.elim _ _
    exact congrArg CommSq.LiftStruct.l this

