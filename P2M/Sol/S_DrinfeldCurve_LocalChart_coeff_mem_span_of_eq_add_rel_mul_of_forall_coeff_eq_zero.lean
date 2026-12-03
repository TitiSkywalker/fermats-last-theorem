import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicGeometry.Scheme
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Unbundled.AlgebraNorm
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
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.FormalGroup.Basic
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
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.PEmptyInstances
import Mathlib.AlgebraicGeometry.Spec
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Unbundled.RingSeminorm
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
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
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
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
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.PowerSeries.Substitution
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.LinearMapCompletion
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_DrinfeldCurve_LocalChart_coeff_mem_span_of_eq_add_rel_mul_of_forall_coeff_eq_zero

set_option autoImplicit false

open IsLocalRing

theorem solution
    (W : Type) [CommRing W] [IsDomain W] (π : W) (hπ : π ≠ 0)
    (f u v : MvPowerSeries (Fin 2) W) (hv : IsUnit v) (hf : MvPowerSeries.coeff (0 : Fin 2 →₀ ℕ) f = 0)
    (e : ℕ) (g g₁ r : MvPowerSeries (Fin 2) W)
    (hg : ∀ n : Fin 2 →₀ ℕ, n 0 + n 1 < e → MvPowerSeries.coeff n g = 0)
    (hg₁ : ∀ n : Fin 2 →₀ ℕ, n 0 + n 1 < e + 1 → MvPowerSeries.coeff n g₁ = 0)
    (hrel : g = g₁ + (MvPowerSeries.C π * v - f * u) * r)
    (n : Fin 2 →₀ ℕ) (hn : n 0 + n 1 = e) :
    MvPowerSeries.coeff n g ∈ Ideal.span {π} := by
  classical

  let P : ℕ → MvPowerSeries (Fin 2) W → Prop := fun d a => ∀ m : Fin 2 →₀ ℕ, m 0 + m 1 < d → MvPowerSeries.coeff m a = 0
  have hmul : ∀ d d' (a b : MvPowerSeries (Fin 2) W), P d a → P d' b → P (d + d') (a * b) := by
    intro d d' a b ha hb m hm
    rw [MvPowerSeries.coeff_mul]
    refine Finset.sum_eq_zero fun p hp => ?_
    rw [Finset.HasAntidiagonal.mem_antidiagonal] at hp
    have h0 : p.1 0 + p.2 0 = m 0 := by rw [← Finsupp.add_apply, hp]
    have h1 : p.1 1 + p.2 1 = m 1 := by rw [← Finsupp.add_apply, hp]
    by_cases hlt : p.1 0 + p.1 1 < d
    · rw [ha p.1 hlt, zero_mul]
    · have : p.2 0 + p.2 1 < d' := by omega
      rw [hb p.2 this, mul_zero]
  have hP0 : ∀ a : MvPowerSeries (Fin 2) W, P 0 a := fun a m hm => by omega
  have hPf : P 1 f := by
    intro m hm
    have : m = 0 := by
      ext j; fin_cases j <;> simp <;> omega
    rw [this]; exact hf
  have hmulL : ∀ d (a b : MvPowerSeries (Fin 2) W), P d b → P d (a * b) := by
    intro d a b hb
    have := hmul 0 d a b (hP0 a) hb
    rwa [zero_add] at this
  have hmul1 : ∀ d (b : MvPowerSeries (Fin 2) W), P d b → P (d + 1) (f * b) := by
    intro d b hb
    have := hmul 1 d f b hPf hb
    rwa [add_comm] at this

  obtain ⟨vU, rfl⟩ := hv
  set s : MvPowerSeries (Fin 2) W := (vU : MvPowerSeries (Fin 2) W) * r with hs
  have hr : r = ((vU⁻¹ : (MvPowerSeries (Fin 2) W)ˣ) : MvPowerSeries (Fin 2) W) * s := by
    rw [hs, ← mul_assoc, Units.inv_mul, one_mul]

  have hcoef : ∀ m : Fin 2 →₀ ℕ, MvPowerSeries.coeff m g =
      MvPowerSeries.coeff m g₁ + (π * MvPowerSeries.coeff m s -
        MvPowerSeries.coeff m (f * (u * (((vU⁻¹ : (MvPowerSeries (Fin 2) W)ˣ) : MvPowerSeries (Fin 2) W) * s)))) := by
    intro m
    rw [hrel, map_add, sub_mul, map_sub, mul_assoc, MvPowerSeries.coeff_C_mul, ← hs, mul_assoc, ← hr]

  have hPs : ∀ d, d ≤ e → P d s := by
    intro d
    induction d with
    | zero => intro _; exact hP0 s
    | succ d ih =>
      intro hd m hm
      have ih' := ih (by omega)
      rcases Nat.lt_or_ge (m 0 + m 1) d with hlt | hge
      · exact ih' m hlt
      · have hdeg : m 0 + m 1 = d := by omega

        have hfur : MvPowerSeries.coeff m (f * (u * (((vU⁻¹ : (MvPowerSeries (Fin 2) W)ˣ) : MvPowerSeries (Fin 2) W) * s))) = 0 := by
          have h1 : P d (u * (((vU⁻¹ : (MvPowerSeries (Fin 2) W)ˣ) : MvPowerSeries (Fin 2) W) * s)) :=
            hmulL d u _ (hmulL d _ s ih')
          exact hmul1 d _ h1 m (by omega)
        have h := hcoef m
        rw [hg m (by omega), hg₁ m (by omega), hfur, sub_zero, zero_add] at h
        have : π * MvPowerSeries.coeff m s = 0 := h.symm
        rcases mul_eq_zero.mp this with h0 | h0
        · exact absurd h0 hπ
        · exact h0

  have hfur : MvPowerSeries.coeff n (f * (u * (((vU⁻¹ : (MvPowerSeries (Fin 2) W)ˣ) : MvPowerSeries (Fin 2) W) * s))) = 0 := by
    have h1 : P e (u * (((vU⁻¹ : (MvPowerSeries (Fin 2) W)ˣ) : MvPowerSeries (Fin 2) W) * s)) :=
      hmulL e u _ (hmulL e _ s (hPs e le_rfl))
    exact hmul1 e _ h1 n (by omega)
  rw [hcoef n, hg₁ n (by omega), hfur, sub_zero, zero_add]
  exact Ideal.mem_span_singleton.mpr (dvd_mul_right π _)

end S_DrinfeldCurve_LocalChart_coeff_mem_span_of_eq_add_rel_mul_of_forall_coeff_eq_zero
end P2MW

-- merged from Theorems/Thm_DrinfeldCurve_LocalChart_coeff_mem_span_of_eq_add_rel_mul_of_forall_coeff_eq_zero.lean
section
set_option autoImplicit false

open IsLocalRing

theorem DrinfeldCurve.LocalChart.coeff_mem_span_of_eq_add_rel_mul_of_forall_coeff_eq_zero
    (W : Type) [CommRing W] [IsDomain W] (π : W) (hπ : π ≠ 0)
    (f u v : MvPowerSeries (Fin 2) W) (hv : IsUnit v) (hf : MvPowerSeries.coeff (0 : Fin 2 →₀ ℕ) f = 0)
    (e : ℕ) (g g₁ r : MvPowerSeries (Fin 2) W)
    (hg : ∀ n : Fin 2 →₀ ℕ, n 0 + n 1 < e → MvPowerSeries.coeff n g = 0)
    (hg₁ : ∀ n : Fin 2 →₀ ℕ, n 0 + n 1 < e + 1 → MvPowerSeries.coeff n g₁ = 0)
    (hrel : g = g₁ + (MvPowerSeries.C π * v - f * u) * r)
    (n : Fin 2 →₀ ℕ) (hn : n 0 + n 1 = e) :
    MvPowerSeries.coeff n g ∈ Ideal.span {π} := by p2m_exact_reverting @_root_.P2MW.S_DrinfeldCurve_LocalChart_coeff_mem_span_of_eq_add_rel_mul_of_forall_coeff_eq_zero.solution

end
