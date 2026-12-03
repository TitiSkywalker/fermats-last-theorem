import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.Lie.OfAssociative
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.Complex.UnitDisc.Basic
import Mathlib.Analysis.Complex.UpperHalfPlane.Topology
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Pell
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.NumberTheory.Zsqrtd.GaussianInt
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.HopfAlgebra.Basic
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
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.Group.NatPowAssoc
import Mathlib.Algebra.Group.PNatPowAssoc
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Submodule
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Complex.Circle
import Mathlib.Analysis.Complex.Convex
import Mathlib.Analysis.Complex.UpperHalfPlane.MoebiusAction
import Mathlib.Analysis.Convex.Contractible
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Module.Ball.Action
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Category.Bipointed
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Combinatorics.SimpleGraph.Walk.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.DiophantineApproximation.Basic
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Zsqrtd.Basic
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.Height
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_UpperHalfPlane_cayley_smul_eq_mul_cayley

open UpperHalfPlane
open scoped MatrixGroups

theorem solution (γ : SL(2, ℤ)) (τ₀ : ℍ) (h : γ • τ₀ = τ₀) (τ : ℍ) :
    ((↑(γ • τ) : ℂ) - τ₀) / ((↑(γ • τ) : ℂ) - (starRingEnd ℂ) τ₀)
      = (((γ 1 0 : ℤ) : ℂ) * (starRingEnd ℂ) τ₀ + ((γ 1 1 : ℤ) : ℂ))
        / (((γ 1 0 : ℤ) : ℂ) * τ₀ + ((γ 1 1 : ℤ) : ℂ))
        * (((τ : ℂ) - τ₀) / ((τ : ℂ) - (starRingEnd ℂ) τ₀)) := by

  have hcoe : ∀ w : ℍ, ((γ • w : ℍ) : ℂ)
      = (((γ 0 0 : ℤ) : ℂ) * w + ((γ 0 1 : ℤ) : ℂ)) / (((γ 1 0 : ℤ) : ℂ) * w + ((γ 1 1 : ℤ) : ℂ)) := by
    intro w
    rw [UpperHalfPlane.coe_specialLinearGroup_apply]
    simp only [algebraMap_int_eq, Int.coe_castRingHom, Complex.ofReal_intCast]

  have hden : ∀ w : ℍ, ((γ 1 0 : ℤ) : ℂ) * w + ((γ 1 1 : ℤ) : ℂ) ≠ 0 := fun w ↦ by
    rw [← ModularGroup.denom_apply]
    exact UpperHalfPlane.denom_ne_zero _ w

  set a : ℂ := ((γ 0 0 : ℤ) : ℂ) with ha
  set b : ℂ := ((γ 0 1 : ℤ) : ℂ) with hb
  set c : ℂ := ((γ 1 0 : ℤ) : ℂ) with hc
  set d : ℂ := ((γ 1 1 : ℤ) : ℂ) with hd
  set z₀ : ℂ := (τ₀ : ℂ) with hz₀
  have hcz : c * (τ : ℂ) + d ≠ 0 := hden τ
  have hcz₀ : c * z₀ + d ≠ 0 := hden τ₀

  have hca : (starRingEnd ℂ) a = a := by rw [ha, map_intCast]
  have hcb : (starRingEnd ℂ) b = b := by rw [hb, map_intCast]
  have hcc : (starRingEnd ℂ) c = c := by rw [hc, map_intCast]
  have hcd : (starRingEnd ℂ) d = d := by rw [hd, map_intCast]
  have hcz₀' : c * (starRingEnd ℂ) z₀ + d ≠ 0 := by
    have : c * (starRingEnd ℂ) z₀ + d = (starRingEnd ℂ) (c * z₀ + d) := by
      rw [map_add, map_mul, hcc, hcd]
    rw [this, map_ne_zero]
    exact hcz₀

  have him : ∀ w : ℍ, (w : ℂ) - (starRingEnd ℂ) z₀ ≠ 0 := by
    intro w h0
    have := congrArg Complex.im h0
    simp only [Complex.sub_im, Complex.conj_im, hz₀, UpperHalfPlane.coe_im, Complex.zero_im] at this
    linarith [w.im_pos, τ₀.im_pos]
  have hz₀z₀ : (starRingEnd ℂ) z₀ - z₀ ≠ 0 := fun h0 ↦ him τ₀ (by rw [← neg_sub, h0, neg_zero])

  have h1 : a * z₀ + b = z₀ * (c * z₀ + d) := by
    have h' := congrArg (fun w : ℍ ↦ (w : ℂ)) h
    simp only [hcoe] at h'
    rwa [div_eq_iff hcz₀] at h'
  have h2 : a * (starRingEnd ℂ) z₀ + b = (starRingEnd ℂ) z₀ * (c * (starRingEnd ℂ) z₀ + d) := by
    have h' := congrArg (starRingEnd ℂ) h1
    simp only [map_add, map_mul, hca, hcb, hcc, hcd] at h'
    exact h'

  have hA : a = c * (z₀ + (starRingEnd ℂ) z₀) + d := by
    have key : ((starRingEnd ℂ) z₀ - z₀) * (a - (c * (z₀ + (starRingEnd ℂ) z₀) + d)) = 0 := by
      linear_combination h2 - h1
    rcases mul_eq_zero.1 key with h0 | h0
    · exact absurd h0 hz₀z₀
    · exact sub_eq_zero.1 h0
  have hB : b = z₀ * (c * z₀ + d) - a * z₀ := by linear_combination h1

  have key : ∀ p q u w : ℂ, q ≠ 0 → (p / q - u) / (p / q - w) = (p - u * q) / (p - w * q) := by
    intro p q u w hq
    have e1 : p / q - u = (p - u * q) / q := by field_simp
    have e2 : p / q - w = (p - w * q) / q := by field_simp
    rw [e1, e2, div_div_div_cancel_right₀ hq]
  rw [hcoe τ, key _ _ _ _ hcz]

  have en : a * (τ : ℂ) + b - z₀ * (c * (τ : ℂ) + d) = ((τ : ℂ) - z₀) * (c * (starRingEnd ℂ) z₀ + d) := by
    rw [hB, hA]; ring
  have ed : a * (τ : ℂ) + b - (starRingEnd ℂ) z₀ * (c * (τ : ℂ) + d)
      = ((τ : ℂ) - (starRingEnd ℂ) z₀) * (c * z₀ + d) := by
    rw [hB, hA]; ring
  rw [en, ed, div_mul_div_comm]
  ring

end S_UpperHalfPlane_cayley_smul_eq_mul_cayley
end P2MW

-- merged from Theorems/Thm_UpperHalfPlane_cayley_smul_eq_mul_cayley.lean
section
open UpperHalfPlane
open scoped MatrixGroups
theorem UpperHalfPlane.cayley_smul_eq_mul_cayley (γ : SL(2, ℤ)) (τ₀ : ℍ) (h : γ • τ₀ = τ₀) (τ : ℍ) :
    ((↑(γ • τ) : ℂ) - τ₀) / ((↑(γ • τ) : ℂ) - (starRingEnd ℂ) τ₀)
      = (((γ 1 0 : ℤ) : ℂ) * (starRingEnd ℂ) τ₀ + ((γ 1 1 : ℤ) : ℂ))
        / (((γ 1 0 : ℤ) : ℂ) * τ₀ + ((γ 1 1 : ℤ) : ℂ))
        * (((τ : ℂ) - τ₀) / ((τ : ℂ) - (starRingEnd ℂ) τ₀)) := by p2m_exact_reverting @_root_.P2MW.S_UpperHalfPlane_cayley_smul_eq_mul_cayley.solution

end
