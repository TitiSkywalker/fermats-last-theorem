module
public import Mathlib
public import Definitions.Def_CohCarrier_Level
public import P2M.Util
public import P2M.Sol.S_AddCommGroup_natCard_torsionOrbit_gammaH_eq_index
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open scoped MatrixGroups

theorem AddCommGroup.natCard_torsionOrbit_gammaH_eq_index
    (M : ℕ) [NeZero M] (H : Subgroup (ZMod M)ˣ) {A : Type*} [AddCommGroup A]
    (e : ZMod M × ZMod M ≃+ Submodule.torsionBy ℤ A M) :
    Nat.card {s : Set A // ∃ P : A, addOrderOf P = M ∧
        s = {T | ∃ u : (ZMod M)ˣ, u ∈ H ⊔ Subgroup.zpowers (-1) ∧ T = (u : ZMod M).val • P}} =
      (CohCarrier.GammaH M H ⊔ Subgroup.zpowers (-1)).index := by p2m_exact_reverting @_root_.P2MW.S_AddCommGroup_natCard_torsionOrbit_gammaH_eq_index.solution
