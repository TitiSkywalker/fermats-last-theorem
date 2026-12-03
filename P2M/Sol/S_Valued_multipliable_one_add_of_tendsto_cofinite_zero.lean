import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Quandle
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.Subring.Order
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.Algebra.Ring.WithZero
import Mathlib.AlgebraicGeometry.Scheme
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Limits.Sifted
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.FinEnum
import Mathlib.Data.Finset.Functor
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.GroupTheory.SpecificGroups.ZGroup
import Mathlib.ModelTheory.Order
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.Category.Semilat
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.WittVector.IsPoly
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
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Order.ArchimedeanDiscrete
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Category.Compactum
import Mathlib.Topology.Category.UniformSpace
import Lean.Meta.Inductive
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.AlgebraicGeometry.Spec
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Category.Bipointed
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Limits.IsConnected
import Mathlib.CategoryTheory.Limits.Preserves.Bifunctor
import Mathlib.CategoryTheory.Monad.Types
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
import Mathlib.Computability.TuringMachine.StackTuringMachine
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Multiset.Functor
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.Abelianization.Finite
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.GroupTheory.SchurZassenhaus
import Mathlib.GroupTheory.SemidirectProduct
import Mathlib.Lean.Elab.Tactic.Basic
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
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Category.Profinite.Basic
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Valued_multipliable_one_add_of_tendsto_cofinite_zero

set_option autoImplicit false

open Filter Topology

namespace ValuedProdAux

variable {K : Type*} [Field K] {Γ₀ : Type*} [LinearOrderedCommGroupWithZero Γ₀] [hv : Valued K Γ₀]

private theorem valuation_prod_one_add_sub_one_lt {Γ : Type*} [LinearOrderedCommGroupWithZero Γ] (w : Valuation K Γ)
    {ι : Type*} [DecidableEq ι] (f : ι → K) (u : Finset ι) {g : Γ} (hg : 0 < g)
    (h1 : ∀ i ∈ u, w (f i) < 1) (hgu : ∀ i ∈ u, w (f i) < g) :
    w (∏ i ∈ u, (1 + f i) - 1) < g := by
  induction u using Finset.induction_on with
  | empty => simpa using hg
  | insert j u hj ih =>
    have e : ∏ i ∈ insert j u, (1 + f i) - 1 = (1 + f j) * (∏ i ∈ u, (1 + f i) - 1) + f j := by
      rw [Finset.prod_insert hj]; ring
    rw [e]
    refine w.map_add_lt ?_ (hgu j (Finset.mem_insert_self j u))
    rw [Valuation.map_mul, w.map_one_add_of_lt (h1 j (Finset.mem_insert_self j u)), one_mul]
    exact ih (fun i hi => h1 i (Finset.mem_insert_of_mem hi)) (fun i hi => hgu i (Finset.mem_insert_of_mem hi))

private theorem valuation_prod_one_add_le {Γ : Type*} [LinearOrderedCommGroupWithZero Γ] (w : Valuation K Γ)
    {ι : Type*} [DecidableEq ι] (f : ι → K) (S₀ : Finset ι) (hS₀ : ∀ i, i ∉ S₀ → w (f i) < 1) (s : Finset ι) :
    w (∏ i ∈ s, (1 + f i)) ≤ ∏ i ∈ S₀, max 1 (w (1 + f i)) := by
  rw [map_prod]
  calc ∏ i ∈ s, w (1 + f i) ≤ ∏ i ∈ s, (if i ∈ S₀ then max 1 (w (1 + f i)) else 1) := by
        refine Finset.prod_le_prod' fun i hi => ?_
        split_ifs with h
        · exact le_max_right _ _
        · rw [w.map_one_add_of_lt (hS₀ i h)]
    _ = ∏ i ∈ s.filter (· ∈ S₀), max 1 (w (1 + f i)) := by
        rw [Finset.prod_ite, Finset.prod_const_one, mul_one]
    _ ≤ ∏ i ∈ S₀, max 1 (w (1 + f i)) := by
        refine Finset.prod_le_prod_of_subset_of_one_le' (fun i hi => (Finset.mem_filter.mp hi).2) ?_
        intro i _ _
        exact le_max_left _ _

theorem multipliable_aux [CompleteSpace K] {ι : Type*} (f : ι → K)
    (hf : Tendsto f cofinite (𝓝 0)) : Multipliable (fun i => 1 + f i) := by
  classical
  set w : Valuation K (MonoidWithZeroHom.ValueGroup₀ (MonoidWithZeroHom.ofClass hv.v)) := (hv.v).restrict with hw

  have hC : CauchySeq (fun s : Finset ι => ∏ i ∈ s, (1 + f i)) := by
    rw [(Valued.hasBasis_uniformity K Γ₀).cauchySeq_iff]
    intro γ _

    have h1mem : {x : K | w x < 1} ∈ 𝓝 (0 : K) :=
      (Valued.hasBasis_nhds_zero K Γ₀).mem_of_mem (i := 1) trivial
    have hS₀fin : (f ⁻¹' {x : K | w x < 1})ᶜ.Finite := by
      have := hf h1mem
      rwa [mem_map, mem_cofinite] at this
    set S₀ : Finset ι := hS₀fin.toFinset with hS₀
    have hS₀' : ∀ i, i ∉ S₀ → w (f i) < 1 := by
      intro i hi
      by_contra h
      exact hi (hS₀fin.mem_toFinset.mpr h)
    set M := ∏ i ∈ S₀, max 1 (w (1 + f i)) with hM
    have hM1 : 1 ≤ M := Finset.one_le_prod' fun i _ => le_max_left _ _
    have hM0 : M ≠ 0 := ne_of_gt (lt_of_lt_of_le zero_lt_one hM1)
    set δ := γ * (Units.mk0 M hM0)⁻¹ with hδ
    have hδmem : {x : K | w x < δ.1} ∈ 𝓝 (0 : K) :=
      (Valued.hasBasis_nhds_zero K Γ₀).mem_of_mem (i := δ) trivial
    have hTfin : (f ⁻¹' {x : K | w x < δ.1})ᶜ.Finite := by
      have := hf hδmem
      rwa [mem_map, mem_cofinite] at this
    set N : Finset ι := S₀ ∪ hTfin.toFinset with hN
    have hoff : ∀ i, i ∉ N → w (f i) < 1 ∧ w (f i) < δ.1 := by
      intro i hi
      rw [hN, Finset.mem_union, not_or] at hi
      refine ⟨hS₀' i hi.1, ?_⟩
      by_contra h
      exact hi.2 (hTfin.mem_toFinset.mpr h)

    have hdist : ∀ m : Finset ι, N ≤ m → w (∏ i ∈ m, (1 + f i) - ∏ i ∈ N, (1 + f i)) < γ.1 := by
      intro m hm
      have e : ∏ i ∈ m, (1 + f i) - ∏ i ∈ N, (1 + f i) =
          (∏ i ∈ N, (1 + f i)) * (∏ i ∈ m \ N, (1 + f i) - 1) := by
        rw [mul_sub, mul_one, mul_comm, Finset.prod_sdiff hm]
      rw [e, Valuation.map_mul]
      have hA : w (∏ i ∈ N, (1 + f i)) ≤ M := valuation_prod_one_add_le w f S₀ hS₀' N
      have hB : w (∏ i ∈ m \ N, (1 + f i) - 1) < δ.1 :=
        valuation_prod_one_add_sub_one_lt w f (m \ N) δ.zero_lt
          (fun i hi => (hoff i (Finset.mem_sdiff.mp hi).2).1) (fun i hi => (hoff i (Finset.mem_sdiff.mp hi).2).2)
      calc w (∏ i ∈ N, (1 + f i)) * w (∏ i ∈ m \ N, (1 + f i) - 1)
          ≤ M * w (∏ i ∈ m \ N, (1 + f i) - 1) := by gcongr
        _ < M * δ.1 := mul_lt_mul_of_pos_left hB (lt_of_lt_of_le zero_lt_one hM1)
        _ = γ.1 := by rw [hδ, Units.val_mul, Units.val_inv_eq_inv_val, Units.val_mk0, mul_comm (γ.1), mul_inv_cancel_left₀ hM0]
    refine ⟨N, fun m hm n hn => ?_⟩
    show w ((∏ i ∈ n, (1 + f i)) - ∏ i ∈ m, (1 + f i)) < γ.1
    have e : (∏ i ∈ n, (1 + f i)) - ∏ i ∈ m, (1 + f i) =
        ((∏ i ∈ n, (1 + f i)) - ∏ i ∈ N, (1 + f i)) - ((∏ i ∈ m, (1 + f i)) - ∏ i ∈ N, (1 + f i)) := by ring
    rw [e]
    exact w.map_sub_lt (hdist n hn) (hdist m hm)
  obtain ⟨a, ha⟩ := cauchySeq_tendsto_of_complete hC
  exact ⟨a, ha⟩

end ValuedProdAux

theorem solution
    {K : Type*} [Field K] {Γ₀ : Type*} [LinearOrderedCommGroupWithZero Γ₀] [Valued K Γ₀] [CompleteSpace K]
    {ι : Type*} (f : ι → K) (hf : Tendsto f cofinite (𝓝 0)) :
    Multipliable (fun i => 1 + f i) :=
  ValuedProdAux.multipliable_aux f hf

end S_Valued_multipliable_one_add_of_tendsto_cofinite_zero
end P2MW

-- merged from Theorems/Thm_Valued_multipliable_one_add_of_tendsto_cofinite_zero.lean
section
set_option autoImplicit false

open Filter Topology

theorem Valued.multipliable_one_add_of_tendsto_cofinite_zero
    {K : Type*} [Field K] {Γ₀ : Type*} [LinearOrderedCommGroupWithZero Γ₀] [Valued K Γ₀] [CompleteSpace K]
    {ι : Type*} (f : ι → K) (hf : Tendsto f cofinite (𝓝 0)) :
    Multipliable (fun i => 1 + f i) := by p2m_exact_reverting @_root_.P2MW.S_Valued_multipliable_one_add_of_tendsto_cofinite_zero.solution

end
