import Definitions.Def_CerednikDrinfeld_SpecialFormalFunctorG
import Theorems.Thm_CerednikDrinfeld_SpecialFormal_Rigidified_IsAdmissible_map_ringHom
import P2M.Util
import Definitions.Def_CerednikDrinfeld_BruhatTitsTree
import Lean
import Mathlib
namespace P2MW.S_CerednikDrinfeld_SpecialFormal_ModuliPackage_G_isActBy_of_isTranslate_of_hasKernelOfDegree

set_option autoImplicit false

open CerednikDrinfeld CerednikDrinfeld.FormalOmega CerednikDrinfeld.SpecialFormal

namespace T2CORE

open MvPowerSeries (constantCoeff)

variable {p : ℕ} [Fact p.Prime] {O : Type} [CommRing O] {Φ : FormalODModule p (O ⧸ pIdeal p O)}
  {B : Type} [CommRing B] {L : Type} [CommRing L]

end T2CORE

