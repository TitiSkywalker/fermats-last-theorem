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
namespace P2MW.S_AlgebraicGeometry_OModulePresheaf_od_ounitPullback

set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry

universe u

namespace DORDProofs
open AlgebraicGeometry.OModulePresheaf AlgebraicGeometry.Scheme.OrderedAffineCover

variable {R : Type u} [CommRing R] {V : Scheme.{u}} {π : V ⟶ Spec (CommRingCat.of R)}

variable {R' : Type u} [CommRing R'] {X Y : Scheme.{u}}

theorem od_ounitPullback
    (πX : X ⟶ Spec (CommRingCat.of R')) (πY : Y ⟶ Spec (CommRingCat.of R))
    (h : X ⟶ Y) (𝒲 : X.OrderedAffineCover) (𝒦 : Y.OrderedAffineCover) (lam : 𝒲.ι → 𝒦.ι)
    (hlam : ∀ w, 𝒲.U w ≤ h ⁻¹ᵁ 𝒦.U (lam w)) (n : ℕ) (c : (OModulePresheaf.unit πY).ocochain 𝒦 n) :
    (OModulePresheaf.unit πX).od 𝒲 n (OModulePresheaf.ounitPullback (πX := πX) h 𝒲 𝒦 lam hlam n c) =
      OModulePresheaf.ounitPullback (πX := πX) h 𝒲 𝒦 lam hlam (n + 1) ((OModulePresheaf.unit πY).od 𝒦 n c) := by
  funext t
  rw [od_apply, ounitPullback_apply, od_apply]
  change _ = (X.presheaf.map _).hom ((h.app _).hom (∑ j : Fin (n + 2), ((-1 : ℤ) ^ (j : ℕ)) •
      (show Γ(Y, 𝒦.ointer (lam ∘ t)) from (OModulePresheaf.unit πY).res (𝒦.ointer_le_ointer_oface (lam ∘ t) j) (c (𝒦.oface (lam ∘ t) j)))))
  rw [map_sum, map_sum]
  refine Finset.sum_congr rfl fun j _ => ?_
  rw [map_zsmul, map_zsmul, ounitPullback_apply]
  change ((-1 : ℤ) ^ (j : ℕ)) • ((h.appLE _ _ (𝒲.ointer_le_preimage_ointer_comp h 𝒦 lam hlam (𝒲.oface t j)) ≫
      X.presheaf.map (homOfLE (𝒲.ointer_le_ointer_oface t j)).op).hom (c (lam ∘ 𝒲.oface t j))) =
    ((-1 : ℤ) ^ (j : ℕ)) • ((Y.presheaf.map (homOfLE (𝒦.ointer_le_ointer_oface (lam ∘ t) j)).op ≫
      h.appLE _ _ (𝒲.ointer_le_preimage_ointer_comp h 𝒦 lam hlam t))).hom (c (𝒦.oface (lam ∘ t) j))
  rw [Scheme.Hom.appLE_map, Scheme.Hom.map_appLE]
  rfl

end DORDProofs

theorem solution
    {R R' : Type u} [CommRing R] [CommRing R'] {X Y : Scheme.{u}}
    (πX : X ⟶ Spec (CommRingCat.of R')) (πY : Y ⟶ Spec (CommRingCat.of R))
    (h : X ⟶ Y) (𝒲 : X.OrderedAffineCover) (𝒦 : Y.OrderedAffineCover) (lam : 𝒲.ι → 𝒦.ι)
    (hlam : ∀ w, 𝒲.U w ≤ h ⁻¹ᵁ 𝒦.U (lam w)) (n : ℕ) (c : (OModulePresheaf.unit πY).ocochain 𝒦 n) :
    (OModulePresheaf.unit πX).od 𝒲 n (OModulePresheaf.ounitPullback (πX := πX) h 𝒲 𝒦 lam hlam n c) =
      OModulePresheaf.ounitPullback (πX := πX) h 𝒲 𝒦 lam hlam (n + 1) ((OModulePresheaf.unit πY).od 𝒦 n c) :=
  DORDProofs.od_ounitPullback πX πY h 𝒲 𝒦 lam hlam n c
