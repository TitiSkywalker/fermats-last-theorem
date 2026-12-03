import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.ModelTheory.Graph
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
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
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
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
import Mathlib.ModelTheory.Satisfiability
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
import Mathlib.Topology.Algebra.LinearMapCompletion
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Algebra_isAlgebraic_zmod_quotient_of_card_quotient_eq_of_forall_exists_monic_aeval_mem

set_option autoImplicit false

theorem solution
    {r : ℕ} [Fact r.Prime]
    (𝒪 : Type) [CommRing 𝒪] (π : 𝒪) (hres : Nat.card (𝒪 ⧸ Ideal.span {π}) = r)
    (Onr : Type) [CommRing Onr] [Algebra 𝒪 Onr]
    (hOnr_alg : ∀ x : Onr, ∃ p : Polynomial 𝒪, p.Monic ∧ Polynomial.aeval x p ∈ Ideal.span {algebraMap 𝒪 Onr π})
    [CharP (Onr ⧸ Ideal.span {algebraMap 𝒪 Onr π}) r] :
    letI : Algebra (ZMod r) (Onr ⧸ Ideal.span {algebraMap 𝒪 Onr π}) :=
      (ZMod.castHom (dvd_refl r) (Onr ⧸ Ideal.span {algebraMap 𝒪 Onr π})).toAlgebra
    Algebra.IsAlgebraic (ZMod r) (Onr ⧸ Ideal.span {algebraMap 𝒪 Onr π}) := by
  classical

  set I : Ideal Onr := Ideal.span {algebraMap 𝒪 Onr π} with hI
  set k₀ := Onr ⧸ Ideal.span {algebraMap 𝒪 Onr π}
  letI algk : Algebra (ZMod r) (Onr ⧸ Ideal.span {algebraMap 𝒪 Onr π}) :=
    (ZMod.castHom (dvd_refl r) (Onr ⧸ Ideal.span {algebraMap 𝒪 Onr π})).toAlgebra
  have hr : r.Prime := Fact.out

  let ψ : 𝒪 →+* Onr ⧸ Ideal.span {algebraMap 𝒪 Onr π} :=
    (Ideal.Quotient.mk (Ideal.span {algebraMap 𝒪 Onr π})).comp (algebraMap 𝒪 Onr)
  have hψπ : ∀ a ∈ Ideal.span {π}, ψ a = 0 := by
    intro a ha
    rw [Ideal.mem_span_singleton] at ha
    obtain ⟨b, rfl⟩ := ha
    show (Ideal.Quotient.mk _) (algebraMap 𝒪 Onr (π * b)) = 0
    rw [map_mul, Ideal.Quotient.eq_zero_iff_mem]
    exact Ideal.mul_mem_right _ _ (Ideal.subset_span rfl)
  let ψbar : 𝒪 ⧸ Ideal.span {π} →+* Onr ⧸ Ideal.span {algebraMap 𝒪 Onr π} :=
    Ideal.Quotient.lift (Ideal.span {π}) ψ hψπ

  haveI : Finite (𝒪 ⧸ Ideal.span {π}) := Nat.finite_of_card_ne_zero (by rw [hres]; exact hr.ne_zero)
  letI : Fintype (𝒪 ⧸ Ideal.span {π}) := Fintype.ofFinite _
  have hcard : Fintype.card (𝒪 ⧸ Ideal.span {π}) = r := by rw [← Nat.card_eq_fintype_card]; exact hres
  let e : ZMod r ≃+* 𝒪 ⧸ Ideal.span {π} := ZMod.ringEquivOfPrime _ hr hcard

  have hψbar : ψbar.comp e.toRingHom = algebraMap (ZMod r) (Onr ⧸ Ideal.span {algebraMap 𝒪 Onr π}) :=
    Subsingleton.elim _ _

  let χ : 𝒪 →+* ZMod r := e.symm.toRingHom.comp (Ideal.Quotient.mk (Ideal.span {π}))
  have hχ : (algebraMap (ZMod r) (Onr ⧸ Ideal.span {algebraMap 𝒪 Onr π})).comp χ = ψ := by
    rw [← hψbar]
    ext a
    show ψbar (e (e.symm (Ideal.Quotient.mk (Ideal.span {π}) a))) = ψ a
    rw [RingEquiv.apply_symm_apply]
    rfl

  refine ⟨fun y => ?_⟩
  obtain ⟨x, rfl⟩ := Ideal.Quotient.mk_surjective y
  obtain ⟨p, hp, hpx⟩ := hOnr_alg x
  refine ⟨p.map χ, (hp.map χ).ne_zero, ?_⟩
  rw [Polynomial.aeval_def, Polynomial.eval₂_map, hχ]
  have h := Polynomial.hom_eval₂ p (algebraMap 𝒪 Onr) (Ideal.Quotient.mk (Ideal.span {algebraMap 𝒪 Onr π})) x
  rw [← Polynomial.aeval_def] at h
  rw [← h, Ideal.Quotient.eq_zero_iff_mem]
  exact hpx

end S_Algebra_isAlgebraic_zmod_quotient_of_card_quotient_eq_of_forall_exists_monic_aeval_mem
end P2MW

-- merged from Theorems/Thm_Algebra_isAlgebraic_zmod_quotient_of_card_quotient_eq_of_forall_exists_monic_aeval_mem.lean
section
set_option autoImplicit false

theorem Algebra.isAlgebraic_zmod_quotient_of_card_quotient_eq_of_forall_exists_monic_aeval_mem
    {r : ℕ} [Fact r.Prime]
    (𝒪 : Type) [CommRing 𝒪] (π : 𝒪) (hres : Nat.card (𝒪 ⧸ Ideal.span {π}) = r)
    (Onr : Type) [CommRing Onr] [Algebra 𝒪 Onr]
    (hOnr_alg : ∀ x : Onr, ∃ p : Polynomial 𝒪, p.Monic ∧ Polynomial.aeval x p ∈ Ideal.span {algebraMap 𝒪 Onr π})
    [CharP (Onr ⧸ Ideal.span {algebraMap 𝒪 Onr π}) r] :
    letI : Algebra (ZMod r) (Onr ⧸ Ideal.span {algebraMap 𝒪 Onr π}) :=
      (ZMod.castHom (dvd_refl r) (Onr ⧸ Ideal.span {algebraMap 𝒪 Onr π})).toAlgebra
    Algebra.IsAlgebraic (ZMod r) (Onr ⧸ Ideal.span {algebraMap 𝒪 Onr π}) := by p2m_exact_reverting @_root_.P2MW.S_Algebra_isAlgebraic_zmod_quotient_of_card_quotient_eq_of_forall_exists_monic_aeval_mem.solution

end
