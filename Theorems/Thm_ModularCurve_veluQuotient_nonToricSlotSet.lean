module
public import Definitions.Def_ModularCurve_TateSlots
public import Definitions.Def_WeierstrassCurve_Velu
public import Definitions.Def_ModularCurve_PhiGen
public import P2M.Util
public import P2M.Sol.S_ModularCurve_veluQuotient_nonToricSlotSet
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open ModularCurve
theorem ModularCurve.veluQuotient_nonToricSlotSet (K : Type*) [CommRing K] (p : ℕ) [NeZero p]
    (hp : Odd p) (ζ : Kˣ) (hζ : ζ ^ p = 1) (b : ℕ)
    (hE : tateUnivCurve.toAffine.Equation tateUnivX tateUnivY) :
    (tateBase K p).veluQuotient (nonToricSlotSet K p ζ b) =
      (tateLaurent K).map (qTwist (ζ ^ b)) := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_veluQuotient_nonToricSlotSet.solution
