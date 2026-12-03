import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.GradedMonoid
import Mathlib.Algebra.Lie.OfAssociative
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicGeometry.FunctionField
import Mathlib.AlgebraicGeometry.Modules.Sheaf
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Action.Concrete
import Mathlib.CategoryTheory.FiberedCategory.BasedCategory
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Quiver.ReflQuiver
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.Nilpotent
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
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
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Category.Compactum
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.Category.ModuleCat.Sheaf.Abelian
import Mathlib.Algebra.Category.ModuleCat.Sheaf.Colimits
import Mathlib.Algebra.Category.ModuleCat.Sheaf.PullbackContinuous
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Submodule
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.AlgebraicGeometry.Modules.Presheaf
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.Bicategory.Adjunction.Cat
import Mathlib.CategoryTheory.Bicategory.Functor.LocallyDiscrete
import Mathlib.CategoryTheory.FiberedCategory.HomLift
import Mathlib.CategoryTheory.Monad.Types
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
import Mathlib.GroupTheory.Commutator.Finite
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
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Radical.Basic
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Mathlib.Topology.Sheaves.Module
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_AlgebraicGeometry_isFractionRing_stalk_fractionRing_stalk_of_isOpenImmersion_restrict

set_option autoImplicit false

open CategoryTheory AlgebraicGeometry

universe u

namespace BiratFrac

theorem isFractionRing_of_localization_iso
    {R S R' S' : Type*} [CommRing R] [IsDomain R] [CommRing S] [IsDomain S]
    [CommRing R'] [CommRing S'] [Nontrivial S'] [Algebra R R'] (M : Submonoid R) [IsLocalization M R']
    (φ : R →+* S) (β : S →+* S') (hβ : Function.Injective β) (e : R' ≃+* S')
    (he : ∀ r, e (algebraMap R R' r) = β (φ r)) :
    letI : Algebra R (FractionRing S) := ((algebraMap S (FractionRing S)).comp φ).toAlgebra
    IsFractionRing R (FractionRing S) := by
  letI : Algebra R (FractionRing S) := ((algebraMap S (FractionRing S)).comp φ).toAlgebra

  have hM0 : ∀ m : M, (m : R) ≠ 0 := by
    intro m hm
    have hu : IsUnit (algebraMap R R' m) := IsLocalization.map_units R' m
    rw [hm, map_zero, isUnit_zero_iff] at hu
    have : (0 : S') = 1 := by rw [← map_zero e, hu, map_one]
    exact zero_ne_one this
  have hinj : Function.Injective φ := by
    intro a b hab
    rw [← sub_eq_zero] at hab ⊢
    have h1 : algebraMap R R' (a - b) = 0 := by
      apply e.injective
      rw [he, map_sub φ, hab, map_zero, map_zero]
    obtain ⟨m, hm⟩ := (IsLocalization.map_eq_zero_iff M R' (a - b)).mp h1
    rcases mul_eq_zero.mp hm with h | h
    · exact absurd h (hM0 m)
    · exact h
  have hkey : ∀ s : S, ∃ r : R, ∃ m : M, s * φ m = φ r := by
    intro s
    obtain ⟨⟨r, m⟩, hrm⟩ := IsLocalization.surj M (e.symm (β s))
    refine ⟨r, m, hβ ?_⟩
    rw [map_mul, ← he, ← he, ← hrm, map_mul, RingEquiv.apply_symm_apply]
  have halg : ∀ r, algebraMap R (FractionRing S) r = algebraMap S (FractionRing S) (φ r) := fun _ => rfl
  haveI : FaithfulSMul R (FractionRing S) := by
    rw [faithfulSMul_iff_algebraMap_injective]
    intro a b hab
    rw [halg, halg] at hab
    exact hinj (IsFractionRing.injective S (FractionRing S) hab)
  apply IsFractionRing.of_field
  intro z
  obtain ⟨s, t, ht, rfl⟩ := IsFractionRing.div_surjective (A := S) z
  obtain ⟨r₁, m₁, h₁⟩ := hkey s
  obtain ⟨r₂, m₂, h₂⟩ := hkey t
  have hm₁ : algebraMap S (FractionRing S) (φ m₁) ≠ 0 := fun h0 =>
    hM0 m₁ (hinj ((IsFractionRing.injective S (FractionRing S) (h0.trans (map_zero _).symm)).trans
      (map_zero φ).symm))
  have hm₂ : algebraMap S (FractionRing S) (φ m₂) ≠ 0 := fun h0 =>
    hM0 m₂ (hinj ((IsFractionRing.injective S (FractionRing S) (h0.trans (map_zero _).symm)).trans
      (map_zero φ).symm))
  have hs : algebraMap S (FractionRing S) s =
      algebraMap S (FractionRing S) (φ r₁) / algebraMap S (FractionRing S) (φ m₁) := by
    rw [eq_div_iff hm₁, ← map_mul, h₁]
  have ht' : algebraMap S (FractionRing S) t =
      algebraMap S (FractionRing S) (φ r₂) / algebraMap S (FractionRing S) (φ m₂) := by
    rw [eq_div_iff hm₂, ← map_mul, h₂]
  refine ⟨r₁ * m₂, m₁ * r₂, ?_⟩
  rw [halg, halg, hs, ht', map_mul, map_mul, map_mul, map_mul, div_div_eq_mul_div, div_mul_eq_mul_div,
    div_div]

theorem exists_isLocalization_stalkSpecializes {X : Scheme.{u}} {x y : X} (h : x ⤳ y) :
    letI : Algebra (X.presheaf.stalk y) (X.presheaf.stalk x) := (X.presheaf.stalkSpecializes h).hom.toAlgebra
    ∃ M : Submonoid (X.presheaf.stalk y), IsLocalization M (X.presheaf.stalk x) := by
  letI iyx : Algebra (X.presheaf.stalk y) (X.presheaf.stalk x) := (X.presheaf.stalkSpecializes h).hom.toAlgebra
  obtain ⟨V, hV, hyV⟩ : ∃ V : X.Opens, IsAffineOpen V ∧ y ∈ V :=
    ⟨(X.affineCover.f (X.affineCover.idx y)).opensRange, isAffineOpen_opensRange _, X.affineCover.covers y⟩
  have hxV : x ∈ V := h.mem_open V.2 hyV
  letI ay : Algebra Γ(X, V) (X.presheaf.stalk y) := TopCat.Presheaf.algebra_section_stalk X.presheaf ⟨y, hyV⟩
  letI ax : Algebra Γ(X, V) (X.presheaf.stalk x) := TopCat.Presheaf.algebra_section_stalk X.presheaf ⟨x, hxV⟩
  haveI : IsScalarTower Γ(X, V) (X.presheaf.stalk y) (X.presheaf.stalk x) := by
    apply IsScalarTower.of_algebraMap_eq'
    show (X.presheaf.germ V x hxV).hom = (X.presheaf.stalkSpecializes h).hom.comp (X.presheaf.germ V y hyV).hom
    rw [← CommRingCat.hom_comp, TopCat.Presheaf.germ_stalkSpecializes]
  have hLy : IsLocalization.AtPrime (X.presheaf.stalk y) (hV.primeIdealOf ⟨y, hyV⟩).asIdeal :=
    hV.isLocalization_stalk ⟨y, hyV⟩
  have hLx : IsLocalization.AtPrime (X.presheaf.stalk x) (hV.primeIdealOf ⟨x, hxV⟩).asIdeal :=
    hV.isLocalization_stalk ⟨x, hxV⟩

  have hle : hV.primeIdealOf ⟨x, hxV⟩ ≤ hV.primeIdealOf ⟨y, hyV⟩ := by
    rw [PrimeSpectrum.le_iff_specializes]
    have h' : (⟨x, hxV⟩ : V) ⤳ ⟨y, hyV⟩ :=
      (V.isOpenEmbedding'.isInducing.specializes_iff).mp
        (show ((⟨x, hxV⟩ : V) : X) ⤳ ((⟨y, hyV⟩ : V) : X) from h)
    exact h'.map hV.isoSpec.hom.base.hom.continuous
  have hcompl : (hV.primeIdealOf ⟨y, hyV⟩).asIdeal.primeCompl ≤ (hV.primeIdealOf ⟨x, hxV⟩).asIdeal.primeCompl :=
    fun a ha hax => ha (hle hax)
  exact ⟨_, IsLocalization.isLocalization_of_submonoid_le (X.presheaf.stalk y) (X.presheaf.stalk x) _ _ hcompl⟩

end BiratFrac

open BiratFrac in
theorem solution
    {U W : Scheme.{u}} (v : U ⟶ W) (u : U)
    [IsDomain (U.presheaf.stalk u)] [IsDomain (W.presheaf.stalk (v.base u))]
    (U' : U.Opens) [IsOpenImmersion (U'.ι ≫ v)] (hU' : ∃ x : U, x ∈ U' ∧ x ⤳ u) :
    letI : Algebra (W.presheaf.stalk (v.base u)) (FractionRing (U.presheaf.stalk u)) :=
      ((algebraMap (U.presheaf.stalk u) (FractionRing (U.presheaf.stalk u))).comp (v.stalkMap u).hom).toAlgebra
    IsFractionRing (W.presheaf.stalk (v.base u)) (FractionRing (U.presheaf.stalk u)) := by
  letI : Algebra (W.presheaf.stalk (v.base u)) (FractionRing (U.presheaf.stalk u)) :=
    ((algebraMap (U.presheaf.stalk u) (FractionRing (U.presheaf.stalk u))).comp (v.stalkMap u).hom).toAlgebra
  obtain ⟨x, hx, hxu⟩ := hU'
  have hvxu : v.base x ⤳ v.base u := v.base.hom.map_specializes hxu

  haveI : IsIso (v.stalkMap x) := by
    have hc : (U'.ι ≫ v).stalkMap ⟨x, hx⟩ = v.stalkMap x ≫ U'.ι.stalkMap ⟨x, hx⟩ :=
      Scheme.Hom.stalkMap_comp U'.ι v ⟨x, hx⟩
    haveI i1 : IsIso ((U'.ι ≫ v).stalkMap ⟨x, hx⟩) :=
      (IsOpenImmersion.iff_isIso_stalkMap.mp ‹IsOpenImmersion (U'.ι ≫ v)›).2 ⟨x, hx⟩
    haveI i2 : IsIso (U'.ι.stalkMap ⟨x, hx⟩) :=
      (IsOpenImmersion.iff_isIso_stalkMap.mp (inferInstance : IsOpenImmersion U'.ι)).2 ⟨x, hx⟩
    have i3 : IsIso (v.stalkMap x ≫ U'.ι.stalkMap ⟨x, hx⟩) := by rw [← hc]; exact i1
    exact @IsIso.of_isIso_comp_right _ _ _ _ _ (v.stalkMap x) (U'.ι.stalkMap ⟨x, hx⟩) i2 i3

  letI aW : Algebra (W.presheaf.stalk (v.base u)) (W.presheaf.stalk (v.base x)) :=
    (W.presheaf.stalkSpecializes hvxu).hom.toAlgebra
  letI aU : Algebra (U.presheaf.stalk u) (U.presheaf.stalk x) := (U.presheaf.stalkSpecializes hxu).hom.toAlgebra
  obtain ⟨M, hM⟩ := exists_isLocalization_stalkSpecializes (X := W) hvxu
  obtain ⟨N, hN⟩ := exists_isLocalization_stalkSpecializes (X := U) hxu

  have hN0 : N ≤ nonZeroDivisors (U.presheaf.stalk u) := by
    intro n hn
    rw [mem_nonZeroDivisors_iff_ne_zero]
    intro h0
    have hu' : IsUnit (algebraMap (U.presheaf.stalk u) (U.presheaf.stalk x) n) :=
      IsLocalization.map_units (M := N) (U.presheaf.stalk x) ⟨n, hn⟩
    rw [h0, map_zero, isUnit_zero_iff] at hu'
    exact zero_ne_one hu'
  have hβ : Function.Injective (U.presheaf.stalkSpecializes hxu).hom :=
    IsLocalization.injective (M := N) (U.presheaf.stalk x) hN0
  refine isFractionRing_of_localization_iso M (v.stalkMap u).hom (U.presheaf.stalkSpecializes hxu).hom hβ
    (asIso (v.stalkMap x)).commRingCatIsoToRingEquiv ?_
  intro r
  show (W.presheaf.stalkSpecializes hvxu ≫ v.stalkMap x).hom r =
    (v.stalkMap u ≫ U.presheaf.stalkSpecializes hxu).hom r
  rw [Scheme.Hom.stalkSpecializes_stalkMap]

end S_AlgebraicGeometry_isFractionRing_stalk_fractionRing_stalk_of_isOpenImmersion_restrict
end P2MW

-- merged from Theorems/Thm_AlgebraicGeometry_isFractionRing_stalk_fractionRing_stalk_of_isOpenImmersion_restrict.lean
section
set_option autoImplicit false

open CategoryTheory AlgebraicGeometry

universe u

theorem AlgebraicGeometry.isFractionRing_stalk_fractionRing_stalk_of_isOpenImmersion_restrict
    {U W : Scheme.{u}} (v : U ⟶ W) (u : U)
    [IsDomain (U.presheaf.stalk u)] [IsDomain (W.presheaf.stalk (v.base u))]
    (U' : U.Opens) [IsOpenImmersion (U'.ι ≫ v)] (hU' : ∃ x : U, x ∈ U' ∧ x ⤳ u) :
    letI : Algebra (W.presheaf.stalk (v.base u)) (FractionRing (U.presheaf.stalk u)) :=
      ((algebraMap (U.presheaf.stalk u) (FractionRing (U.presheaf.stalk u))).comp (v.stalkMap u).hom).toAlgebra
    IsFractionRing (W.presheaf.stalk (v.base u)) (FractionRing (U.presheaf.stalk u)) := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_isFractionRing_stalk_fractionRing_stalk_of_isOpenImmersion_restrict.solution

end
