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

namespace P2MW.S_AdicCompletion_exists_ringEquiv_map_of_ringEquiv

set_option autoImplicit false

universe u v

namespace BDescAdic

variable {R : Type u} {S : Type v} [CommRing R] [CommRing S]

noncomputable def levelMap (I : Ideal R) (J : Ideal S) (f : R →+* S) (hf : ∀ n : ℕ, I ^ n ≤ (J ^ n).comap f) (n : ℕ) :
    AdicCompletion I R →+* S ⧸ J ^ n :=
  (Ideal.quotientMap (J ^ n) f (hf n)).comp (AdicCompletion.evalₐ I n : AdicCompletion I R →+* R ⧸ I ^ n)

theorem levelMap_compat (I : Ideal R) (J : Ideal S) (f : R →+* S) (hf : ∀ n : ℕ, I ^ n ≤ (J ^ n).comap f)
    {m n : ℕ} (hle : m ≤ n) :
    (Ideal.Quotient.factorPow J hle).comp (levelMap I J f hf n) = levelMap I J f hf m := by
  apply RingHom.ext
  intro x
  obtain ⟨a, rfl⟩ := AdicCompletion.mk_surjective I R x
  simp only [levelMap, RingHom.coe_comp, Function.comp_apply]
  have hn : (AdicCompletion.evalₐ I n : AdicCompletion I R →+* R ⧸ I ^ n) (AdicCompletion.mk I R a)
        = Ideal.Quotient.mk (I ^ n) (a.val n) := AdicCompletion.evalₐ_mk I n a
  have hm : (AdicCompletion.evalₐ I m : AdicCompletion I R →+* R ⧸ I ^ m) (AdicCompletion.mk I R a)
        = Ideal.Quotient.mk (I ^ m) (a.val m) := AdicCompletion.evalₐ_mk I m a
  rw [hn, hm, Ideal.quotientMap_mk, Ideal.quotientMap_mk]
  show Ideal.Quotient.factor _ (Ideal.Quotient.mk (J ^ n) (f (a.val n))) = Ideal.Quotient.mk (J ^ m) (f (a.val m))
  rw [Ideal.Quotient.factor_mk]
  have := congrArg (Ideal.quotientMap (J ^ m) f (hf m)) (AdicCompletion.Ideal.mk_eq_mk I hle a)
  rwa [Ideal.quotientMap_mk, Ideal.quotientMap_mk] at this

noncomputable def transportHom (I : Ideal R) (J : Ideal S) (f : R →+* S) (hf : ∀ n : ℕ, I ^ n ≤ (J ^ n).comap f) :
    AdicCompletion I R →+* AdicCompletion J S :=
  AdicCompletion.liftRingHom J (levelMap I J f hf) (fun hle => levelMap_compat I J f hf hle)

theorem evalₐ_transportHom (I : Ideal R) (J : Ideal S) (f : R →+* S) (hf : ∀ n : ℕ, I ^ n ≤ (J ^ n).comap f)
    (n : ℕ) (x : AdicCompletion I R) :
    AdicCompletion.evalₐ J n (transportHom I J f hf x) = Ideal.quotientMap (J ^ n) f (hf n) (AdicCompletion.evalₐ I n x) :=
  AdicCompletion.evalₐ_liftRingHom J (levelMap I J f hf) (fun hle => levelMap_compat I J f hf hle) n x

end BDescAdic
open BDescAdic in
theorem solution
    {R : Type u} {S : Type v} [CommRing R] [CommRing S] (I : Ideal R) (e : R ≃+* S) :
    ∃ ê : AdicCompletion I R ≃+* AdicCompletion (I.map e) S,
      ∀ r : R, ê (algebraMap R (AdicCompletion I R) r) = algebraMap S (AdicCompletion (I.map e) S) (e r) := by
  classical
  have hJn : ∀ n : ℕ, (I.map e) ^ n = (I ^ n).map (e : R →+* S) := fun n => (Ideal.map_pow (e : R →+* S) I n).symm
  have hf : ∀ n : ℕ, I ^ n ≤ ((I.map e) ^ n).comap (e : R →+* S) := by
    intro n x hx
    rw [Ideal.mem_comap, hJn]
    exact Ideal.mem_map_of_mem _ hx
  have hg : ∀ n : ℕ, (I.map e) ^ n ≤ (I ^ n).comap (e.symm : S →+* R) := by
    intro n y hy
    rw [hJn, Ideal.map_comap_of_equiv] at hy
    exact hy
  let φ := transportHom I (I.map e) (e : R →+* S) hf
  let ψ := transportHom (I.map e) I (e.symm : S →+* R) hg
  have hφψ : ∀ y, φ (ψ y) = y := by
    intro y
    apply AdicCompletion.ext_evalₐ
    intro n
    rw [evalₐ_transportHom, evalₐ_transportHom]
    obtain ⟨s, hs⟩ := Ideal.Quotient.mk_surjective (AdicCompletion.evalₐ (I.map e) n y)
    rw [← hs, Ideal.quotientMap_mk, Ideal.quotientMap_mk]
    simp
  have hψφ : ∀ x, ψ (φ x) = x := by
    intro x
    apply AdicCompletion.ext_evalₐ
    intro n
    rw [evalₐ_transportHom, evalₐ_transportHom]
    obtain ⟨r, hr⟩ := Ideal.Quotient.mk_surjective (AdicCompletion.evalₐ I n x)
    rw [← hr, Ideal.quotientMap_mk, Ideal.quotientMap_mk]
    simp
  let ê : AdicCompletion I R ≃+* AdicCompletion (I.map e) S :=
    { toFun := φ, invFun := ψ, left_inv := hψφ, right_inv := hφψ,
      map_mul' := fun x y => φ.map_mul x y, map_add' := fun x y => φ.map_add x y }
  refine ⟨ê, fun r => ?_⟩
  show φ (algebraMap R (AdicCompletion I R) r) = algebraMap S (AdicCompletion (I.map e) S) (e r)
  apply AdicCompletion.ext_evalₐ
  intro n
  rw [evalₐ_transportHom, AdicCompletion.algebraMap_apply, AdicCompletion.algebraMap_apply, Algebra.algebraMap_self,
    Algebra.algebraMap_self, RingHom.id_apply, RingHom.id_apply, AdicCompletion.evalₐ_of, AdicCompletion.evalₐ_of, Ideal.quotientMap_mk]
  rfl

end S_AdicCompletion_exists_ringEquiv_map_of_ringEquiv
end P2MW

-- merged from Theorems/Thm_AdicCompletion_exists_ringEquiv_map_of_ringEquiv.lean
section
set_option autoImplicit false

universe u v

theorem AdicCompletion.exists_ringEquiv_map_of_ringEquiv
    {R : Type u} {S : Type v} [CommRing R] [CommRing S] (I : Ideal R) (e : R ≃+* S) :
    ∃ ê : AdicCompletion I R ≃+* AdicCompletion (I.map e) S,
      ∀ r : R, ê (algebraMap R (AdicCompletion I R) r) = algebraMap S (AdicCompletion (I.map e) S) (e r) := by p2m_exact_reverting @_root_.P2MW.S_AdicCompletion_exists_ringEquiv_map_of_ringEquiv.solution

end
