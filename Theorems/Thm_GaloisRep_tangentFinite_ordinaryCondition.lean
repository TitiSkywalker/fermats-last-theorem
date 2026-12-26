module
public import Definitions.Def_GaloisRep_DeformationCondition
public import Definitions.Def_GaloisRep_LocalConditions
public import Definitions.Def_GaloisRep_Flat
public import P2M.Util
public import P2M.Sol.S_GaloisRep_tangentFinite_ordinaryCondition
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open IsLocalRing
theorem GaloisRep.tangentFinite_ordinaryCondition (𝒪 : Type) [CommRing 𝒪] [IsLocalRing 𝒪]
    [Finite (ResidueField 𝒪)] (ρbar : ResidualGaloisRep (ResidueField 𝒪)) (p : ℕ) (S : Finset ℕ) :
    TangentFinite 𝒪 ρbar (ordinaryCondition 𝒪 p S) := by p2m_exact_reverting @_root_.P2MW.S_GaloisRep_tangentFinite_ordinaryCondition.solution
