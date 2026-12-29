module
public import Definitions.Def_CuspForm_HeckeAlgebra
public import Theorems.Thm_CuspForm_eq_zero_of_odd_gamma0
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_CuspForm_heckeAlgebra_subsingleton_of_odd

set_option autoImplicit false

theorem solution (N : ℕ) [NeZero N] (k : ℤ) (hk : Odd k)
    (S : Set ℕ) : Subsingleton (CuspForm.heckeAlgebra N k S) := by
  refine ⟨fun a b => Subtype.ext (LinearMap.ext fun v => ?_)⟩
  rw [CuspForm.eq_zero_of_odd_gamma0 N k hk ((a : Module.End ℂ _) v),
    CuspForm.eq_zero_of_odd_gamma0 N k hk ((b : Module.End ℂ _) v)]
