module
public import Mathlib
public import Definitions.Def_WeierstrassCurve_ModularityProps
public import Definitions.Def_EllipticCurve_FrobeniusTrace
public import Definitions.Def_FLTPrelim_ModularRep
public import P2M.Util
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_WeierstrassCurve_isModular_map_of_isModularModel

theorem solution {W : WeierstrassCurve ℤ} (h : W.IsModularModel) :
    (W.map (Int.castRingHom ℚ)).IsModular :=
  ⟨W, ⟨1, one_smul _ _⟩, h⟩
