import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Div
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Scheme
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.Int.Star
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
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
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.Spec
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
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
import Mathlib.Order.Category.PartOrd
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_WeightedMultigraph_slope_eq_zero_of_gradient_of_harmonic

set_option autoImplicit false

namespace LaplaceCoreSol

open Finset

theorem sum_smul_sub_eq_sum_netFlow_smul
    {V E : Type*} [Fintype V] [Fintype E] [DecidableEq V]
    {Γ : Type*} [AddCommGroup Γ]
    (src tgt : E → V) (h : V → Γ) (s : E → ℤ) :
    ∑ e, s e • (h (tgt e) - h (src e)) =
      ∑ i, ((∑ e ∈ univ.filter (fun e => tgt e = i), s e) -
             (∑ e ∈ univ.filter (fun e => src e = i), s e)) • h i := by
  have htgt : ∑ e, s e • h (tgt e) = ∑ i, (∑ e ∈ univ.filter (fun e => tgt e = i), s e) • h i := by
    rw [← Finset.sum_fiberwise univ tgt (fun e => s e • h (tgt e))]
    refine Finset.sum_congr rfl (fun i _ => ?_)
    rw [Finset.sum_smul]
    refine Finset.sum_congr rfl (fun e he => ?_)
    rw [(Finset.mem_filter.mp he).2]
  have hsrc : ∑ e, s e • h (src e) = ∑ i, (∑ e ∈ univ.filter (fun e => src e = i), s e) • h i := by
    rw [← Finset.sum_fiberwise univ src (fun e => s e • h (src e))]
    refine Finset.sum_congr rfl (fun i _ => ?_)
    rw [Finset.sum_smul]
    refine Finset.sum_congr rfl (fun e he => ?_)
    rw [(Finset.mem_filter.mp he).2]
  simp only [smul_sub, Finset.sum_sub_distrib, sub_smul, htgt, hsrc]

end LaplaceCoreSol

open Finset in
theorem solution
    {V E : Type*} [Fintype V] [Fintype E] [DecidableEq V]
    {Γ : Type*} [AddCommGroup Γ] [LinearOrder Γ] [IsOrderedAddMonoid Γ]
    (src tgt : E → V) (w : E → ℕ) (hw : ∀ e, 0 < w e)
    (vπ : Γ) (hvπ : vπ ≠ 0) (h : V → Γ) (s : E → ℤ)
    (hgrad : ∀ e, h (tgt e) - h (src e) = ((w e : ℤ) * s e) • vπ)
    (hharm : ∀ i, (∑ e ∈ Finset.univ.filter (fun e => tgt e = i), s e) =
                   ∑ e ∈ Finset.univ.filter (fun e => src e = i), s e) :
    ∀ e, s e = 0 := by

  have hE0 : ∑ e, s e • (h (tgt e) - h (src e)) = 0 := by
    rw [LaplaceCoreSol.sum_smul_sub_eq_sum_netFlow_smul src tgt h s]
    exact Finset.sum_eq_zero (fun i _ => by rw [hharm i, sub_self, zero_smul])
  have hE1 : ∑ e, s e • (h (tgt e) - h (src e)) = (∑ e, (w e : ℤ) * (s e * s e)) • vπ := by
    rw [Finset.sum_smul]
    refine Finset.sum_congr rfl (fun e _ => ?_)
    rw [hgrad e, smul_smul]
    congr 1
    ring
  have hc : (∑ e, (w e : ℤ) * (s e * s e)) • vπ = 0 := hE1 ▸ hE0
  have hnonneg : ∀ e ∈ (univ : Finset E), 0 ≤ (w e : ℤ) * (s e * s e) :=
    fun e _ => mul_nonneg (by exact_mod_cast (Nat.zero_le _)) (mul_self_nonneg _)
  have hsum0 : ∑ e, (w e : ℤ) * (s e * s e) = 0 := by
    by_contra hne
    have hpos : 0 < ∑ e, (w e : ℤ) * (s e * s e) :=
      lt_of_le_of_ne (Finset.sum_nonneg hnonneg) (Ne.symm hne)
    rcases lt_or_gt_of_ne hvπ with hneg | hposπ
    · have hlt : 0 < (∑ e, (w e : ℤ) * (s e * s e)) • (-vπ) := zsmul_pos (neg_pos.mpr hneg) hpos
      rw [smul_neg, neg_pos] at hlt
      exact absurd hc (ne_of_lt hlt)
    · exact absurd hc (ne_of_gt (zsmul_pos hposπ hpos))
  intro e
  have := (Finset.sum_eq_zero_iff_of_nonneg hnonneg).mp hsum0 e (Finset.mem_univ e)
  rcases mul_eq_zero.mp this with h0 | h0
  · exact absurd h0 (by exact_mod_cast (hw e).ne')
  · exact mul_self_eq_zero.mp h0

end S_WeightedMultigraph_slope_eq_zero_of_gradient_of_harmonic
end P2MW

-- merged from Theorems/Thm_WeightedMultigraph_slope_eq_zero_of_gradient_of_harmonic.lean
section
set_option autoImplicit false

theorem WeightedMultigraph.slope_eq_zero_of_gradient_of_harmonic
    {V E : Type*} [Fintype V] [Fintype E] [DecidableEq V]
    {Γ : Type*} [AddCommGroup Γ] [LinearOrder Γ] [IsOrderedAddMonoid Γ]
    (src tgt : E → V) (w : E → ℕ) (hw : ∀ e, 0 < w e)
    (vπ : Γ) (hvπ : vπ ≠ 0) (h : V → Γ) (s : E → ℤ)
    (hgrad : ∀ e, h (tgt e) - h (src e) = ((w e : ℤ) * s e) • vπ)
    (hharm : ∀ i, (∑ e ∈ Finset.univ.filter (fun e => tgt e = i), s e) =
                   ∑ e ∈ Finset.univ.filter (fun e => src e = i), s e) :
    ∀ e, s e = 0 := by p2m_exact_reverting @_root_.P2MW.S_WeightedMultigraph_slope_eq_zero_of_gradient_of_harmonic.solution

end
