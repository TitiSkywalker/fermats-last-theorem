module
public import Mathlib.RingTheory.LocalRing.Defs
public import Mathlib.RingTheory.Ideal.Quotient.Operations
public import P2M.Util
public import P2M.Sol.S_IsLocalHom_algebraMap_quotient_of_ne_top
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem IsLocalHom.algebraMap_quotient_of_ne_top
    {𝒪 A : Type} [CommRing 𝒪] [CommRing A] [IsLocalRing A] [Algebra 𝒪 A]
    [IsLocalHom (algebraMap 𝒪 A)] (I : Ideal A) (hI : I ≠ ⊤) :
    IsLocalHom (algebraMap 𝒪 (A ⧸ I)) := by p2m_exact_reverting @_root_.P2MW.S_IsLocalHom_algebraMap_quotient_of_ne_top.solution
