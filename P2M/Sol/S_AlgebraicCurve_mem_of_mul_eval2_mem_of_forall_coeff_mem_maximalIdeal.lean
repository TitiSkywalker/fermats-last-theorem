import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.SpecialFunctions.Bernstein
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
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
import Mathlib.NumberTheory.NumberField.Cyclotomic.Ideal
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.Valuation.LocalSubring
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
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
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
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Commutator.Finite
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.Cyclotomic.Basic
import Mathlib.NumberTheory.NumberField.Ideal.KummerDedekind
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.LocalRing.LocalSubring
import Mathlib.RingTheory.Polynomial.Bernstein
import Mathlib.RingTheory.Polynomial.Cyclotomic.Factorization
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.RootsOfUnity.CyclotomicUnits
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.Valuation.Integral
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

namespace P2MW.S_AlgebraicCurve_mem_of_mul_eval2_mem_of_forall_coeff_mem_maximalIdeal

set_option autoImplicit false

open IsLocalRing

theorem solution
    {L : Type*} [Field L] [IsAlgClosed L] (A : ValuationSubring L)
    {F : Type*} [Field F] [Algebra L F] (S : Subring F)
    (hAS : ∀ a : ↥A, algebraMap L F (a : L) ∈ S) (T : F) (hT : T ∈ S) (f : F)
    (P : Polynomial ↥A) (hP : P.Monic) (hPc : ∀ i : ℕ, i < P.natDegree → P.coeff i ∈ maximalIdeal ↥A)
    (hfP : f * Polynomial.eval₂ ((algebraMap L F).comp (algebraMap ↥A L)) T P ∈ S)
    (hc : ∀ c : ↥A, c ∈ maximalIdeal ↥A →
      ∃ O : Subring F, S ≤ O ∧ f ∈ O ∧ ∀ u : F, u ∈ O → u * (T - algebraMap L F (c : L)) ∈ S → u ∈ S) :
    f ∈ S := by
  classical

  set ι : ↥A →+* F := (algebraMap L F).comp (algebraMap (↥A) L) with hι
  have hιa : ∀ a : ↥A, ι a = algebraMap L F (a : L) := fun a => rfl

  set PL : Polynomial L := P.map (algebraMap (↥A) L) with hPL
  have hPLm : PL.Monic := hP.map _
  have hcard : PL.roots.card = PL.natDegree := IsAlgClosed.card_roots_eq_natDegree
  have hprod : (PL.roots.map fun a => Polynomial.X - Polynomial.C a).prod = PL :=
    Polynomial.prod_multiset_X_sub_C_of_monic_of_roots_card_eq hPLm hcard
  have hroots : ∀ r ∈ PL.roots, ∃ c : ↥A, c ∈ maximalIdeal ↥A ∧ (c : L) = r := by
    intro r hr
    have hr0 : PL.eval r = 0 := (Polynomial.mem_roots hPLm.ne_zero).mp hr |>.eq_zero

    have hint : IsIntegral (↥A) r := ⟨P, hP, by rwa [Polynomial.eval_map] at hr0⟩
    obtain ⟨c, hc⟩ := (IsIntegrallyClosed.isIntegral_iff (R := ↥A) (K := L)).mp hint
    refine ⟨c, ?_, hc⟩

    have hPc0 : P.eval c = 0 := by
      have h1 : algebraMap (↥A) L (P.eval c) = 0 := by
        rw [← Polynomial.eval₂_at_apply, Polynomial.eval₂_eq_eval_map, hc]
        exact hr0
      exact (map_eq_zero_iff _ (IsFractionRing.injective (↥A) L)).mp h1
    have hsum := Polynomial.eval_eq_sum_range (p := P) c
    rw [Finset.sum_range_succ, hP.coeff_natDegree, one_mul, hPc0] at hsum
    have hpow : c ^ P.natDegree ∈ maximalIdeal ↥A := by
      have : c ^ P.natDegree = -∑ i ∈ Finset.range P.natDegree, P.coeff i * c ^ i := by
        linear_combination -hsum
      rw [this]
      exact Submodule.neg_mem _ (Ideal.sum_mem _ fun i hi =>
        Ideal.mul_mem_right _ _ (hPc i (Finset.mem_range.mp hi)))
    exact Ideal.IsPrime.mem_of_pow_mem inferInstance _ hpow

  have heval : Polynomial.eval₂ ι T P = (PL.roots.map fun r => T - algebraMap L F r).prod := by
    rw [Polynomial.eval₂_eq_eval_map]
    have : P.map ι = ((PL.roots.map fun a => Polynomial.X - Polynomial.C a).prod).map (algebraMap L F) := by
      rw [hprod, hPL, Polynomial.map_map]
    rw [this, Polynomial.map_multiset_prod, Polynomial.eval_multiset_prod, Multiset.map_map,
      Multiset.map_map]
    congr 1
    apply Multiset.map_congr rfl
    intro r _
    simp
  rw [heval] at hfP

  suffices key : ∀ m : Multiset L, (∀ r ∈ m, ∃ c : ↥A, c ∈ maximalIdeal ↥A ∧ (c : L) = r) →
      f * (m.map fun r => T - algebraMap L F r).prod ∈ S → f ∈ S from
    key PL.roots hroots hfP
  intro m
  induction m using Multiset.induction_on with
  | empty => intro _ h1; simpa using h1
  | cons r m ih =>
    intro hm hfm
    obtain ⟨c, hcm, hcr⟩ := hm r (Multiset.mem_cons_self r m)
    obtain ⟨O, hSO, hfO, hcancel⟩ := hc c hcm
    have hm' : ∀ r' ∈ m, ∃ c : ↥A, c ∈ maximalIdeal ↥A ∧ (c : L) = r' :=
      fun r' hr' => hm r' (Multiset.mem_cons_of_mem hr')

    have hprodS : (m.map fun r => T - algebraMap L F r).prod ∈ S := by
      apply Subring.multiset_prod_mem
      intro y hy
      obtain ⟨r', hr', rfl⟩ := Multiset.mem_map.mp hy
      obtain ⟨c', -, hc'⟩ := hm' r' hr'
      rw [← hc']
      exact S.sub_mem hT (hAS c')
    apply ih hm'
    apply hcancel _ (O.mul_mem hfO (hSO hprodS))
    rw [Multiset.map_cons, Multiset.prod_cons] at hfm
    rw [hcr]
    have : f * (m.map fun r => T - algebraMap L F r).prod * (T - algebraMap L F r)
        = f * ((T - algebraMap L F r) * (m.map fun r => T - algebraMap L F r).prod) := by ring
    rw [this]
    exact hfm

end S_AlgebraicCurve_mem_of_mul_eval2_mem_of_forall_coeff_mem_maximalIdeal
end P2MW

-- merged from Theorems/Thm_AlgebraicCurve_mem_of_mul_eval2_mem_of_forall_coeff_mem_maximalIdeal.lean
section
set_option autoImplicit false

open IsLocalRing

theorem AlgebraicCurve.mem_of_mul_eval2_mem_of_forall_coeff_mem_maximalIdeal
    {L : Type*} [Field L] [IsAlgClosed L] (A : ValuationSubring L)
    {F : Type*} [Field F] [Algebra L F] (S : Subring F)
    (hAS : ∀ a : ↥A, algebraMap L F (a : L) ∈ S) (T : F) (hT : T ∈ S) (f : F)
    (P : Polynomial ↥A) (hP : P.Monic) (hPc : ∀ i : ℕ, i < P.natDegree → P.coeff i ∈ maximalIdeal ↥A)
    (hfP : f * Polynomial.eval₂ ((algebraMap L F).comp (algebraMap ↥A L)) T P ∈ S)
    (hc : ∀ c : ↥A, c ∈ maximalIdeal ↥A →
      ∃ O : Subring F, S ≤ O ∧ f ∈ O ∧ ∀ u : F, u ∈ O → u * (T - algebraMap L F (c : L)) ∈ S → u ∈ S) :
    f ∈ S := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicCurve_mem_of_mul_eval2_mem_of_forall_coeff_mem_maximalIdeal.solution

end
