import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Scheme
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.ModelTheory.Bundled
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.Henselian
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
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Category.LightProfinite.Basic
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.Grp.FiniteGrp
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
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Limits.Shapes.Countable
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Computability.TuringMachine.StackTuringMachine
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.ModelTheory.ElementarySubstructures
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
import Mathlib.RingTheory.Bialgebra.Equiv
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
import Mathlib.Topology.Category.Profinite.AsLimit
import Mathlib.Topology.Category.Profinite.CofilteredLimit
import Mathlib.Topology.ClopenBox
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_MvPolynomial_abv_eval_sub_eval_le_mul_iSup

set_option autoImplicit false

namespace P2MC24

variable {K : Type*} [Field K] (μ : AbsoluteValue K ℝ)

theorem abv_sum_le (hμ : IsNonarchimedean μ) {ι : Type*} (s : Finset ι) (f : ι → K) {C : ℝ} (hC : 0 ≤ C)
    (h : ∀ i ∈ s, μ (f i) ≤ C) : μ (∑ i ∈ s, f i) ≤ C := by
  classical
  induction s using Finset.induction_on with
  | empty => simpa using hC
  | insert a s ha ih =>
    rw [Finset.sum_insert ha]
    exact (hμ _ _).trans (max_le (h a (Finset.mem_insert_self a s)) (ih fun i hi => h i (Finset.mem_insert_of_mem hi)))

variable {r : ℕ}

theorem abv_sub_le_iSup (x v : Fin r → K) (l : Fin r) : μ (x l - v l) ≤ ⨆ l, μ (x l - v l) :=
  le_ciSup (f := fun l => μ (x l - v l)) (Set.finite_range _).bddAbove l

private theorem _root_.P2MC24.iSup_nonneg (x v : Fin r → K) : 0 ≤ ⨆ l, μ (x l - v l) :=
  Real.iSup_nonneg fun _ => apply_nonneg _ _

p2m_export "P2MC24" "iSup_nonneg"

theorem abv_monomial_sub_le (hμ : IsNonarchimedean μ) (x v : Fin r → K) (hx : ∀ l, μ (x l) ≤ 1)
    (hv : ∀ l, μ (v l) ≤ 1) (m : Fin r →₀ ℕ) :
    μ ((m.prod fun l e => x l ^ e) - m.prod fun l e => v l ^ e) ≤ ⨆ l, μ (x l - v l) := by
  classical

  have key : ∀ (s : Finset (Fin r)) (a b : Fin r → K), (∀ i, μ (a i) ≤ 1) → (∀ i, μ (b i) ≤ 1) →
      (∀ i, μ (a i - b i) ≤ ⨆ l, μ (x l - v l)) →
      μ ((∏ i ∈ s, a i) - ∏ i ∈ s, b i) ≤ ⨆ l, μ (x l - v l) := by
    intro s a b ha hb hab
    induction s using Finset.induction_on with
    | empty => simp only [Finset.prod_empty, sub_self, map_zero]; exact iSup_nonneg μ x v
    | insert i s hi ih =>
      rw [Finset.prod_insert hi, Finset.prod_insert hi]
      have e : a i * ∏ j ∈ s, a j - b i * ∏ j ∈ s, b j
          = a i * ((∏ j ∈ s, a j) - ∏ j ∈ s, b j) + (a i - b i) * ∏ j ∈ s, b j := by ring
      rw [e]
      refine (hμ _ _).trans (max_le ?_ ?_)
      · rw [map_mul]; exact (mul_le_mul (ha i) ih (apply_nonneg _ _) zero_le_one).trans_eq (one_mul _)
      · rw [map_mul, map_prod]
        exact (mul_le_mul (hab i) (Finset.prod_le_one (fun j _ => apply_nonneg _ _) fun j _ => hb j)
          (Finset.prod_nonneg fun j _ => apply_nonneg _ _) (iSup_nonneg μ x v)).trans_eq (mul_one _)

  have hpa : ∀ i, μ (x i ^ m i) ≤ 1 := fun i => by rw [map_pow]; exact pow_le_one₀ (apply_nonneg _ _) (hx i)
  have hpb : ∀ i, μ (v i ^ m i) ≤ 1 := fun i => by rw [map_pow]; exact pow_le_one₀ (apply_nonneg _ _) (hv i)
  have hpab : ∀ i, μ (x i ^ m i - v i ^ m i) ≤ ⨆ l, μ (x l - v l) := by
    intro i
    rcases Nat.eq_zero_or_pos (m i) with h0 | hpos
    · rw [h0, pow_zero, pow_zero, sub_self, map_zero]; exact iSup_nonneg μ x v
    · obtain ⟨k, hk⟩ := Nat.exists_eq_succ_of_ne_zero hpos.ne'
      rw [hk, ← geom_sum₂_mul, map_mul]
      have hgeom : μ (∑ j ∈ Finset.range (k + 1), x i ^ j * v i ^ (k + 1 - 1 - j)) ≤ 1 := by
        refine abv_sum_le μ hμ _ _ zero_le_one fun j _ => ?_
        rw [map_mul, map_pow, map_pow]
        exact mul_le_one₀ (pow_le_one₀ (apply_nonneg _ _) (hx i)) (pow_nonneg (apply_nonneg _ _) _)
          (pow_le_one₀ (apply_nonneg _ _) (hv i))
      exact (mul_le_mul hgeom (abv_sub_le_iSup μ x v i) (apply_nonneg _ _) zero_le_one).trans_eq (one_mul _)
  simpa only [Finsupp.prod] using key m.support (fun i => x i ^ m i) (fun i => v i ^ m i) hpa hpb hpab

end P2MC24

open P2MC24 in

theorem solution
    {K : Type*} [Field K] (μ : AbsoluteValue K ℝ) (hμ : IsNonarchimedean μ)
    {r : ℕ} (G : MvPolynomial (Fin r) K) (C : ℝ) (hC : ∀ m, μ (G.coeff m) ≤ C)
    (x v : Fin r → K) (hx : ∀ l, μ (x l) ≤ 1) (hv : ∀ l, μ (v l) ≤ 1) :
    μ (MvPolynomial.eval x G - MvPolynomial.eval v G) ≤ C * ⨆ l, μ (x l - v l) := by
  classical
  have hC0 : 0 ≤ C := (apply_nonneg μ _).trans (hC 0)
  rw [MvPolynomial.eval_eq, MvPolynomial.eval_eq, ← Finset.sum_sub_distrib]
  refine abv_sum_le μ hμ _ _ (mul_nonneg hC0 (iSup_nonneg μ x v)) fun m _ => ?_
  rw [← mul_sub, map_mul]
  have h1 := hC m
  have h2 : μ ((∏ i ∈ m.support, x i ^ m i) - ∏ i ∈ m.support, v i ^ m i) ≤ ⨆ l, μ (x l - v l) := by
    have := abv_monomial_sub_le μ hμ x v hx hv m
    simpa only [Finsupp.prod] using this
  exact mul_le_mul h1 h2 (apply_nonneg _ _) hC0

end S_MvPolynomial_abv_eval_sub_eval_le_mul_iSup
end P2MW

-- merged from Theorems/Thm_MvPolynomial_abv_eval_sub_eval_le_mul_iSup.lean
section
set_option autoImplicit false

theorem MvPolynomial.abv_eval_sub_eval_le_mul_iSup
    {K : Type*} [Field K] (μ : AbsoluteValue K ℝ) (hμ : IsNonarchimedean μ)
    {r : ℕ} (G : MvPolynomial (Fin r) K) (C : ℝ) (hC : ∀ m, μ (G.coeff m) ≤ C)
    (x v : Fin r → K) (hx : ∀ l, μ (x l) ≤ 1) (hv : ∀ l, μ (v l) ≤ 1) :
    μ (MvPolynomial.eval x G - MvPolynomial.eval v G) ≤ C * ⨆ l, μ (x l - v l) := by p2m_exact_reverting @_root_.P2MW.S_MvPolynomial_abv_eval_sub_eval_le_mul_iSup.solution

end
