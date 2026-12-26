module
public import Mathlib
public import P2M.Util
public import P2M.Sol.S_HopfAlgebra_counit_finitePartIdempotent
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open scoped TensorProduct

theorem HopfAlgebra.counit_finitePartIdempotent
    (R : Type*) [CommRing R] [IsLocalRing R] (H : Type*) [CommRing H] [HopfAlgebra R H]
    (e : H) (he : IsIdempotentElem e)
    (hgen : Ideal.map (algebraMap R (Localization.Away (1 - e))) (IsLocalRing.maximalIdeal R) = ⊤) :
    Coalgebra.counit (R := R) e = 1 := by p2m_exact_reverting @_root_.P2MW.S_HopfAlgebra_counit_finitePartIdempotent.solution
