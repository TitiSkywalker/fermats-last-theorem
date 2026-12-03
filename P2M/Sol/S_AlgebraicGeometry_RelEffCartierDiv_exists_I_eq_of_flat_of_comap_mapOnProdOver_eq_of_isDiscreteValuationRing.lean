import Mathlib.Algebra.AffineMonoid.Basic
import Mathlib.AlgebraicGeometry.QuasiAffine
import Mathlib.AlgebraicGeometry.ZariskisMainTheorem
import Mathlib.AlgebraicTopology.FundamentalGroupoid.SimplyConnected
import Mathlib.Analysis.Convex.Contractible
import Mathlib.CategoryTheory.FiberedCategory.BasedCategory
import Mathlib.CategoryTheory.Groupoid.VertexGroup
import Mathlib.CategoryTheory.Limits.SmallComplete
import Mathlib.CategoryTheory.Monoidal.Cartesian.Normal
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.Computability.Primrec.Basic
import Mathlib.NumberTheory.LocalField.Basic
import Mathlib.Order.Extension.Well
import Mathlib.Order.Grade
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Nonarchimedean.TotallyDisconnected
import Mathlib.Topology.Category.Compactum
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
import Definitions.Def_AlgebraicGeometry_RelEffCartierDiv
import Theorems.Thm_AlgebraicGeometry_LocallyQuasiFinite_of_flat_of_locallyQuasiFinite_genericFiber
namespace P2MW.S_AlgebraicGeometry_RelEffCartierDiv_exists_I_eq_of_flat_of_comap_mapOnProdOver_eq_of_isDiscreteValuationRing

set_option autoImplicit false

universe u

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry

theorem solution
    {𝒞 S : Scheme.{u}} {f : 𝒞 ⟶ S} [IsProper f]
    {O : Type u} [CommRing O] [IsDomain O] [IsDiscreteValuationRing O] (g : Spec (CommRingCat.of O) ⟶ S)
    (T' : Type u) [Field T'] [Algebra O T'] [IsFractionRing O T']
    {gT : Spec (CommRingCat.of T') ⟶ S} (hψ : Spec.map (CommRingCat.ofHom (algebraMap O T')) ≫ g = gT)
    {r : ℕ} (E : RelEffCartierDiv f r gT)
    (J : (pullback f g).IdealSheafData) [Flat (J.subschemeι ≫ pullback.snd f g)]
    (hJ : J.comap (mapOnProdOver f (Spec.map (CommRingCat.ofHom (algebraMap O T'))) hψ) = E.I) :
    ∃ Ebar : RelEffCartierDiv f r g, Ebar.I = J ∧
      Ebar.pullbackAlong (Spec.map (CommRingCat.ofHom (algebraMap O T'))) hψ = E := by
  obtain ⟨I, hfinE, hflatE, hlfpE, hrkE⟩ := E
  dsimp only at hJ
  subst hJ
  set ψ : Spec (CommRingCat.of T') ⟶ Spec (CommRingCat.of O) :=
    Spec.map (CommRingCat.ofHom (algebraMap O T')) with hψdef
  set h := J.subschemeι ≫ pullback.snd f g with hh
  haveI : IsNoetherianRing O := inferInstance

  haveI : IsProper h := inferInstance
  haveI : LocallyOfFiniteType h := inferInstance
  haveI : LocallyOfFinitePresentation h := inferInstance

  have sq := isPullback_comap_snd_over (f := f) J ψ hψ
  haveI := hfinE
  haveI := hflatE
  haveI : LocallyQuasiFinite (pullback.snd h ψ) := by
    rw [← sq.isoPullback_inv_snd]
    infer_instance
  haveI : LocallyQuasiFinite h :=
    AlgebraicGeometry.LocallyQuasiFinite.of_flat_of_locallyQuasiFinite_genericFiber
      (R := O) (K := T') h
  haveI : IsFinite h := IsFinite.of_isProper_of_locallyQuasiFinite h

  have hrank : ∀ t : Spec (CommRingCat.of O), h.finrank t = r := by
    have hlc : IsLocallyConstant h.finrank := h.isLocallyConstant_finrank
    haveI : PreconnectedSpace (Spec (CommRingCat.of O)) :=
      inferInstanceAs (PreconnectedSpace (PrimeSpectrum O))
    have hη : ∀ s : Spec (CommRingCat.of T'), h.finrank (ψ s) = r := by
      intro s
      rw [← Scheme.Hom.finrank_of_isPullback _ _ _ _ sq s]
      exact hrkE s
    obtain ⟨s⟩ : Nonempty (Spec (CommRingCat.of T')) := inferInstance
    intro t
    rw [hlc.apply_eq_of_preconnectedSpace t (ψ s)]
    exact hη s
  refine ⟨⟨J, ‹IsFinite h›, ‹Flat h›, ‹LocallyOfFinitePresentation h›, hrank⟩, rfl, ?_⟩
  exact RelEffCartierDiv.ext rfl
