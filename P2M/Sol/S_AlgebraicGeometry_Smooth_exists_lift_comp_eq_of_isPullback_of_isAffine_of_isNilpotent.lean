import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Geometrically.Connected
import Mathlib.AlgebraicGeometry.Modules.Sheaf
import Mathlib.AlgebraicGeometry.Morphisms.SchemeTheoreticallyDominant
import Mathlib.AlgebraicGeometry.Morphisms.WeaklyEtale
import Mathlib.AlgebraicGeometry.Sites.Fpqc
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.ExtremalEpi
import Mathlib.CategoryTheory.FiberedCategory.BasedCategory
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Quiver.ReflQuiver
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
import Mathlib.Algebra.Category.ModuleCat.Sheaf.Abelian
import Mathlib.Algebra.Category.ModuleCat.Sheaf.Colimits
import Mathlib.Algebra.Category.ModuleCat.Sheaf.PullbackContinuous
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.EffectiveEpi
import Mathlib.AlgebraicGeometry.Geometrically.Basic
import Mathlib.AlgebraicGeometry.Modules.Presheaf
import Mathlib.AlgebraicGeometry.Morphisms.Etale
import Mathlib.AlgebraicGeometry.Morphisms.UniversallyOpen
import Mathlib.AlgebraicGeometry.Sites.SheafQuasiCompact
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
import Mathlib.CategoryTheory.Bicategory.Adjunction.Cat
import Mathlib.CategoryTheory.Bicategory.Functor.LocallyDiscrete
import Mathlib.CategoryTheory.FiberedCategory.HomLift
import Mathlib.CategoryTheory.Sites.EffectiveEpimorphic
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
import Mathlib.Topology.Algebra.LinearMapCompletion
import Mathlib.Topology.Sheaves.Module
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_AlgebraicGeometry_Smooth_exists_lift_comp_eq_of_isPullback_of_isAffine_of_isNilpotent

set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry

universe u

namespace LiftMorAffine

section Pushout

variable {T' T : Type u} [CommRing T'] [CommRing T] (π : T' →+* T) (hπ : Function.Surjective π)
  (A : Type u) [CommRing A] [Algebra T' A]

abbrev J : Ideal A := (RingHom.ker π).map (algebraMap T' A)

noncomputable def πbar : T →+* A ⧸ J π A :=
  (Ideal.Quotient.lift (RingHom.ker π) ((Ideal.Quotient.mk (J π A)).comp (algebraMap T' A)) (fun x hx => by
      rw [RingHom.comp_apply, Ideal.Quotient.eq_zero_iff_mem]; exact Ideal.mem_map_of_mem _ hx)).comp
    (RingHom.quotientKerEquivOfSurjective hπ).symm.toRingHom

theorem πbar_apply (x : T') : πbar π hπ A (π x) = Ideal.Quotient.mk (J π A) (algebraMap T' A x) := by
  have : (RingHom.quotientKerEquivOfSurjective hπ).symm (π x) = Ideal.Quotient.mk _ x := by
    apply (RingHom.quotientKerEquivOfSurjective hπ).injective
    rw [RingEquiv.apply_symm_apply, RingHom.quotientKerEquivOfSurjective_apply_mk]
  simp [πbar, this]

theorem isPushout_quotient :
    IsPushout (CommRingCat.ofHom (algebraMap T' A)) (CommRingCat.ofHom π)
      (CommRingCat.ofHom (Ideal.Quotient.mk (J π A))) (CommRingCat.ofHom (πbar π hπ A)) := by
  have w : CommSq (CommRingCat.ofHom (algebraMap T' A)) (CommRingCat.ofHom π)
      (CommRingCat.ofHom (Ideal.Quotient.mk (J π A))) (CommRingCat.ofHom (πbar π hπ A)) :=
    ⟨by ext x; simp [πbar_apply]⟩
  refine IsPushout.of_isColimit' w (PushoutCocone.IsColimit.mk _ (fun s => ?_) (fun s => ?_) (fun s => ?_) ?_)
  · have hker : J π A ≤ RingHom.ker s.inl.hom := by
      rw [Ideal.map_le_iff_le_comap]
      intro x hx
      rw [Ideal.mem_comap, RingHom.mem_ker]
      have := CategoryTheory.congr_fun s.condition x
      simp only [CommRingCat.hom_comp, RingHom.coe_comp, Function.comp_apply, CommRingCat.hom_ofHom] at this
      rw [this, (RingHom.mem_ker).mp hx, map_zero]
    exact CommRingCat.ofHom (Ideal.Quotient.lift _ s.inl.hom fun a ha => hker ha)
  · ext a; rfl
  · ext t
    obtain ⟨x, rfl⟩ := hπ t
    simp only [CommRingCat.hom_comp, RingHom.coe_comp, Function.comp_apply, CommRingCat.hom_ofHom, πbar_apply,
      Ideal.Quotient.lift_mk]
    have := CategoryTheory.congr_fun s.condition x
    simp only [CommRingCat.hom_comp, RingHom.coe_comp, Function.comp_apply, CommRingCat.hom_ofHom] at this
    exact this
  · intro s m hm₁ hm₂
    ext a
    have := CategoryTheory.congr_fun hm₁ a
    simpa using this

end Pushout

end LiftMorAffine

open LiftMorAffine in
theorem solution
    {T' T : Type u} [CommRing T'] [CommRing T] (π : T' →+* T) (hπ : Function.Surjective π)
    (hker : IsNilpotent (RingHom.ker π))
    {Z V : Scheme.{u}} (qZ : Z ⟶ Spec (CommRingCat.of T')) [IsAffine Z]
    (gZ : V ⟶ Z) (fV : V ⟶ Spec (CommRingCat.of T)) (hgZ : IsPullback gZ fV qZ (Spec.map (CommRingCat.ofHom π)))
    {Y U : Scheme.{u}} (q : Y ⟶ Spec (CommRingCat.of T')) [IsAffine Y] [Smooth q]
    (g : U ⟶ Y) (fU : U ⟶ Spec (CommRingCat.of T)) (hg : IsPullback g fU q (Spec.map (CommRingCat.ofHom π)))
    (h : V ⟶ U) (hh : h ≫ fU = fV) :
    ∃ hZ : Z ⟶ Y, hZ ≫ q = qZ ∧ gZ ≫ hZ = h ≫ g := by

  obtain ⟨φq, hφq⟩ := Spec.map_surjective (Y.isoSpec.inv ≫ q)
  obtain ⟨φZ, hφZ⟩ := Spec.map_surjective (Z.isoSpec.inv ≫ qZ)
  let A : Type u := Γ(Y, ⊤)
  let B : Type u := Γ(Z, ⊤)
  letI : Algebra T' A := φq.hom.toAlgebra
  letI : Algebra T' B := φZ.hom.toAlgebra

  haveI : Smooth (Y.isoSpec.inv ≫ q) := inferInstance
  haveI hsA : Algebra.FormallySmooth T' A := by
    have : RingHom.Smooth φq.hom := (HasRingHomProperty.Spec_iff (P := @Smooth)).mp (hφq.symm ▸ inferInstance)
    exact this.formallySmooth
  have hq1 : q = Y.isoSpec.hom ≫ Spec.map φq := by rw [hφq, Iso.hom_inv_id_assoc]
  have hqZ1 : qZ = Z.isoSpec.hom ≫ Spec.map φZ := by rw [hφZ, Iso.hom_inv_id_assoc]

  have hg₁ : IsPullback (g ≫ Y.isoSpec.hom) fU (Spec.map φq) (Spec.map (CommRingCat.ofHom π)) :=
    hg.of_iso (Iso.refl _) Y.isoSpec (Iso.refl _) (Iso.refl _) (by simp) (by simp) (by simp [hq1]) (by simp)
  have hgZ₁ : IsPullback (gZ ≫ Z.isoSpec.hom) fV (Spec.map φZ) (Spec.map (CommRingCat.ofHom π)) :=
    hgZ.of_iso (Iso.refl _) Z.isoSpec (Iso.refl _) (Iso.refl _) (by simp) (by simp) (by simp [hqZ1]) (by simp)
  have hpb := isPullback_SpecMap_of_isPushout _ _ _ _ (isPushout_quotient π hπ A)
  have hpbZ := isPullback_SpecMap_of_isPushout _ _ _ _ (isPushout_quotient π hπ B)
  have eφ : CommRingCat.ofHom (algebraMap T' A) = φq := rfl
  have eφZ : CommRingCat.ofHom (algebraMap T' B) = φZ := rfl
  rw [eφ] at hpb
  rw [eφZ] at hpbZ
  let εU : U ≅ Spec (CommRingCat.of (A ⧸ J π A)) := hg₁.isoIsPullback _ _ hpb
  let εV : V ≅ Spec (CommRingCat.of (B ⧸ J π B)) := hgZ₁.isoIsPullback _ _ hpbZ
  have hεU₁ : εU.hom ≫ Spec.map (CommRingCat.ofHom (Ideal.Quotient.mk (J π A))) = g ≫ Y.isoSpec.hom :=
    hg₁.isoIsPullback_hom_fst _ _ hpb
  have hεU₂ : εU.hom ≫ Spec.map (CommRingCat.ofHom (πbar π hπ A)) = fU := hg₁.isoIsPullback_hom_snd _ _ hpb
  have hεV₁ : εV.hom ≫ Spec.map (CommRingCat.ofHom (Ideal.Quotient.mk (J π B))) = gZ ≫ Z.isoSpec.hom :=
    hgZ₁.isoIsPullback_hom_fst _ _ hpbZ
  have hεV₂ : εV.hom ≫ Spec.map (CommRingCat.ofHom (πbar π hπ B)) = fV := hgZ₁.isoIsPullback_hom_snd _ _ hpbZ

  obtain ⟨χ, hχ⟩ := Spec.map_surjective (εV.inv ≫ h ≫ εU.hom)
  have hχT : CommRingCat.ofHom (πbar π hπ A) ≫ χ = CommRingCat.ofHom (πbar π hπ B) := by
    apply Spec.map_injective
    rw [Spec.map_comp, hχ, Category.assoc, Category.assoc, hεU₂, hh, ← hεV₂, εV.inv_hom_id_assoc]
  have hχlin : ∀ x : T', χ.hom (algebraMap T' (A ⧸ J π A) x) = algebraMap T' (B ⧸ J π B) x := by
    intro x
    have := congrArg (fun f : CommRingCat.of T ⟶ _ => f.hom (π x)) hχT
    simp only [CommRingCat.hom_comp, CommRingCat.hom_ofHom, RingHom.coe_comp, Function.comp_apply, πbar_apply] at this
    rw [← Ideal.Quotient.mk_algebraMap, ← Ideal.Quotient.mk_algebraMap]
    exact this
  let χa : (A ⧸ J π A) →ₐ[T'] (B ⧸ J π B) := { toRingHom := χ.hom, commutes' := hχlin }
  let g₀ : A →ₐ[T'] B ⧸ J π B := χa.comp (Ideal.Quotient.mkₐ T' (J π A))

  have hJ : IsNilpotent (J π B) := by
    obtain ⟨n, hn⟩ := hker
    refine ⟨n, ?_⟩
    show ((RingHom.ker π).map (algebraMap T' B)) ^ n = 0
    rw [← Ideal.map_pow, hn, Ideal.zero_eq_bot, Ideal.map_bot]
    rfl
  obtain ⟨ψ, hψ⟩ := Algebra.FormallySmooth.exists_lift (J π B) hJ g₀

  refine ⟨Z.isoSpec.hom ≫ Spec.map (CommRingCat.ofHom ψ.toRingHom) ≫ Y.isoSpec.inv, ?_, ?_⟩
  ·
    have h1 : φq ≫ CommRingCat.ofHom ψ.toRingHom = φZ := by
      ext x
      change ψ (algebraMap T' A x) = algebraMap T' B x
      exact ψ.commutes x
    simp only [Category.assoc]
    rw [hq1, Y.isoSpec.inv_hom_id_assoc, ← Spec.map_comp, h1, ← hqZ1]
  ·
    have h2 : CommRingCat.ofHom ψ.toRingHom ≫ CommRingCat.ofHom (Ideal.Quotient.mk (J π B)) =
        CommRingCat.ofHom (Ideal.Quotient.mk (J π A)) ≫ χ := by
      ext a
      change (Ideal.Quotient.mkₐ T' (J π B)).comp ψ a = χa (Ideal.Quotient.mkₐ T' (J π A) a)
      rw [hψ]
      rfl

    rw [← cancel_epi εV.inv, ← cancel_mono Y.isoSpec.hom]
    simp only [Category.assoc, Iso.inv_hom_id, Category.comp_id]
    have lhs : εV.inv ≫ gZ ≫ Z.isoSpec.hom = Spec.map (CommRingCat.ofHom (Ideal.Quotient.mk (J π B))) := by
      rw [← hεV₁, εV.inv_hom_id_assoc]
    have rhs : εV.inv ≫ h ≫ g ≫ Y.isoSpec.hom = Spec.map χ ≫ Spec.map (CommRingCat.ofHom (Ideal.Quotient.mk (J π A))) := by
      rw [← hεU₁, hχ]
      simp only [Category.assoc]
    have lhs' := congrArg (· ≫ Spec.map (CommRingCat.ofHom ψ.toRingHom)) lhs
    simp only [Category.assoc] at lhs'
    rw [rhs, lhs', ← Spec.map_comp, ← Spec.map_comp, h2]

end S_AlgebraicGeometry_Smooth_exists_lift_comp_eq_of_isPullback_of_isAffine_of_isNilpotent
end P2MW

-- merged from Theorems/Thm_AlgebraicGeometry_Smooth_exists_lift_comp_eq_of_isPullback_of_isAffine_of_isNilpotent.lean
section
set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry

universe u
theorem AlgebraicGeometry.Smooth.exists_lift_comp_eq_of_isPullback_of_isAffine_of_isNilpotent
    {T' T : Type u} [CommRing T'] [CommRing T] (π : T' →+* T) (hπ : Function.Surjective π)
    (hker : IsNilpotent (RingHom.ker π))
    {Z V : Scheme.{u}} (qZ : Z ⟶ Spec (CommRingCat.of T')) [IsAffine Z]
    (gZ : V ⟶ Z) (fV : V ⟶ Spec (CommRingCat.of T)) (hgZ : IsPullback gZ fV qZ (Spec.map (CommRingCat.ofHom π)))
    {Y U : Scheme.{u}} (q : Y ⟶ Spec (CommRingCat.of T')) [IsAffine Y] [Smooth q]
    (g : U ⟶ Y) (fU : U ⟶ Spec (CommRingCat.of T)) (hg : IsPullback g fU q (Spec.map (CommRingCat.ofHom π)))
    (h : V ⟶ U) (hh : h ≫ fU = fV) :
    ∃ hZ : Z ⟶ Y, hZ ≫ q = qZ ∧ gZ ≫ hZ = h ≫ g := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_Smooth_exists_lift_comp_eq_of_isPullback_of_isAffine_of_isNilpotent.solution

end
