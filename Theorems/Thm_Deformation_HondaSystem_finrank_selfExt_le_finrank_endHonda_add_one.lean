module
public import Mathlib
public import Definitions.Def_Dieudonne_DatumAndHonda
public import Definitions.Def_Dieudonne_HondaSelfExt
public import P2M.Util
public import P2M.Sol.S_Deformation_HondaSystem_finrank_selfExt_le_finrank_endHonda_add_one
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

universe u v

theorem Deformation.HondaSystem.finrank_selfExt_le_finrank_endHonda_add_one
    {k : Type u} [Field k] {D : Type v} [AddCommGroup D] [Module k D]
    [FiniteDimensional k D] {ℓ : k} (hℓ : ℓ = 0) (H : Deformation.HondaSystem ℓ D)
    (hD : Module.finrank k D = 2) :
    Module.finrank k H.selfExt ≤ Module.finrank k H.endHonda + 1 := by p2m_exact_reverting @_root_.P2MW.S_Deformation_HondaSystem_finrank_selfExt_le_finrank_endHonda_add_one.solution
