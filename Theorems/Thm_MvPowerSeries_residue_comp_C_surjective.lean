module
public import Mathlib.RingTheory.MvPowerSeries.Inverse
public import Mathlib.RingTheory.AdicCompletion.Noetherian
public import P2M.Util
public import P2M.Sol.S_MvPowerSeries_residue_comp_C_surjective
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

universe u v w
theorem MvPowerSeries.residue_comp_C_surjective {σ : Type u} {R : Type v} [CommRing R] [IsLocalRing R] : Function.Surjective (⇑(IsLocalRing.residue (MvPowerSeries σ R)) ∘ ⇑(MvPowerSeries.C (σ := σ) (R := R))) := by p2m_exact_reverting @_root_.P2MW.S_MvPowerSeries_residue_comp_C_surjective.solution
