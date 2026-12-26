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
namespace P2MW.S_AlgebraicGeometry_OModulePresheaf_ores_oext

set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry

universe u

namespace DORDProofs
open AlgebraicGeometry.OModulePresheaf AlgebraicGeometry.Scheme.OrderedAffineCover

variable {R : Type u} [CommRing R] {V : Scheme.{u}} {π : V ⟶ Spec (CommRingCat.of R)}

theorem ores_oext (F : OModulePresheaf π) (K : V.OrderedAffineCover) (n : ℕ) (z : F.cochain K n) :
    F.ores K n (F.oext K n z) = z := by
  funext s
  have hinj : Function.Injective s.1 := s.2.injective
  have hsort : Tuple.sort s.1 = Equiv.refl _ := (Tuple.sort_eq_refl_iff_monotone).2 s.2.monotone
  have hs : K.osort s.1 hinj = s := Subtype.ext (by rw [osort_val, hsort]; rfl)
  have key : ∀ (s' : K.Idx n) (e : s' = s) (h₁ : K.ointer s.1 ≤ K.inter s'),
      F.res h₁ (z s') = (show F.obj (K.ointer s.1) from z s) := by
    intro s' e h₁; subst e; exact F.res_refl_apply _ _
  rw [ores_apply, oext_apply_of_injective _ _ _ _ _ hinj, key _ hs, hsort, Equiv.Perm.sign_refl, Units.val_one,
    one_smul]

variable {R' : Type u} [CommRing R'] {X Y : Scheme.{u}}

end DORDProofs

theorem solution
    {R : Type u} [CommRing R] {V : Scheme.{u}} {π : V ⟶ Spec (CommRingCat.of R)}
    (F : OModulePresheaf π) (K : V.OrderedAffineCover) (n : ℕ) (z : F.cochain K n) :
    F.ores K n (F.oext K n z) = z :=
  DORDProofs.ores_oext F K n z
