module
public import Mathlib
public import Definitions.Def_FormalGroup_NSeries
public import Definitions.Def_FormalGroup_DrinfeldBasis
public import Definitions.Def_FormalGroup_PointTransport
public import P2M.Util
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_FormalGroup_LawHom_exists_isBaseChange_series_eq_map

set_option autoImplicit false

open FormalGroup IsLocalRing

universe u

theorem solution
    {R S : Type u} [CommRing R] [CommRing S] (f : R →+* S) {F G : FormalGroup R}
    (θ : FormalGroup.LawHom F G) (F' G' : FormalGroup S)
    (hF : F.IsBaseChange f F') (hG : G.IsBaseChange f G') :
    ∃ θ' : FormalGroup.LawHom F' G', θ'.series = PowerSeries.map f θ.series := by
  have hθF : PowerSeries.HasSubst F.toPowerSeries :=
    PowerSeries.HasSubst.of_constantCoeff_zero F.zero_constantCoeff
  have hcX : ∀ i : Fin 2, MvPowerSeries.constantCoeff
      ((![FormalGroup.LawHom.substX 0 θ.series, FormalGroup.LawHom.substX 1 θ.series] :
        Fin 2 → MvPowerSeries (Fin 2) R) i) = 0 := by
    intro i
    fin_cases i <;>
      exact PowerSeries.constantCoeff_subst_eq_zero (MvPowerSeries.constantCoeff_X _) _ θ.constantCoeff_series
  have hX : MvPowerSeries.HasSubst
      (![FormalGroup.LawHom.substX 0 θ.series, FormalGroup.LawHom.substX 1 θ.series] :
        Fin 2 → MvPowerSeries (Fin 2) R) :=
    MvPowerSeries.hasSubst_of_constantCoeff_zero hcX
  refine ⟨⟨PowerSeries.map f θ.series, ?_, ?_⟩, rfl⟩
  · rw [← PowerSeries.coeff_zero_eq_constantCoeff_apply, PowerSeries.coeff_map,
      PowerSeries.coeff_zero_eq_constantCoeff_apply, θ.constantCoeff_series, map_zero]
  · unfold FormalGroup.IsBaseChange at hF hG
    rw [hF, hG, ← PowerSeries.map_subst hθF, θ.comm, MvPowerSeries.map_subst hX]
    congr 1
    funext i
    fin_cases i <;>
      simp [FormalGroup.LawHom.substX, PowerSeries.map_subst (PowerSeries.HasSubst.X _)]
