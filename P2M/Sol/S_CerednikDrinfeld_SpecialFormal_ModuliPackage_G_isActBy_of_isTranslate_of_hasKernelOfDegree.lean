module
public import Definitions.Def_CerednikDrinfeld_SpecialFormalFunctorG
public import Definitions.Def_CerednikDrinfeld_BruhatTitsTree
public import Theorems.Thm_CerednikDrinfeld_SpecialFormal_Rigidified_IsAdmissible_map_ringHom
public import Theorems.Thm_CerednikDrinfeld_FormalODModule_IsSpecial_map
public import Theorems.Thm_CerednikDrinfeld_FormalODModule_hasKernelOfDegree_map_of_X_pow_mem
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_CerednikDrinfeld_SpecialFormal_ModuliPackage_G_isActBy_of_isTranslate_of_hasKernelOfDegree

set_option autoImplicit false

open CerednikDrinfeld CerednikDrinfeld.FormalOmega CerednikDrinfeld.SpecialFormal

namespace T2CORE

open MvPowerSeries (constantCoeff)

variable {p : ℕ} [Fact p.Prime] {O : Type} [CommRing O] {Φ : FormalODModule p (O ⧸ pIdeal p O)}
  {B : Type} [CommRing B] {L : Type} [CommRing L]

end T2CORE

