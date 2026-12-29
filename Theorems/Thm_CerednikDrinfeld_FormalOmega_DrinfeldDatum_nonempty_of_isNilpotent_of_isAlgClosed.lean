module
public import Mathlib
public import Definitions.Def_CerednikDrinfeld_DrinfeldQuadruple
public import P2M.Util
public import P2M.Sol.S_CerednikDrinfeld_FormalOmega_DrinfeldDatum_nonempty_of_isNilpotent_of_isAlgClosed
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open CerednikDrinfeld CerednikDrinfeld.FormalOmega

open scoped PadicInt Padic

theorem CerednikDrinfeld.FormalOmega.DrinfeldDatum.nonempty_of_isNilpotent_of_isAlgClosed
    (p : ℕ) [Fact p.Prime] (k : Type) [Field k] [CharP k p] [IsAlgClosed k]
    (B : Type) [CommRing B] [Algebra ℤ_[p] B]
    (ψ : WittVector p k →+* B) (hB : IsNilpotent (p : B)) :
    Nonempty (DrinfeldDatum (K := ℚ_[p]) (p : ℤ_[p]) B) := by p2m_exact_reverting @_root_.P2MW.S_CerednikDrinfeld_FormalOmega_DrinfeldDatum_nonempty_of_isNilpotent_of_isAlgClosed.solution
