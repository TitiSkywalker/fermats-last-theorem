module
public import Mathlib
public import P2M.Util
public import P2M.Sol.S_Module_faithfullyFlat_pi_localizationAway_of_span_eq_top
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

universe u

theorem Module.faithfullyFlat_pi_localizationAway_of_span_eq_top
    {S : Type u} [CommRing S] {k : ℕ} (r : Fin k → S) (hr : Ideal.span (Set.range r) = ⊤) :
    Module.FaithfullyFlat S (∀ i : Fin k, Localization.Away (r i)) := by p2m_exact_reverting @_root_.P2MW.S_Module_faithfullyFlat_pi_localizationAway_of_span_eq_top.solution
