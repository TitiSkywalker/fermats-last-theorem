module
public import Mathlib
public import Definitions.Def_AlgebraicCurve_SemistableModel
public import P2M.Util
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_AlgebraicGeometry_exists_ringEquiv_stalk_localRing_coe_eq

set_option autoImplicit false

open CategoryTheory AlgebraicGeometry AlgebraicCurve IsLocalRing

namespace KFSL

theorem exists_ringEquiv_stalk_localRing
    {X : Scheme.{0}} [IsIntegral X] {F : Type} [Field F] (φ : F ≃+* X.functionField) (x : X) :
    ∃ e : X.presheaf.stalk x ≃+* ↥(SemistableModel.localRing X φ x),
      ∀ s : X.presheaf.stalk x, ((e s : ↥(SemistableModel.localRing X φ x)) : F) =
        φ.symm (algebraMap (X.presheaf.stalk x) X.functionField s) := by
  let ex : X.presheaf.stalk x →+* F :=
    (φ.symm : X.functionField ≃+* F).toRingHom.comp (algebraMap (X.presheaf.stalk x) X.functionField)
  have hmem : ∀ g : X.presheaf.stalk x, ex g ∈ SemistableModel.localRing X φ x := fun g => ⟨g, rfl⟩
  have hex_inj : Function.Injective ex :=
    φ.symm.injective.comp (IsFractionRing.injective (X.presheaf.stalk x) X.functionField)
  let ψ : X.presheaf.stalk x →+* ↥(SemistableModel.localRing X φ x) := ex.codRestrict _ hmem
  have hψbij : Function.Bijective ψ :=
    ⟨fun a b hab => hex_inj (congrArg Subtype.val hab), by rintro ⟨_, g, rfl⟩; exact ⟨g, rfl⟩⟩
  exact ⟨RingEquiv.ofBijective ψ hψbij, fun s => rfl⟩

end KFSL

open KFSL in
theorem solution
    (X : Scheme.{0}) [IsIntegral X] {F : Type} [Field F] (φ : F ≃+* X.functionField) (x : X) :
    ∃ e : X.presheaf.stalk x ≃+* ↥(SemistableModel.localRing X φ x),
      ∀ z : X.presheaf.stalk x,
        ((e z : ↥(SemistableModel.localRing X φ x)) : F) = φ.symm (algebraMap (X.presheaf.stalk x) X.functionField z) :=
  KFSL.exists_ringEquiv_stalk_localRing φ x
