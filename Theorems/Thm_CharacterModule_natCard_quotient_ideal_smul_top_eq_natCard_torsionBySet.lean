module
public import Mathlib
public import P2M.Util
public import P2M.Sol.S_CharacterModule_natCard_quotient_ideal_smul_top_eq_natCard_torsionBySet
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem CharacterModule.natCard_quotient_ideal_smul_top_eq_natCard_torsionBySet
    (A : Type*) [CommRing A] (G : Type*) [AddCommGroup G] [Module A G]
    (s : Set A) (hs : s.Finite) (hfin : Finite ↥(Submodule.torsionBySet A G s)) :
    Nat.card (CharacterModule G ⧸ (Ideal.span s • (⊤ : Submodule A (CharacterModule G))))
      = Nat.card ↥(Submodule.torsionBySet A G s) := by p2m_exact_reverting @_root_.P2MW.S_CharacterModule_natCard_quotient_ideal_smul_top_eq_natCard_torsionBySet.solution
