import Definitions.Def_AutomorphicForm_LocalOrbitalBase
import Mathlib.Algebra.AffineMonoid.Basic
import Mathlib.Algebra.Azumaya.Basic
import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Scheme
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.CStarAlgebra.Module.Constructions
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Field.Instances
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Action.Concrete
import Mathlib.CategoryTheory.Countable
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Computability.Primrec.Basic
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.FinEnum
import Mathlib.Data.Int.Star
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.FieldTheory.PurelyInseparable.Exponent
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LocalField.Basic
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.NumberField.CMField
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.Grade
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.Ideal.Quotient.HasFiniteQuotients
import Mathlib.RingTheory.LaurentSeries
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.TotallySplit
import Mathlib.RingTheory.WittVector.Isocrystal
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
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Nonarchimedean.TotallyDisconnected
import Mathlib.Topology.Category.Compactum
import Mathlib.Topology.Connected.Separation
import Mathlib.Topology.EMetricSpace.Paracompact
import Mathlib.Topology.ExtremallyDisconnected
import Mathlib.Topology.MetricSpace.Ultra.TotallySeparated
import Mathlib.Topology.Order.Priestley
import Mathlib.Topology.Order.ScottTopology
import Mathlib.Topology.Separation.AlexandrovDiscrete
import Mathlib.Topology.Separation.Lemmas
import Mathlib.Topology.Separation.LinearUpperLowerSetTopology
import Mathlib.Topology.UniformSpace.Uniformizable
import Lean.Meta.Inductive
import Mathlib.Algebra.Azumaya.Defs
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
import Mathlib.Algebra.Central.End
import Mathlib.Algebra.Central.TensorProduct
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.PEmptyInstances
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.AlgebraicGeometry.Spec
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.Module.Defs
import Mathlib.Analysis.CStarAlgebra.Module.Synonym
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Field.Dense
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Monad.Types
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Monoidal.Skeleton
import Mathlib.CategoryTheory.Preadditive.SingleObj
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Combinatorics.SimpleGraph.Walk.Counting
import Mathlib.Computability.Encoding
import Mathlib.Computability.TuringMachine.StackTuringMachine
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Matrix.DMatrix
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.LinearAlgebra.LinearDisjoint
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.Cyclotomic.Embeddings
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.NumberField.Units.Regulator
import Mathlib.NumberTheory.Padics.PadicNumbers
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Binomial
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Etale.Field
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Flat.Rank
import Mathlib.RingTheory.HahnSeries.PowerSeries
import Mathlib.RingTheory.HahnSeries.Summable
import Mathlib.RingTheory.Ideal.AssociatedPrime.Finiteness
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.PowerSeries.Inverse
import Mathlib.RingTheory.PowerSeries.Trunc
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.Smooth.Flat
import Mathlib.RingTheory.UniqueFactorizationDomain.ClassGroup
import Mathlib.RingTheory.Valuation.DiscreteValuativeRel
import Mathlib.RingTheory.WittVector.FrobeniusFractionField
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.LinearMapCompletion
import Mathlib.Topology.Algebra.Module.Compact
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Compactness.Paracompact
import Mathlib.Topology.MetricSpace.Bilipschitz
import Mathlib.Topology.Order.UpperLowerSetTopology
import Mathlib.Topology.Separation.CompletelyRegular
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util
namespace P2MW.S_AutomorphicForm_exists_nhds_forall_exists_pow_eq_of_isRegularSemisimple

set_option autoImplicit false

open MeasureTheory NumberField
open IsDedekindDomain
open scoped Topology

noncomputable section

namespace AutomorphicForm
p2m_export "AutomorphicForm" "localCentralizer IsRegularSemisimple"
p2m_open "AutomorphicForm"

namespace Roots

section Core

variable {𝕜 : Type*} [NontriviallyNormedField 𝕜] {𝔸 : Type*} [NormedRing 𝔸] [NormedAlgebra 𝕜 𝔸] [CompleteSpace 𝔸]

open scoped RightActions in

theorem exists_localInverse_pow (n : ℕ) (hn : (n : 𝕜) ≠ 0) :
    ∃ G : 𝔸 → 𝔸, G 1 = 1 ∧ ContinuousAt G 1 ∧ (∀ᶠ y in 𝓝 (1 : 𝔸), G y ^ n = y) ∧
      ∃ S : Set 𝔸, (1 : 𝔸) ∈ S ∧ IsOpen S ∧ Set.InjOn (fun x : 𝔸 => x ^ n) S := by

  obtain ⟨e, he⟩ : ∃ e : 𝔸 ≃L[𝕜] 𝔸, (e : 𝔸 →L[𝕜] 𝔸) = (n : 𝕜) • ContinuousLinearMap.id 𝕜 𝔸 :=
    ⟨ContinuousLinearEquiv.equivOfInverse ((n : 𝕜) • ContinuousLinearMap.id 𝕜 𝔸)
      ((n : 𝕜)⁻¹ • ContinuousLinearMap.id 𝕜 𝔸)
      (fun x => by simp [smul_smul, mul_inv_cancel₀ hn])
      (fun x => by simp [smul_smul, inv_mul_cancel₀ hn]), rfl⟩
  have hp : HasStrictFDerivAt (fun x : 𝔸 => x ^ n) (e : 𝔸 →L[𝕜] 𝔸) 1 := by
    have h := hasStrictFDerivAt_pow' (𝕜 := 𝕜) n (x := (1 : 𝔸))
    have hderiv : (∑ i ∈ Finset.range n, (1 : 𝔸) ^ (n.pred - i) •> ContinuousLinearMap.id 𝕜 𝔸 <• (1 : 𝔸) ^ i) =
        (e : 𝔸 →L[𝕜] 𝔸) := by
      rw [he]
      ext x
      simp [Finset.sum_const, Finset.card_range, Nat.cast_smul_eq_nsmul]
    rw [hderiv] at h
    exact h
  refine ⟨HasStrictFDerivAt.localInverse _ e 1 hp, ?_, ?_, ?_,
    (HasStrictFDerivAt.toOpenPartialHomeomorph _ hp).source, HasStrictFDerivAt.mem_toOpenPartialHomeomorph_source hp,
    (HasStrictFDerivAt.toOpenPartialHomeomorph _ hp).open_source, ?_⟩
  · have h := HasStrictFDerivAt.localInverse_apply_image hp
    rwa [one_pow] at h
  · have h := HasStrictFDerivAt.localInverse_continuousAt hp
    rwa [one_pow] at h
  · have h := HasStrictFDerivAt.eventually_right_inverse hp
    rwa [one_pow] at h
  · have h := (HasStrictFDerivAt.toOpenPartialHomeomorph _ hp).injOn
    rwa [HasStrictFDerivAt.toOpenPartialHomeomorph_coe] at h

theorem exists_nhds_forall_commute_exists_pow_eq (n : ℕ) (hn : (n : 𝕜) ≠ 0) (g : 𝔸ˣ) :
    ∀ V' ∈ 𝓝 (1 : 𝔸ˣ), ∃ W ∈ 𝓝 (1 : 𝔸ˣ), ∀ a ∈ W, Commute (a : 𝔸) g →
      ∃ β : 𝔸ˣ, β ∈ V' ∧ Commute (β : 𝔸) g ∧ β ^ n = a := by
  intro V' hV'
  have hn0 : n ≠ 0 := by
    rintro rfl
    exact hn Nat.cast_zero
  obtain ⟨G, hG1, hGc, hright, S, hS1, hSo, hinj⟩ := exists_localInverse_pow (𝕜 := 𝕜) (𝔸 := 𝔸) n hn

  have hval : Filter.Tendsto (fun a : 𝔸ˣ => (a : 𝔸)) (𝓝 1) (𝓝 1) := by
    simpa using (Units.continuous_val (M := 𝔸)).tendsto (1 : 𝔸ˣ)
  have hinv : Filter.Tendsto (fun a : 𝔸ˣ => ((a⁻¹ : 𝔸ˣ) : 𝔸)) (𝓝 1) (𝓝 1) := by
    simpa using (Units.continuous_coe_inv (M := 𝔸)).tendsto (1 : 𝔸ˣ)
  have hGa : Filter.Tendsto (fun a : 𝔸ˣ => G (a : 𝔸)) (𝓝 1) (𝓝 1) := by
    have h := hGc.tendsto.comp hval
    rwa [hG1] at h
  have hB : Filter.Tendsto (fun a : 𝔸ˣ => (G (a : 𝔸), MulOpposite.op (G (a : 𝔸) ^ (n - 1) * ((a⁻¹ : 𝔸ˣ) : 𝔸))))
      (𝓝 1) (𝓝 (Units.embedProduct 𝔸 1)) := by
    rw [Units.embedProduct_apply, Units.val_one, inv_one, Units.val_one, MulOpposite.op_one]
    refine hGa.prodMk_nhds ?_
    have h := ((hGa.pow (n - 1)).mul hinv)
    rw [one_pow, one_mul] at h
    have h2 := (MulOpposite.continuous_op (M := 𝔸)).tendsto (1 : 𝔸)
    rw [MulOpposite.op_one] at h2
    exact h2.comp h

  rw [Units.isInducing_embedProduct.nhds_eq_comap, Filter.mem_comap] at hV'
  obtain ⟨O, hO, hOV⟩ := hV'

  have hW1 : {a : 𝔸ˣ | (G (a : 𝔸), MulOpposite.op (G (a : 𝔸) ^ (n - 1) * ((a⁻¹ : 𝔸ˣ) : 𝔸))) ∈ O} ∈ 𝓝 (1 : 𝔸ˣ) :=
    hB hO
  have hW2 : {a : 𝔸ˣ | G (a : 𝔸) ^ n = (a : 𝔸)} ∈ 𝓝 (1 : 𝔸ˣ) := hval hright
  have hW3 : {a : 𝔸ˣ | G (a : 𝔸) ∈ S} ∈ 𝓝 (1 : 𝔸ˣ) := hGa (hSo.mem_nhds hS1)
  have hW4 : {a : 𝔸ˣ | (g : 𝔸) * G (a : 𝔸) * ((g⁻¹ : 𝔸ˣ) : 𝔸) ∈ S} ∈ 𝓝 (1 : 𝔸ˣ) := by
    have hc : Continuous fun x : 𝔸 => (g : 𝔸) * x * ((g⁻¹ : 𝔸ˣ) : 𝔸) := by fun_prop
    have h1 : (fun x : 𝔸 => (g : 𝔸) * x * ((g⁻¹ : 𝔸ˣ) : 𝔸)) ⁻¹' S ∈ 𝓝 (1 : 𝔸) := by
      refine hc.continuousAt.preimage_mem_nhds ?_
      rw [mul_one, Units.mul_inv]
      exact hSo.mem_nhds hS1
    exact hGa h1
  refine ⟨_, Filter.inter_mem (Filter.inter_mem hW1 hW2) (Filter.inter_mem hW3 hW4), ?_⟩
  rintro a ⟨⟨ha1, ha2⟩, ha3, ha4⟩ hag
  simp only [Set.mem_setOf_eq] at ha1 ha2 ha3 ha4

  obtain ⟨B₀, hB₀⟩ : ∃ B₀ : 𝔸, B₀ = G (a : 𝔸) := ⟨_, rfl⟩
  rw [← hB₀] at ha1 ha2 ha3 ha4
  have hpow : B₀ ^ n = (a : 𝔸) := ha2

  have hconj : (fun x : 𝔸 => x ^ n) ((g : 𝔸) * B₀ * ((g⁻¹ : 𝔸ˣ) : 𝔸)) = (a : 𝔸) := by
    show ((g : 𝔸) * B₀ * ((g⁻¹ : 𝔸ˣ) : 𝔸)) ^ n = (a : 𝔸)
    rw [Units.conj_pow, hpow, ← hag.eq, Units.mul_inv_cancel_right]
  have hcomm : Commute B₀ (g : 𝔸) := by
    have h : B₀ = (g : 𝔸) * B₀ * ((g⁻¹ : 𝔸ˣ) : 𝔸) := hinj ha3 ha4 (hpow.trans hconj.symm)
    have h2 : B₀ * (g : 𝔸) = (g : 𝔸) * B₀ := by
      conv_lhs => rw [h]
      rw [Units.inv_mul_cancel_right]
    exact h2

  have hcomma : Commute B₀ ((a⁻¹ : 𝔸ˣ) : 𝔸) := by
    have h : Commute B₀ (a : 𝔸) := by
      rw [← hpow]
      exact Commute.pow_right (Commute.refl B₀) n
    exact h.units_inv_right
  have hsucc : n - 1 + 1 = n := Nat.sub_add_cancel (Nat.one_le_iff_ne_zero.2 hn0)

  let β : 𝔸ˣ := ⟨B₀, B₀ ^ (n - 1) * ((a⁻¹ : 𝔸ˣ) : 𝔸), by
      rw [← mul_assoc, ← pow_succ', hsucc, hpow, Units.mul_inv], by
      rw [mul_assoc, hcomma.symm.eq, ← mul_assoc, ← pow_succ, hsucc, hpow, Units.mul_inv]⟩
  refine ⟨β, ?_, hcomm, ?_⟩
  · apply hOV
    show Units.embedProduct 𝔸 β ∈ O
    exact ha1
  · exact Units.ext (by rw [Units.val_pow_eq_pow_val]; exact hpow)

end Core

section Commutant

variable {R : Type*} [CommRing R]

theorem exists_eq_smul_one_add_smul_of_commute (g m : Matrix (Fin 2) (Fin 2) R)
    (hg : IsUnit (g.trace ^ 2 - 4 * g.det)) (hm : m * g = g * m) :
    ∃ x y : R, m = x • (1 : Matrix (Fin 2) (Fin 2) R) + y • g := by
  obtain ⟨u, hu⟩ := hg
  have hinv : (↑u⁻¹ : R) * ((g 0 0 + g 1 1) ^ 2 - 4 * (g 0 0 * g 1 1 - g 0 1 * g 1 0)) = 1 := by
    have h := u.inv_mul
    rwa [hu, Matrix.trace_fin_two, Matrix.det_fin_two] at h
  have h00 := congrFun (congrFun hm 0) 0
  have h01 := congrFun (congrFun hm 0) 1
  have h10 := congrFun (congrFun hm 1) 0
  simp only [Matrix.mul_apply, Fin.sum_univ_two] at h00 h01 h10
  refine ⟨m 0 0 - (↑u⁻¹ : R) * ((g 0 0 - g 1 1) * (m 0 0 - m 1 1) + 2 * (g 0 1 * m 1 0 + g 1 0 * m 0 1)) * g 0 0,
    (↑u⁻¹ : R) * ((g 0 0 - g 1 1) * (m 0 0 - m 1 1) + 2 * (g 0 1 * m 1 0 + g 1 0 * m 0 1)), ?_⟩
  ext i j
  fin_cases i <;> fin_cases j <;> simp only [Matrix.add_apply, Matrix.smul_apply, Matrix.one_apply, smul_eq_mul,
    Fin.zero_eta, Fin.mk_one, Fin.isValue, if_true, if_false, mul_one, mul_zero, zero_add, one_ne_zero,
    zero_ne_one]
  · ring
  · linear_combination (-(m 0 1)) * hinv + (-((↑u⁻¹ : R) * (g 0 0 - g 1 1))) * h01 + (2 * (↑u⁻¹ : R) * g 0 1) * h00
  · linear_combination (-(m 1 0)) * hinv + ((↑u⁻¹ : R) * (g 0 0 - g 1 1)) * h10 + (-(2 * (↑u⁻¹ : R) * g 1 0)) * h00
  · linear_combination (m 0 0 - m 1 1) * hinv + (2 * (↑u⁻¹ : R) * g 0 1) * h10 + (-(2 * (↑u⁻¹ : R) * g 1 0)) * h01

end Commutant

section Local

variable (K : Type) [Field K] [NumberField K] (v : HeightOneSpectrum (𝓞 K))

theorem exists_norm_ne_one : ∃ x : v.adicCompletion K, x ≠ 0 ∧ ‖x‖ ≠ 1 := by
  obtain ⟨π, hπ⟩ := HeightOneSpectrum.valuation_exists_uniformizer K v
  obtain ⟨d, hvd⟩ : ∃ d : v.adicCompletion K, Valued.v d = WithZero.exp (-1 : ℤ) :=
    ⟨_, (HeightOneSpectrum.valuedAdicCompletion_eq_valuation' v π).trans hπ⟩
  refine ⟨d, fun h => ?_, ne_of_lt ?_⟩
  · rw [h, map_zero] at hvd
    exact WithZero.exp_ne_zero hvd.symm
  · rw [Valued.toNormedField.norm_lt_one_iff, hvd, ← WithZero.exp_zero, WithZero.exp_lt_exp]
    norm_num

theorem scalar_mul_comm (c : (v.adicCompletion K)ˣ) (g : GL (Fin 2) (v.adicCompletion K)) :
    Matrix.GeneralLinearGroup.scalar (Fin 2) c * g = g * Matrix.GeneralLinearGroup.scalar (Fin 2) c := by
  refine Units.ext ?_
  rw [Units.val_mul, Units.val_mul]
  exact (Matrix.scalar_commute (c : v.adicCompletion K) (fun r => Commute.all _ r) _).eq

end Local

end Roots

end AutomorphicForm

end

p2m_open "AutomorphicForm P2MW.S_AutomorphicForm_exists_nhds_forall_exists_pow_eq_of_isRegularSemisimple.AutomorphicForm"

attribute [local instance] Matrix.linftyOpNormedAddCommGroup Matrix.linftyOpNormedSpace
  Matrix.linftyOpNormedRing Matrix.linftyOpNormedAlgebra

theorem solution
    (K : Type) [Field K] [NumberField K] (v : HeightOneSpectrum (𝓞 K))
    (γ₀ : GL (Fin 2) (v.adicCompletion K)) (hγ₀ : AutomorphicForm.IsRegularSemisimple γ₀)
    (c : (v.adicCompletion K)ˣ) (n : ℕ) (hn : 0 < n) :
    ∀ V' ∈ nhds (1 : GL (Fin 2) (v.adicCompletion K)),
      ∃ W ∈ nhds (Matrix.GeneralLinearGroup.scalar (Fin 2) c : GL (Fin 2) (v.adicCompletion K)),
        ∀ γ ∈ W, γ ∈ AutomorphicForm.localCentralizer K v γ₀ →
          ∃ β : GL (Fin 2) (v.adicCompletion K), β ∈ V' ∧
            (β : Matrix (Fin 2) (Fin 2) (v.adicCompletion K)) ∈
              Algebra.adjoin (v.adicCompletion K) {(γ₀ : Matrix (Fin 2) (Fin 2) (v.adicCompletion K))} ∧
            β ^ n = (Matrix.GeneralLinearGroup.scalar (Fin 2) c)⁻¹ * γ := by
  intro V' hV'
  haveI : CharZero (v.adicCompletion K) :=
    (RingHom.charZero_iff (algebraMap K (v.adicCompletion K)).injective).1 inferInstance
  letI : NontriviallyNormedField (v.adicCompletion K) :=
    NontriviallyNormedField.ofNormNeOne (Roots.exists_norm_ne_one K v)
  have hnK : (n : v.adicCompletion K) ≠ 0 := Nat.cast_ne_zero.2 hn.ne'
  obtain ⟨W₁, hW₁, hroot⟩ :=
    @Roots.exists_nhds_forall_commute_exists_pow_eq (v.adicCompletion K) _ (Matrix (Fin 2) (Fin 2) (v.adicCompletion K))
      _ _ (by exact (inferInstance : CompleteSpace (Fin 2 → Fin 2 → v.adicCompletion K))) n hnK γ₀ V' hV'

  have hzc : Commute (Matrix.GeneralLinearGroup.scalar (Fin 2) c) γ₀ := Roots.scalar_mul_comm K v c γ₀
  have hshift : (fun γ : GL (Fin 2) (v.adicCompletion K) => (Matrix.GeneralLinearGroup.scalar (Fin 2) c)⁻¹ * γ) ⁻¹' W₁ ∈
      nhds (Matrix.GeneralLinearGroup.scalar (Fin 2) c : GL (Fin 2) (v.adicCompletion K)) := by
    refine (continuous_const_mul (Matrix.GeneralLinearGroup.scalar (Fin 2) c)⁻¹).continuousAt.preimage_mem_nhds ?_
    rwa [inv_mul_cancel]
  refine ⟨_, hshift, fun γ hγ hγc => ?_⟩

  have hγc' : Commute γ γ₀ := ((Subgroup.mem_centralizer_iff.1 hγc) γ₀ rfl).symm
  have hcommU : Commute ((Matrix.GeneralLinearGroup.scalar (Fin 2) c)⁻¹ * γ) γ₀ := Commute.mul_left hzc.inv_left hγc'
  have hcomm : Commute (((Matrix.GeneralLinearGroup.scalar (Fin 2) c)⁻¹ * γ : GL (Fin 2) (v.adicCompletion K)) :
      Matrix (Fin 2) (Fin 2) (v.adicCompletion K)) (γ₀ : Matrix (Fin 2) (Fin 2) (v.adicCompletion K)) := by
    have h := congrArg Units.val hcommU.eq
    rwa [Units.val_mul, Units.val_mul] at h
  obtain ⟨β, hβV, hβc, hβn⟩ := hroot _ hγ hcomm
  refine ⟨β, hβV, ?_, hβn⟩
  obtain ⟨x, y, hxy⟩ := Roots.exists_eq_smul_one_add_smul_of_commute _ _ hγ₀ hβc.eq
  rw [hxy]
  exact add_mem (Subalgebra.smul_mem _ (Subalgebra.one_mem _) x)
    (Subalgebra.smul_mem _ (Algebra.subset_adjoin (Set.mem_singleton _)) y)
