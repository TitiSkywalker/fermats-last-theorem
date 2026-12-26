module
public import Mathlib
public import Definitions.Def_AdicCompletionLocalRing
public import P2M.Util
public import P2M.Sol.S_AdicCompletion_eq_maximalIdeal_of_comap_algebraMap_eq_maximalIdeal
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open IsLocalRing

theorem AdicCompletion.eq_maximalIdeal_of_comap_algebraMap_eq_maximalIdeal
    (R : Type) [CommRing R] [IsLocalRing R] [IsNoetherianRing R]
    (P : Ideal (AdicCompletion (maximalIdeal R) R)) [P.IsPrime]
    (hP : Ideal.comap (algebraMap R (AdicCompletion (maximalIdeal R) R)) P = maximalIdeal R) :
    P = maximalIdeal (AdicCompletion (maximalIdeal R) R) := by p2m_exact_reverting @_root_.P2MW.S_AdicCompletion_eq_maximalIdeal_of_comap_algebraMap_eq_maximalIdeal.solution
