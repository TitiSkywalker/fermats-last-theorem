import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.SpecialFunctions.Bernstein
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Basic
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Nat.Choose.Multinomial
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.Category.Semilat
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.SuccPred.Tree
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.WittVector.IsPoly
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
import Lean.Meta.Inductive
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Types.Basic
import Mathlib.CategoryTheory.Preadditive.SingleObj
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.List.ToFinsupp
import Mathlib.Data.Matrix.DMatrix
import Mathlib.Data.Nat.Factorial.DoubleFactorial
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.Lean.Elab.Tactic.Basic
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
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.Height
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Polynomial.Bernstein
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.ContinuousMap.Polynomial
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_IsLocalization_Away_exists_span_range_mul_eq_top_of_span_eq_top

set_option autoImplicit false

universe u

theorem solution
    {B : Type u} [CommRing B] {n : ℕ} (f : Fin n → B) (hf : Ideal.span (Set.range f) = ⊤)
    (L : Fin n → Type u) [∀ i, CommRing (L i)] [∀ i, Algebra B (L i)] [∀ i, IsLocalization.Away (f i) (L i)]
    (m : Fin n → ℕ) (g : ∀ i, Fin (m i) → L i) (hg : ∀ i, Ideal.span (Set.range (g i)) = ⊤) :
    ∃ (b : ∀ i, Fin (m i) → B) (e : ∀ i, Fin (m i) → ℕ),
      (∀ i k, algebraMap B (L i) (b i k) = g i k * algebraMap B (L i) (f i) ^ (e i k)) ∧
      Ideal.span (Set.range (fun ik : (Σ i : Fin n, Fin (m i)) => f ik.1 * b ik.1 ik.2)) = ⊤ := by
  classical

  choose e b hb using fun (i : Fin n) (k : Fin (m i)) => IsLocalization.Away.surj (f i) (g i k)
  refine ⟨b, e, fun i k => (hb i k).symm, ?_⟩
  set J : Ideal B := Ideal.span (Set.range (fun ik : (Σ i : Fin n, Fin (m i)) => f ik.1 * b ik.1 ik.2)) with hJ

  have hmap : ∀ i, Ideal.map (algebraMap B (L i)) (Ideal.span (Set.range (b i))) = ⊤ := by
    intro i
    rw [eq_top_iff, ← hg i, Ideal.span_le]
    rintro _ ⟨k, rfl⟩
    have hu : IsUnit (algebraMap B (L i) (f i) ^ (e i k)) :=
      (IsLocalization.Away.algebraMap_isUnit (f i)).pow _
    rw [SetLike.mem_coe, ← Ideal.mul_unit_mem_iff_mem _ hu, hb i k]
    exact Ideal.mem_map_of_mem _ (Ideal.subset_span ⟨k, rfl⟩)

  have hpow : ∀ i, ∃ N : ℕ, f i ^ N ∈ J := by
    intro i
    have h1 : (1 : L i) ∈ Ideal.map (algebraMap B (L i)) (Ideal.span (Set.range (b i))) := by
      rw [hmap i]; trivial
    obtain ⟨⟨⟨a, ha⟩, ⟨s, hs⟩⟩, h⟩ :=
      (IsLocalization.mem_map_algebraMap_iff (Submonoid.powers (f i)) (L i)).mp h1
    obtain ⟨t, rfl⟩ := (Submonoid.mem_powers_iff _ _).mp hs
    simp only [one_mul] at h

    obtain ⟨⟨c, hc⟩, hc'⟩ := (IsLocalization.eq_iff_exists (Submonoid.powers (f i)) (L i)).mp h
    obtain ⟨v, rfl⟩ := (Submonoid.mem_powers_iff _ _).mp hc

    refine ⟨v + t + 1, ?_⟩
    have hmem : f i ^ v * f i ^ t ∈ Ideal.span (Set.range (b i)) := by
      simp only at hc'
      rw [hc']
      exact Ideal.mul_mem_left _ _ ha
    have hprod : Ideal.span {f i} * Ideal.span (Set.range (b i)) ≤ J := by
      rw [Ideal.span_mul_span']
      apply Ideal.span_le.mpr
      rintro _ ⟨x, hx, y, ⟨k, rfl⟩, rfl⟩
      rw [Set.mem_singleton_iff.mp hx]
      exact Ideal.subset_span ⟨⟨i, k⟩, rfl⟩
    have : f i ^ (v + t + 1) = f i * (f i ^ v * f i ^ t) := by ring
    rw [this]
    exact hprod (Ideal.mul_mem_mul (Ideal.mem_span_singleton_self _) hmem)

  choose N hN using hpow
  let M : ℕ := Finset.univ.sup N
  have hNM : ∀ i, f i ^ M ∈ J := by
    intro i
    have hle : N i ≤ M := Finset.le_sup (Finset.mem_univ i)
    obtain ⟨d, hd⟩ := Nat.exists_eq_add_of_le hle
    rw [hd, pow_add]
    exact Ideal.mul_mem_right _ _ (hN i)
  have htop := Ideal.span_pow_eq_top (Set.range f) hf M
  rw [eq_top_iff, ← htop, Ideal.span_le]
  rintro _ ⟨x, ⟨i, rfl⟩, rfl⟩
  exact hNM i

end S_IsLocalization_Away_exists_span_range_mul_eq_top_of_span_eq_top
end P2MW

-- merged from Theorems/Thm_IsLocalization_Away_exists_span_range_mul_eq_top_of_span_eq_top.lean
section
set_option autoImplicit false
universe u

theorem IsLocalization.Away.exists_span_range_mul_eq_top_of_span_eq_top
    {B : Type u} [CommRing B] {n : ℕ} (f : Fin n → B) (hf : Ideal.span (Set.range f) = ⊤)
    (L : Fin n → Type u) [∀ i, CommRing (L i)] [∀ i, Algebra B (L i)] [∀ i, IsLocalization.Away (f i) (L i)]
    (m : Fin n → ℕ) (g : ∀ i, Fin (m i) → L i) (hg : ∀ i, Ideal.span (Set.range (g i)) = ⊤) :
    ∃ (b : ∀ i, Fin (m i) → B) (e : ∀ i, Fin (m i) → ℕ),
      (∀ i k, algebraMap B (L i) (b i k) = g i k * algebraMap B (L i) (f i) ^ (e i k)) ∧
      Ideal.span (Set.range (fun ik : (Σ i : Fin n, Fin (m i)) => f ik.1 * b ik.1 ik.2)) = ⊤ := by p2m_exact_reverting @_root_.P2MW.S_IsLocalization_Away_exists_span_range_mul_eq_top_of_span_eq_top.solution

end
