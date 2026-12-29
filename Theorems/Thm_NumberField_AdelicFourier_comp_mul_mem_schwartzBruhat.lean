module
public import Definitions.Def_NumberField_AdelicFourier
public import P2M.Util
public import P2M.Sol.S_NumberField_AdelicFourier_comp_mul_mem_schwartzBruhat
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open NumberField NumberField.AdelicFourier

theorem NumberField.AdelicFourier.comp_mul_mem_schwartzBruhat
    (F : Type) [Field F] [NumberField F] (y : (AdeleRing (𝓞 F) F)ˣ)
    {f : AdeleRing (𝓞 F) F → ℂ} (hf : f ∈ schwartzBruhat F) :
    (fun x ↦ f (↑y * x)) ∈ schwartzBruhat F := by p2m_exact_reverting @_root_.P2MW.S_NumberField_AdelicFourier_comp_mul_mem_schwartzBruhat.solution
