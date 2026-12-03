import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.AlgebraicGeometry.Pullbacks
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.SpecialFunctions.Bernstein
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.FiberedCategory.BasedCategory
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Basic
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Quiver.ReflQuiver
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Nat.Choose.Multinomial
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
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
import Lean.Meta.Inductive
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.AffineScheme
import Mathlib.AlgebraicGeometry.Gluing
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.FiberedCategory.HomLift
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.Cartesian.Over
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Types.Basic
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.List.ToFinsupp
import Mathlib.Data.Nat.Factorial.DoubleFactorial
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
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Polynomial.Bernstein
import Mathlib.RingTheory.Radical.Basic
import Mathlib.Topology.ContinuousMap.Polynomial
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_AlgebraicGeometry_Scheme_exists_section_and_surjective_appTop_of_isPullback_of_isLocalization_away

set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry

universe u

namespace AwayBC

theorem surjective_appTop_hom_of_iso {X Y : Scheme.{u}} (i : X ≅ Y) : Function.Surjective (i.hom.appTop).hom := by
  intro y
  refine ⟨i.inv.appTop.hom y, ?_⟩
  rw [← CommRingCat.comp_apply, ← Scheme.Hom.comp_appTop, Iso.hom_inv_id, Scheme.Hom.id_appTop]
  rfl

theorem surjective_appTop_inv_of_iso {X Y : Scheme.{u}} (i : X ≅ Y) : Function.Surjective (i.inv.appTop).hom :=
  surjective_appTop_hom_of_iso i.symm

theorem surjective_appTop_snd {B C₁ : Type u} [CommRing B] [CommRing C₁] [Algebra B C₁] (t : B) [IsLocalization.Away t C₁]
    {A P : Scheme.{u}} (f : A ⟶ Spec (CommRingCat.of B))
    (hΓt : Function.Surjective
      ((pullback.snd f (Spec.map (CommRingCat.ofHom (algebraMap B (Localization.Away t))))).appTop).hom)
    (fst : P ⟶ A) (snd : P ⟶ Spec (CommRingCat.of C₁))
    (hP : IsPullback fst snd f (Spec.map (CommRingCat.ofHom (algebraMap B C₁)))) :
    Function.Surjective (snd.appTop).hom := by
  classical
  set L := Localization.Away t with hL
  let φ : C₁ ≃ₐ[B] Localization.Away t := IsLocalization.algEquiv (Submonoid.powers t) C₁ (Localization.Away t)
  let iC : CommRingCat.of C₁ ≅ CommRingCat.of (Localization.Away t) := φ.toRingEquiv.toCommRingCatIso

  let e₃ : Spec (CommRingCat.of C₁) ≅ Spec (CommRingCat.of (Localization.Away t)) := (Scheme.Spec.mapIso iC.op).symm
  have he₃ : e₃.hom = Spec.map iC.inv := rfl
  have hkey : Spec.map (CommRingCat.ofHom (algebraMap B C₁)) ≫ (Iso.refl _).hom =
      e₃.hom ≫ Spec.map (CommRingCat.ofHom (algebraMap B (Localization.Away t))) := by
    rw [Iso.refl_hom, Category.comp_id, he₃, ← Spec.map_comp]
    congr 1

    refine CommRingCat.hom_ext (RingHom.ext fun b => ?_)
    show algebraMap B C₁ b = φ.symm (algebraMap B (Localization.Away t) b)
    exact (φ.symm.commutes b).symm
  have hP' : IsPullback fst (snd ≫ e₃.hom) f (Spec.map (CommRingCat.ofHom (algebraMap B (Localization.Away t)))) :=
    IsPullback.of_iso hP (Iso.refl _) (Iso.refl _) e₃ (Iso.refl _)
      (by simp) (by simp) (by simp) hkey
  have hsnd : snd = hP'.isoPullback.hom ≫ pullback.snd f (Spec.map (CommRingCat.ofHom (algebraMap B (Localization.Away t)))) ≫
      e₃.inv := by
    rw [← Category.assoc, IsPullback.isoPullback_hom_snd, Category.assoc, Iso.hom_inv_id, Category.comp_id]
  rw [hsnd, Scheme.Hom.comp_appTop, Scheme.Hom.comp_appTop]
  intro x
  obtain ⟨y, hy⟩ := surjective_appTop_hom_of_iso hP'.isoPullback x
  obtain ⟨z, hz⟩ := hΓt y
  obtain ⟨w, hw⟩ := surjective_appTop_inv_of_iso e₃ z
  refine ⟨w, ?_⟩
  rw [CommRingCat.comp_apply, CommRingCat.comp_apply, hw, hz, hy]

end AwayBC

open AwayBC in
theorem solution
    {B C : Type u} [CommRing B] [CommRing C] [Algebra B C] (t₀ : B) [IsLocalization.Away t₀ C]
    {A A' : Scheme.{u}} (f : A ⟶ Spec (CommRingCat.of B)) (e : Spec (CommRingCat.of B) ⟶ A) (he : e ≫ f = 𝟙 _)
    (hΓ : Function.Surjective (f.appTop).hom ∧
      ∀ t : B, Function.Surjective
        ((pullback.snd f (Spec.map (CommRingCat.ofHom (algebraMap B (Localization.Away t))))).appTop).hom)
    (f' : A' ⟶ Spec (CommRingCat.of C)) (g : A' ⟶ A)
    (hsq : IsPullback g f' f (Spec.map (CommRingCat.ofHom (algebraMap B C)))) :
    ∃ e' : Spec (CommRingCat.of C) ⟶ A',
      e' ≫ f' = 𝟙 _ ∧ e' ≫ g = Spec.map (CommRingCat.ofHom (algebraMap B C)) ≫ e ∧
      Function.Surjective (f'.appTop).hom ∧
      ∀ r' : C, Function.Surjective
        ((pullback.snd f' (Spec.map (CommRingCat.ofHom (algebraMap C (Localization.Away r'))))).appTop).hom := by
  classical

  have hw : (Spec.map (CommRingCat.ofHom (algebraMap B C)) ≫ e) ≫ f =
      𝟙 _ ≫ Spec.map (CommRingCat.ofHom (algebraMap B C)) := by
    rw [Category.assoc, he, Category.comp_id, Category.id_comp]
  refine ⟨hsq.lift _ _ hw, hsq.lift_snd _ _ hw, hsq.lift_fst _ _ hw, ?_, ?_⟩
  · exact surjective_appTop_snd t₀ f (hΓ.2 t₀) g f' hsq
  · intro r'

    set L' := Localization.Away r' with hL'
    obtain ⟨b, hb⟩ : ∃ b : B, Associated (algebraMap B C b) r' :=
      ⟨(IsLocalization.Away.sec t₀ r').1, IsLocalization.Away.associated_sec_fst t₀ r'⟩
    haveI : IsLocalization.Away (t₀ * b) (Localization.Away r') := IsLocalization.Away.mul_of_associated t₀ b r' hb

    have hsq1 := IsPullback.of_hasPullback f' (Spec.map (CommRingCat.ofHom (algebraMap C (Localization.Away r'))))
    have hbig := IsPullback.paste_horiz hsq1 hsq
    have hbot : Spec.map (CommRingCat.ofHom (algebraMap C (Localization.Away r'))) ≫ Spec.map (CommRingCat.ofHom (algebraMap B C)) =
        Spec.map (CommRingCat.ofHom (algebraMap B (Localization.Away r'))) := by
      rw [← Spec.map_comp, ← CommRingCat.ofHom_comp, ← IsScalarTower.algebraMap_eq]
    rw [hbot] at hbig
    exact surjective_appTop_snd (t₀ * b) f (hΓ.2 (t₀ * b)) _ _ hbig

end S_AlgebraicGeometry_Scheme_exists_section_and_surjective_appTop_of_isPullback_of_isLocalization_away
end P2MW

-- merged from Theorems/Thm_AlgebraicGeometry_Scheme_exists_section_and_surjective_appTop_of_isPullback_of_isLocalization_away.lean
section
set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry

universe u

theorem AlgebraicGeometry.Scheme.exists_section_and_surjective_appTop_of_isPullback_of_isLocalization_away
    {B C : Type u} [CommRing B] [CommRing C] [Algebra B C] (t₀ : B) [IsLocalization.Away t₀ C]
    {A A' : Scheme.{u}} (f : A ⟶ Spec (CommRingCat.of B)) (e : Spec (CommRingCat.of B) ⟶ A) (he : e ≫ f = 𝟙 _)
    (hΓ : Function.Surjective (f.appTop).hom ∧
      ∀ t : B, Function.Surjective
        ((pullback.snd f (Spec.map (CommRingCat.ofHom (algebraMap B (Localization.Away t))))).appTop).hom)
    (f' : A' ⟶ Spec (CommRingCat.of C)) (g : A' ⟶ A)
    (hsq : IsPullback g f' f (Spec.map (CommRingCat.ofHom (algebraMap B C)))) :
    ∃ e' : Spec (CommRingCat.of C) ⟶ A',
      e' ≫ f' = 𝟙 _ ∧ e' ≫ g = Spec.map (CommRingCat.ofHom (algebraMap B C)) ≫ e ∧
      Function.Surjective (f'.appTop).hom ∧
      ∀ r' : C, Function.Surjective
        ((pullback.snd f' (Spec.map (CommRingCat.ofHom (algebraMap C (Localization.Away r'))))).appTop).hom := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_Scheme_exists_section_and_surjective_appTop_of_isPullback_of_isLocalization_away.solution

end
