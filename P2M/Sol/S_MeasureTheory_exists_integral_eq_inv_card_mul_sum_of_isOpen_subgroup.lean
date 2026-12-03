import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp.Completion
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Manifold.ChartedSpace
import Mathlib.GroupTheory.Nilpotent
import Mathlib.MeasureTheory.Measure.Typeclasses.ZeroOne
import Mathlib.ModelTheory.Bundled
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.SuccPred.Tree
import Mathlib.Probability.Kernel.IonescuTulcea.Traj
import Mathlib.RepresentationTheory.Invariants
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.WittVector.IsPoly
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
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Lean.Meta.Inductive
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.Pullbacks
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Group.HomCompletion
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Limits.Constructions.ZeroObjects
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Preadditive.SingleObj
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Matrix.DMatrix
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.Geometry.Manifold.StructureGroupoid
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Commutator.Finite
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Constructions.ProjectiveFamilyContent
import Mathlib.MeasureTheory.Function.FactorsThrough
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.MeasureTheory.OuterMeasure.OfAddContent
import Mathlib.ModelTheory.ElementarySubstructures
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Category.PartOrd
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.Probability.Kernel.CondDistrib
import Mathlib.Probability.Kernel.IonescuTulcea.PartialTraj
import Mathlib.Probability.Kernel.SetIntegral
import Mathlib.RepresentationTheory.FDRep
import Mathlib.RepresentationTheory.Rep.Res
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.IsLocalHomeomorph
import Mathlib.Topology.OpenPartialHomeomorph.Constructions
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_MeasureTheory_exists_integral_eq_inv_card_mul_sum_of_isOpen_subgroup

set_option autoImplicit false

open MeasureTheory
open scoped BigOperators

theorem solution
    {K : Type*} [Group K] [TopologicalSpace K] [IsTopologicalGroup K] [CompactSpace K]
    [MeasurableSpace K] [BorelSpace K] (μ : Measure K) [μ.IsHaarMeasure] [IsProbabilityMeasure μ]
    (H : Subgroup K) (hH : IsOpen (H : Set K)) :
    ∃ (n : ℕ) (r : Fin n → K), H.index = n ∧ 0 < n ∧
      (∀ v : K, ∃ i, (r i)⁻¹ * v ∈ H) ∧
      (∀ i j, (r i)⁻¹ * r j ∈ H → i = j) ∧
      ∀ h : K → ℂ, (∀ v : K, ∀ w ∈ H, h (v * w) = h v) →
        ∫ v, h v ∂μ = (n : ℂ)⁻¹ * ∑ i, h (r i) := by
  classical
  haveI : Finite (K ⧸ H) := Subgroup.quotient_finite_of_isOpen H hH
  haveI : Fintype (K ⧸ H) := Fintype.ofFinite _
  haveI : DiscreteTopology (K ⧸ H) := QuotientGroup.discreteTopology hH
  set n := Fintype.card (K ⧸ H) with hn
  let e : Fin n ≃ K ⧸ H := (Fintype.equivFin _).symm
  let r : Fin n → K := fun i => (e i).out
  have hr : ∀ i, (QuotientGroup.mk (r i) : K ⧸ H) = e i := fun i => QuotientGroup.out_eq' (e i)

  let σ : K → Fin n := fun v => e.symm (QuotientGroup.mk v)
  have hσ : ∀ v, (r (σ v))⁻¹ * v ∈ H := fun v => by
    rw [← QuotientGroup.eq, hr, Equiv.apply_symm_apply]
  have hn0 : 0 < n := Fintype.card_pos
  have hidx : H.index = n := by
    rw [Subgroup.index, Nat.card_eq_fintype_card]
  refine ⟨n, r, hidx, hn0, fun v => ⟨σ v, hσ v⟩, ?_, ?_⟩
  · intro i j hij
    apply e.injective
    rw [← hr, ← hr]
    exact QuotientGroup.eq.mpr hij

  let A : Fin n → Set K := fun i => σ ⁻¹' {i}
  have hσc : Continuous σ :=
    continuous_of_discreteTopology.comp (QuotientGroup.continuous_mk (N := H))
  have hAm : ∀ i, MeasurableSet (A i) := fun i =>
    ((isOpen_discrete ({i} : Set (Fin n))).preimage hσc).measurableSet

  have hA : ∀ i, A i = (fun v => (r i)⁻¹ * v) ⁻¹' (H : Set K) := fun i => by
    ext v
    simp only [A, Set.mem_preimage, Set.mem_singleton_iff, SetLike.mem_coe]
    constructor
    · rintro rfl; exact hσ v
    · intro hv
      apply e.injective
      rw [Equiv.apply_symm_apply, ← hr]
      exact (QuotientGroup.eq.mpr hv).symm
  have hμA : ∀ i, μ (A i) = μ H := fun i => by
    rw [hA]; exact measure_preimage_mul μ (r i)⁻¹ _

  have hsum : ∑ i, μ (A i) = 1 := by
    have hdisj : Pairwise (Function.onFun Disjoint A) := fun i j hij =>
      Set.disjoint_iff.mpr fun v ⟨hi, hj⟩ => hij (hi.symm.trans hj)
    have h1 : μ (⋃ i, A i) = ∑' i, μ (A i) := measure_iUnion hdisj hAm
    rw [tsum_fintype] at h1
    rw [← h1, ← measure_univ (μ := μ)]
    congr 1; ext v; simp [A]
  have hμH : μ (H : Set K) = 1 / (n : ENNReal) := by
    simp only [hμA, Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul] at hsum
    exact (ENNReal.eq_div_iff (by exact_mod_cast hn0.ne') (ENNReal.natCast_ne_top n)).mpr hsum
  have hμrA : ∀ i, μ.real (A i) = (n : ℝ)⁻¹ := fun i => by
    rw [measureReal_def, hμA, hμH, one_div, ENNReal.toReal_inv, ENNReal.toReal_natCast]
  intro h hh

  have hconst : ∀ v, h v = ∑ i, (A i).indicator (fun _ => h (r i)) v := fun v => by
    rw [Finset.sum_eq_single (σ v)]
    · rw [Set.indicator_of_mem (by simp [A])]
      conv_lhs => rw [show v = r (σ v) * ((r (σ v))⁻¹ * v) by group]
      exact hh _ _ (hσ v)
    · intro i _ hi
      exact Set.indicator_of_notMem (by simpa [A] using fun h' => hi h'.symm) _
    · simp
  calc ∫ v, h v ∂μ = ∫ v, ∑ i, (A i).indicator (fun _ => h (r i)) v ∂μ := by
        exact integral_congr_ae (Filter.Eventually.of_forall hconst)
    _ = ∑ i, ∫ v, (A i).indicator (fun _ => h (r i)) v ∂μ :=
        integral_finsetSum _ fun i _ => (integrable_const _).indicator (hAm i)
    _ = ∑ i, (μ.real (A i)) • h (r i) := by
        refine Finset.sum_congr rfl fun i _ => ?_
        exact integral_indicator_const _ (hAm i)
    _ = (n : ℂ)⁻¹ * ∑ i, h (r i) := by
        rw [Finset.mul_sum]
        refine Finset.sum_congr rfl fun i _ => ?_
        rw [hμrA, Complex.real_smul, Complex.ofReal_inv, Complex.ofReal_natCast]

end S_MeasureTheory_exists_integral_eq_inv_card_mul_sum_of_isOpen_subgroup
end P2MW

-- merged from Theorems/Thm_MeasureTheory_exists_integral_eq_inv_card_mul_sum_of_isOpen_subgroup.lean
section
set_option autoImplicit false

open MeasureTheory
open scoped BigOperators

theorem MeasureTheory.exists_integral_eq_inv_card_mul_sum_of_isOpen_subgroup
    {K : Type*} [Group K] [TopologicalSpace K] [IsTopologicalGroup K] [CompactSpace K]
    [MeasurableSpace K] [BorelSpace K] (μ : Measure K) [μ.IsHaarMeasure] [IsProbabilityMeasure μ]
    (H : Subgroup K) (hH : IsOpen (H : Set K)) :
    ∃ (n : ℕ) (r : Fin n → K), H.index = n ∧ 0 < n ∧
      (∀ v : K, ∃ i, (r i)⁻¹ * v ∈ H) ∧
      (∀ i j, (r i)⁻¹ * r j ∈ H → i = j) ∧
      ∀ h : K → ℂ, (∀ v : K, ∀ w ∈ H, h (v * w) = h v) →
        ∫ v, h v ∂μ = (n : ℂ)⁻¹ * ∑ i, h (r i) := by p2m_exact_reverting @_root_.P2MW.S_MeasureTheory_exists_integral_eq_inv_card_mul_sum_of_isOpen_subgroup.solution

end
