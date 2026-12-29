module
public import Mathlib
public import P2M.Util
public import P2M.Sol.S_RingHom_denseRange_of_isAlgClosed
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem RingHom.denseRange_of_isAlgClosed {F : Type*} [Field F] [IsAlgClosed F] [CharZero F] (σ : F →+* ℂ) :
    DenseRange σ := by p2m_exact_reverting @_root_.P2MW.S_RingHom_denseRange_of_isAlgClosed.solution
