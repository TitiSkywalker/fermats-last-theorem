import Mathlib.Algebra.AffineMonoid.Basic
import Mathlib.Algebra.Azumaya.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.IsFormallyReal
import Mathlib.AlgebraicGeometry.Artinian
import Mathlib.AlgebraicGeometry.Group.Affine
import Mathlib.AlgebraicGeometry.Morphisms.Proper
import Mathlib.AlgebraicGeometry.Morphisms.SchemeTheoreticallyDominant
import Mathlib.AlgebraicGeometry.QuasiAffine
import Mathlib.AlgebraicTopology.ModelCategory.Basic
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Order
import Mathlib.Analysis.Normed.Group.SemiNormedGrp.Kernels
import Mathlib.CategoryTheory.Abelian.GrothendieckCategory.Basic
import Mathlib.CategoryTheory.Enriched.Limits.HasConicalTerminal
import Mathlib.CategoryTheory.Galois.Basic
import Mathlib.CategoryTheory.Groupoid.Discrete
import Mathlib.CategoryTheory.Limits.Shapes.Preorder.HasIterationOfShape
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Pi.Monoidal
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Presentable.LocallyPresentable
import Mathlib.CategoryTheory.RegularCategory.Basic
import Mathlib.CategoryTheory.Sites.LocalSite
import Mathlib.CategoryTheory.Triangulated.Pretriangulated
import Mathlib.Computability.Primrec.Basic
import Mathlib.Data.FinEnum
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.GroupTheory.IsPerfect
import Mathlib.NumberTheory.LocalField.Basic
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.Extension.Well
import Mathlib.Order.Grade
import Mathlib.Order.SuccPred.Tree
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.Ideal.Quotient.HasFiniteQuotients
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleModule.WedderburnArtin
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.TotallySplit
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Nonarchimedean.TotallyDisconnected
import Mathlib.Topology.Compactness.Paracompact
import Mathlib.Topology.Connected.Separation
import Mathlib.Topology.ExtremallyDisconnected
import Mathlib.Topology.MetricSpace.Ultra.TotallySeparated
import Mathlib.Topology.Order.LawsonTopology
import Mathlib.Topology.Order.Priestley
import Mathlib.Topology.Separation.AlexandrovDiscrete
import Mathlib.Topology.Separation.Connected
import Mathlib.Topology.Separation.Lemmas
import Mathlib.Topology.Separation.LinearUpperLowerSetTopology
import Mathlib.Topology.UniformSpace.Uniformizable
import Mathlib
import Definitions.Def_AlgebraicGeometry_NeronModelPropertyBundleCarrier
import P2M.Util
namespace P2MW.S_NeronModelInfra_genericFibreRestrict_injective_of_flat_of_isSeparated

set_option autoImplicit false

universe u

p2m_open "CategoryTheory CategoryTheory.Limits AlgebraicGeometry NeronModelInfra P2MW.S_NeronModelInfra_genericFibreRestrict_injective_of_flat_of_isSeparated.NeronModelInfra"

namespace NeronModelInfra
p2m_export "NeronModelInfra" "specGenericFibreInclusion SchemeHomOver genericFibreRestrict genericFibreRestrict_coe_comp_fst"
namespace GenericFibreRestrictInjective
p2m_open "NeronModelInfra"

theorem ext_of_isSchemeTheoreticallyDominant_of_isSeparated {W T X S : Scheme.{u}}
    {a b : T ⟶ X} (f : X ⟶ S) [IsSeparated f] (t : T ⟶ S) (ha : a ≫ f = t) (hb : b ≫ f = t)
    (p : W ⟶ T) [IsSchemeTheoreticallyDominant p] (h : p ≫ a = p ≫ b) : a = b := by
  let X' : Over S := Over.mk f
  let T' : Over S := Over.mk t
  let a' : T' ⟶ X' := Over.homMk a ha
  let b' : T' ⟶ X' := Over.homMk b hb
  let p' : Over.mk (p ≫ t) ⟶ T' := Over.homMk p rfl
  have hp' : p' ≫ a' = p' ≫ b' := Over.OverMorphism.ext (by simpa [a', b', p'] using h)
  let l : Over.mk (p ≫ t) ⟶ equalizer a' b' := equalizer.lift p' hp'
  have hl : l ≫ equalizer.ι a' b' = p' := equalizer.lift_ι _ _
  haveI : IsSeparated X'.hom := ‹IsSeparated f›
  haveI : IsClosedImmersion (equalizer.ι a' b').left := isClosedImmersion_equalizer_ι_left a' b'
  have hcomp : l.left ≫ (equalizer.ι a' b').left = p := by
    rw [← Over.comp_left, hl]; rfl
  have hker : Scheme.Hom.ker (equalizer.ι a' b').left = ⊥ := by
    have h1 := Scheme.Hom.le_ker_comp l.left (equalizer.ι a' b').left
    rw [hcomp] at h1
    exact le_bot_iff.mp (h1.trans (le_of_eq (Scheme.Hom.ker_eq_bot p)))
  have hiso : IsIso (equalizer.ι a' b').left := IsClosedImmersion.isIso_iff_ker_eq_bot.mpr hker
  have hcond : (equalizer.ι a' b').left ≫ a = (equalizer.ι a' b').left ≫ b := by
    have := equalizer.condition a' b'
    simpa [a', b'] using congrArg CommaMorphism.left this
  haveI : Epi (equalizer.ι a' b').left := @IsIso.epi_of_iso _ _ _ _ _ hiso
  exact (cancel_epi (equalizer.ι a' b').left).mp hcond

end NeronModelInfra.GenericFibreRestrictInjective

open NeronModelInfra.GenericFibreRestrictInjective in
theorem solution
    (R : Type u) [CommRing R] [IsDomain R] (K : Type u) [Field K] [Algebra R K] [IsFractionRing R K]
    {X T : Scheme.{u}} (f : X ⟶ Spec (CommRingCat.of R)) (t : T ⟶ Spec (CommRingCat.of R))
    [IsSeparated f] [Flat t] :
    Function.Injective (genericFibreRestrict R K f t) := by
  intro φ ψ h
  have h1 : pullback.fst t (specGenericFibreInclusion R K) ≫ φ.1 =
      pullback.fst t (specGenericFibreInclusion R K) ≫ ψ.1 := by
    have := congrArg (fun χ : SchemeHomOver _ _ => χ.1 ≫ pullback.fst f (specGenericFibreInclusion R K)) h
    rwa [genericFibreRestrict_coe_comp_fst, genericFibreRestrict_coe_comp_fst] at this
  haveI : IsDominant (specGenericFibreInclusion R K) := by
    rw [isDominant_iff, specGenericFibreInclusion]
    have : RingHom.ker (algebraMap R K) ≤ nilradical R := by
      rw [(RingHom.injective_iff_ker_eq_bot _).mp (IsFractionRing.injective R K)]
      exact bot_le
    have h__af := (PrimeSpectrum.denseRange_comap_iff_ker_le_nilRadical (algebraMap R K)).mpr this
    simp at h__af ⊢
    exact h__af
  haveI : IsSchemeTheoreticallyDominant (specGenericFibreInclusion R K) :=
    IsSchemeTheoreticallyDominant.of_isDominant _
  haveI : IsSchemeTheoreticallyDominant (pullback.fst t (specGenericFibreInclusion R K)) :=
    IsSchemeTheoreticallyDominant.pullbackFst t _
  exact Subtype.ext (ext_of_isSchemeTheoreticallyDominant_of_isSeparated f t φ.2 ψ.2 _ h1)
