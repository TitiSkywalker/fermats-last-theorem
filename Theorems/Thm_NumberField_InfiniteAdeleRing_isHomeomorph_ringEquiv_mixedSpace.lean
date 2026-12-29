module
public import Mathlib.NumberTheory.NumberField.InfiniteAdeleRing
public import P2M.Util
public import P2M.Sol.S_NumberField_InfiniteAdeleRing_isHomeomorph_ringEquiv_mixedSpace
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open NumberField

theorem NumberField.InfiniteAdeleRing.isHomeomorph_ringEquiv_mixedSpace
    (K : Type) [Field K] :
    IsHomeomorph (InfiniteAdeleRing.ringEquiv_mixedSpace K) := by p2m_exact_reverting @_root_.P2MW.S_NumberField_InfiniteAdeleRing_isHomeomorph_ringEquiv_mixedSpace.solution
