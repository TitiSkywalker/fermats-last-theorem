module
public import Definitions.Def_CerednikDrinfeld_FormalUpperHalfPlaneFrame
public import Definitions.Def_CerednikDrinfeld_SchemeNilpPoints
public import P2M.Util
public import P2M.Sol.S_CerednikDrinfeld_FormalOmega_IsAdicFrame_isLocalRing_and_nontrivial_modPow
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open scoped TensorProduct MatrixGroups
open CategoryTheory AlgebraicGeometry LT.LatticeTree CerednikDrinfeld CerednikDrinfeld.FormalOmega CerednikDrinfeld.Omega

theorem CerednikDrinfeld.FormalOmega.IsAdicFrame.isLocalRing_and_nontrivial_modPow
    {𝒪 : Type} [CommRing 𝒪] [IsDomain 𝒪] [IsDiscreteValuationRing 𝒪]
    {K₀ : Type} [Field K₀] [Algebra 𝒪 K₀] [IsFractionRing 𝒪 K₀] {π : 𝒪}
    {C : Type} [Field C] [Algebra K₀ C] {Γ₀ : Type} [LinearOrderedCommGroupWithZero Γ₀] [Valued C Γ₀]
    {R : Type} [CommRing R] [Algebra 𝒪 R] [Algebra R C] [Algebra 𝒪 C] [IsScalarTower 𝒪 R C] [IsScalarTower 𝒪 K₀ C]
    (ϖ : PseudoUniformizer K₀ C) (hF : IsAdicFrame π ϖ R) :
    IsLocalRing R ∧ Nontrivial (modPow π R 0) := by p2m_exact_reverting @_root_.P2MW.S_CerednikDrinfeld_FormalOmega_IsAdicFrame_isLocalRing_and_nontrivial_modPow.solution
