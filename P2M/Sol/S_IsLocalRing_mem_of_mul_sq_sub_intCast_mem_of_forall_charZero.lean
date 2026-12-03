import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Limits.Shapes.ConcreteCategory
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Num.Lemmas
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleModule.WedderburnArtin
import Mathlib.RingTheory.SimpleRing.Principal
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
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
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
import Mathlib.CategoryTheory.Limits.Shapes.Multiequalizer
import Mathlib.CategoryTheory.Limits.Types.Coproducts
import Mathlib.CategoryTheory.Limits.Types.Pullbacks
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
import Mathlib.Data.Nat.Bitwise
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Data.Nat.PSub
import Mathlib.Data.Nat.Size
import Mathlib.Data.Num.Bitwise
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
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleModule.Isotypic
import Mathlib.RingTheory.SimpleRing.Congr
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.SimpleRing.Matrix
import Mathlib.RingTheory.WittVector.Basic
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_IsLocalRing_mem_of_mul_sq_sub_intCast_mem_of_forall_charZero

set_option autoImplicit false

theorem solution
    {R : Type} [CommRing R] [IsLocalRing R] (r : R) (d : ℤ)
    (hmax : r ∈ IsLocalRing.maximalIdeal R)
    (hquad : ∀ 𝔭 : Ideal R, 𝔭.IsPrime → r * (r ^ 2 - (d : R)) ∈ 𝔭)
    (hzero : ∀ 𝔭 : Ideal R, 𝔭.IsPrime → CharZero (R ⧸ 𝔭) → r ∈ 𝔭)
    (𝔭 : Ideal R) (h𝔭 : 𝔭.IsPrime) : r ∈ 𝔭 := by
  classical
  rcases h𝔭.mem_or_mem (hquad 𝔭 h𝔭) with h | h
  · exact h

  have hle : 𝔭 ≤ IsLocalRing.maximalIdeal R := IsLocalRing.le_maximalIdeal h𝔭.ne_top
  have hdm : (d : R) ∈ IsLocalRing.maximalIdeal R := by
    have h1 : r ^ 2 - (d : R) ∈ IsLocalRing.maximalIdeal R := hle h
    have h2 : r ^ 2 ∈ IsLocalRing.maximalIdeal R := Ideal.pow_mem_of_mem _ hmax 2 (by norm_num)
    have h3 := Ideal.sub_mem _ h2 h1
    simpa using h3
  haveI : 𝔭.IsPrime := h𝔭
  obtain ⟨p, hp⟩ := CharP.exists (R ⧸ 𝔭)
  rcases CharP.char_is_prime_or_zero (R ⧸ 𝔭) p with hpp | hp0
  ·
    have hpmem : (p : R) ∈ 𝔭 := by
      rw [← Ideal.Quotient.eq_zero_iff_mem, map_natCast]
      exact CharP.cast_eq_zero (R ⧸ 𝔭) p
    have hpd : (p : ℤ) ∣ d := by
      by_contra hnd
      have hirr : Irreducible (p : ℤ) := (Nat.prime_iff_prime_int.mp hpp).irreducible
      have hcop : IsCoprime (p : ℤ) d := (Irreducible.coprime_iff_not_dvd hirr).mpr hnd
      obtain ⟨u, v, huv⟩ := hcop
      have h1 : (1 : R) ∈ IsLocalRing.maximalIdeal R := by
        have : ((u * p + v * d : ℤ) : R) ∈ IsLocalRing.maximalIdeal R := by
          push_cast
          exact Ideal.add_mem _ (Ideal.mul_mem_left _ _ (hle hpmem)) (Ideal.mul_mem_left _ _ hdm)
        rw [huv, Int.cast_one] at this
        exact this
      exact (Ideal.ne_top_iff_one _).mp (IsLocalRing.maximalIdeal.isMaximal R).ne_top h1
    obtain ⟨e, he⟩ := hpd
    have hdp : (d : R) ∈ 𝔭 := by
      rw [he]; push_cast
      exact Ideal.mul_mem_right _ _ hpmem
    have hr2 : r ^ 2 ∈ 𝔭 := by
      have := Ideal.add_mem _ h hdp
      simpa using this
    exact h𝔭.mem_of_pow_mem 2 hr2
  ·
    subst hp0
    haveI : CharZero (R ⧸ 𝔭) := CharP.charP_to_charZero (R ⧸ 𝔭)
    exact hzero 𝔭 h𝔭 inferInstance

end S_IsLocalRing_mem_of_mul_sq_sub_intCast_mem_of_forall_charZero
end P2MW

-- merged from Theorems/Thm_IsLocalRing_mem_of_mul_sq_sub_intCast_mem_of_forall_charZero.lean
section
set_option autoImplicit false

theorem IsLocalRing.mem_of_mul_sq_sub_intCast_mem_of_forall_charZero
    {R : Type} [CommRing R] [IsLocalRing R] (r : R) (d : ℤ)
    (hmax : r ∈ IsLocalRing.maximalIdeal R)
    (hquad : ∀ 𝔭 : Ideal R, 𝔭.IsPrime → r * (r ^ 2 - (d : R)) ∈ 𝔭)
    (hzero : ∀ 𝔭 : Ideal R, 𝔭.IsPrime → CharZero (R ⧸ 𝔭) → r ∈ 𝔭)
    (𝔭 : Ideal R) (h𝔭 : 𝔭.IsPrime) : r ∈ 𝔭 := by p2m_exact_reverting @_root_.P2MW.S_IsLocalRing_mem_of_mul_sq_sub_intCast_mem_of_forall_charZero.solution

end
