import Mathlib.Algebra.AffineMonoid.Basic
import Mathlib.Algebra.Azumaya.Basic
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
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Extremal.Turan
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.FinEnum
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
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.Extension.Well
import Mathlib.Order.Grade
import Mathlib.Order.SuccPred.Tree
import Mathlib.RingTheory.Artinian.Instances
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.Ideal.Quotient.HasFiniteQuotients
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleModule.WedderburnArtin
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.TotallySplit
import Mathlib.RingTheory.UniqueFactorizationDomain.Kaplansky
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
import Mathlib.Algebra.Azumaya.Defs
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
import Mathlib.Algebra.Central.End
import Mathlib.Algebra.Central.TensorProduct
import Mathlib.Algebra.Divisibility.Prod
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Ring.Semireal.Defs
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
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Monoidal.Skeleton
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Extremal.Basic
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
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Etale.Field
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Flat.Rank
import Mathlib.RingTheory.Ideal.AssociatedPrime.Finiteness
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleModule.Isotypic
import Mathlib.RingTheory.SimpleRing.Congr
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.SimpleRing.Matrix
import Mathlib.RingTheory.Smooth.Flat
import Mathlib.RingTheory.UniqueFactorizationDomain.ClassGroup
import Mathlib.SetTheory.Ordinal.Rank
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Ideal_span_singleton_eq_span_singleton_of_forall_height_eq_one_map_eq
set_option autoImplicit false
set_option maxHeartbeats 3200000
universe u

namespace CmpCore

open Ideal

section HeightOne
variable {A : Type u} [CommRing A] [IsDomain A] [IsNoetherianRing A]

theorem height_span_singleton_eq_one {p : A} (hp0 : p ≠ 0) [hP : (Ideal.span {p}).IsPrime] :
    (Ideal.span {p}).height = 1 := by
  apply le_antisymm
  · exact Ideal.height_le_one_of_isPrincipal_of_mem_minimalPrimes (Ideal.span {p}) (Ideal.span {p})
      (by rw [Ideal.minimalPrimes_eq_subsingleton_self]; exact Set.mem_singleton _)
  · exact Ideal.one_le_height_span_singleton_of_mem_nonZeroDivisors (mem_nonZeroDivisors_of_ne_zero hp0)

theorem ufm_of_height_one_principal
    (hprin : ∀ P : Ideal A, P.IsPrime → P.height = 1 → Submodule.IsPrincipal P) :
    UniqueFactorizationMonoid A := by
  refine UniqueFactorizationMonoid.iff_exists_prime_mem_of_isPrime.mpr fun I hI hIp => ?_
  haveI := hIp

  obtain ⟨x, hxI, hx0⟩ := Submodule.exists_mem_ne_zero_of_ne_bot hI
  obtain ⟨Q, hQmin, hQI⟩ := Ideal.exists_minimalPrimes_le (show Ideal.span {x} ≤ I from
    (Ideal.span_singleton_le_iff_mem _).mpr hxI)
  haveI hQp : Q.IsPrime := hQmin.1.1
  have hxQ : x ∈ Q := hQmin.1.2 (Ideal.subset_span (Set.mem_singleton x))

  have hQ1 : Q.height = 1 := by
    apply le_antisymm (Ideal.height_le_one_of_isPrincipal_of_mem_minimalPrimes _ Q hQmin)
    exact (Ideal.one_le_height_span_singleton_of_mem_nonZeroDivisors (mem_nonZeroDivisors_of_ne_zero hx0)).trans
      (Ideal.height_mono (hQmin.1.2))

  obtain ⟨q, hq⟩ := hprin Q hQp hQ1
  have hq0 : q ≠ 0 := by
    intro h; apply hx0
    have : x ∈ Submodule.span A {q} := hq ▸ hxQ
    rw [h] at this
    simpa using this
  have hQeq : Q = Ideal.span {q} := hq
  have hqprime : Prime q := (Ideal.span_singleton_prime hq0).mp (hQeq ▸ hQp)
  exact ⟨q, hQI (hQeq ▸ Ideal.subset_span (Set.mem_singleton q)), hqprime⟩

end HeightOne

section Local
variable {A : Type u} [CommRing A] [IsDomain A]

theorem pow_dvd_iff_algebraMap_mem {p : A} (hp : Prime p) [hP : (Ideal.span {p}).IsPrime] (g : A) (k : ℕ) :
    p ^ k ∣ g ↔ algebraMap A (Localization.AtPrime (Ideal.span {p})) g ∈
      Ideal.map (algebraMap A (Localization.AtPrime (Ideal.span {p}))) (Ideal.span {p ^ k}) := by
  constructor
  · intro h; exact Ideal.mem_map_of_mem _ (Ideal.mem_span_singleton.mpr h)
  · intro h
    obtain ⟨⟨⟨a, ha⟩, ⟨s, hs⟩⟩, e⟩ :=
      (IsLocalization.mem_map_algebraMap_iff (Ideal.span {p}).primeCompl (Localization.AtPrime (Ideal.span {p}))).mp h
    simp only at e
    have hinj := IsLocalization.injective (Localization.AtPrime (Ideal.span {p}))
      (Ideal.primeCompl_le_nonZeroDivisors (Ideal.span {p}))
    have e' : g * s = a := hinj (by rw [map_mul]; exact e)
    have hdvd : p ^ k ∣ g * s := by rw [e']; exact Ideal.mem_span_singleton.mp ha
    have hps : ¬ p ∣ s := fun hd => hs (Ideal.mem_span_singleton.mpr hd)
    exact hp.pow_dvd_of_dvd_mul_right k hps hdvd

theorem pow_dvd_iff_of_map_eq {p : A} (hp : Prime p) [hP : (Ideal.span {p}).IsPrime] {g t : A}
    (h : Ideal.map (algebraMap A (Localization.AtPrime (Ideal.span {p}))) (Ideal.span {g}) =
      Ideal.map (algebraMap A (Localization.AtPrime (Ideal.span {p}))) (Ideal.span {t})) (k : ℕ) :
    p ^ k ∣ g ↔ p ^ k ∣ t := by
  rw [pow_dvd_iff_algebraMap_mem hp g k, pow_dvd_iff_algebraMap_mem hp t k,
    ← Ideal.span_singleton_le_iff_mem, ← Ideal.span_singleton_le_iff_mem]
  rw [Ideal.map_span, Ideal.map_span, Set.image_singleton, Set.image_singleton] at h
  rw [h]

end Local

section Count
variable {A : Type u} [CommRing A] [IsDomain A] [UniqueFactorizationMonoid A]

theorem span_eq_of_forall_prime_pow_dvd_iff {g t : A} (hg : g ≠ 0) (ht : t ≠ 0)
    (h : ∀ p : A, Prime p → ∀ k : ℕ, p ^ k ∣ g ↔ p ^ k ∣ t) : Ideal.span ({g} : Set A) = Ideal.span {t} := by
  classical
  rw [Ideal.span_singleton_eq_span_singleton, ← Associates.mk_eq_mk_iff_associated]
  apply Associates.eq_of_eq_counts (Associates.mk_ne_zero.mpr hg) (Associates.mk_ne_zero.mpr ht)
  intro P hP
  obtain ⟨p, rfl⟩ := Associates.mk_surjective P
  have hpi : Irreducible p := Associates.irreducible_mk.mp hP
  have hp : Prime p := hpi.prime
  have key : ∀ {a b : A} (ha : a ≠ 0) (hb : b ≠ 0), (∀ k : ℕ, p ^ k ∣ a → p ^ k ∣ b) →
      (Associates.mk p).count (Associates.mk a).factors ≤ (Associates.mk p).count (Associates.mk b).factors := by
    intro a b ha hb hab
    have h1 := (Associates.prime_pow_dvd_iff_le (Associates.mk_ne_zero.mpr ha) hP).mpr le_rfl
    rw [← Associates.mk_pow, Associates.mk_le_mk_iff_dvd] at h1
    have h2 := hab _ h1
    rw [← Associates.mk_le_mk_iff_dvd, Associates.mk_pow] at h2
    exact (Associates.prime_pow_dvd_iff_le (Associates.mk_ne_zero.mpr hb) hP).mp h2
  exact le_antisymm (key hg ht fun k => (h p hp k).mp) (key ht hg fun k => (h p hp k).mpr)

end Count

end CmpCore

theorem solution
    {A : Type u} [CommRing A] [IsDomain A] [IsNoetherianRing A]
    (hprin : ∀ P : Ideal A, P.IsPrime → P.height = 1 → Submodule.IsPrincipal P)
    {g t : A} (hg : g ≠ 0) (ht : t ≠ 0)
    (h : ∀ (P : Ideal A) [P.IsPrime], P.height = 1 →
      Ideal.map (algebraMap A (Localization.AtPrime P)) (Ideal.span {g}) =
        Ideal.map (algebraMap A (Localization.AtPrime P)) (Ideal.span {t})) :
    Ideal.span ({g} : Set A) = Ideal.span {t} := by
  haveI : UniqueFactorizationMonoid A := CmpCore.ufm_of_height_one_principal hprin
  apply CmpCore.span_eq_of_forall_prime_pow_dvd_iff hg ht
  intro p hp k
  haveI : (Ideal.span {p}).IsPrime := (Ideal.span_singleton_prime hp.ne_zero).mpr hp
  exact CmpCore.pow_dvd_iff_of_map_eq hp (h (Ideal.span {p}) (CmpCore.height_span_singleton_eq_one hp.ne_zero)) k

end S_Ideal_span_singleton_eq_span_singleton_of_forall_height_eq_one_map_eq
end P2MW

-- merged from Theorems/Thm_Ideal_span_singleton_eq_span_singleton_of_forall_height_eq_one_map_eq.lean
section
set_option autoImplicit false

universe u

theorem Ideal.span_singleton_eq_span_singleton_of_forall_height_eq_one_map_eq
    {A : Type u} [CommRing A] [IsDomain A] [IsNoetherianRing A]
    (hprin : ∀ P : Ideal A, P.IsPrime → P.height = 1 → Submodule.IsPrincipal P)
    {g t : A} (hg : g ≠ 0) (ht : t ≠ 0)
    (h : ∀ (P : Ideal A) [P.IsPrime], P.height = 1 →
      Ideal.map (algebraMap A (Localization.AtPrime P)) (Ideal.span {g}) =
        Ideal.map (algebraMap A (Localization.AtPrime P)) (Ideal.span {t})) :
    Ideal.span ({g} : Set A) = Ideal.span {t} := by p2m_exact_reverting @_root_.P2MW.S_Ideal_span_singleton_eq_span_singleton_of_forall_height_eq_one_map_eq.solution

end
