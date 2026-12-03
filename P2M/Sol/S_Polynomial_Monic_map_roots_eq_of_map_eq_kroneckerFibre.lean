import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.DirectSum.Internal
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.IsFormallyReal
import Mathlib.AlgebraicGeometry.FunctionField
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.MarkovCategory.Positive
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
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.Valuation.LocalSubring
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
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.DirectSum.Algebra
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.CopyDiscardCategory.Deterministic
import Mathlib.CategoryTheory.MarkovCategory.Basic
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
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
import Mathlib.MeasureTheory.Measure.FiniteMeasure
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Interval.Basic
import Mathlib.RepresentationTheory.Homological.GroupCohomology.Basic
import Mathlib.RepresentationTheory.Invariants
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LocalRing.LocalSubring
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.Valuation.Integral
import Mathlib.Tactic.Algebra.AlgebraNF
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Polynomial_Monic_map_roots_eq_of_map_eq_kroneckerFibre

set_option autoImplicit false

open Polynomial

namespace Ws14Port

theorem mem_of_mem_roots_map_of_monic {L : Type*} [Field L] {A : ValuationSubring L}
    {P : Polynomial A} (hP : P.Monic) {r : L}
    (hr : r ∈ (P.map (algebraMap A L)).roots) : r ∈ A := by
  have hint : IsIntegral A r := by
    refine ⟨P, hP, ?_⟩
    rw [Polynomial.eval₂_eq_eval_map]
    exact (Polynomial.mem_roots'.mp hr).2
  obtain ⟨s, hs⟩ := IsIntegrallyClosed.isIntegral_iff.mp hint
  rw [← hs]
  exact s.2

theorem exists_multiset_map_monic_eq_prod {L : Type*} [Field L] [IsAlgClosed L]
    {A : ValuationSubring L} {P : Polynomial A} (hP : P.Monic) :
    ∃ s : Multiset A, s.map (algebraMap A L) = (P.map (algebraMap A L)).roots ∧
      P = (s.map fun t => Polynomial.X - Polynomial.C t).prod := by
  classical
  have hinj : Function.Injective (algebraMap A L) := fun x y h => Subtype.ext h
  have hfact : ((P.map (algebraMap A L)).roots.map
      fun t => Polynomial.X - Polynomial.C t).prod = P.map (algebraMap A L) :=
    Polynomial.prod_multiset_X_sub_C_of_monic_of_roots_card_eq (hP.map _)
      (IsAlgClosed.splits _).natDegree_eq_card_roots.symm
  set s : Multiset A := ((P.map (algebraMap A L)).roots).attach.map
    (fun r => (⟨r.1, mem_of_mem_roots_map_of_monic hP r.2⟩ : A)) with hs
  have hsmap : s.map (algebraMap A L) = (P.map (algebraMap A L)).roots := by
    rw [hs, Multiset.map_map]
    conv_rhs => rw [← Multiset.attach_map_val ((P.map (algebraMap A L)).roots)]
    exact Multiset.map_congr rfl fun r _ => rfl
  refine ⟨s, hsmap, ?_⟩
  apply Polynomial.map_injective (algebraMap A L) hinj
  have hprodmap : (((s.map fun t => Polynomial.X - Polynomial.C t)).prod).map
      (algebraMap A L)
      = ((s.map fun t => Polynomial.X - Polynomial.C t).map
          (Polynomial.map (algebraMap A L))).prod := by
    rw [← Polynomial.coe_mapRingHom]
    exact map_multiset_prod (Polynomial.mapRingHom (algebraMap A L))
      (s.map fun t => Polynomial.X - Polynomial.C t)
  rw [hprodmap, Multiset.map_map,
    show (Polynomial.map (algebraMap A L) ∘ fun t : A => Polynomial.X - Polynomial.C t)
      = ((fun u : L => Polynomial.X - Polynomial.C u) ∘ (algebraMap A L)) from
      funext fun t => by simp [Polynomial.map_sub],
    ← Multiset.map_map, hsmap]
  exact hfact.symm

theorem roots_map_red_of_monic {L : Type*} [Field L] [IsAlgClosed L] {A : ValuationSubring L}
    {k : Type*} [Field k] (red : A →+* k) {P : Polynomial A} (hP : P.Monic) (r : L → k)
    (hr : ∀ a : A, r a = red a) :
    (P.map red).roots = ((P.map (algebraMap A L)).roots).map r := by
  classical
  obtain ⟨s, hsmap, hsfact⟩ := exists_multiset_map_monic_eq_prod (A := A) hP
  have hleft : (P.map red).roots = s.map red := by
    have hfact : P.map red
        = ((s.map red).map fun t => Polynomial.X - Polynomial.C t).prod := by
      conv_lhs => rw [hsfact]
      rw [Polynomial.map_multiset_prod, Multiset.map_map, Multiset.map_map]
      congr 1
      refine Multiset.map_congr rfl fun t _ => ?_
      simp [Polynomial.map_sub]
    rw [hfact, Polynomial.roots_multiset_prod_X_sub_C]
  have hright : ((P.map (algebraMap A L)).roots).map r = s.map red := by
    rw [← hsmap, Multiset.map_map]
    refine Multiset.map_congr rfl fun t _ => ?_
    exact hr t
  rw [hleft, hright]

theorem C_sub_X_pow_eq_neg_pow {k : Type*} [Field k] (q : ℕ) [hq : Fact q.Prime] [CharP k q]
    (a b : k) (hb : b ^ q = a) :
    (Polynomial.C a - Polynomial.X ^ q : Polynomial k) = -((Polynomial.X - Polynomial.C b) ^ q) := by
  haveI : ExpChar (Polynomial k) q := by
    haveI : ExpChar k q := ExpChar.prime hq.out
    infer_instance
  rw [sub_pow_expChar, ← Polynomial.C_pow, hb]
  ring

theorem roots_kroneckerFibre {k : Type*} [Field k] (q : ℕ) [hq : Fact q.Prime] [CharP k q]
    (a b : k) (hb : b ^ q = a) :
    ((Polynomial.C (a ^ q) - Polynomial.X) * (Polynomial.C a - Polynomial.X ^ q)).roots
      = {a ^ q} + q • ({b} : Multiset k) := by
  have h1 : (Polynomial.C (a ^ q) - Polynomial.X : Polynomial k) = -(Polynomial.X - Polynomial.C (a ^ q)) := by ring
  have hne1 : (Polynomial.X - Polynomial.C (a ^ q) : Polynomial k) ≠ 0 := Polynomial.X_sub_C_ne_zero _
  have hne2 : ((Polynomial.X - Polynomial.C b) ^ q : Polynomial k) ≠ 0 := pow_ne_zero _ (Polynomial.X_sub_C_ne_zero _)
  rw [h1, C_sub_X_pow_eq_neg_pow q a b hb, neg_mul_neg, Polynomial.roots_mul (mul_ne_zero hne1 hne2),
    Polynomial.roots_X_sub_C, Polynomial.roots_pow, Polynomial.roots_X_sub_C]

end Ws14Port

theorem solution
    {L : Type*} [Field L] [IsAlgClosed L] {A : ValuationSubring L}
    {k : Type*} [Field k] (q : ℕ) [Fact q.Prime] [CharP k q]
    (red : A →+* k) (r : L → k) (hr : ∀ a : A, r a = red a)
    {P : Polynomial A} (hP : P.Monic) (a b : k) (hb : b ^ q = a)
    (hred : P.map red = (Polynomial.C (a ^ q) - Polynomial.X) * (Polynomial.C a - Polynomial.X ^ q)) :
    ((P.map (algebraMap A L)).roots).map r = {a ^ q} + q • ({b} : Multiset k) := by
  rw [← Ws14Port.roots_map_red_of_monic red hP r hr, hred, Ws14Port.roots_kroneckerFibre q a b hb]

end S_Polynomial_Monic_map_roots_eq_of_map_eq_kroneckerFibre
end P2MW

-- merged from Theorems/Thm_Polynomial_Monic_map_roots_eq_of_map_eq_kroneckerFibre.lean
section
set_option autoImplicit false

open Polynomial
theorem Polynomial.Monic.map_roots_eq_of_map_eq_kroneckerFibre
    {L : Type*} [Field L] [IsAlgClosed L] {A : ValuationSubring L}
    {k : Type*} [Field k] (q : ℕ) [Fact q.Prime] [CharP k q]
    (red : A →+* k) (r : L → k) (hr : ∀ a : A, r a = red a)
    {P : Polynomial A} (hP : P.Monic) (a b : k) (hb : b ^ q = a)
    (hred : P.map red = (Polynomial.C (a ^ q) - Polynomial.X) * (Polynomial.C a - Polynomial.X ^ q)) :
    ((P.map (algebraMap A L)).roots).map r = {a ^ q} + q • ({b} : Multiset k) := by p2m_exact_reverting @_root_.P2MW.S_Polynomial_Monic_map_roots_eq_of_map_eq_kroneckerFibre.solution

end
