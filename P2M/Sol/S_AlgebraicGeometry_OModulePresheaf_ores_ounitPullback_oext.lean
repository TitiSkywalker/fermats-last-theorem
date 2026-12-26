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
namespace P2MW.S_AlgebraicGeometry_OModulePresheaf_ores_ounitPullback_oext

set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry

universe u

namespace DORDProofs
open AlgebraicGeometry.OModulePresheaf AlgebraicGeometry.Scheme.OrderedAffineCover

variable {R : Type u} [CommRing R] {V : Scheme.{u}} {π : V ⟶ Spec (CommRingCat.of R)}

variable {R' : Type u} [CommRing R'] {X Y : Scheme.{u}}

theorem ores_ounitPullback_oext
    (πX : X ⟶ Spec (CommRingCat.of R')) (πY : Y ⟶ Spec (CommRingCat.of R))
    (h : X ⟶ Y) (𝒲 : X.OrderedAffineCover) (𝒦 : Y.OrderedAffineCover) (lam : 𝒲.ι → 𝒦.ι)
    (hlam : ∀ w, 𝒲.U w ≤ h ⁻¹ᵁ 𝒦.U (lam w)) (n : ℕ) (z : (OModulePresheaf.unit πY).cochain 𝒦 n) :
    (OModulePresheaf.unit πX).ores 𝒲 n
        (OModulePresheaf.ounitPullback (πX := πX) h 𝒲 𝒦 lam hlam n ((OModulePresheaf.unit πY).oext 𝒦 n z)) =
      OModulePresheaf.unitPullback (πX := πX) h 𝒲 𝒦 lam hlam n z := by
  classical
  funext s
  rw [ores_apply, ounitPullback_apply]
  by_cases hinj : Function.Injective (lam ∘ s.1)
  · rw [oext_apply_of_injective _ _ _ _ _ hinj, unitPullback_apply_of_injective _ _ _ _ _ _ _ _ hinj]
    change (X.presheaf.map (homOfLE (𝒲.ointer_le_preimage_ointer_comp h 𝒦 lam hlam s.1)).op).hom
        ((h.app (𝒦.ointer (lam ∘ s.1))).hom
          (((Equiv.Perm.sign (Tuple.sort (lam ∘ s.1)) : ℤˣ) : ℤ) •
            (show Γ(Y, 𝒦.ointer (lam ∘ s.1)) from
              (Y.presheaf.map (homOfLE (𝒦.ointer_le_inter_osort (lam ∘ s.1) hinj)).op).hom (z (𝒦.osort (lam ∘ s.1) hinj))))) = _
    rw [map_zsmul, map_zsmul]
    congr 1
    change ((Y.presheaf.map (homOfLE (𝒦.ointer_le_inter_osort (lam ∘ s.1) hinj)).op ≫
        h.appLE (𝒦.ointer (lam ∘ s.1)) (𝒲.ointer s.1) (𝒲.ointer_le_preimage_ointer_comp h 𝒦 lam hlam s.1))).hom
        (z (𝒦.osort (lam ∘ s.1) hinj)) =
      (h.appLE (𝒦.inter (𝒲.sortIdx 𝒦 lam s hinj)) (𝒲.inter s) (𝒲.inter_le_preimage_inter_sortIdx h 𝒦 lam hlam s hinj)).hom
        (z (𝒲.sortIdx 𝒦 lam s hinj))
    rw [Scheme.Hom.map_appLE]
    rfl
  · rw [oext_apply_of_not_injective _ _ _ _ _ hinj, unitPullback_apply_of_not_injective _ _ _ _ _ _ _ _ hinj]
    change (X.presheaf.map _).hom ((h.app _).hom (0 : Γ(Y, 𝒦.ointer (lam ∘ s.1)))) = (0 : Γ(X, 𝒲.inter s))
    rw [map_zero, map_zero]

end DORDProofs

theorem solution
    {R R' : Type u} [CommRing R] [CommRing R'] {X Y : Scheme.{u}}
    (πX : X ⟶ Spec (CommRingCat.of R')) (πY : Y ⟶ Spec (CommRingCat.of R))
    (h : X ⟶ Y) (𝒲 : X.OrderedAffineCover) (𝒦 : Y.OrderedAffineCover) (lam : 𝒲.ι → 𝒦.ι)
    (hlam : ∀ w, 𝒲.U w ≤ h ⁻¹ᵁ 𝒦.U (lam w)) (n : ℕ) (z : (OModulePresheaf.unit πY).cochain 𝒦 n) :
    (OModulePresheaf.unit πX).ores 𝒲 n
        (OModulePresheaf.ounitPullback (πX := πX) h 𝒲 𝒦 lam hlam n ((OModulePresheaf.unit πY).oext 𝒦 n z)) =
      OModulePresheaf.unitPullback (πX := πX) h 𝒲 𝒦 lam hlam n z :=
  DORDProofs.ores_ounitPullback_oext πX πY h 𝒲 𝒦 lam hlam n z
