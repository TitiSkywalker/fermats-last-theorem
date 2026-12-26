module
public import Definitions.Def_ModularCurve_EtaQuotient
public import P2M.Util
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_ModularCurve_sharpUnitNecessary_of_eisensteinNumerator_eq_one

set_option autoImplicit false

noncomputable section

open Complex ModularGroup

open UpperHalfPlane hiding I

open scoped ModularForm MatrixGroups Real Topology

namespace DedekindEtaLog

section N

open ModularCurve

variable (ℓ : ℕ)

theorem sharpUnitNecessary_of_eisensteinNumerator_eq_one (h : eisensteinNumerator ℓ = 1) :
    SharpUnitNecessary ℓ :=
  fun m _ _ _ _ _ => h ▸ one_dvd m

end N

end DedekindEtaLog

end

theorem solution (ℓ : ℕ) (h : ModularCurve.eisensteinNumerator ℓ = 1) : ModularCurve.SharpUnitNecessary ℓ :=
  DedekindEtaLog.sharpUnitNecessary_of_eisensteinNumerator_eq_one ℓ h
