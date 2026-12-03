import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.AlgebraicGeometry.Scheme
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.Classes
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.SpecialFunctions.Bernstein
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Nat.Choose.Multinomial
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.MeasureTheory.Function.AEEqOfIntegral
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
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
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Category.Compactum
import Lean.Meta.Inductive
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.Spec
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.Normed.Module.HahnBanach
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Monad.Types
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.List.ToFinsupp
import Mathlib.Data.Nat.Factorial.DoubleFactorial
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Function.StronglyMeasurable.Lp
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Filter.Ring
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Polynomial.Bernstein
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.NonUnitalStarAlgebra
import Mathlib.Topology.Algebra.StarSubalgebra
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.ContinuousMap.Polynomial
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_MeasureTheory_ae_prod_eq_zero_of_forall_setIntegral_prod_eq_zero_of_iUnion

set_option autoImplicit false

open MeasureTheory

namespace KernelUniq

variable {X : Type*} [MeasurableSpace X]

theorem setIntegral_restrict_eq_zero (μ : Measure X) [SFinite μ] (k : X × X → ℂ)
    (S : Set X) (hS : MeasurableSet S)
    (hint : IntegrableOn k (S ×ˢ S) (μ.prod μ))
    (hzero : ∀ A ⊆ S, MeasurableSet A → ∀ B ⊆ S, MeasurableSet B → ∫ p in A ×ˢ B, k p ∂(μ.prod μ) = 0) :
    ∀ T : Set (X × X), MeasurableSet T → ∫ p in T, k p ∂((μ.prod μ).restrict (S ×ˢ S)) = 0 := by
  have hSS : MeasurableSet (S ×ˢ S) := hS.prod hS

  have hrw : ∀ T : Set (X × X), MeasurableSet T →
      ∫ p in T, k p ∂((μ.prod μ).restrict (S ×ˢ S)) = ∫ p in T ∩ S ×ˢ S, k p ∂(μ.prod μ) := by
    intro T hT
    rw [Measure.restrict_restrict hT]
  intro T hT

  induction T, hT using MeasurableSpace.induction_on_inter generateFrom_prod.symm isPiSystem_prod with
  | empty => simp
  | basic T hTmem =>
      obtain ⟨A, hA, B, hB, rfl⟩ := hTmem
      rw [hrw _ (hA.prod hB), Set.prod_inter_prod]
      exact hzero _ Set.inter_subset_right (hA.inter hS) _ Set.inter_subset_right (hB.inter hS)
  | compl T hT ih =>
      have hi : Integrable k ((μ.prod μ).restrict (S ×ˢ S)) := hint
      have h := integral_add_compl hT hi
      rw [ih, zero_add] at h
      rw [h]
      have := hzero S subset_rfl hS S subset_rfl hS
      exact this
  | iUnion T hdisj hT ih =>
      have hi : Integrable k ((μ.prod μ).restrict (S ×ˢ S)) := hint
      rw [integral_iUnion hT hdisj hi.integrableOn]
      simp [ih]

theorem main (μ : Measure X) [SFinite μ]
    (k : X × X → ℂ)
    (S : ℕ → Set X) (hS : ∀ n, MeasurableSet (S n)) (hmono : Monotone S)
    (hcov : ∀ᵐ x ∂μ, x ∈ ⋃ n, S n)
    (hint : ∀ n, IntegrableOn k (S n ×ˢ S n) (μ.prod μ))
    (hzero : ∀ n, ∀ A ⊆ S n, MeasurableSet A → ∀ B ⊆ S n, MeasurableSet B →
      ∫ p in A ×ˢ B, k p ∂(μ.prod μ) = 0) :
    k =ᵐ[μ.prod μ] 0 := by

  have hblock : ∀ n, ∀ᵐ p ∂(μ.prod μ), p ∈ S n ×ˢ S n → k p = 0 := by
    intro n
    have h0 : k =ᵐ[(μ.prod μ).restrict (S n ×ˢ S n)] 0 :=
      (hint n).ae_eq_zero_of_forall_setIntegral_eq_zero
        (fun T hT _ => setIntegral_restrict_eq_zero μ k (S n) (hS n) (hint n) (hzero n) T hT)
    rw [Filter.EventuallyEq, ae_restrict_iff' ((hS n).prod (hS n))] at h0
    exact h0

  have h1 : ∀ᵐ p ∂(μ.prod μ), p.1 ∈ ⋃ n, S n :=
    (Measure.quasiMeasurePreserving_fst (μ := μ) (ν := μ)).ae hcov
  have h2 : ∀ᵐ p ∂(μ.prod μ), p.2 ∈ ⋃ n, S n :=
    (Measure.quasiMeasurePreserving_snd (μ := μ) (ν := μ)).ae hcov
  rw [← ae_all_iff] at hblock
  filter_upwards [hblock, h1, h2] with p hp h1p h2p
  obtain ⟨i, hi⟩ := Set.mem_iUnion.1 h1p
  obtain ⟨j, hj⟩ := Set.mem_iUnion.1 h2p
  exact hp (max i j) ⟨hmono (le_max_left i j) hi, hmono (le_max_right i j) hj⟩

end KernelUniq

theorem solution
    {X : Type*} [MeasurableSpace X] (μ : Measure X) [SFinite μ]
    (k : X × X → ℂ)
    (S : ℕ → Set X) (hS : ∀ n, MeasurableSet (S n)) (hmono : Monotone S)
    (hcov : ∀ᵐ x ∂μ, x ∈ ⋃ n, S n)
    (hint : ∀ n, IntegrableOn k (S n ×ˢ S n) (μ.prod μ))
    (hzero : ∀ n, ∀ A ⊆ S n, MeasurableSet A → ∀ B ⊆ S n, MeasurableSet B →
      ∫ p in A ×ˢ B, k p ∂(μ.prod μ) = 0) :
    k =ᵐ[μ.prod μ] 0 :=
  KernelUniq.main μ k S hS hmono hcov hint hzero

end S_MeasureTheory_ae_prod_eq_zero_of_forall_setIntegral_prod_eq_zero_of_iUnion
end P2MW

-- merged from Theorems/Thm_MeasureTheory_ae_prod_eq_zero_of_forall_setIntegral_prod_eq_zero_of_iUnion.lean
section
set_option autoImplicit false

open MeasureTheory

theorem MeasureTheory.ae_prod_eq_zero_of_forall_setIntegral_prod_eq_zero_of_iUnion
    {X : Type*} [MeasurableSpace X] (μ : Measure X) [SFinite μ]
    (k : X × X → ℂ)
    (S : ℕ → Set X) (hS : ∀ n, MeasurableSet (S n)) (hmono : Monotone S)
    (hcov : ∀ᵐ x ∂μ, x ∈ ⋃ n, S n)
    (hint : ∀ n, IntegrableOn k (S n ×ˢ S n) (μ.prod μ))
    (hzero : ∀ n, ∀ A ⊆ S n, MeasurableSet A → ∀ B ⊆ S n, MeasurableSet B →
      ∫ p in A ×ˢ B, k p ∂(μ.prod μ) = 0) :
    k =ᵐ[μ.prod μ] 0 := by p2m_exact_reverting @_root_.P2MW.S_MeasureTheory_ae_prod_eq_zero_of_forall_setIntegral_prod_eq_zero_of_iUnion.solution

end
