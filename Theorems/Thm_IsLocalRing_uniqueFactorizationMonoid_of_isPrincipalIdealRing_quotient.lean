module
public import Mathlib
public import P2M.Util
public import P2M.Sol.S_IsLocalRing_uniqueFactorizationMonoid_of_isPrincipalIdealRing_quotient
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem IsLocalRing.uniqueFactorizationMonoid_of_isPrincipalIdealRing_quotient
    {A : Type*} [CommRing A] [IsDomain A] [IsNoetherianRing A] [IsLocalRing A] (t : A)
    [IsDomain (A ⧸ Ideal.span {t})] [IsPrincipalIdealRing (A ⧸ Ideal.span {t})] :
    UniqueFactorizationMonoid A := by p2m_exact_reverting @_root_.P2MW.S_IsLocalRing_uniqueFactorizationMonoid_of_isPrincipalIdealRing_quotient.solution
