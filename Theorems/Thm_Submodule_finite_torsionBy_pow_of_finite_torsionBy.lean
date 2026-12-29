module
public import Mathlib
public import P2M.Util
public import P2M.Sol.S_Submodule_finite_torsionBy_pow_of_finite_torsionBy
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem Submodule.finite_torsionBy_pow_of_finite_torsionBy
    {R M : Type*} [CommRing R] [AddCommGroup M] [Module R M] (a : R)
    (h : Finite (Submodule.torsionBy R M a)) (k : ℕ) :
    Finite (Submodule.torsionBy R M (a ^ k)) := by p2m_exact_reverting @_root_.P2MW.S_Submodule_finite_torsionBy_pow_of_finite_torsionBy.solution
