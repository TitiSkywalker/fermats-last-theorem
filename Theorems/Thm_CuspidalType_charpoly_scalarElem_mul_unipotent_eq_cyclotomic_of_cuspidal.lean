module
public import Mathlib
public import Definitions.Def_CuspidalType_IsCuspidalOfType
public import P2M.Util
public import P2M.Sol.S_CuspidalType_charpoly_scalarElem_mul_unipotent_eq_cyclotomic_of_cuspidal
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open Polynomial CuspidalType

theorem CuspidalType.charpoly_scalarElem_mul_unipotent_eq_cyclotomic_of_cuspidal
    {q : ℕ} [Fact q.Prime] {K : Type*} [Field K]
    {V : Type*} [AddCommGroup V] [Module K V] [FiniteDimensional K V]
    (ρ : Representation K (GL2 q) V)
    (hfin : Module.finrank K V = q - 1)
    (hcusp : ∀ v : V, (∀ t : ZMod q, ρ (unipotent q t) v = v) → v = 0)
    (hcent : ∀ c : (ZMod q)ˣ, ρ (scalarElem q c) = LinearMap.id)
    (z : (ZMod q)ˣ) (t : ZMod q) (ht : t ≠ 0) :
    LinearMap.charpoly (ρ (scalarElem q z * unipotent q t)) = Polynomial.cyclotomic q K := by p2m_exact_reverting @_root_.P2MW.S_CuspidalType_charpoly_scalarElem_mul_unipotent_eq_cyclotomic_of_cuspidal.solution
