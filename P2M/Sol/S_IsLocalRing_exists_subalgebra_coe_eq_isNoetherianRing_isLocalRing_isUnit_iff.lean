import Mathlib.Algebra.Lie.OfAssociative
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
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
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.NumberField.Cyclotomic.Ideal
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.HopfAlgebra.Basic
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
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Submodule
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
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
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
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
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.Height
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Polynomial.Cyclotomic.Factorization
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.RootsOfUnity.CyclotomicUnits
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_IsLocalRing_exists_subalgebra_coe_eq_isNoetherianRing_isLocalRing_isUnit_iff

set_option autoImplicit false

universe u

theorem solution
    {A₀ : Type u} [CommRing A₀] {R : Type u} [CommRing R] [IsLocalRing R] [Algebra A₀ R]
    (T : Subalgebra A₀ R) [IsNoetherianRing ↥T] :
    ∃ S : Subalgebra A₀ R,
      (S : Set R) = {x : R | ∃ t ∈ T, ∃ u ∈ T, u ∉ IsLocalRing.maximalIdeal R ∧ x * u = t} ∧
      IsNoetherianRing ↥S ∧ IsLocalRing ↥S ∧ ∀ x : ↥S, IsUnit x ↔ IsUnit (x : R) := by
  classical

  let 𝔭 : Ideal ↥T := (IsLocalRing.maximalIdeal R).comap T.val.toRingHom
  haveI h𝔭 : 𝔭.IsPrime := Ideal.comap_isPrime _ _
  have hunitR : ∀ u : ↥T, u ∉ 𝔭 ↔ IsUnit (u : R) := by
    intro u
    change (u : R) ∉ IsLocalRing.maximalIdeal R ↔ IsUnit (u : R)
    rw [IsLocalRing.mem_maximalIdeal, mem_nonunits_iff, not_not]
  have hM : ∀ y : 𝔭.primeCompl, IsUnit (T.val.toRingHom (y : ↥T)) := fun y =>
    (hunitR y.1).mp (Ideal.mem_primeCompl_iff.mp y.2)
  let ψ : Localization.AtPrime 𝔭 →+* R := IsLocalization.lift (M := 𝔭.primeCompl) hM
  have hψT : ∀ t : ↥T, ψ (algebraMap (↥T) _ t) = (t : R) := fun t => IsLocalization.lift_eq hM t
  have hψmk : ∀ (t : ↥T) (u : 𝔭.primeCompl), ψ (IsLocalization.mk' _ t u) * (u : R) = (t : R) := by
    intro t u
    have := IsLocalization.lift_mk'_spec (M := 𝔭.primeCompl) (S := Localization.AtPrime 𝔭) hM t u

    rw [← hψT t, ← IsLocalization.mk'_spec (Localization.AtPrime 𝔭) t u, map_mul, hψT]
  let ψₐ : Localization.AtPrime 𝔭 →ₐ[A₀] R :=
    { toRingHom := ψ
      commutes' := fun a => by
        change ψ (algebraMap A₀ (Localization.AtPrime 𝔭) a) = algebraMap A₀ R a
        rw [IsScalarTower.algebraMap_apply A₀ (↥T) (Localization.AtPrime 𝔭), hψT]
        rfl }
  have hψinj : Function.Injective ψₐ := by
    rw [injective_iff_map_eq_zero]
    intro x hx
    obtain ⟨⟨t, u⟩, rfl⟩ := IsLocalization.mk'_surjective 𝔭.primeCompl x
    change ψ (IsLocalization.mk' _ t u) = 0 at hx
    have h := hψmk t u
    rw [hx, zero_mul] at h
    have ht : t = 0 := Subtype.ext (by rw [← h]; rfl)
    change IsLocalization.mk' (Localization.AtPrime 𝔭) t u = 0
    rw [ht, IsLocalization.mk'_zero]
  let e : Localization.AtPrime 𝔭 ≃ₐ[A₀] ↥ψₐ.range := AlgEquiv.ofInjective ψₐ hψinj
  have he : ∀ y, ((e y : ↥ψₐ.range) : R) = ψ y := fun y => rfl
  refine ⟨ψₐ.range, ?_, ?_, ?_, ?_⟩
  ·
    ext x
    rw [AlgHom.coe_range, Set.mem_range, Set.mem_setOf_eq]
    constructor
    · rintro ⟨y, rfl⟩
      obtain ⟨⟨t, u⟩, rfl⟩ := IsLocalization.mk'_surjective 𝔭.primeCompl y
      refine ⟨(t : R), t.2, ((u : ↥T) : R), (u : ↥T).2, ?_, hψmk t u⟩
      exact fun hu => (Ideal.mem_primeCompl_iff.mp u.2) hu
    · rintro ⟨t, ht, u, hu, hu𝔪, hx⟩
      have hu' : (⟨u, hu⟩ : ↥T) ∈ 𝔭.primeCompl := Ideal.mem_primeCompl_iff.mpr hu𝔪
      refine ⟨IsLocalization.mk' _ (⟨t, ht⟩ : ↥T) ⟨⟨u, hu⟩, hu'⟩, ?_⟩
      have huR : IsUnit u := by
        rw [IsLocalRing.mem_maximalIdeal, mem_nonunits_iff, not_not] at hu𝔪; exact hu𝔪
      apply huR.mul_left_inj.mp
      change ψ _ * u = x * u
      rw [hx]
      exact hψmk ⟨t, ht⟩ ⟨⟨u, hu⟩, hu'⟩
  ·
    exact isNoetherianRing_of_ringEquiv (Localization.AtPrime 𝔭) e.toRingEquiv
  ·
    exact IsLocalRing.of_surjective' e.toRingEquiv.toRingHom e.surjective
  ·
    intro x
    constructor
    · intro hx; exact hx.map ψₐ.range.val
    · intro hx
      obtain ⟨y, rfl⟩ := e.surjective x
      obtain ⟨⟨t, u⟩, rfl⟩ := IsLocalization.mk'_surjective 𝔭.primeCompl y
      rw [he] at hx

      have huR : IsUnit (((u : ↥T)) : R) := hM u
      have htR : IsUnit ((t : ↥T) : R) := by
        rw [← hψmk t u]; exact hx.mul huR
      have ht : (t : ↥T) ∈ 𝔭.primeCompl := Ideal.mem_primeCompl_iff.mpr ((hunitR t).mpr htR)
      have hunit : IsUnit (IsLocalization.mk' (Localization.AtPrime 𝔭) t u) :=
        IsUnit.of_mul_eq_one (b := IsLocalization.mk' (Localization.AtPrime 𝔭) (u : ↥T) ⟨t, ht⟩)
          (by rw [← IsLocalization.mk'_mul, mul_comm]; exact IsLocalization.mk'_self _ _)
      exact hunit.map e

end S_IsLocalRing_exists_subalgebra_coe_eq_isNoetherianRing_isLocalRing_isUnit_iff
end P2MW

-- merged from Theorems/Thm_IsLocalRing_exists_subalgebra_coe_eq_isNoetherianRing_isLocalRing_isUnit_iff.lean
section
set_option autoImplicit false

universe u

theorem IsLocalRing.exists_subalgebra_coe_eq_isNoetherianRing_isLocalRing_isUnit_iff
    {A₀ : Type u} [CommRing A₀] {R : Type u} [CommRing R] [IsLocalRing R] [Algebra A₀ R]
    (T : Subalgebra A₀ R) [IsNoetherianRing ↥T] :
    ∃ S : Subalgebra A₀ R,
      (S : Set R) = {x : R | ∃ t ∈ T, ∃ u ∈ T, u ∉ IsLocalRing.maximalIdeal R ∧ x * u = t} ∧
      IsNoetherianRing ↥S ∧ IsLocalRing ↥S ∧ ∀ x : ↥S, IsUnit x ↔ IsUnit (x : R) := by p2m_exact_reverting @_root_.P2MW.S_IsLocalRing_exists_subalgebra_coe_eq_isNoetherianRing_isLocalRing_isUnit_iff.solution

end
