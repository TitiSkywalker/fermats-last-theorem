module

public import Mathlib
public import P2M.Sol.S_AddMonoidHom_exists_addEquiv_prod_addMonoidHom_forall_apply_eq_sub_of_alternating_of_nondegenerate
public import P2M.Sol.S_AddEquiv_nonempty_addEquiv_pi_zmod_of_prod_addMonoidHom_zmod
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_ZMod_exists_addEquiv_prod_addMonoidHom_forall_apply_eq_sub_of_alternating_of_nondegenerate

set_option autoImplicit false

open scoped BigOperators

theorem solution
    {g d : ℕ} (δ : Fin g → ℕ) [∀ i, NeZero (δ i)] (hδd : ∏ i, δ i = d)
    (B : (((i : Fin g) → ZMod (δ i)) × ((i : Fin g) → ZMod (δ i))) →
      (((i : Fin g) → ZMod (δ i)) × ((i : Fin g) → ZMod (δ i))) → ZMod d)
    (hadd₁ : ∀ a b c, B (a + b) c = B a c + B b c) (hadd₂ : ∀ a b c, B a (b + c) = B a b + B a c)
    (halt : ∀ a, B a a = 0) (hnd : ∀ a, (∀ b, B a b = 0) → a = 0) :
    ∃ α : (((i : Fin g) → ZMod (δ i)) × (((i : Fin g) → ZMod (δ i)) →+ ZMod d)) ≃+
        (((i : Fin g) → ZMod (δ i)) × ((i : Fin g) → ZMod (δ i))),
      ∀ (h h' : (i : Fin g) → ZMod (δ i)) (c c' : ((i : Fin g) → ZMod (δ i)) →+ ZMod d),
        B (α (h, c)) (α (h', c')) = c h' - c' h := by
  classical
  haveI : NeZero d := ⟨by
    rw [← hδd]
    exact Finset.prod_ne_zero_iff.mpr (fun i _ => NeZero.ne (δ i))⟩

  let Bh : (((i : Fin g) → ZMod (δ i)) × ((i : Fin g) → ZMod (δ i))) →+
      (((i : Fin g) → ZMod (δ i)) × ((i : Fin g) → ZMod (δ i))) →+ ZMod d :=
    AddMonoidHom.mk' (fun a => AddMonoidHom.mk' (B a) (hadd₂ a)) (fun a b => by
      ext c; exact hadd₁ a b c)
  have hBh : ∀ a b, Bh a b = B a b := fun _ _ => rfl

  obtain ⟨L, instL, instLF, α, hα⟩ :=
    AddMonoidHom.exists_addEquiv_prod_addMonoidHom_forall_apply_eq_sub_of_alternating_of_nondegenerate
      _ Bh (fun a => halt a) (fun a ha => hnd a ha)
  letI := instL
  letI := instLF

  obtain ⟨β⟩ := AddEquiv.nonempty_addEquiv_pi_zmod_of_prod_addMonoidHom_zmod δ hδd L α

  let γ₂ : (((i : Fin g) → ZMod (δ i)) →+ ZMod d) ≃+ (L →+ ZMod d) :=
    { toFun := fun c => c.comp β.toAddMonoidHom
      invFun := fun c => c.comp β.symm.toAddMonoidHom
      left_inv := fun c => by ext x; simp
      right_inv := fun c => by ext x; simp
      map_add' := fun c c' => by ext x; simp }
  refine ⟨(AddEquiv.prodCongr β.symm γ₂).trans α, fun h h' c c' => ?_⟩
  have e1 : ((AddEquiv.prodCongr β.symm γ₂).trans α) (h, c) = α (β.symm h, c.comp β.toAddMonoidHom) := rfl
  have e2 : ((AddEquiv.prodCongr β.symm γ₂).trans α) (h', c') = α (β.symm h', c'.comp β.toAddMonoidHom) := rfl
  rw [e1, e2, ← hBh, hα]
  simp

end S_ZMod_exists_addEquiv_prod_addMonoidHom_forall_apply_eq_sub_of_alternating_of_nondegenerate
end P2MW
end

-- merged from Theorems/Thm_ZMod_exists_addEquiv_prod_addMonoidHom_forall_apply_eq_sub_of_alternating_of_nondegenerate.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open scoped BigOperators

theorem ZMod.exists_addEquiv_prod_addMonoidHom_forall_apply_eq_sub_of_alternating_of_nondegenerate
    {g d : ℕ} (δ : Fin g → ℕ) [∀ i, NeZero (δ i)] (hδd : ∏ i, δ i = d)
    (B : (((i : Fin g) → ZMod (δ i)) × ((i : Fin g) → ZMod (δ i))) →
      (((i : Fin g) → ZMod (δ i)) × ((i : Fin g) → ZMod (δ i))) → ZMod d)
    (hadd₁ : ∀ a b c, B (a + b) c = B a c + B b c) (hadd₂ : ∀ a b c, B a (b + c) = B a b + B a c)
    (halt : ∀ a, B a a = 0) (hnd : ∀ a, (∀ b, B a b = 0) → a = 0) :
    ∃ α : (((i : Fin g) → ZMod (δ i)) × (((i : Fin g) → ZMod (δ i)) →+ ZMod d)) ≃+
        (((i : Fin g) → ZMod (δ i)) × ((i : Fin g) → ZMod (δ i))),
      ∀ (h h' : (i : Fin g) → ZMod (δ i)) (c c' : ((i : Fin g) → ZMod (δ i)) →+ ZMod d),
        B (α (h, c)) (α (h', c')) = c h' - c' h := by p2m_exact_reverting @_root_.P2MW.S_ZMod_exists_addEquiv_prod_addMonoidHom_forall_apply_eq_sub_of_alternating_of_nondegenerate.solution

end
