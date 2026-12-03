import Mathlib.Algebra.GradedMonoid
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Quandle
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Limits.Shapes.ConcreteCategory
import Mathlib.CategoryTheory.Limits.Sifted
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.ModelTheory.Order
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Invariants
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.Tactic.ENatToNat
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
import Mathlib.Topology.Algebra.RestrictedProduct.TopologicalSpace
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Limits.IsConnected
import Mathlib.CategoryTheory.Limits.Preserves.Bifunctor
import Mathlib.CategoryTheory.Limits.Preserves.FunctorCategory
import Mathlib.CategoryTheory.Limits.Shapes.Multiequalizer
import Mathlib.CategoryTheory.Limits.Types.Coproducts
import Mathlib.CategoryTheory.Limits.Types.Pullbacks
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.Closed.Types
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.ExternalProduct.Basic
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Monoidal.Limits.Preserves
import Mathlib.CategoryTheory.Products.Associator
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
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.ModelTheory.Complexity
import Mathlib.ModelTheory.Fraisse
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.CountableDenseLinearOrder
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RepresentationTheory.FDRep
import Mathlib.RepresentationTheory.Rep.Res
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.Topology.Algebra.RestrictedProduct.Basic
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_RestrictedProduct_measurable_iff_forall_measurable_apply

set_option autoImplicit false
set_option linter.unusedSectionVars false

open MeasureTheory Filter Topology
p2m_open_scoped "RestrictedProduct P2MW.S_RestrictedProduct_measurable_iff_forall_measurable_apply.RestrictedProduct"

namespace RestrictedProduct
p2m_export "RestrictedProduct" "ext continuous_inclusion inclusion map eventually range_inclusion continuous_eval isEmbedding_coe_of_principal"
namespace BorelMeasurable
p2m_open "RestrictedProduct"

variable {ι : Type*} {R : ι → Type*} {A : (i : ι) → Set (R i)}
  [∀ i, TopologicalSpace (R i)]

def piece (T : Finset ι) : Set (Πʳ i, [R i, A i]) := {y | ∀ i, i ∉ T → y i ∈ A i}

theorem le_principal_compl (T : Finset ι) :
    (cofinite : Filter ι) ≤ 𝓟 ((↑T : Set ι)ᶜ) :=
  le_principal_iff.mpr T.finite_toSet.compl_mem_cofinite

theorem piece_eq_range (T : Finset ι) :
    piece (R := R) (A := A) T = Set.range (inclusion R A (le_principal_compl T)) := by
  rw [range_inclusion]
  ext y
  simp only [piece, Set.mem_setOf_eq, eventually_principal, Set.mem_compl_iff, Finset.mem_coe]

theorem iUnion_piece : (⋃ T : Finset ι, piece (R := R) (A := A) T) = Set.univ := by
  refine Set.eq_univ_of_forall fun y => ?_
  have hy : ({i | y i ∈ A i}ᶜ).Finite := by
    have := y.eventually
    rwa [eventually_cofinite] at this
  refine Set.mem_iUnion.mpr ⟨hy.toFinset, fun i hi => ?_⟩
  by_contra h
  exact hi (hy.mem_toFinset.mpr h)

theorem exists_isOpen_inter_piece_eq {W : Set (Πʳ i, [R i, A i])} (hW : IsOpen W)
    (T : Finset ι) :
    ∃ V : Set (Π i, R i), IsOpen V ∧
      W ∩ piece T = {y | y ∈ piece T ∧ (⇑y : Π i, R i) ∈ V} := by
  have hS := le_principal_compl (ι := ι) T

  have hV : IsOpen (inclusion R A hS ⁻¹' W) := hW.preimage (continuous_inclusion hS)
  obtain ⟨V, hVo, hVeq⟩ :=
    (isEmbedding_coe_of_principal (R := R) (A := A) (S := ((↑T : Set ι)ᶜ))).isInducing.isOpen_iff.mp
      hV
  refine ⟨V, hVo, ?_⟩
  ext y
  constructor
  · rintro ⟨hyW, hyP⟩
    refine ⟨hyP, ?_⟩
    have hy' : y ∈ Set.range (inclusion R A hS) := by rw [← piece_eq_range]; exact hyP
    obtain ⟨z, rfl⟩ := hy'
    have hz : z ∈ inclusion R A hS ⁻¹' W := hyW
    rw [← hVeq] at hz
    exact hz
  · rintro ⟨hyP, hyV⟩
    refine ⟨?_, hyP⟩
    have hy' : y ∈ Set.range (inclusion R A hS) := by rw [← piece_eq_range]; exact hyP
    obtain ⟨z, rfl⟩ := hy'
    have hz : z ∈ ((↑) : Πʳ i, [R i, A i]_[𝓟 ((↑T : Set ι)ᶜ)] → Π i, R i) ⁻¹' V := hyV
    rw [hVeq] at hz
    exact hz

variable [Countable ι] [∀ i, SecondCountableTopology (R i)]
  [∀ i, MeasurableSpace (R i)] [∀ i, BorelSpace (R i)]
  [MeasurableSpace (Πʳ i, [R i, A i])] [BorelSpace (Πʳ i, [R i, A i])]

theorem measurable_apply (i : ι) : Measurable fun y : Πʳ i, [R i, A i] => y i :=
  (continuous_eval i).measurable

theorem main (hA : ∀ i, MeasurableSet (A i)) {X : Type*} [MeasurableSpace X]
    {f : X → Πʳ i, [R i, A i]} (hf : ∀ i, Measurable fun x => f x i) : Measurable f := by
  have hcoe : Measurable fun x => ((⇑(f x)) : Π i, R i) := measurable_pi_iff.mpr hf
  refine measurable_of_isOpen fun W hW => ?_
  have hWeq : W = ⋃ T : Finset ι, W ∩ piece T := by
    rw [← Set.inter_iUnion, iUnion_piece, Set.inter_univ]
  rw [hWeq, Set.preimage_iUnion]
  refine MeasurableSet.iUnion fun T => ?_
  obtain ⟨V, hVo, hVeq⟩ := exists_isOpen_inter_piece_eq hW T
  rw [hVeq]
  have h1 : MeasurableSet {x : X | f x ∈ piece (R := R) (A := A) T} := by
    have : {x : X | f x ∈ piece (R := R) (A := A) T} = ⋂ i, {x | i ∉ T → f x i ∈ A i} := by
      ext x; simp [piece]
    rw [this]
    refine MeasurableSet.iInter fun i => ?_
    by_cases hi : i ∈ T
    · have : {x : X | i ∉ T → f x i ∈ A i} = Set.univ := by
        ext x; simp [hi]
      rw [this]; exact MeasurableSet.univ
    · have : {x : X | i ∉ T → f x i ∈ A i} = (fun x => f x i) ⁻¹' A i := by
        ext x; simp [hi]
      rw [this]; exact hf i (hA i)
  have h2 : MeasurableSet ((fun x => ((⇑(f x)) : Π i, R i)) ⁻¹' V) := hcoe hVo.measurableSet
  exact h1.inter h2

end RestrictedProduct.BorelMeasurable

open RestrictedProduct.BorelMeasurable in
theorem solution
    {ι : Type*} [Countable ι] {R : ι → Type*}
    [∀ i, TopologicalSpace (R i)] [∀ i, SecondCountableTopology (R i)]
    [∀ i, MeasurableSpace (R i)] [∀ i, BorelSpace (R i)]
    {A : (i : ι) → Set (R i)} (hA : ∀ i, MeasurableSet (A i))
    [MeasurableSpace (Πʳ i, [R i, A i])] [BorelSpace (Πʳ i, [R i, A i])]
    {X : Type*} [MeasurableSpace X] (f : X → Πʳ i, [R i, A i]) :
    Measurable f ↔ ∀ i, Measurable fun x => f x i :=
  ⟨fun hf i => (measurable_apply i).comp hf, fun hf => main hA hf⟩

end S_RestrictedProduct_measurable_iff_forall_measurable_apply
end P2MW

-- merged from Theorems/Thm_RestrictedProduct_measurable_iff_forall_measurable_apply.lean
section
set_option autoImplicit false

open MeasureTheory
open scoped RestrictedProduct

theorem RestrictedProduct.measurable_iff_forall_measurable_apply
    {ι : Type*} [Countable ι] {R : ι → Type*}
    [∀ i, TopologicalSpace (R i)] [∀ i, SecondCountableTopology (R i)]
    [∀ i, MeasurableSpace (R i)] [∀ i, BorelSpace (R i)]
    {A : (i : ι) → Set (R i)} (hA : ∀ i, MeasurableSet (A i))
    [MeasurableSpace (Πʳ i, [R i, A i])] [BorelSpace (Πʳ i, [R i, A i])]
    {X : Type*} [MeasurableSpace X] (f : X → Πʳ i, [R i, A i]) :
    Measurable f ↔ ∀ i, Measurable fun x => f x i := by p2m_exact_reverting @_root_.P2MW.S_RestrictedProduct_measurable_iff_forall_measurable_apply.solution

end
