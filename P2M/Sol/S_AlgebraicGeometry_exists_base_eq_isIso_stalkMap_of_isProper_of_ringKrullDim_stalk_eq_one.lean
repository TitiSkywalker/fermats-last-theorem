import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.DirectSum.Internal
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.FunctionField
import Mathlib.AlgebraicGeometry.IdealSheaf.IrreducibleComponent
import Mathlib.AlgebraicGeometry.ValuativeCriterion
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.FiberedCategory.BasedCategory
import Mathlib.CategoryTheory.Groupoid.Discrete
import Mathlib.CategoryTheory.Groupoid.Grpd.Basic
import Mathlib.CategoryTheory.Groupoid.VertexGroup
import Mathlib.CategoryTheory.Limits.SmallComplete
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Normal
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Quiver.ReflQuiver
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Manifold.Sheaf.LocallyRingedSpace
import Mathlib.GroupTheory.IsPerfect
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.Tactic.Linarith.NNRealPreprocessor
import Mathlib.Tactic.NormNum.Irrational
import Mathlib.Tactic.NormNum.IsCoprime
import Mathlib.Tactic.NormNum.IsSquare
import Mathlib.Tactic.NormNum.LegendreSymbol
import Mathlib.Tactic.NormNum.ModEq
import Mathlib.Tactic.NormNum.NatFib
import Mathlib.Tactic.NormNum.NatLog
import Mathlib.Tactic.NormNum.NatSqrt
import Mathlib.Tactic.NormNum.Ordinal
import Mathlib.Tactic.NormNum.Parity
import Mathlib.Tactic.NormNum.Prime
import Mathlib.Tactic.NormNum.RealSqrt
import Mathlib.Topology.Category.Compactum
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.DirectSum.Algebra
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.Morphisms.Proper
import Mathlib.AlgebraicGeometry.Noetherian
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.FiberedCategory.HomLift
import Mathlib.CategoryTheory.Monad.Types
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.GrpLimits
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.Geometry.Manifold.Sheaf.Smooth
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.MeasureTheory.Measure.FiniteMeasure
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Interval.Basic
import Mathlib.RepresentationTheory.Homological.GroupCohomology.Basic
import Mathlib.RepresentationTheory.Invariants
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.RingHom.Injective
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.Valuation.LocalSubring
import Mathlib.Topology.Category.Profinite.Basic
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_AlgebraicGeometry_exists_base_eq_isIso_stalkMap_of_isProper_of_ringKrullDim_stalk_eq_one

set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry TopologicalSpace

universe u

set_option maxHeartbeats 1600000 in
theorem solution
    {k : Type u} [Field k] {P' P : Scheme.{u}} (p : P ⟶ Spec (.of k)) [LocallyOfFiniteType p] [QuasiCompact p]
    [IsIntegral P] [IsIntegral P'] (π : P' ⟶ P) [IsProper π]
    (W : P.Opens) (hW : (W : Set P).Nonempty) [IsIso (π ∣_ W)]
    (w : P) (hw₁ : ringKrullDim (P.presheaf.stalk w) = 1) (hwn : IsIntegrallyClosed (P.presheaf.stalk w)) :
    ∃ w' : P', π.base w' = w ∧ IsIso (π.stalkMap w') := by
  classical

  have hLN : IsLocallyNoetherian P := LocallyOfFiniteType.isLocallyNoetherian p
  haveI hDom : IsDomain (P.presheaf.stalk w) := inferInstance
  haveI hFR : IsFractionRing (P.presheaf.stalk w) P.functionField := inferInstance
  have hK1 : Ring.KrullDimLE 1 (P.presheaf.stalk w) := Ring.krullDimLE_iff.mpr (by simp [hw₁])
  have h4 : IsIntegrallyClosed (P.presheaf.stalk w) ∧ ∀ Q : Ideal (P.presheaf.stalk w), Q ≠ ⊥ →
      Q.IsPrime → Q = IsLocalRing.maximalIdeal (P.presheaf.stalk w) :=
    ⟨hwn, fun Q hQ hQ' => IsLocalRing.eq_maximalIdeal
      ((Ring.krullDimLE_one_iff_of_noZeroDivisors.mp hK1) Q hQ hQ')⟩
  haveI hVal : ValuationRing (P.presheaf.stalk w) :=
    ((tfae_of_isNoetherianRing_of_isLocalRing_of_isDomain (P.presheaf.stalk w)).out 3 1).mp h4

  obtain ⟨x, hx⟩ := hW
  haveI hVne : Nonempty (π ⁻¹ᵁ W) := ⟨(inv (π ∣_ W)).base ⟨x, hx⟩⟩
  let η : ↥(π ⁻¹ᵁ W) := genericPoint (π ⁻¹ᵁ W)
  have hη : (π ⁻¹ᵁ W).ι.base η = genericPoint P' := genericPoint_eq_of_isOpenImmersion _
  have hg : (π ⁻¹ᵁ W).ι ≫ π = (π ∣_ W) ≫ W.ι := (morphismRestrict_ι π W).symm
  have hgen : π.base (genericPoint P') = genericPoint P := by
    rw [← hη, ← Scheme.Hom.comp_apply, hg]
    exact genericPoint_eq_of_isOpenImmersion _
  have hiso₁ : IsIso (((π ⁻¹ᵁ W).ι ≫ π).stalkMap η) := by
    rw [hg]; infer_instance
  have hiso₂ : IsIso (π.stalkMap ((π ⁻¹ᵁ W).ι.base η)) := by
    rw [Scheme.Hom.stalkMap_comp] at hiso₁
    have : π.stalkMap ((π ⁻¹ᵁ W).ι.base η) =
        (π.stalkMap ((π ⁻¹ᵁ W).ι.base η) ≫ (π ⁻¹ᵁ W).ι.stalkMap η) ≫
          inv ((π ⁻¹ᵁ W).ι.stalkMap η) := by
      simp
    rw [this]
    exact IsIso.comp_isIso' hiso₁ inferInstance
  have hiso : IsIso (π.stalkMap (genericPoint P')) := by rwa [hη] at hiso₂

  set e' : P'.presheaf.stalk (genericPoint P') ⟶ P.functionField :=
    inv (π.stalkMap (genericPoint P')) ≫ (P.presheaf.stalkCongr (.of_eq hgen)).hom with he'def
  have he' : IsIso e' := by rw [he'def]; infer_instance
  set i₁ : Spec P.functionField ⟶ P' := Spec.map e' ≫ P'.fromSpecStalk (genericPoint P') with hi₁def
  have hcomp : π.stalkMap (genericPoint P') ≫ e' = (P.presheaf.stalkCongr (.of_eq hgen)).hom := by
    rw [he'def]; simp
  have hL : i₁ ≫ π = P.fromSpecStalk (genericPoint P) := by
    rw [hi₁def, Category.assoc, ← Scheme.SpecMap_stalkMap_fromSpecStalk, ← Spec.map_comp_assoc, hcomp,
      TopCat.Presheaf.stalkCongr_hom, Scheme.SpecMap_stalkSpecializes_fromSpecStalk]
  have hRt : Spec.map (CommRingCat.ofHom (algebraMap (P.presheaf.stalk w) P.functionField)) ≫ P.fromSpecStalk w =
      P.fromSpecStalk (genericPoint P) :=
    Scheme.SpecMap_stalkSpecializes_fromSpecStalk (genericPoint_specializes w)
  have hsq : CommSq i₁ (Spec.map (CommRingCat.ofHom (algebraMap (P.presheaf.stalk w) P.functionField))) π (P.fromSpecStalk w) :=
    ⟨hL.trans hRt.symm⟩

  have hUC : UniversallyClosed π := inferInstance
  rw [UniversallyClosed.eq_valuativeCriterion] at hUC
  obtain ⟨hEx, -⟩ := hUC
  obtain ⟨⟨l, hl₁, hl₂⟩⟩ :=
    (hEx { R := (P.presheaf.stalk w : Type u), commRing := inferInstance, domain := hDom,
            valuationRing := hVal, K := (P.functionField : Type u), field := inferInstance,
            algebra := inferInstance, isFractionRing := hFR,
            i₁ := i₁, i₂ := P.fromSpecStalk w, commSq := hsq }).exists_lift
  change Spec.map (CommRingCat.ofHom (algebraMap (P.presheaf.stalk w) P.functionField)) ≫ l = i₁ at hl₁
  change l ≫ π = P.fromSpecStalk w at hl₂

  refine ⟨l.base (IsLocalRing.closedPoint (P.presheaf.stalk w)), ?_, ?_⟩
  · have h := Scheme.Hom.comp_apply l π (IsLocalRing.closedPoint (P.presheaf.stalk w))
    rw [hl₂] at h
    rw [← h]
    exact Scheme.fromSpecStalk_closedPoint

  · have hθ' : ∀ g : Spec (P.presheaf.stalk w) ⟶ P, g = P.fromSpecStalk w →
        IsIso (Scheme.stalkClosedPointTo g) := by
      rintro g rfl
      rw [Scheme.stalkClosedPointTo_fromSpecStalk]
      infer_instance
    have hθ := hθ' (l ≫ π) hl₂
    rw [Scheme.stalkClosedPointTo_comp] at hθ

    set φ := Scheme.stalkClosedPointTo l with hφ
    have hθ₂ : IsIso (π.stalkMap (l.base (IsLocalRing.closedPoint (P.presheaf.stalk w))) ≫ φ) := hθ
    have hlF : Spec.map φ ≫ P'.fromSpecStalk _ = l := by
      rw [hφ]; exact Scheme.Spec_stalkClosedPointTo_fromSpecStalk l
    have hξw : genericPoint P' ⤳ l.base (IsLocalRing.closedPoint (P.presheaf.stalk w)) :=
      genericPoint_specializes _
    have key : φ ≫ CommRingCat.ofHom (algebraMap (P.presheaf.stalk w) P.functionField) =
        P'.presheaf.stalkSpecializes hξw ≫ e' := by
      apply Spec.map_injective
      rw [← cancel_mono (P'.fromSpecStalk (l.base (IsLocalRing.closedPoint (P.presheaf.stalk w))))]
      rw [Spec.map_comp_assoc, hlF, hl₁, Spec.map_comp_assoc,
        Scheme.SpecMap_stalkSpecializes_fromSpecStalk, hi₁def]
    have hinj : Function.Injective φ.hom := by
      have h2 : Function.Injective
          (φ ≫ CommRingCat.ofHom (algebraMap (P.presheaf.stalk w) P.functionField)).hom := by
        rw [key, CommRingCat.hom_comp, RingHom.coe_comp]
        exact (asIso e').commRingCatIsoToRingEquiv.injective.comp
          (IsFractionRing.injective (P'.presheaf.stalk _) P'.functionField)
      rw [CommRingCat.hom_comp, RingHom.coe_comp] at h2
      exact h2.of_comp
    have hsurj : Function.Surjective φ.hom := by
      have hb' : Function.Surjective
          (π.stalkMap (l.base (IsLocalRing.closedPoint (P.presheaf.stalk w))) ≫ φ).hom :=
        (@asIso _ _ _ _ _ hθ₂).commRingCatIsoToRingEquiv.surjective
      rw [CommRingCat.hom_comp, RingHom.coe_comp] at hb'
      exact hb'.of_comp
    have hφiso : IsIso φ := (ConcreteCategory.isIso_iff_bijective φ).mpr ⟨hinj, hsurj⟩
    exact @IsIso.of_isIso_comp_right _ _ _ _ _ (π.stalkMap _) φ hφiso hθ₂

end S_AlgebraicGeometry_exists_base_eq_isIso_stalkMap_of_isProper_of_ringKrullDim_stalk_eq_one
end P2MW

-- merged from Theorems/Thm_AlgebraicGeometry_exists_base_eq_isIso_stalkMap_of_isProper_of_ringKrullDim_stalk_eq_one.lean
section
set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry TopologicalSpace

universe u

theorem AlgebraicGeometry.exists_base_eq_isIso_stalkMap_of_isProper_of_ringKrullDim_stalk_eq_one
    {k : Type u} [Field k] {P' P : Scheme.{u}} (p : P ⟶ Spec (.of k)) [LocallyOfFiniteType p] [QuasiCompact p]
    [IsIntegral P] [IsIntegral P'] (π : P' ⟶ P) [IsProper π]
    (W : P.Opens) (hW : (W : Set P).Nonempty) [IsIso (π ∣_ W)]
    (w : P) (hw₁ : ringKrullDim (P.presheaf.stalk w) = 1) (hwn : IsIntegrallyClosed (P.presheaf.stalk w)) :
    ∃ w' : P', π.base w' = w ∧ IsIso (π.stalkMap w') := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_exists_base_eq_isIso_stalkMap_of_isProper_of_ringKrullDim_stalk_eq_one.solution

end
