import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Artinian
import Mathlib.AlgebraicGeometry.FunctionField
import Mathlib.AlgebraicGeometry.IdealSheaf.IrreducibleComponent
import Mathlib.AlgebraicGeometry.QuasiAffine
import Mathlib.AlgebraicGeometry.SpreadingOut
import Mathlib.AlgebraicGeometry.ValuativeCriterion
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Countable
import Mathlib.CategoryTheory.FiberedCategory.BasedCategory
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Quiver.ReflQuiver
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Computability.Primrec.Basic
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LocalField.Basic
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.Grade
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.Radical.NatInt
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
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Nonarchimedean.TotallyDisconnected
import Mathlib.Topology.Category.Compactum
import Mathlib.Topology.Compactness.Paracompact
import Mathlib.Topology.Connected.Separation
import Mathlib.Topology.ExtremallyDisconnected
import Mathlib.Topology.MetricSpace.Ultra.TotallySeparated
import Mathlib.Topology.Order.LawsonTopology
import Mathlib.Topology.Order.Priestley
import Mathlib.Topology.Separation.AlexandrovDiscrete
import Mathlib.Topology.Separation.Connected
import Mathlib.Topology.Separation.Lemmas
import Mathlib.Topology.Separation.LinearUpperLowerSetTopology
import Mathlib.Topology.UniformSpace.Uniformizable
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.NonAssoc.PreLie.Basic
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
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.FiberedCategory.HomLift
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Monad.Types
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Monoidal.Skeleton
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.LinearAlgebra.LinearDisjoint
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.AssociatedPrime.Finiteness
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.RingHom.Injective
import Mathlib.RingTheory.UniqueFactorizationDomain.ClassGroup
import Mathlib.RingTheory.Valuation.DiscreteValuativeRel
import Mathlib.RingTheory.Valuation.LocalSubring
import Mathlib.Topology.Algebra.Module.Compact
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Algebra.Valued.LocallyCompact
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Order.ScottTopology
import Mathlib.Topology.Separation.CompletelyRegular
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_AlgebraicGeometry_exists_comp_eq_of_isOpenImmersion_of_isProper_of_isDiscreteValuationRing_stalk

set_option autoImplicit false

p2m_open "CategoryTheory CategoryTheory.Limits AlgebraicGeometry P2MW.S_AlgebraicGeometry_exists_comp_eq_of_isOpenImmersion_of_isProper_of_isDiscreteValuationRing_stalk.AlgebraicGeometry"

universe u

noncomputable section

namespace AlgebraicGeometry
p2m_export "AlgebraicGeometry" "IsOpenImmersion.lift spread_out_of_isGermInjective' Scheme.fromSpecStalk_closedPoint IsProper Scheme.Hom IsProper.eq_valuativeCriterion Scheme.SpecMap_stalkSpecializes_fromSpecStalk ValuativeCommSq LocallyOfFiniteType Spec IsIntegral Spec.map Scheme Scheme.Opens.fromSpecStalkOfMem_ι ValuativeCommSq.mk ext_of_isDominant_of_isSeparated IsOpenImmersion ValuativeCriterion.existence IsReduced IsSeparated Scheme.Cover.mkOfCovers Scheme.Cover.glueMorphisms Scheme.Cover.ι_glueMorphisms_assoc IsDominant Scheme.Opens Scheme.Cover.ι_glueMorphisms Scheme.Cover.hom_ext ValuativeCriterion isReduced_of_isOpenImmersion IsOpenImmersion.lift_fac Scheme.Hom.comp_apply Scheme.Cover"
namespace ExtendDVR
p2m_open "AlgebraicGeometry"

variable {κ : Type u} [Field κ] {C : Scheme.{u}} [IsIntegral C] (c : C ⟶ Spec (CommRingCat.of κ))

abbrev ηK : Spec C.functionField ⟶ C := C.fromSpecStalk (genericPoint C)

omit [IsIntegral C] in

theorem genericPoint_mem_of_isOpen [IrreducibleSpace C] {W : Set C} (hW : IsOpen W) (hne : W.Nonempty) :
    genericPoint C ∈ W :=
  ((genericPoint_spec C).mem_open_set_iff hW).mpr (by simpa using hne)

theorem ηK_base (z : Spec C.functionField) : (ηK (C := C)).base z = genericPoint C := by
  haveI : Unique (PrimeSpectrum C.functionField) := inferInstance
  have hz : z = IsLocalRing.closedPoint C.functionField :=
    Subsingleton.elim (α := PrimeSpectrum C.functionField) _ _
  rw [hz]
  exact Scheme.fromSpecStalk_closedPoint

theorem isDominant_of_comp_eq_ηK {V : Scheme.{u}} (j : V ⟶ C) [IsOpenImmersion j]
    (w : Spec C.functionField ⟶ V) (hw : w ≫ j = ηK) : IsDominant w := by
  let pt : Spec C.functionField := IsLocalRing.closedPoint C.functionField
  have hcomp : j.base (w.base pt) = genericPoint C := by
    rw [← Scheme.Hom.comp_apply, hw]; exact ηK_base pt
  refine ⟨dense_iff_inter_open.mpr fun O hO hOne => ?_⟩
  have hjO : IsOpen (j.base '' O) := j.isOpenEmbedding.isOpenMap O hO
  obtain ⟨v, hvO, hv⟩ : genericPoint C ∈ j.base '' O := genericPoint_mem_of_isOpen hjO (hOne.image _)
  refine ⟨v, hvO, ⟨pt, j.isOpenEmbedding.injective ?_⟩⟩
  rw [hv, hcomp]

theorem fst_comp_eq_snd_comp {P : Scheme.{u}} (p : P ⟶ Spec (CommRingCat.of κ)) [IsSeparated p]
    {V₁ V₂ : Scheme.{u}} (j₁ : V₁ ⟶ C) (j₂ : V₂ ⟶ C) [IsOpenImmersion j₁] [IsOpenImmersion j₂]
    (g₁ : V₁ ⟶ P) (g₂ : V₂ ⟶ P) (hg₁ : g₁ ≫ p = j₁ ≫ c) (hg₂ : g₂ ≫ p = j₂ ≫ c)
    (w₁ : Spec C.functionField ⟶ V₁) (w₂ : Spec C.functionField ⟶ V₂)
    (hw₁ : w₁ ≫ j₁ = ηK) (hw₂ : w₂ ≫ j₂ = ηK) (hgw : w₁ ≫ g₁ = w₂ ≫ g₂) :
    pullback.fst j₁ j₂ ≫ g₁ = pullback.snd j₁ j₂ ≫ g₂ := by
  let w : Spec C.functionField ⟶ pullback j₁ j₂ := pullback.lift w₁ w₂ (by rw [hw₁, hw₂])
  haveI : IsDominant w :=
    isDominant_of_comp_eq_ηK (pullback.fst j₁ j₂ ≫ j₁) w (by rw [pullback.lift_fst_assoc, hw₁])
  haveI : IsReduced (pullback j₁ j₂) := isReduced_of_isOpenImmersion (pullback.fst j₁ j₂ ≫ j₁)
  refine ext_of_isDominant_of_isSeparated p ?_ w ?_
  · rw [Category.assoc, hg₁, Category.assoc, hg₂, pullback.condition_assoc]
  · rw [pullback.lift_fst_assoc, pullback.lift_snd_assoc, hgw]

theorem specMap_algebraMap_fromSpecStalk (x : C) :
    Spec.map (CommRingCat.ofHom (algebraMap (C.presheaf.stalk x) C.functionField)) ≫ C.fromSpecStalk x = ηK := by
  change Spec.map (CommRingCat.ofHom (C.presheaf.stalkSpecializes _).hom) ≫ _ = _
  rw [CommRingCat.ofHom_hom, Scheme.SpecMap_stalkSpecializes_fromSpecStalk]

variable {P : Scheme.{u}} (p : P ⟶ Spec (CommRingCat.of κ))

theorem exists_chart [IsProper p] (t : Spec C.functionField ⟶ P) (ht : t ≫ p = ηK ≫ c)
    (x : C) (hx : IsDiscreteValuationRing (C.presheaf.stalk x)) :
    ∃ (V : C.Opens) (_ : x ∈ V) (g : (V : Scheme.{u}) ⟶ P) (a : Spec C.functionField ⟶ (V : Scheme.{u})),
      g ≫ p = V.ι ≫ c ∧ a ≫ V.ι = ηK ∧ a ≫ g = t := by
  haveI := hx

  have hV : ValuativeCriterion p := by
    have h := (inferInstance : IsProper p)
    rw [AlgebraicGeometry.IsProper.eq_valuativeCriterion] at h
    exact h.1.1.1
  have hspec : Spec.map (CommRingCat.ofHom (algebraMap (C.presheaf.stalk x) C.functionField)) ≫
      C.fromSpecStalk x = ηK := specMap_algebraMap_fromSpecStalk x
  have hsq : CommSq t (Spec.map (CommRingCat.ofHom (algebraMap (C.presheaf.stalk x) C.functionField))) p
      (C.fromSpecStalk x ≫ c) := ⟨by rw [ht, ← Category.assoc]; exact (congrArg (· ≫ c) hspec).symm⟩
  haveI : hsq.HasLift :=
    ValuativeCriterion.existence hV (ValuativeCommSq.mk (C.presheaf.stalk x) C.functionField _ _ hsq)

  haveI : LocallyOfFiniteType p := by
    have h := (inferInstance : IsProper p)
    rw [AlgebraicGeometry.IsProper.eq_valuativeCriterion] at h
    exact h.2
  obtain ⟨V, hxV, g, hg₁, hg₂⟩ := spread_out_of_isGermInjective' c p hsq.lift hsq.fac_right
  refine ⟨V, hxV, g, Spec.map (CommRingCat.ofHom (algebraMap (C.presheaf.stalk x) C.functionField)) ≫
    V.fromSpecStalkOfMem x hxV, hg₂, ?_, ?_⟩
  · rw [Category.assoc, Scheme.Opens.fromSpecStalkOfMem_ι]; exact hspec
  · rw [Category.assoc, ← hg₁, hsq.fac_left]

end AlgebraicGeometry.ExtendDVR

open AlgebraicGeometry.ExtendDVR in

theorem solution
    {κ : Type u} [Field κ] {C U P : Scheme.{u}}
    (c : C ⟶ Spec (CommRingCat.of κ)) [IsIntegral C]
    (u : U ⟶ C) [IsOpenImmersion u] [Nonempty U]

    (hreg : ∀ x : C, x ∉ Set.range u.base → IsDiscreteValuationRing (C.presheaf.stalk x))
    (p : P ⟶ Spec (CommRingCat.of κ)) [IsProper p]
    (f : U ⟶ P) (hf : f ≫ p = u ≫ c) :
    ∃ g : C ⟶ P, g ≫ p = c ∧ u ≫ g = f := by
  classical

  have hηmem : ∀ z : Spec C.functionField, (ηK (C := C)).base z ∈ Set.range u.base := by
    intro z
    rw [ηK_base]
    exact genericPoint_mem_of_isOpen u.isOpenEmbedding.isOpen_range (Set.range_nonempty _)
  let ηU : Spec C.functionField ⟶ U := IsOpenImmersion.lift u ηK (by rintro _ ⟨z, rfl⟩; exact hηmem z)
  have hηU : ηU ≫ u = ηK := IsOpenImmersion.lift_fac u ηK _

  let ι := {x : C // x ∉ Set.range u.base}
  have hex : ∀ i : ι, ∃ (V : C.Opens) (_ : i.1 ∈ V) (g : (V : Scheme.{u}) ⟶ P) (a : Spec C.functionField ⟶ (V : Scheme.{u})),
      g ≫ p = V.ι ≫ c ∧ a ≫ V.ι = ηK ∧ a ≫ g = ηU ≫ f := fun i =>
    exists_chart c p (ηU ≫ f) (by rw [Category.assoc, hf, ← Category.assoc, hηU]) i.1 (hreg i.1 i.2)
  choose V hV g a hg ha hag using hex

  let X : Option ι → Scheme.{u} := fun o => o.elim U (fun i => (V i : Scheme.{u}))
  let j : ∀ o : Option ι, X o ⟶ C := fun o => match o with
    | none => u
    | some i => (V i).ι
  haveI hj : ∀ o : Option ι, IsOpenImmersion (j o) := by
    rintro (_ | i)
    · change IsOpenImmersion u; infer_instance
    · change IsOpenImmersion (V i).ι; infer_instance
  have hcov : ∀ y : C, ∃ (o : Option ι) (z : X o), (j o).base z = y := by
    intro y
    by_cases hy : y ∈ Set.range u.base
    · obtain ⟨z, hz⟩ := hy
      exact ⟨none, z, hz⟩
    · exact ⟨some ⟨y, hy⟩, ⟨y, hV ⟨y, hy⟩⟩, rfl⟩
  let 𝒰 : C.OpenCover := Scheme.Cover.mkOfCovers (Option ι) X j hcov (fun o => hj o)

  let gl : ∀ o : Option ι, X o ⟶ P := fun o => match o with
    | none => f
    | some i => g i
  have hgl : ∀ o : Option ι, gl o ≫ p = j o ≫ c := by
    rintro (_ | i)
    · exact hf
    · exact hg i
  let w : ∀ o : Option ι, Spec C.functionField ⟶ X o := fun o => match o with
    | none => ηU
    | some i => a i
  have hw : ∀ o : Option ι, w o ≫ j o = ηK := by
    rintro (_ | i)
    · exact hηU
    · exact ha i
  have hwg : ∀ o : Option ι, w o ≫ gl o = ηU ≫ f := by
    rintro (_ | i)
    · rfl
    · exact hag i

  haveI : IsSeparated p := inferInstance
  have hcompat : ∀ o₁ o₂ : Option ι,
      pullback.fst (𝒰.f o₁) (𝒰.f o₂) ≫ gl o₁ = pullback.snd (𝒰.f o₁) (𝒰.f o₂) ≫ gl o₂ := fun o₁ o₂ =>
    fst_comp_eq_snd_comp c p (j o₁) (j o₂) (gl o₁) (gl o₂) (hgl o₁) (hgl o₂) (w o₁) (w o₂) (hw o₁) (hw o₂)
      ((hwg o₁).trans (hwg o₂).symm)
  refine ⟨Scheme.Cover.glueMorphisms 𝒰 gl hcompat, ?_, ?_⟩
  · apply Scheme.Cover.hom_ext 𝒰
    intro o
    rw [Scheme.Cover.ι_glueMorphisms_assoc]
    exact hgl o
  · exact Scheme.Cover.ι_glueMorphisms 𝒰 gl hcompat none

end

end S_AlgebraicGeometry_exists_comp_eq_of_isOpenImmersion_of_isProper_of_isDiscreteValuationRing_stalk
end P2MW

-- merged from Theorems/Thm_AlgebraicGeometry_exists_comp_eq_of_isOpenImmersion_of_isProper_of_isDiscreteValuationRing_stalk.lean
section
set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry

universe u

theorem AlgebraicGeometry.exists_comp_eq_of_isOpenImmersion_of_isProper_of_isDiscreteValuationRing_stalk
    {κ : Type u} [Field κ] {C U P : Scheme.{u}}
    (c : C ⟶ Spec (CommRingCat.of κ)) [IsIntegral C]
    (u : U ⟶ C) [IsOpenImmersion u] [Nonempty U]

    (hreg : ∀ x : C, x ∉ Set.range u.base → IsDiscreteValuationRing (C.presheaf.stalk x))
    (p : P ⟶ Spec (CommRingCat.of κ)) [IsProper p]
    (f : U ⟶ P) (hf : f ≫ p = u ≫ c) :
    ∃ g : C ⟶ P, g ≫ p = c ∧ u ≫ g = f := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_exists_comp_eq_of_isOpenImmersion_of_isProper_of_isDiscreteValuationRing_stalk.solution

end
