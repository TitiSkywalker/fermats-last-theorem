module
public import Mathlib
public import P2M.Util
public import P2M.Sol.S_HopfAlgebra_antipode_finitePartIdempotent
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open scoped TensorProduct

theorem HopfAlgebra.antipode_finitePartIdempotent
    (R : Type*) [CommRing R] [IsLocalRing R] (H : Type*) [CommRing H] [HopfAlgebra R H]
    (e : H) (he : IsIdempotentElem e)
    (hfin : Module.Finite R (Localization.Away e))
    (hgen : Ideal.map (algebraMap R (Localization.Away (1 - e))) (IsLocalRing.maximalIdeal R) = ⊤) :
    HopfAlgebra.antipode R e = e := by p2m_exact_reverting @_root_.P2MW.S_HopfAlgebra_antipode_finitePartIdempotent.solution
