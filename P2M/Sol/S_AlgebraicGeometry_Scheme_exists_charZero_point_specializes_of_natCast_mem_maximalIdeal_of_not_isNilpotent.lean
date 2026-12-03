import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Stalk
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Quiver.ReflQuiver
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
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
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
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
import Mathlib.Topology.Category.Compactum
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.AlgebraicGeometry.Morphisms.Preimmersion
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Monad.Types
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Monoidal.Skeleton
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.LinearDisjoint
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
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.AssociatedPrime.Finiteness
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.UniqueFactorizationDomain.ClassGroup
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Topology.Category.Profinite.Basic
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_AlgebraicGeometry_Scheme_exists_charZero_point_specializes_of_natCast_mem_maximalIdeal_of_not_isNilpotent

set_option autoImplicit false

universe u

open CategoryTheory AlgebraicGeometry

namespace CharZeroGenerization

theorem exists_ringHom_field_charZero {A : Type u} [CommRing A] [IsLocalRing A] (n : ℕ)
    (hn : (n : A) ∈ IsLocalRing.maximalIdeal A) (hnil : ¬ IsNilpotent (n : A)) :
    ∃ (K : Type u) (_ : Field K) (_ : CharZero K), Nonempty (A →+* K) := by
  classical

  have hP : ∃ P : Ideal A, P.IsPrime ∧ (n : A) ∉ P := by
    by_contra h
    push Not at h
    exact hnil (nilpotent_iff_mem_prime.mpr h)
  obtain ⟨P, hPprime, hnP⟩ := hP
  haveI := hPprime
  let K := FractionRing (A ⧸ P)
  let f : A →+* K := (algebraMap (A ⧸ P) K).comp (Ideal.Quotient.mk P)
  have hf_ker : ∀ a : A, f a = 0 → a ∈ P := by
    intro a ha
    have : (Ideal.Quotient.mk P a : A ⧸ P) = 0 := by
      apply IsFractionRing.injective (A ⧸ P) K
      simpa [f] using ha
    exact Ideal.Quotient.eq_zero_iff_mem.mp this
  refine ⟨K, inferInstance, ?_, ⟨f⟩⟩

  haveI := ringChar.charP K
  obtain hprime | hzero := CharP.char_is_prime_or_zero K (ringChar K)
  · exfalso
    set ℓ := ringChar K with hℓ
    have hℓK : (ℓ : K) = 0 := by simp
    have hℓP : (ℓ : A) ∈ P := hf_ker _ (by simp)
    have hℓm : (ℓ : A) ∈ IsLocalRing.maximalIdeal A :=
      IsLocalRing.le_maximalIdeal hPprime.ne_top hℓP
    by_cases hdvd : ℓ ∣ n
    · obtain ⟨c, rfl⟩ := hdvd
      exact hnP (by simpa [Nat.cast_mul] using P.mul_mem_right (c : A) hℓP)
    · have hcop : Nat.Coprime ℓ n := (Nat.coprime_or_dvd_of_prime hprime n).resolve_right hdvd
      have hcopA : IsCoprime (ℓ : A) (n : A) := by
        simpa using (Nat.isCoprime_iff_coprime.mpr hcop).map (Int.castRingHom A)
      obtain ⟨a, b, hab⟩ := hcopA
      have h1 : (1 : A) ∈ IsLocalRing.maximalIdeal A := by
        rw [← hab]
        exact Ideal.add_mem _ (Ideal.mul_mem_left _ _ hℓm) (Ideal.mul_mem_left _ _ hn)
      exact (IsLocalRing.maximalIdeal.isMaximal A).ne_top ((Ideal.eq_top_iff_one _).mpr h1)
  · haveI : CharP K 0 := hzero ▸ ringChar.charP K
    exact CharP.charP_to_charZero K

end CharZeroGenerization

open CharZeroGenerization

theorem solution
    {X : Scheme.{u}} (x : X) (n : ℕ)
    (hn : ((n : ℕ) : X.presheaf.stalk x) ∈ IsLocalRing.maximalIdeal (X.presheaf.stalk x))
    (hnil : ¬ IsNilpotent ((n : ℕ) : X.presheaf.stalk x)) :
    ∃ (K : Type u) (_ : Field K) (_ : CharZero K) (ξ : Spec (CommRingCat.of K) ⟶ X),
      ∀ z : Spec (CommRingCat.of K), ξ.base z ⤳ x := by
  obtain ⟨K, _, _, ⟨f⟩⟩ := exists_ringHom_field_charZero (A := X.presheaf.stalk x) n hn hnil
  refine ⟨K, inferInstance, inferInstance, Spec.map (CommRingCat.ofHom f) ≫ X.fromSpecStalk x, fun z => ?_⟩
  have hz : (Spec.map (CommRingCat.ofHom f) ≫ X.fromSpecStalk x).base z ∈ Set.range (X.fromSpecStalk x).base :=
    ⟨(Spec.map (CommRingCat.ofHom f)).base z, by simp⟩
  rw [Scheme.range_fromSpecStalk] at hz
  exact hz

end S_AlgebraicGeometry_Scheme_exists_charZero_point_specializes_of_natCast_mem_maximalIdeal_of_not_isNilpotent
end P2MW

-- merged from Theorems/Thm_AlgebraicGeometry_Scheme_exists_charZero_point_specializes_of_natCast_mem_maximalIdeal_of_not_isNilpotent.lean
section
set_option autoImplicit false

universe u

open CategoryTheory AlgebraicGeometry

theorem AlgebraicGeometry.Scheme.exists_charZero_point_specializes_of_natCast_mem_maximalIdeal_of_not_isNilpotent
    {X : Scheme.{u}} (x : X) (n : ℕ)
    (hn : ((n : ℕ) : X.presheaf.stalk x) ∈ IsLocalRing.maximalIdeal (X.presheaf.stalk x))
    (hnil : ¬ IsNilpotent ((n : ℕ) : X.presheaf.stalk x)) :
    ∃ (K : Type u) (_ : Field K) (_ : CharZero K) (ξ : Spec (CommRingCat.of K) ⟶ X),
      ∀ z : Spec (CommRingCat.of K), ξ.base z ⤳ x := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_Scheme_exists_charZero_point_specializes_of_natCast_mem_maximalIdeal_of_not_isNilpotent.solution

end
