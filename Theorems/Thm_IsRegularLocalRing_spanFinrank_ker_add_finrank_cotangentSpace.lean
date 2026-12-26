module
public import Mathlib
public import P2M.Util
public import P2M.Sol.S_IsRegularLocalRing_spanFinrank_ker_add_finrank_cotangentSpace
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

universe u v

open IsLocalRing

theorem IsRegularLocalRing.spanFinrank_ker_add_finrank_cotangentSpace {P : Type u} {S : Type v}
    [CommRing P] [IsLocalRing P] [IsNoetherianRing P] [CommRing S] [IsRegularLocalRing S]
    (f : P →+* S) (hf : Function.Surjective f) :
    (RingHom.ker f).spanFinrank + Module.finrank (ResidueField S) (CotangentSpace S) =
      Module.finrank (ResidueField P) (CotangentSpace P) := by p2m_exact_reverting @_root_.P2MW.S_IsRegularLocalRing_spanFinrank_ker_add_finrank_cotangentSpace.solution
