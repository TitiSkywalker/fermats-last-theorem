module
public import Mathlib
public import Definitions.Def_ModularCurve_CharLSpecialFibreLevelNDictionary
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_ModularCurve_jGeomGen_eq_mk_jqModC
set_option autoImplicit false

open ModularCurve

theorem solution (K : Type*) [Field K] (N : ℕ) [NeZero N] :
    jGeomGen K N = ⟨jqModC K, jqModC_mem K N⟩ := rfl
