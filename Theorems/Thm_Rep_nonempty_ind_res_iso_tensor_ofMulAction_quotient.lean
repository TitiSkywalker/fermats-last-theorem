module
public import Mathlib
public import P2M.Util
public import P2M.Sol.S_Rep_nonempty_ind_res_iso_tensor_ofMulAction_quotient
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open CategoryTheory MonoidalCategory Module
open scoped Classical

theorem Rep.nonempty_ind_res_iso_tensor_ofMulAction_quotient
    {k : Type} [CommRing k] {G : Type} [Group G] (D : Subgroup G) (M : Rep.{0} k G) :
    Nonempty (Rep.ind D.subtype (Rep.res D.subtype M) ≅ M ⊗ Rep.ofMulActionFinsupp k G (G ⧸ D)) := by p2m_exact_reverting @_root_.P2MW.S_Rep_nonempty_ind_res_iso_tensor_ofMulAction_quotient.solution
