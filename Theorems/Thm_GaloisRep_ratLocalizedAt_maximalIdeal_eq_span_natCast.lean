module
public import Mathlib
public import Definitions.Def_GaloisRep_Flat
public import P2M.Util
public import P2M.Sol.S_GaloisRep_ratLocalizedAt_maximalIdeal_eq_span_natCast
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

theorem GaloisRep.ratLocalizedAt.maximalIdeal_eq_span_natCast (ℓ : ℕ) (hℓ : ℓ.Prime)
    [IsLocalRing (GaloisRep.ratLocalizedAt ℓ)] :
    IsLocalRing.maximalIdeal (GaloisRep.ratLocalizedAt ℓ) =
      Ideal.span {(ℓ : GaloisRep.ratLocalizedAt ℓ)} := by p2m_exact_reverting @_root_.P2MW.S_GaloisRep_ratLocalizedAt_maximalIdeal_eq_span_natCast.solution
