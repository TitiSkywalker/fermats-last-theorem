module
public import Mathlib
public import Definitions.Def_AlgebraicGeometry_OrderedAffineCoverCech
public import Definitions.Def_AlgebraicGeometry_OrderedAffineCoverCechCup
public import Definitions.Def_AlgebraicGeometry_OrderedAffineCoverCochainPullback
public import Definitions.Def_AlgebraicGeometry_OrderedAffineCoverCechOrdered
public import P2M.Util
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_AlgebraicGeometry_OModulePresheaf_ounitPullback_ocup

set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry

universe u

namespace DORDProofs
open AlgebraicGeometry.OModulePresheaf AlgebraicGeometry.Scheme.OrderedAffineCover

variable {R : Type u} [CommRing R] {V : Scheme.{u}} {π : V ⟶ Spec (CommRingCat.of R)}

variable {R' : Type u} [CommRing R'] {X Y : Scheme.{u}}

theorem ounitPullback_ocup
    (πX : X ⟶ Spec (CommRingCat.of R')) (πY : Y ⟶ Spec (CommRingCat.of R))
    (h : X ⟶ Y) (𝒲 : X.OrderedAffineCover) (𝒦 : Y.OrderedAffineCover) (lam : 𝒲.ι → 𝒦.ι)
    (hlam : ∀ w, 𝒲.U w ≤ h ⁻¹ᵁ 𝒦.U (lam w)) (a b n : ℕ) (hn : a + b = n)
    (α : (OModulePresheaf.unit πY).ocochain 𝒦 a) (β : (OModulePresheaf.unit πY).ocochain 𝒦 b) :
    OModulePresheaf.ounitPullback (πX := πX) h 𝒲 𝒦 lam hlam n ((OModulePresheaf.unit πY).ocup 𝒦 a b n hn α β) =
      (OModulePresheaf.unit πX).ocup 𝒲 a b n hn
        (OModulePresheaf.ounitPullback (πX := πX) h 𝒲 𝒦 lam hlam a α)
        (OModulePresheaf.ounitPullback (πX := πX) h 𝒲 𝒦 lam hlam b β) := by
  funext t
  rw [ounitPullback_apply, ocup_apply, ocup_apply, ounitPullback_apply, ounitPullback_apply]
  change (h.appLE _ _ (𝒲.ointer_le_preimage_ointer_comp h 𝒦 lam hlam t)).hom
      ((Y.presheaf.map (homOfLE (𝒦.ointer_le_ointer_ofrontFace a b n hn (lam ∘ t))).op).hom (α (𝒦.ofrontFace a b n hn (lam ∘ t))) *
        (Y.presheaf.map (homOfLE (𝒦.ointer_le_ointer_obackFace a b n hn (lam ∘ t))).op).hom (β (𝒦.obackFace a b n hn (lam ∘ t)))) =
    (X.presheaf.map (homOfLE (𝒲.ointer_le_ointer_ofrontFace a b n hn t)).op).hom
        ((h.appLE _ _ (𝒲.ointer_le_preimage_ointer_comp h 𝒦 lam hlam (𝒲.ofrontFace a b n hn t))).hom (α (lam ∘ 𝒲.ofrontFace a b n hn t))) *
      (X.presheaf.map (homOfLE (𝒲.ointer_le_ointer_obackFace a b n hn t)).op).hom
        ((h.appLE _ _ (𝒲.ointer_le_preimage_ointer_comp h 𝒦 lam hlam (𝒲.obackFace a b n hn t))).hom (β (lam ∘ 𝒲.obackFace a b n hn t)))
  rw [map_mul, ← CommRingCat.comp_apply, ← CommRingCat.comp_apply, ← CommRingCat.comp_apply, ← CommRingCat.comp_apply,
    Scheme.Hom.map_appLE, Scheme.Hom.map_appLE, Scheme.Hom.appLE_map, Scheme.Hom.appLE_map]
  rfl

end DORDProofs

theorem solution
    {R R' : Type u} [CommRing R] [CommRing R'] {X Y : Scheme.{u}}
    (πX : X ⟶ Spec (CommRingCat.of R')) (πY : Y ⟶ Spec (CommRingCat.of R))
    (h : X ⟶ Y) (𝒲 : X.OrderedAffineCover) (𝒦 : Y.OrderedAffineCover) (lam : 𝒲.ι → 𝒦.ι)
    (hlam : ∀ w, 𝒲.U w ≤ h ⁻¹ᵁ 𝒦.U (lam w)) (a b n : ℕ) (hn : a + b = n)
    (α : (OModulePresheaf.unit πY).ocochain 𝒦 a) (β : (OModulePresheaf.unit πY).ocochain 𝒦 b) :
    OModulePresheaf.ounitPullback (πX := πX) h 𝒲 𝒦 lam hlam n ((OModulePresheaf.unit πY).ocup 𝒦 a b n hn α β) =
      (OModulePresheaf.unit πX).ocup 𝒲 a b n hn
        (OModulePresheaf.ounitPullback (πX := πX) h 𝒲 𝒦 lam hlam a α)
        (OModulePresheaf.ounitPullback (πX := πX) h 𝒲 𝒦 lam hlam b β) :=
  DORDProofs.ounitPullback_ocup πX πY h 𝒲 𝒦 lam hlam a b n hn α β
