import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Scheme
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Countable
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Computability.Primrec.Basic
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Pi.Interval
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LocalField.Basic
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.Grade
import Mathlib.Order.SuccPred.Tree
import Mathlib.Probability.Kernel.IonescuTulcea.Traj
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.Tactic.Linarith.NNRealPreprocessor
import Mathlib.Tactic.Monotonicity.Lemmas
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
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.Spec
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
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
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Constructions.ProjectiveFamilyContent
import Mathlib.MeasureTheory.Function.FactorsThrough
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.MeasureTheory.OuterMeasure.OfAddContent
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.Probability.Kernel.CondDistrib
import Mathlib.Probability.Kernel.IonescuTulcea.PartialTraj
import Mathlib.Probability.Kernel.SetIntegral
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.Valuation.DiscreteValuativeRel
import Mathlib.Topology.Algebra.LinearMapCompletion
import Mathlib.Topology.Algebra.Module.Compact
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Algebra.Valued.LocallyCompact
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Order.ScottTopology
import Mathlib.Topology.Separation.CompletelyRegular
import Mathlib.Topology.Separation.Profinite
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_MeasureTheory_Measure_exists_eq_prod_of_forall_map_add_left

set_option autoImplicit false

open MeasureTheory MeasureTheory.Measure Set
open scoped ENNReal NNReal

namespace FltWs24
namespace InvariantProd

section Slice
variable {G : Type*} [MeasurableSpace G] {Y : Type*} [MeasurableSpace Y]

noncomputable def slice (ρ : Measure (G × Y)) (B : Set Y) : Measure G :=
  (ρ.restrict (univ ×ˢ B)).map Prod.fst

theorem slice_apply (ρ : Measure (G × Y)) (B : Set Y) {E : Set G} (hE : MeasurableSet E) :
    slice ρ B E = ρ (E ×ˢ B) := by
  rw [slice, map_apply measurable_fst hE, restrict_apply (measurable_fst hE)]
  congr 1
  ext ⟨x, y⟩
  simp

end Slice

variable {G : Type*} [AddGroup G] [TopologicalSpace G] [IsTopologicalAddGroup G]
  [LocallyCompactSpace G] [SecondCountableTopology G] [MeasurableSpace G] [BorelSpace G]
variable {Y : Type*} [MeasurableSpace Y]

omit [LocallyCompactSpace G] [SecondCountableTopology G] in

theorem slice_isAddLeftInvariant (ρ : Measure (G × Y)) (B : Set Y) (hB : MeasurableSet B)
    (hinv : ∀ a : G, ρ.map (fun p : G × Y => (a + p.1, p.2)) = ρ) :
    (slice ρ B).IsAddLeftInvariant := by
  refine ⟨fun a => ?_⟩
  ext E hE
  rw [map_apply (measurable_const_add a) hE, slice_apply ρ B hE,
    slice_apply ρ B (measurable_const_add a hE)]
  have hT : Measurable (fun p : G × Y => (a + p.1, p.2)) :=
    (measurable_const_add a).prodMap measurable_id
  have h := congrArg (fun ν : Measure (G × Y) => ν (E ×ˢ B)) (hinv a)
  beta_reduce at h
  rw [map_apply hT (hE.prod hB)] at h

  convert h using 2
  first | rfl | (ext ⟨x, y⟩; simp [Set.mem_prod, Set.mem_preimage])

omit [LocallyCompactSpace G] [SecondCountableTopology G] in

theorem slice_isFiniteMeasureOnCompacts (ρ : Measure (G × Y)) (B : Set Y)
    (hBfin : ∀ K : Set G, IsCompact K → ρ (K ×ˢ B) < ⊤) :
    IsFiniteMeasureOnCompacts (slice ρ B) := by
  refine ⟨fun K hK => ?_⟩
  refine (measure_mono subset_closure).trans_lt ?_
  rw [slice_apply ρ B isClosed_closure.measurableSet]
  exact hBfin (closure K) hK.closure

theorem slice_eq_smul (μ : Measure G) [μ.IsAddHaarMeasure] (ρ : Measure (G × Y))
    (hinv : ∀ a : G, ρ.map (fun p : G × Y => (a + p.1, p.2)) = ρ)
    (K₀ : Set G) (hK₀m : MeasurableSet K₀) (hK₀pos : μ K₀ ≠ 0) (hK₀top : μ K₀ ≠ ⊤)
    (B : Set Y) (hB : MeasurableSet B) (hBfin : ∀ K : Set G, IsCompact K → ρ (K ×ˢ B) < ⊤) :
    slice ρ B = (ρ (K₀ ×ˢ B) / μ K₀) • μ := by
  haveI := slice_isAddLeftInvariant ρ B hB hinv
  haveI := slice_isFiniteMeasureOnCompacts ρ B hBfin
  have huniq := isAddLeftInvariant_eq_smul (slice ρ B) μ
  set c := (slice ρ B).addHaarScalarFactor μ with hc
  have huniq' : slice ρ B = (c : ℝ≥0∞) • μ := by
    rw [huniq]
    exact Measure.ext fun s _ => by simp only [Measure.smul_apply, smul_eq_mul, ENNReal.smul_def]
  have hval : ρ (K₀ ×ˢ B) = c * μ K₀ := by
    have := congrArg (fun ν : Measure G => ν K₀) huniq'
    simp only [Measure.smul_apply, smul_eq_mul] at this
    rwa [slice_apply ρ B hK₀m] at this
  have hc' : (c : ℝ≥0∞) = ρ (K₀ ×ˢ B) / μ K₀ := by
    rw [hval, ENNReal.mul_div_cancel_right hK₀pos hK₀top]
  rw [huniq', hc']

theorem rect_of_admissible (μ : Measure G) [μ.IsAddHaarMeasure] (ρ : Measure (G × Y))
    (hinv : ∀ a : G, ρ.map (fun p : G × Y => (a + p.1, p.2)) = ρ)
    (K₀ : Set G) (hK₀m : MeasurableSet K₀) (hK₀pos : μ K₀ ≠ 0) (hK₀top : μ K₀ ≠ ⊤)
    (B : Set Y) (hB : MeasurableSet B) (hBfin : ∀ K : Set G, IsCompact K → ρ (K ×ˢ B) < ⊤)
    (E : Set G) (hE : MeasurableSet E) :
    ρ (E ×ˢ B) = μ E * (ρ (K₀ ×ˢ B) / μ K₀) := by
  have h := congrArg (fun ν : Measure G => ν E) (slice_eq_smul μ ρ hinv K₀ hK₀m hK₀pos hK₀top B hB hBfin)
  simp only [Measure.smul_apply, smul_eq_mul] at h
  rw [slice_apply ρ B hE] at h
  rw [h, mul_comm]

theorem exists_eq_prod_of_forall_map_add_left (μ : Measure G) [μ.IsAddHaarMeasure]
    (ρ : Measure (G × Y))
    (hinv : ∀ a : G, ρ.map (fun p : G × Y => (a + p.1, p.2)) = ρ)
    (hfin : ∃ B : ℕ → Set Y, (∀ n, MeasurableSet (B n)) ∧ (⋃ n, B n) = univ ∧
      ∀ n (K : Set G), IsCompact K → ρ (K ×ˢ B n) < ⊤) :
    ∃ σ : Measure Y, SigmaFinite σ ∧ ρ = μ.prod σ := by
  classical
  obtain ⟨B, hBm, hBU, hBfin⟩ := hfin

  obtain ⟨K₀, hK₀n, hK₀, hK₀cl⟩ := exists_mem_nhds_isCompact_isClosed (0 : G)
  have hK₀m : MeasurableSet K₀ := hK₀cl.measurableSet
  have hK₀pos : μ K₀ ≠ 0 := (Measure.measure_pos_of_mem_nhds μ hK₀n).ne'
  have hK₀top : μ K₀ ≠ ⊤ := hK₀.measure_lt_top.ne

  set σ : Measure Y := (μ K₀)⁻¹ • (ρ.restrict (K₀ ×ˢ univ)).map Prod.snd with hσ
  have hσapp : ∀ C : Set Y, MeasurableSet C → σ C = ρ (K₀ ×ˢ C) / μ K₀ := by
    intro C hC
    rw [hσ, Measure.smul_apply, map_apply measurable_snd hC, restrict_apply (measurable_snd hC),
      smul_eq_mul, ENNReal.div_eq_inv_mul]
    congr 2
    ext ⟨x, y⟩
    simp [and_comm]

  set D : ℕ → Set Y := disjointed B with hD
  have hDm : ∀ n, MeasurableSet (D n) := MeasurableSet.disjointed hBm
  have hDsub : ∀ n, D n ⊆ B n := fun n => disjointed_le B n
  have hDU : (⋃ n, D n) = univ := by rw [hD, iUnion_disjointed, hBU]
  have hDdisj : Pairwise (Function.onFun Disjoint D) := disjoint_disjointed B

  have hrect : ∀ (E : Set G) (C : Set Y), MeasurableSet E → MeasurableSet C →
      ρ (E ×ˢ C) = μ E * σ C := by
    intro E C hE hC
    have hCn : ∀ n, ρ (E ×ˢ (C ∩ D n)) = μ E * σ (C ∩ D n) := by
      intro n
      have hfinn : ∀ K : Set G, IsCompact K → ρ (K ×ˢ (C ∩ D n)) < ⊤ := fun K hK =>
        lt_of_le_of_lt (measure_mono (prod_mono le_rfl (inter_subset_right.trans (hDsub n))))
          (hBfin n K hK)
      rw [rect_of_admissible μ ρ hinv K₀ hK₀m hK₀pos hK₀top (C ∩ D n) (hC.inter (hDm n)) hfinn E hE,
        hσapp _ (hC.inter (hDm n))]
    have hCU : C = ⋃ n, C ∩ D n := by rw [← inter_iUnion, hDU, inter_univ]
    have hdisj2 : Pairwise (Function.onFun Disjoint fun n => C ∩ D n) := fun i j hij =>
      (hDdisj hij).mono inter_subset_right inter_subset_right
    have hdisj1 : Pairwise (Function.onFun Disjoint fun n => E ×ˢ (C ∩ D n)) := fun i j hij =>
      Set.disjoint_prod.mpr (Or.inr (hdisj2 hij))
    have hEC : E ×ˢ C = ⋃ n, E ×ˢ (C ∩ D n) := by
      conv_lhs => rw [hCU]
      rw [prod_iUnion]
    have hσC : σ C = ∑' n, σ (C ∩ D n) := by
      conv_lhs => rw [hCU]
      exact measure_iUnion hdisj2 (fun n => hC.inter (hDm n))
    rw [hEC, measure_iUnion hdisj1 (fun n => hE.prod (hC.inter (hDm n))), hσC, ← ENNReal.tsum_mul_left]
    exact tsum_congr hCn

  have hσfin : SigmaFinite σ := by
    refine ⟨⟨{ set := B, set_mem := fun _ => trivial, finite := fun n => ?_, spanning := hBU }⟩⟩
    rw [hσapp _ (hBm n)]
    exact ENNReal.div_lt_top (hBfin n K₀ hK₀).ne hK₀pos
  haveI := hσfin
  exact ⟨σ, hσfin, (Measure.prod_eq hrect).symm⟩

end FltWs24.InvariantProd

theorem solution
    {G : Type*} [AddGroup G] [TopologicalSpace G] [IsTopologicalAddGroup G]
    [LocallyCompactSpace G] [SecondCountableTopology G] [MeasurableSpace G] [BorelSpace G]
    (μ : MeasureTheory.Measure G) [μ.IsAddHaarMeasure]
    {Y : Type*} [MeasurableSpace Y] (ρ : MeasureTheory.Measure (G × Y))
    (hinv : ∀ a : G, ρ.map (fun p : G × Y => (a + p.1, p.2)) = ρ)
    (hfin : ∃ B : ℕ → Set Y, (∀ n, MeasurableSet (B n)) ∧ (⋃ n, B n) = Set.univ ∧
      ∀ n (K : Set G), IsCompact K → ρ (K ×ˢ B n) < ⊤) :
    ∃ σ : MeasureTheory.Measure Y, MeasureTheory.SigmaFinite σ ∧ ρ = μ.prod σ :=
  FltWs24.InvariantProd.exists_eq_prod_of_forall_map_add_left μ ρ hinv hfin

end S_MeasureTheory_Measure_exists_eq_prod_of_forall_map_add_left
end P2MW

-- merged from Theorems/Thm_MeasureTheory_Measure_exists_eq_prod_of_forall_map_add_left.lean
section
open MeasureTheory
theorem MeasureTheory.Measure.exists_eq_prod_of_forall_map_add_left
    {G : Type*} [AddGroup G] [TopologicalSpace G] [IsTopologicalAddGroup G]
    [LocallyCompactSpace G] [SecondCountableTopology G] [MeasurableSpace G] [BorelSpace G]
    (μ : MeasureTheory.Measure G) [μ.IsAddHaarMeasure]
    {Y : Type*} [MeasurableSpace Y] (ρ : MeasureTheory.Measure (G × Y))
    (hinv : ∀ a : G, ρ.map (fun p : G × Y => (a + p.1, p.2)) = ρ)
    (hfin : ∃ B : ℕ → Set Y, (∀ n, MeasurableSet (B n)) ∧ (⋃ n, B n) = Set.univ ∧
      ∀ n (K : Set G), IsCompact K → ρ (K ×ˢ B n) < ⊤) :
    ∃ σ : MeasureTheory.Measure Y, MeasureTheory.SigmaFinite σ ∧ ρ = μ.prod σ := by p2m_exact_reverting @_root_.P2MW.S_MeasureTheory_Measure_exists_eq_prod_of_forall_map_add_left.solution

end
