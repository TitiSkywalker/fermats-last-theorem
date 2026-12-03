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
import Mathlib.RingTheory.AdicCompletion.Algebra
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
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_IsLocalRing_exists_ringEquiv_adicCompletion_maximalIdeal_comp_algebraMap_of_ringEquiv

set_option autoImplicit false

namespace LIsoAux

open IsLocalRing

variable {R S : Type*} [CommRing R] [CommRing S] [IsLocalRing R] [IsLocalRing S]

theorem map_maximalIdeal (e : R ≃+* S) : (maximalIdeal R).map (e : R →+* S) = maximalIdeal S := by
  haveI : ((maximalIdeal R).map e).IsMaximal := Ideal.map_isMaximal_of_equiv e
  exact IsLocalRing.eq_maximalIdeal this

theorem map_maximalIdeal_pow (e : R ≃+* S) (n : ℕ) :
    maximalIdeal S ^ n = ((maximalIdeal R) ^ n).map (e : R →+* S) := by
  rw [Ideal.map_pow, map_maximalIdeal]

def quotEquiv (e : R ≃+* S) (n : ℕ) : R ⧸ maximalIdeal R ^ n ≃+* S ⧸ maximalIdeal S ^ n :=
  Ideal.quotientEquiv (maximalIdeal R ^ n) (maximalIdeal S ^ n) e (map_maximalIdeal_pow e n)

theorem quotEquiv_mk (e : R ≃+* S) (n : ℕ) (x : R) :
    quotEquiv e n (Ideal.Quotient.mk _ x) = Ideal.Quotient.mk _ (e x) :=
  Ideal.quotientEquiv_mk _ _ _ _ x

theorem factorPow_evalₐ (I : Ideal R) {m n : ℕ} (hle : m ≤ n) (x : AdicCompletion I R) :
    Ideal.Quotient.factorPow I hle (AdicCompletion.evalₐ I n x) = AdicCompletion.evalₐ I m x := by
  obtain ⟨y, rfl⟩ := AdicCompletion.mk_surjective I R x
  rw [AdicCompletion.evalₐ_mk, AdicCompletion.evalₐ_mk]
  simp only [Ideal.Quotient.factorPow, Ideal.Quotient.factor_mk]
  exact AdicCompletion.Ideal.mk_eq_mk I hle y

noncomputable def fam (e : R ≃+* S) (n : ℕ) : AdicCompletion (maximalIdeal R) R →+* S ⧸ maximalIdeal S ^ n :=
  ((quotEquiv e n).toRingHom).comp (AdicCompletion.evalₐ (maximalIdeal R) n).toRingHom

theorem fam_compat (e : R ≃+* S) : ∀ {m n : ℕ} (hle : m ≤ n),
    (Ideal.Quotient.factorPow (maximalIdeal S) hle).comp (fam e n) = fam e m := by
      intro m n hle
      simp only [fam]
      apply RingHom.ext
      intro x
      simp only [RingHom.coe_comp, Function.comp_apply, AlgHom.toRingHom_eq_coe, AlgHom.coe_toRingHom,
        RingEquiv.toRingHom_eq_coe, RingHom.coe_coe]
      rw [← factorPow_evalₐ (maximalIdeal R) hle x]
      obtain ⟨y, hy⟩ := Ideal.Quotient.mk_surjective (AdicCompletion.evalₐ (maximalIdeal R) n x)
      rw [← hy]
      simp only [Ideal.Quotient.factorPow, Ideal.Quotient.factor_mk, quotEquiv_mk]

noncomputable def complMap (e : R ≃+* S) :
    AdicCompletion (maximalIdeal R) R →+* AdicCompletion (maximalIdeal S) S :=
  AdicCompletion.liftRingHom (maximalIdeal S) (fam e) (fam_compat e)

theorem evalₐ_complMap (e : R ≃+* S) (n : ℕ) (x : AdicCompletion (maximalIdeal R) R) :
    AdicCompletion.evalₐ (maximalIdeal S) n (complMap e x) =
      quotEquiv e n (AdicCompletion.evalₐ (maximalIdeal R) n x) := by
  show AdicCompletion.evalₐ (maximalIdeal S) n (AdicCompletion.liftRingHom (maximalIdeal S) (fam e) (fam_compat e) x) = _
  rw [AdicCompletion.evalₐ_liftRingHom (maximalIdeal S) (fam e) (fam_compat e) n x]
  rfl

theorem complMap_symm_complMap (e : R ≃+* S) (x : AdicCompletion (maximalIdeal R) R) :
    complMap e.symm (complMap e x) = x := by
  apply AdicCompletion.ext_evalₐ
  intro n
  rw [evalₐ_complMap, evalₐ_complMap]
  obtain ⟨y, hy⟩ := Ideal.Quotient.mk_surjective (AdicCompletion.evalₐ (maximalIdeal R) n x)
  rw [← hy, quotEquiv_mk, quotEquiv_mk, RingEquiv.symm_apply_apply]

theorem complMap_of (e : R ≃+* S) (r : R) :
    complMap e (AdicCompletion.of (maximalIdeal R) R r) = AdicCompletion.of (maximalIdeal S) S (e r) := by
  apply AdicCompletion.ext_evalₐ
  intro n
  rw [evalₐ_complMap, AdicCompletion.evalₐ_of, AdicCompletion.evalₐ_of, quotEquiv_mk]

end LIsoAux

open LIsoAux in
theorem solution
    {R S : Type*} [CommRing R] [CommRing S] [IsLocalRing R] [IsLocalRing S] (e : R ≃+* S) :
    ∃ ê : AdicCompletion (IsLocalRing.maximalIdeal R) R ≃+* AdicCompletion (IsLocalRing.maximalIdeal S) S,
      ∀ r : R, ê (algebraMap R (AdicCompletion (IsLocalRing.maximalIdeal R) R) r) =
        algebraMap S (AdicCompletion (IsLocalRing.maximalIdeal S) S) (e r) := by
  refine ⟨RingEquiv.ofRingHom (complMap e) (complMap e.symm) ?_ ?_, ?_⟩
  · apply RingHom.ext; intro x
    have := complMap_symm_complMap e.symm x
    rw [RingEquiv.symm_symm] at this
    exact this
  · apply RingHom.ext; intro x
    exact complMap_symm_complMap e x
  · intro r
    show complMap e (AdicCompletion.of (IsLocalRing.maximalIdeal R) R r) = AdicCompletion.of (IsLocalRing.maximalIdeal S) S (e r)
    exact complMap_of e r

end S_IsLocalRing_exists_ringEquiv_adicCompletion_maximalIdeal_comp_algebraMap_of_ringEquiv
end P2MW

-- merged from Theorems/Thm_IsLocalRing_exists_ringEquiv_adicCompletion_maximalIdeal_comp_algebraMap_of_ringEquiv.lean
section
set_option autoImplicit false

theorem IsLocalRing.exists_ringEquiv_adicCompletion_maximalIdeal_comp_algebraMap_of_ringEquiv
    {R S : Type*} [CommRing R] [CommRing S] [IsLocalRing R] [IsLocalRing S] (e : R ≃+* S) :
    ∃ ê : AdicCompletion (IsLocalRing.maximalIdeal R) R ≃+* AdicCompletion (IsLocalRing.maximalIdeal S) S,
      ∀ r : R, ê (algebraMap R (AdicCompletion (IsLocalRing.maximalIdeal R) R) r) =
        algebraMap S (AdicCompletion (IsLocalRing.maximalIdeal S) S) (e r) := by p2m_exact_reverting @_root_.P2MW.S_IsLocalRing_exists_ringEquiv_adicCompletion_maximalIdeal_comp_algebraMap_of_ringEquiv.solution

end
