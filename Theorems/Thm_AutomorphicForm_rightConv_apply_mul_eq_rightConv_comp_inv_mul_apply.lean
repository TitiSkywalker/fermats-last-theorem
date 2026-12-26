module
public import Definitions.Def_AutomorphicForm_RightConvolution
public import P2M.Util
public import P2M.Sol.S_AutomorphicForm_rightConv_apply_mul_eq_rightConv_comp_inv_mul_apply
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open NumberField

theorem AutomorphicForm.rightConv_apply_mul_eq_rightConv_comp_inv_mul_apply
    (K : Type) [Field K] [NumberField K]
    (φ f : GL (Fin 2) (AdeleRing (𝓞 K) K) → ℂ)
    (g t : GL (Fin 2) (AdeleRing (𝓞 K) K)) :
    rightConv K φ f (g * t) = rightConv K φ (fun y => f (t⁻¹ * y)) g := by p2m_exact_reverting @_root_.P2MW.S_AutomorphicForm_rightConv_apply_mul_eq_rightConv_comp_inv_mul_apply.solution
