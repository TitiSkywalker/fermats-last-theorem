module
public import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
public import Mathlib.Algebra.Field.ZMod
public import P2M.Util
public import P2M.Sol.S_E34D_exists_ringHom_algebraicClosure_ker_eq
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
set_option autoImplicit false

theorem E34D.exists_ringHom_algebraicClosure_ker_eq {R : Type*} [CommRing R] {p : ℕ}
    [hp : Fact p.Prime] [Module.Finite ℤ R]
    {𝔪 : Ideal R} (h𝔪 : 𝔪.IsMaximal) (hp𝔪 : (p : R) ∈ 𝔪) :
    ∃ φ : R →+* AlgebraicClosure (ZMod p), RingHom.ker φ = 𝔪 := by p2m_exact_reverting @_root_.P2MW.S_E34D_exists_ringHom_algebraicClosure_ker_eq.solution
