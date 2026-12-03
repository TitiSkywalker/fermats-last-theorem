import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Scheme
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
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.AdicCompletion.Functoriality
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
import Lean.Meta.Inductive
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.Spec
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Action.Basic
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
import Mathlib.LinearAlgebra.SModEq.Pointwise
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
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RingTheory.AdicCompletion.Algebra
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

namespace P2MW.S_AdicCompletion_exists_ringEquiv_of_forall_quotient_mk_comp_surjective_of_forall_ker_eq_pow

set_option autoImplicit false

namespace AdicCompletion
p2m_export "AdicCompletion" "evalₐ map mk liftRingHom of mk_surjective ext evalₐ_liftRingHom ext_evalₐ lift evalₐ_mk congr"
namespace AssemblyProof
p2m_open "AdicCompletion"

p2m_open "AdicCompletion P2MW.S_AdicCompletion_exists_ringEquiv_of_forall_quotient_mk_comp_surjective_of_forall_ker_eq_pow.AdicCompletion"

variable {R S : Type*} [CommRing R] [CommRing S]

theorem factorPow_evalₐ (I : Ideal R) {m n : ℕ} (hle : m ≤ n) (x : AdicCompletion I R) :
    Ideal.Quotient.factorPow I hle (evalₐ I n x) = evalₐ I m x := by
  obtain ⟨c, rfl⟩ := AdicCompletion.mk_surjective I R x
  rw [AdicCompletion.evalₐ_mk, AdicCompletion.evalₐ_mk]
  simp only [Ideal.Quotient.factorPow, Ideal.Quotient.factor_mk]
  have h : c m ≡ c n [SMOD (I ^ m • ⊤ : Ideal R)] := c.2 hle
  rw [SModEq.sub_mem, Ideal.smul_eq_mul, Ideal.mul_top] at h
  have h' : c n - c m ∈ I ^ m := by
    have := Submodule.neg_mem _ h
    rwa [neg_sub] at this
  exact Ideal.Quotient.eq.mpr h'

section Levelwise

variable (I : Ideal R) (J : Ideal S) (f : R →+* S)
  (hker : ∀ k : ℕ, RingHom.ker ((Ideal.Quotient.mk (J ^ k)).comp f) = I ^ k)
  (hsurj : ∀ k : ℕ, Function.Surjective ((Ideal.Quotient.mk (J ^ k)).comp f))

def ψ (k : ℕ) : R ⧸ I ^ k →+* S ⧸ J ^ k :=
  Ideal.Quotient.lift (I ^ k) ((Ideal.Quotient.mk (J ^ k)).comp f)
    (fun r hr => by rw [← RingHom.mem_ker, hker]; exact hr)

theorem ψ_mk (k : ℕ) (r : R) : ψ I J f hker k (Ideal.Quotient.mk (I ^ k) r) = Ideal.Quotient.mk (J ^ k) (f r) :=
  Ideal.Quotient.lift_mk _ _ _

theorem ψ_injective (k : ℕ) : Function.Injective (ψ I J f hker k) :=
  RingHom.lift_injective_of_ker_le_ideal (I ^ k) _ (le_of_eq (hker k))

theorem factorPow_comp_ψ {m n : ℕ} (hle : m ≤ n) :
    (Ideal.Quotient.factorPow J hle).comp (ψ I J f hker n) = (ψ I J f hker m).comp (Ideal.Quotient.factorPow I hle) := by
  refine Ideal.Quotient.ringHom_ext (RingHom.ext fun r => ?_)
  simp only [RingHom.comp_apply, ψ_mk, Ideal.Quotient.factorPow, Ideal.Quotient.factor_mk]

include hsurj in
theorem ψ_surjective (k : ℕ) : Function.Surjective (ψ I J f hker k) :=
  Ideal.Quotient.lift_surjective_of_surjective (I ^ k) _ (hsurj k)

noncomputable def e (k : ℕ) : R ⧸ I ^ k ≃+* S ⧸ J ^ k :=
  RingEquiv.ofBijective (ψ I J f hker k) ⟨ψ_injective I J f hker k, ψ_surjective I J f hker hsurj k⟩

theorem e_apply (k : ℕ) (q : R ⧸ I ^ k) : e I J f hker hsurj k q = ψ I J f hker k q := rfl

theorem compatF {m n : ℕ} (hle : m ≤ n) :
    (Ideal.Quotient.factorPow J hle).comp ((ψ I J f hker n).comp (evalₐ I n).toRingHom) =
      (ψ I J f hker m).comp (evalₐ I m).toRingHom := by
  rw [← RingHom.comp_assoc, factorPow_comp_ψ, RingHom.comp_assoc]
  congr 1
  exact RingHom.ext fun x => factorPow_evalₐ I hle x

noncomputable def F : AdicCompletion I R →+* AdicCompletion J S :=
  AdicCompletion.liftRingHom J (fun n => (ψ I J f hker n).comp (evalₐ I n).toRingHom)
    (fun hle => compatF I J f hker hle)

theorem evalₐ_F (n : ℕ) (x : AdicCompletion I R) :
    evalₐ J n (F I J f hker x) = ψ I J f hker n (evalₐ I n x) :=
  AdicCompletion.evalₐ_liftRingHom J _ (fun hle => compatF I J f hker hle) n x

theorem compatG {m n : ℕ} (hle : m ≤ n) :
    (Ideal.Quotient.factorPow I hle).comp ((e I J f hker hsurj n).symm.toRingHom.comp (evalₐ J n).toRingHom) =
      (e I J f hker hsurj m).symm.toRingHom.comp (evalₐ J m).toRingHom := by
  refine RingHom.ext fun y => ?_
  apply (e I J f hker hsurj m).injective
  simp only [RingHom.comp_apply, RingEquiv.toRingHom_eq_coe, RingEquiv.coe_toRingHom, RingEquiv.apply_symm_apply,
    AlgHom.toRingHom_eq_coe, AlgHom.coe_toRingHom]
  rw [e_apply, ← RingHom.comp_apply (ψ I J f hker m), ← factorPow_comp_ψ I J f hker hle, RingHom.comp_apply,
    ← e_apply I J f hker hsurj n, RingEquiv.apply_symm_apply, factorPow_evalₐ]

noncomputable def G : AdicCompletion J S →+* AdicCompletion I R :=
  AdicCompletion.liftRingHom I (fun n => (e I J f hker hsurj n).symm.toRingHom.comp (evalₐ J n).toRingHom)
    (fun hle => compatG I J f hker hsurj hle)

theorem evalₐ_G (n : ℕ) (y : AdicCompletion J S) :
    evalₐ I n (G I J f hker hsurj y) = (e I J f hker hsurj n).symm (evalₐ J n y) :=
  AdicCompletion.evalₐ_liftRingHom I _ (fun hle => compatG I J f hker hsurj hle) n y

theorem F_comp_G : (F I J f hker).comp (G I J f hker hsurj) = RingHom.id _ := by
  refine RingHom.ext fun y => AdicCompletion.ext_evalₐ fun n => ?_
  rw [RingHom.comp_apply, evalₐ_F, evalₐ_G, ← e_apply I J f hker hsurj n, RingEquiv.apply_symm_apply, RingHom.id_apply]

theorem G_comp_F : (G I J f hker hsurj).comp (F I J f hker) = RingHom.id _ := by
  refine RingHom.ext fun x => AdicCompletion.ext_evalₐ fun n => ?_
  rw [RingHom.comp_apply, evalₐ_G, evalₐ_F, ← e_apply I J f hker hsurj n, RingEquiv.symm_apply_apply, RingHom.id_apply]

end Levelwise

end AdicCompletion.AssemblyProof

open _root_.AdicCompletion _root_.P2MW.S_AdicCompletion_exists_ringEquiv_of_forall_quotient_mk_comp_surjective_of_forall_ker_eq_pow.AdicCompletion AdicCompletion.AssemblyProof in
theorem solution
    {R S : Type*} [CommRing R] [CommRing S] (I : Ideal R) (J : Ideal S) (f : R →+* S)
    (hsurj : ∀ k : ℕ, Function.Surjective ((Ideal.Quotient.mk (J ^ k)).comp f))
    (hker : ∀ k : ℕ, RingHom.ker ((Ideal.Quotient.mk (J ^ k)).comp f) = I ^ k) :
    ∃ e : AdicCompletion I R ≃+* AdicCompletion J S,
      ∀ r : R, e (algebraMap R (AdicCompletion I R) r) = algebraMap S (AdicCompletion J S) (f r) := by
  refine ⟨RingEquiv.ofRingHom (F I J f hker) (G I J f hker hsurj) (F_comp_G I J f hker hsurj) (G_comp_F I J f hker hsurj),
    fun r => ?_⟩
  show F I J f hker (algebraMap R (AdicCompletion I R) r) = algebraMap S (AdicCompletion J S) (f r)
  refine AdicCompletion.ext_evalₐ fun n => ?_
  rw [evalₐ_F, AlgHom.commutes, AlgHom.commutes, Ideal.Quotient.algebraMap_eq, Ideal.Quotient.algebraMap_eq, ψ_mk]

end S_AdicCompletion_exists_ringEquiv_of_forall_quotient_mk_comp_surjective_of_forall_ker_eq_pow
end P2MW

-- merged from Theorems/Thm_AdicCompletion_exists_ringEquiv_of_forall_quotient_mk_comp_surjective_of_forall_ker_eq_pow.lean
section
set_option autoImplicit false

theorem AdicCompletion.exists_ringEquiv_of_forall_quotient_mk_comp_surjective_of_forall_ker_eq_pow
    {R S : Type*} [CommRing R] [CommRing S] (I : Ideal R) (J : Ideal S) (f : R →+* S)
    (hsurj : ∀ k : ℕ, Function.Surjective ((Ideal.Quotient.mk (J ^ k)).comp f))
    (hker : ∀ k : ℕ, RingHom.ker ((Ideal.Quotient.mk (J ^ k)).comp f) = I ^ k) :
    ∃ e : AdicCompletion I R ≃+* AdicCompletion J S,
      ∀ r : R, e (algebraMap R (AdicCompletion I R) r) = algebraMap S (AdicCompletion J S) (f r) := by p2m_exact_reverting @_root_.P2MW.S_AdicCompletion_exists_ringEquiv_of_forall_quotient_mk_comp_surjective_of_forall_ker_eq_pow.solution

end
