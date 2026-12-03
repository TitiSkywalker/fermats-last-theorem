import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Basic
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.FinBddDistLat
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.FormalGroup.Basic
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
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
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Order
import Mathlib.Analysis.CStarAlgebra.SpecialFunctions.PosPart
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Field.Dense
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Types.Basic
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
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
import Mathlib.NumberTheory.Padics.PadicNumbers
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Category.BddDistLat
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
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.PowerSeries.Substitution
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_IsDiscreteValuationRing_ringHom_eq_of_residue_comp_eq_of_maximalIdeal_eq_span_natCast

set_option autoImplicit false

open IsLocalRing FormalGroup

theorem solution
    (q : ℕ) [Fact q.Prime]
    (W₀ : Type) [CommRing W₀] [IsDomain W₀] [IsDiscreteValuationRing W₀]
    [IsAdicComplete (IsLocalRing.maximalIdeal W₀) W₀]
    (hW₀ : IsLocalRing.maximalIdeal W₀ = Ideal.span {(q : W₀)})
    [PerfectRing (ResidueField W₀) q]
    (T : Type) [CommRing T] [IsLocalRing T] [IsArtinianRing T]
    (f g : W₀ →+* T) [IsLocalHom f] [IsLocalHom g]
    (hfg : (residue T).comp f = (residue T).comp g) :
    f = g := by
  classical
  set 𝔪 := maximalIdeal T with h𝔪

  have hqW : ((q : ℕ) : W₀) ∈ IsLocalRing.maximalIdeal W₀ := by
    rw [hW₀]; exact Ideal.subset_span (Set.mem_singleton _)
  have hqT : ((q : ℕ) : T) ∈ 𝔪 := by
    rw [h𝔪, IsLocalRing.mem_maximalIdeal, mem_nonunits_iff]
    intro hu
    have hu' : IsUnit (f ((q : ℕ) : W₀)) := by rwa [map_natCast]
    exact ((IsLocalRing.mem_maximalIdeal _).mp hqW) (IsLocalHom.map_nonunit _ hu')

  have hdecomp : ∀ x : W₀, ∃ y z : W₀, x = y ^ q + (q : W₀) * z := by
    intro x
    obtain ⟨ybar, hy⟩ := (PerfectRing.bijective_frobenius (R := ResidueField W₀) (p := q)).2 (residue W₀ x)
    obtain ⟨y, rfl⟩ := Ideal.Quotient.mk_surjective ybar
    have hmem : x - y ^ q ∈ IsLocalRing.maximalIdeal W₀ := by
      rw [← Ideal.Quotient.eq]
      change residue W₀ x = residue W₀ (y ^ q)
      rw [map_pow]; exact hy.symm
    rw [hW₀, Ideal.mem_span_singleton'] at hmem
    obtain ⟨z, hz⟩ := hmem
    exact ⟨y, z, by linear_combination -hz⟩

  have hbase : ∀ x : W₀, f x - g x ∈ 𝔪 := by
    intro x
    rw [h𝔪, ← Ideal.Quotient.eq]
    exact congrFun (congrArg DFunLike.coe hfg) x

  have hstep : ∀ n : ℕ, (∀ x : W₀, f x - g x ∈ 𝔪 ^ (n + 1)) := by
    intro n
    induction n with
    | zero => intro x; rw [pow_one]; exact hbase x
    | succ n ih =>
      intro x
      obtain ⟨y, z, rfl⟩ := hdecomp x
      rw [map_add, map_add, map_mul, map_mul, map_pow, map_pow, map_natCast, map_natCast]
      have hS : (∑ i ∈ Finset.range q, (f y) ^ i * (g y) ^ (q - 1 - i)) ∈ 𝔪 := by
        rw [h𝔪, ← Ideal.Quotient.eq_zero_iff_mem, map_sum]
        have hfy : Ideal.Quotient.mk (maximalIdeal T) (f y) = Ideal.Quotient.mk (maximalIdeal T) (g y) :=
          (Ideal.Quotient.eq).mpr (hbase y)
        simp_rw [map_mul, map_pow, hfy, ← pow_add]
        have : ∀ i ∈ Finset.range q, (Ideal.Quotient.mk (maximalIdeal T) (g y)) ^ (i + (q - 1 - i))
            = (Ideal.Quotient.mk (maximalIdeal T) (g y)) ^ (q - 1) := by
          intro i hi; congr 1; have := Finset.mem_range.mp hi; omega
        rw [Finset.sum_congr rfl this, Finset.sum_const, Finset.card_range, nsmul_eq_mul,
          show ((q : ℕ) : T ⧸ maximalIdeal T) = 0 from (Ideal.Quotient.eq_zero_iff_mem).mpr hqT, zero_mul]
      have hpow : (f y) ^ q - (g y) ^ q ∈ 𝔪 ^ (n + 1 + 1) := by
        rw [← Commute.geom_sum₂_mul (Commute.all _ _), pow_succ']
        exact Ideal.mul_mem_mul hS (ih y)
      have hqz : ((q : ℕ) : T) * f z - ((q : ℕ) : T) * g z ∈ 𝔪 ^ (n + 1 + 1) := by
        rw [← mul_sub, pow_succ']
        exact Ideal.mul_mem_mul hqT (ih z)
      have : f y ^ q + ((q : ℕ) : T) * f z - (g y ^ q + ((q : ℕ) : T) * g z)
          = (f y ^ q - g y ^ q) + (((q : ℕ) : T) * f z - ((q : ℕ) : T) * g z) := by ring
      rw [this]
      exact Ideal.add_mem _ hpow hqz

  obtain ⟨N, hN⟩ := IsArtinianRing.isNilpotent_jacobson_bot (R := T)
  rw [IsLocalRing.jacobson_eq_maximalIdeal ⊥ bot_ne_top] at hN
  refine RingHom.ext fun x => ?_
  have hx : f x - g x ∈ 𝔪 ^ N := Ideal.pow_le_pow_right (Nat.le_succ N) (hstep N x)
  rw [h𝔪, hN, Ideal.zero_eq_bot, Ideal.mem_bot, sub_eq_zero] at hx
  exact hx

end S_IsDiscreteValuationRing_ringHom_eq_of_residue_comp_eq_of_maximalIdeal_eq_span_natCast
end P2MW

-- merged from Theorems/Thm_IsDiscreteValuationRing_ringHom_eq_of_residue_comp_eq_of_maximalIdeal_eq_span_natCast.lean
section
set_option autoImplicit false

open IsLocalRing FormalGroup

theorem IsDiscreteValuationRing.ringHom_eq_of_residue_comp_eq_of_maximalIdeal_eq_span_natCast
    (q : ℕ) [Fact q.Prime]
    (W₀ : Type) [CommRing W₀] [IsDomain W₀] [IsDiscreteValuationRing W₀]
    [IsAdicComplete (IsLocalRing.maximalIdeal W₀) W₀]
    (hW₀ : IsLocalRing.maximalIdeal W₀ = Ideal.span {(q : W₀)})
    [PerfectRing (ResidueField W₀) q]
    (T : Type) [CommRing T] [IsLocalRing T] [IsArtinianRing T]
    (f g : W₀ →+* T) [IsLocalHom f] [IsLocalHom g]
    (hfg : (residue T).comp f = (residue T).comp g) :
    f = g := by p2m_exact_reverting @_root_.P2MW.S_IsDiscreteValuationRing_ringHom_eq_of_residue_comp_eq_of_maximalIdeal_eq_span_natCast.solution

end
