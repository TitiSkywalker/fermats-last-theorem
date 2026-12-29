module
public import Mathlib.RingTheory.LocalRing.ResidueField.Basic
public import Definitions.Def_GaloisRep_ResidualEquiv
public import P2M.Util
public import P2M.Sol.S_ResidualGaloisRep_baseChangeAlong_residueFieldMap_algebraMap_self_isEquiv
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem ResidualGaloisRep.baseChangeAlong_residueFieldMap_algebraMap_self_isEquiv {𝒪 : Type}
    [CommRing 𝒪] [IsLocalRing 𝒪] (ρ : ResidualGaloisRep (IsLocalRing.ResidueField 𝒪)) :
    (ρ.baseChangeAlong (IsLocalRing.ResidueField.map (algebraMap 𝒪 𝒪))).IsEquiv ρ := by p2m_exact_reverting @_root_.P2MW.S_ResidualGaloisRep_baseChangeAlong_residueFieldMap_algebraMap_self_isEquiv.solution
