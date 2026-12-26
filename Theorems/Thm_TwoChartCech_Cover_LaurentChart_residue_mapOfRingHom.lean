module
public import Mathlib
public import Definitions.Def_AlgebraicGeometry_TwoChartCechLaurentChart
public import Definitions.Def_AlgebraicGeometry_TwoAffineOpenCoverKaehler
public import P2M.Util
public import P2M.Sol.S_TwoChartCech_Cover_LaurentChart_residue_mapOfRingHom
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

universe u v

theorem TwoChartCech.Cover.LaurentChart.residue_mapOfRingHom {R : Type u} {S : Type u} [CommRing R] [CommRing S]
    {𝒰 : TwoChartCech.Cover.{u, v} R} {𝒲 : TwoChartCech.Cover.{u, v} S}
    (τ : R →+* S) (φ : 𝒰.A01 →+* 𝒲.A01)
    (h : φ.comp (algebraMap R 𝒰.A01) = (algebraMap S 𝒲.A01).comp τ)
    (Λ : 𝒰.LaurentChart) (Λ' : 𝒲.LaurentChart) (hΛ : ∀ y : 𝒰.A01, Λ'.expand (φ y) = (Λ.expand y).map τ)
    (η : Ω[𝒰.A01⁄R]) :
    Λ'.residue (KaehlerDifferential.mapOfRingHom τ φ h η) = τ (Λ.residue η) := by p2m_exact_reverting @_root_.P2MW.S_TwoChartCech_Cover_LaurentChart_residue_mapOfRingHom.solution
