module
public import Mathlib
public import Definitions.Def_QuaternionAlgebra_EichlerOrder
public import P2M.Util
public import P2M.Sol.S_Submodule_exists_finset_forall_not_mem_localBox_eq
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open scoped Quaternion TensorProduct
open IsDedekindDomain NumberField

theorem Submodule.exists_finset_forall_not_mem_localBox_eq
    {D : Type*} [Ring D] [Algebra ℚ D]
    (Λ₁ Λ₂ : Submodule ℤ D) (hfg₁ : Λ₁.FG) (hsp₁ : Submodule.span ℚ (Λ₁ : Set D) = ⊤)
    (hfg₂ : Λ₂.FG) (hsp₂ : Submodule.span ℚ (Λ₂ : Set D) = ⊤) :
    ∃ S : Finset (HeightOneSpectrum (𝓞 ℚ)), ∀ v ∉ S,
      Submodule.localBox Λ₁ v = Submodule.localBox Λ₂ v := by p2m_exact_reverting @_root_.P2MW.S_Submodule_exists_finset_forall_not_mem_localBox_eq.solution
