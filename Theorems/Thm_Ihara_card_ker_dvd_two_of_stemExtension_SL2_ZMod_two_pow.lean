module
public import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
public import Mathlib.Data.ZMod.Basic
public import Mathlib.GroupTheory.Commutator.Basic
public import P2M.Util
public import P2M.Sol.S_Ihara_card_ker_dvd_two_of_stemExtension_SL2_ZMod_two_pow
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open scoped MatrixGroups

theorem Ihara.card_ker_dvd_two_of_stemExtension_SL2_ZMod_two_pow {a : ℕ} (E : Type) [Group E]
    (π : E →* SL(2, ZMod (2 ^ a))) (hπ : Function.Surjective π)
    (hcen : MonoidHom.ker π ≤ Subgroup.center E) (hcomm : MonoidHom.ker π ≤ commutator E) :
    Nat.card (MonoidHom.ker π) ∣ 2 := by p2m_exact_reverting @_root_.P2MW.S_Ihara_card_ker_dvd_two_of_stemExtension_SL2_ZMod_two_pow.solution
