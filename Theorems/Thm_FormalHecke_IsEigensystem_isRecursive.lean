module
public import Mathlib
public import Definitions.Def_FormalHecke_Eigensystem
public import P2M.Util
public import P2M.Sol.S_FormalHecke_IsEigensystem_isRecursive
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open FormalHecke
theorem FormalHecke.IsEigensystem.isRecursive {R : Type*} [CommRing R] {e a : ℕ → R}
    (h : FormalHecke.IsEigensystem e a) : FormalHecke.IsRecursive e a := by p2m_exact_reverting @_root_.P2MW.S_FormalHecke_IsEigensystem_isRecursive.solution
