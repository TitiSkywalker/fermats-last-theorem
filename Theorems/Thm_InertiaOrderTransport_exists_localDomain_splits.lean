module
public import Mathlib.Algebra.Polynomial.Eval.Defs
public import Mathlib.RingTheory.LocalRing.Defs
public import P2M.Util
public import P2M.Sol.S_InertiaOrderTransport_exists_localDomain_splits
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false
open Polynomial

theorem InertiaOrderTransport.exists_localDomain_splits (O' : Type) [CommRing O'] [IsDomain O'] [IsLocalRing O'] :
    ∃ (O'' : Type) (_ : CommRing O'') (_ : IsDomain O'') (_ : IsLocalRing O'') (j : O' →+* O'')
      (_ : IsLocalHom j) (_ : Function.Injective j),
      ∀ t d : O', ∃ r s : O'', (X ^ 2 - C t * X + C d).map j = (X - C r) * (X - C s) := by p2m_exact_reverting @_root_.P2MW.S_InertiaOrderTransport_exists_localDomain_splits.solution
