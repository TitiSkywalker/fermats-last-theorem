module
public import Definitions.Def_CohCarrier_Level
public import P2M.Util
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_CohCarrier_coeff_comp_smul_eq_zero

set_option autoImplicit false

open CohCarrier

theorem solution (M : ℕ) (H : Subgroup (ZMod M)ˣ) {A B : Type}
    [AddCommGroup A] [AddCommGroup B] {R : Type*} [Semiring R] [Module R A] (g : A →+ B) (ϖ : R)
    (hg : ∀ a : A, g (ϖ • a) = 0) (φ : H1 M H A) :
    g.comp (ϖ • φ) = 0 := by
  ext x
  show g ((ϖ • φ) x) = 0
  rw [AddMonoidHom.smul_apply, hg]
