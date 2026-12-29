module
public import Mathlib
public import P2M.Util
public import P2M.Sol.S_isSMulRegular_iff_of_free
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem isSMulRegular_iff_of_free {R M : Type*} [CommRing R] [AddCommGroup M] [Module R M] [Module.Free R M] [Nontrivial M] {r : R} :
    IsSMulRegular M r ↔ IsSMulRegular R r := by p2m_exact_reverting @_root_.P2MW.S_isSMulRegular_iff_of_free.solution
