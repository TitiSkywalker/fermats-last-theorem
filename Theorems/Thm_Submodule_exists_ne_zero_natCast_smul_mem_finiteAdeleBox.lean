module
public import Mathlib
public import Definitions.Def_Submodule_FiniteAdeleBox
public import P2M.Util
public import P2M.Sol.S_Submodule_exists_ne_zero_natCast_smul_mem_finiteAdeleBox
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open scoped TensorProduct Pointwise
open IsDedekindDomain NumberField

theorem Submodule.exists_ne_zero_natCast_smul_mem_finiteAdeleBox {D : Type*} [Ring D] [Algebra ℚ D]
    (Λ : Submodule ℤ D) (hspan : Submodule.span ℚ (Λ : Set D) = ⊤)
    (w : D ⊗[ℚ] FiniteAdeleRing (𝓞 ℚ) ℚ) :
    ∃ N : ℕ, N ≠ 0 ∧ (N : ℚ) • w ∈ Submodule.finiteAdeleBox Λ := by p2m_exact_reverting @_root_.P2MW.S_Submodule_exists_ne_zero_natCast_smul_mem_finiteAdeleBox.solution
