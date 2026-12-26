module
public import Mathlib
public import Definitions.Def_AlgebraicGeometry_OrderedAffineCoverCech
public import Definitions.Def_AlgebraicGeometry_OrderedAffineCoverCechCup
public import P2M.Util
public import P2M.Sol.S_AlgebraicGeometry_OModulePresheaf_one_cup_and_cup_one
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open CategoryTheory AlgebraicGeometry

universe u

theorem AlgebraicGeometry.OModulePresheaf.one_cup_and_cup_one
    {R : Type u} [CommRing R] {V : Scheme.{u}} {π : V ⟶ Spec (CommRingCat.of R)} (F : OModulePresheaf π)
    (𝒦 : V.OrderedAffineCover) :
    (∀ (b : ℕ) (β : F.cochain 𝒦 b),
        F.cup 𝒦 0 b b (Nat.zero_add b) (fun s => (1 : Γ(V, 𝒦.inter s))) β = β) ∧
      (∀ (a : ℕ) (α : (OModulePresheaf.unit π).cochain 𝒦 a),
        (OModulePresheaf.unit π).cup 𝒦 a 0 a (Nat.add_zero a) α (fun s => (1 : Γ(V, 𝒦.inter s))) = α) := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_OModulePresheaf_one_cup_and_cup_one.solution
