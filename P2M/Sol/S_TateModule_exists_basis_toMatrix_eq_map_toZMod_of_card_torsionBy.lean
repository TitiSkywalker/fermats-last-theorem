module
public import Mathlib
public import Definitions.Def_EllipticCurve_TateModule
public import P2M.Util
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_TateModule_exists_basis_toMatrix_eq_map_toZMod_of_card_torsionBy

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace P2mC2H2

open Module Submodule

section prelim

variable (ℓ : ℕ) [Fact ℓ.Prime] {M : Type} [AddCommGroup M]

end prelim

section main

variable {ℓ : ℕ} [Fact ℓ.Prime] {M : Type} [AddCommGroup M] {r : ℕ}
  {V : Type*} [AddCommGroup V] [Module (ZMod ℓ) V]

structure RedData (ℓ : ℕ) [Fact ℓ.Prime] (M : Type) [AddCommGroup M] (r : ℕ) (V : Type*)
    [AddCommGroup V] [Module (ZMod ℓ) V] where
  b : Module.Basis (Fin r) ℤ_[ℓ] (TateModule ℓ M)
  hcard : Nat.card (torsionBy ℤ M (ℓ : ℤ)) = ℓ ^ r
  ι : V →+ M
  hι : Function.Injective ι
  hιr : ∀ m : M, m ∈ ι.range ↔ (ℓ : ℤ) • m = 0

namespace RedData

variable (D : RedData ℓ M r V)

theorem exists_lift (i : Fin r) : ∃ v : V, D.ι v = (D.b i : ℕ → M) 1 := by
  have h : (ℓ : ℤ) • (D.b i : ℕ → M) 1 = 0 := by
    have := TateModule.torsion (D.b i) 1
    rwa [pow_one] at this
  obtain ⟨v, hv⟩ := (D.hιr _).2 h
  exact ⟨v, hv⟩

private noncomputable def lift (i : Fin r) : V := (D.exists_lift i).choose

variable [Module.Finite (ZMod ℓ) V]

end RedData

end main

end P2mC2H2

