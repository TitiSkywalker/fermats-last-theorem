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
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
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
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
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
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_CerednikDrinfeld_isAlgClosed_and_charP_quotient_of_isMaximal_of_forall_monic

set_option autoImplicit false

theorem solution
    {r : ℕ} [Fact r.Prime]
    (𝒪 : Type) [CommRing 𝒪] (π : 𝒪) (hunr : Ideal.span {((r : ℕ) : 𝒪)} = Ideal.span {π})
    (Onr : Type) [CommRing Onr] [Algebra 𝒪 Onr]
    (hOnr_max : (Ideal.span {algebraMap 𝒪 Onr π}).IsMaximal)
    (hOnr_closed : ∀ p : Polynomial Onr, p.Monic → 0 < p.natDegree → ∃ x : Onr, Polynomial.eval x p ∈ Ideal.span {algebraMap 𝒪 Onr π}) :
    @IsAlgClosed (Onr ⧸ Ideal.span {algebraMap 𝒪 Onr π}) (@Ideal.Quotient.field Onr _ (Ideal.span {algebraMap 𝒪 Onr π}) hOnr_max) ∧
      CharP (Onr ⧸ Ideal.span {algebraMap 𝒪 Onr π}) r := by
  classical
  set 𝔭 : Ideal Onr := Ideal.span {algebraMap 𝒪 Onr π} with h𝔭
  haveI := hOnr_max
  letI F : Field (Onr ⧸ 𝔭) := Ideal.Quotient.field 𝔭
  haveI : Nontrivial (Onr ⧸ 𝔭) := Ideal.Quotient.nontrivial_iff.2 hOnr_max.ne_top
  refine ⟨?_, ?_⟩
  · apply IsAlgClosed.of_exists_root
    intro p hp hirr
    have hsurj : Function.Surjective (Ideal.Quotient.mk 𝔭) := Ideal.Quotient.mk_surjective
    have hlift : p ∈ Polynomial.lifts (Ideal.Quotient.mk 𝔭) := by
      obtain ⟨q, hq⟩ := Polynomial.map_surjective (Ideal.Quotient.mk 𝔭) hsurj p
      exact ⟨q, hq⟩
    obtain ⟨q, hqmap, hqdeg, hqmonic⟩ := Polynomial.lifts_and_degree_eq_and_monic hlift hp
    have hpdeg : 0 < p.natDegree := Polynomial.natDegree_pos_iff_degree_pos.2 (Polynomial.degree_pos_of_irreducible hirr)
    have hqnat : 0 < q.natDegree := by
      rw [Polynomial.natDegree_pos_iff_degree_pos, hqdeg, ← Polynomial.natDegree_pos_iff_degree_pos]; exact hpdeg
    obtain ⟨x, hx⟩ := hOnr_closed q hqmonic hqnat
    refine ⟨Ideal.Quotient.mk 𝔭 x, ?_⟩
    rw [← hqmap, Polynomial.eval_map, Polynomial.eval₂_at_apply, Ideal.Quotient.eq_zero_iff_mem]
    exact hx
  · apply (CharP.charP_iff_prime_eq_zero (Fact.out : r.Prime)).2
    have hr : ((r : ℕ) : 𝒪) ∈ Ideal.span {π} := by rw [← hunr]; exact Ideal.subset_span (Set.mem_singleton _)
    obtain ⟨a, ha⟩ := Ideal.mem_span_singleton'.1 hr
    have : ((r : ℕ) : Onr ⧸ 𝔭) = Ideal.Quotient.mk 𝔭 (algebraMap 𝒪 Onr ((r : ℕ) : 𝒪)) := by
      rw [map_natCast, map_natCast]
    rw [this, Ideal.Quotient.eq_zero_iff_mem, ← ha, map_mul]
    exact Ideal.mul_mem_left _ _ (Ideal.subset_span (Set.mem_singleton _))

end S_CerednikDrinfeld_isAlgClosed_and_charP_quotient_of_isMaximal_of_forall_monic
end P2MW

-- merged from Theorems/Thm_CerednikDrinfeld_isAlgClosed_and_charP_quotient_of_isMaximal_of_forall_monic.lean
section
set_option autoImplicit false

theorem CerednikDrinfeld.isAlgClosed_and_charP_quotient_of_isMaximal_of_forall_monic
    {r : ℕ} [Fact r.Prime]
    (𝒪 : Type) [CommRing 𝒪] (π : 𝒪) (hunr : Ideal.span {((r : ℕ) : 𝒪)} = Ideal.span {π})
    (Onr : Type) [CommRing Onr] [Algebra 𝒪 Onr]
    (hOnr_max : (Ideal.span {algebraMap 𝒪 Onr π}).IsMaximal)
    (hOnr_closed : ∀ p : Polynomial Onr, p.Monic → 0 < p.natDegree → ∃ x : Onr, Polynomial.eval x p ∈ Ideal.span {algebraMap 𝒪 Onr π}) :
    @IsAlgClosed (Onr ⧸ Ideal.span {algebraMap 𝒪 Onr π}) (@Ideal.Quotient.field Onr _ (Ideal.span {algebraMap 𝒪 Onr π}) hOnr_max) ∧
      CharP (Onr ⧸ Ideal.span {algebraMap 𝒪 Onr π}) r := by p2m_exact_reverting @_root_.P2MW.S_CerednikDrinfeld_isAlgClosed_and_charP_quotient_of_isMaximal_of_forall_monic.solution

end
