module
public import Mathlib
public import Definitions.Def_LocalLanglands_CartanDecomposition
public import P2M.Util
public import P2M.Sol.S_LocalGL2_cartanDiag_cartanRel_iff
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open Matrix LocalGL2
theorem LocalGL2.cartanDiag_cartanRel_iff
    {R : Type*} [CommRing R] [IsDomain R] [IsDiscreteValuationRing R]
    {ϖ : R} (hϖ : Irreducible ϖ) {a b a' b' : ℕ}
    (hab : a ≤ b) (hab' : a' ≤ b') :
    CartanRel (cartanDiag ϖ a b) (cartanDiag ϖ a' b') ↔ a = a' ∧ b = b' := by p2m_exact_reverting @_root_.P2MW.S_LocalGL2_cartanDiag_cartanRel_iff.solution
