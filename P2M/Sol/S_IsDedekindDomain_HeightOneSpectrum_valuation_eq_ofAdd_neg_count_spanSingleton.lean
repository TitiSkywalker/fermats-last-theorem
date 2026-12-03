import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.DirectSum.Internal
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.WithZero
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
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
import Mathlib.Data.Int.Star
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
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
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.DirectSum.Algebra
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Ring.Semireal.Defs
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
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_IsDedekindDomain_HeightOneSpectrum_valuation_eq_ofAdd_neg_count_spanSingleton
open IsDedekindDomain FractionalIdeal
open scoped nonZeroDivisors
set_option autoImplicit false
set_option maxHeartbeats 4000000

theorem solution
    {R : Type*} [CommRing R] [IsDedekindDomain R] {K : Type*} [Field K]
    [Algebra R K] [IsFractionRing R K] (v : HeightOneSpectrum R) (x : K) (hx : x ≠ 0) :
    v.valuation K x =
      (↑(Multiplicative.ofAdd (-(FractionalIdeal.count K v (FractionalIdeal.spanSingleton R⁰ x)))) :
        WithZero (Multiplicative ℤ)) := by
  obtain ⟨⟨a, d⟩, hxd⟩ := IsLocalization.surj R⁰ x
  simp only at hxd
  have hd0 : (d : R) ≠ 0 := nonZeroDivisors.coe_ne_zero d
  have hdK : (algebraMap R K (d:R)) ≠ 0 :=
    (map_ne_zero_iff _ (IsFractionRing.injective R K)).mpr hd0
  have ha0 : a ≠ 0 := by
    rintro rfl; rw [map_zero] at hxd
    exact hx ((mul_eq_zero.mp hxd).resolve_right hdK)
  set na : ℕ := (Associates.mk v.asIdeal).count (Associates.mk (Ideal.span {a})).factors with hna
  set nd : ℕ := (Associates.mk v.asIdeal).count (Associates.mk (Ideal.span {(d:R)})).factors with hnd

  have hval : v.valuation K x * WithZero.exp (-(nd:ℤ)) = WithZero.exp (-(na:ℤ)) := by
    have hintValDef : ∀ r : R, r ≠ 0 →
        v.intValuation r = WithZero.exp (-(((Associates.mk v.asIdeal).count
          (Associates.mk (Ideal.span {r})).factors : ℕ) : ℤ)) := fun r hr => by
      rw [show v.intValuation r = v.intValuationDef r from rfl]
      exact v.intValuationDef_if_neg hr
    have := congrArg (v.valuation K) hxd
    rw [map_mul, v.valuation_of_algebraMap, v.valuation_of_algebraMap,
        hintValDef a ha0, hintValDef (d:R) hd0] at this
    exact this

  have hspanx_ne : spanSingleton R⁰ x ≠ 0 := spanSingleton_ne_zero_iff.mpr hx
  have hspan_d_ne : (Ideal.span {(d:R)} : Ideal R) ≠ 0 := Ideal.span_singleton_eq_bot.not.mpr hd0
  have hspan_a_ne : (Ideal.span {a} : Ideal R) ≠ 0 := Ideal.span_singleton_eq_bot.not.mpr ha0
  have hcoe_d_ne : ((Ideal.span {(d:R)} : Ideal R) : FractionalIdeal R⁰ K) ≠ 0 :=
    coeIdeal_ne_zero.mpr hspan_d_ne
  have hspan : spanSingleton R⁰ x * (↑(Ideal.span {(d:R)}) : FractionalIdeal R⁰ K) =
      (↑(Ideal.span {a}) : FractionalIdeal R⁰ K) := by
    rw [coeIdeal_span_singleton, coeIdeal_span_singleton,
        spanSingleton_mul_spanSingleton, hxd]
  have hcount : count K v (spanSingleton R⁰ x) = (na : ℤ) - (nd : ℤ) := by
    have hc := congrArg (count K v) hspan
    rw [count_mul K v hspanx_ne hcoe_d_ne, count_coe K v hspan_a_ne,
        count_coe K v hspan_d_ne] at hc
    linarith

  have hexpd_ne : (WithZero.exp (-(nd:ℤ)) : WithZero (Multiplicative ℤ)) ≠ 0 :=
    WithZero.coe_ne_zero
  rw [eq_div_of_mul_eq hexpd_ne hval, hcount, ← WithZero.exp_sub]
  congr 1
  push_cast
  ring

end S_IsDedekindDomain_HeightOneSpectrum_valuation_eq_ofAdd_neg_count_spanSingleton
end P2MW

-- merged from Theorems/Thm_IsDedekindDomain_HeightOneSpectrum_valuation_eq_ofAdd_neg_count_spanSingleton.lean
section
open IsDedekindDomain FractionalIdeal
open scoped nonZeroDivisors
theorem IsDedekindDomain.HeightOneSpectrum.valuation_eq_ofAdd_neg_count_spanSingleton
    {R : Type*} [CommRing R] [IsDedekindDomain R] {K : Type*} [Field K]
    [Algebra R K] [IsFractionRing R K] (v : HeightOneSpectrum R) (x : K) (hx : x ≠ 0) :
    v.valuation K x =
      (↑(Multiplicative.ofAdd (-(FractionalIdeal.count K v (FractionalIdeal.spanSingleton R⁰ x)))) :
        WithZero (Multiplicative ℤ)) := by p2m_exact_reverting @_root_.P2MW.S_IsDedekindDomain_HeightOneSpectrum_valuation_eq_ofAdd_neg_count_spanSingleton.solution

end
