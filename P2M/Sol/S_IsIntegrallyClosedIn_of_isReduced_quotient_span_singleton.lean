import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.SpecialFunctions.Bernstein
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Action.Concrete
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Nat.Choose.Multinomial
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.Nilpotent
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.Bialgebra.Equiv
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
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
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
import Mathlib.Data.List.ToFinsupp
import Mathlib.Data.Nat.Factorial.DoubleFactorial
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Commutator.Finite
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
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Polynomial.Bernstein
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.ContinuousMap.Polynomial
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_IsIntegrallyClosedIn_of_isReduced_quotient_span_singleton

open Polynomial

namespace DedekindCritAux

theorem pow_natDegree_mem_of_aeval_scaleRoots_eq_zero {B : Type*} [CommRing B]
    {p : B[X]} (hp : p.Monic) {s b : B} (I : Ideal B) (hs : s ∈ I)
    (h : aeval b (p.scaleRoots s) = 0) : b ^ p.natDegree ∈ I := by
  have hsum : aeval b (p.scaleRoots s) =
      ∑ i ∈ Finset.range ((p.scaleRoots s).natDegree + 1), (p.scaleRoots s).coeff i * b ^ i := by
    rw [aeval_def, eval₂_eq_sum_range]
    rfl
  rw [h, natDegree_scaleRoots, Finset.sum_range_succ, coeff_scaleRoots, Nat.sub_self, pow_zero,
    mul_one, hp.coeff_natDegree, one_mul] at hsum
  have hrest : (∑ i ∈ Finset.range p.natDegree, (p.scaleRoots s).coeff i * b ^ i) ∈ I := by
    refine Ideal.sum_mem _ fun i hi => ?_
    rw [Finset.mem_range] at hi
    refine Ideal.mul_mem_right _ _ ?_
    rw [coeff_scaleRoots]
    refine Ideal.mul_mem_left _ _ ?_
    exact Ideal.pow_mem_of_mem I hs (p.natDegree - i) (by omega)
  have hb : b ^ p.natDegree = -(∑ i ∈ Finset.range p.natDegree, (p.scaleRoots s).coeff i * b ^ i) :=
    eq_neg_of_add_eq_zero_right hsum.symm
  rw [hb]
  exact I.neg_mem_iff.mpr hrest

theorem mem_span_of_isIntegral_mk' {B : Type*} [CommRing B] (ϖ : B)
    [IsReduced (B ⧸ Ideal.span {ϖ})]
    (L : Type*) [CommRing L] [Algebra B L] [IsLocalization.Away ϖ L]
    (hinj : Function.Injective (algebraMap B L))
    (m : ℕ) (b : B)
    (hz : IsIntegral B (IsLocalization.mk' L b (⟨ϖ ^ (m + 1), m + 1, rfl⟩ : Submonoid.powers ϖ))) :
    b ∈ Ideal.span {ϖ} := by
  obtain ⟨p, hp, hpz⟩ := hz
  have h1 := scaleRoots_aeval_eq_zero_of_aeval_mk'_eq_zero hpz
  rw [aeval_algebraMap_apply L b, map_eq_zero_iff _ hinj] at h1
  have hbn : b ^ p.natDegree ∈ Ideal.span {ϖ} :=
    pow_natDegree_mem_of_aeval_scaleRoots_eq_zero hp (Ideal.span {ϖ})
      (Ideal.pow_mem_of_mem _ (Ideal.subset_span (Set.mem_singleton ϖ)) (m + 1) (Nat.succ_pos m)) h1
  rw [← Ideal.Quotient.eq_zero_iff_mem]
  apply IsReduced.eq_zero
  refine ⟨p.natDegree, ?_⟩
  have := (Ideal.Quotient.eq_zero_iff_mem (I := Ideal.span {ϖ})).mpr hbn
  simpa only [map_pow] using this

end DedekindCritAux

open DedekindCritAux in
theorem solution
    {B : Type*} [CommRing B] (ϖ : B) (hϖ : ϖ ∈ nonZeroDivisors B)
    [IsReduced (B ⧸ Ideal.span {ϖ})]
    (L : Type*) [CommRing L] [Algebra B L] [IsLocalization.Away ϖ L] :
    IsIntegrallyClosedIn B L := by
  have hle : Submonoid.powers ϖ ≤ nonZeroDivisors B := (Submonoid.powers_le).mpr hϖ
  have hinj : Function.Injective (algebraMap B L) := IsLocalization.injective L hle
  rw [isIntegrallyClosedIn_iff]
  refine ⟨hinj, ?_⟩
  suffices key : ∀ (m : ℕ) (b : B),
      IsIntegral B (IsLocalization.mk' L b (⟨ϖ ^ m, m, rfl⟩ : Submonoid.powers ϖ)) →
      ∃ y, algebraMap B L y = IsLocalization.mk' L b (⟨ϖ ^ m, m, rfl⟩ : Submonoid.powers ϖ) by
    intro z hz
    obtain ⟨⟨b, s⟩, rfl⟩ := IsLocalization.mk'_surjective (Submonoid.powers ϖ) z
    obtain ⟨_, m, rfl⟩ := s
    exact key m b hz
  intro m
  induction m with
  | zero =>
    intro b _
    refine ⟨b, ?_⟩
    rw [IsLocalization.eq_mk'_iff_mul_eq]
    simp
  | succ m ih =>
    intro b hz
    have hb : b ∈ Ideal.span {ϖ} := mem_span_of_isIntegral_mk' ϖ L hinj m b hz
    obtain ⟨b', rfl⟩ := Ideal.mem_span_singleton'.mp hb
    have heq : IsLocalization.mk' L (b' * ϖ) (⟨ϖ ^ (m + 1), m + 1, rfl⟩ : Submonoid.powers ϖ) =
        IsLocalization.mk' L b' (⟨ϖ ^ m, m, rfl⟩ : Submonoid.powers ϖ) := by
      rw [IsLocalization.mk'_eq_iff_eq]
      congr 1
      simp only [pow_succ]
      ring
    rw [heq] at hz ⊢
    exact ih b' hz

end S_IsIntegrallyClosedIn_of_isReduced_quotient_span_singleton
end P2MW

-- merged from Theorems/Thm_IsIntegrallyClosedIn_of_isReduced_quotient_span_singleton.lean
section
theorem IsIntegrallyClosedIn.of_isReduced_quotient_span_singleton
    {B : Type*} [CommRing B] (ϖ : B) (hϖ : ϖ ∈ nonZeroDivisors B)
    [IsReduced (B ⧸ Ideal.span {ϖ})]
    (L : Type*) [CommRing L] [Algebra B L] [IsLocalization.Away ϖ L] :
    IsIntegrallyClosedIn B L := by p2m_exact_reverting @_root_.P2MW.S_IsIntegrallyClosedIn_of_isReduced_quotient_span_singleton.solution

end
