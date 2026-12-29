module
public import Mathlib
public import Definitions.Def_GaloisRep_Adic
public import Definitions.Def_Deformations_ProartinianCat
public import P2M.Util
public import P2M.Sol.S_GaloisRepAdic_continuous_unitsMap_toMatrix_of_isAdicContinuous
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open IsLocalRing
theorem GaloisRepAdic.continuous_unitsMap_toMatrix_of_isAdicContinuous
    {𝒪 : Type} [CommRing 𝒪] [IsLocalRing 𝒪]
    (A : Deformation.ProartinianCat 𝒪) [IsLocalRing.IsAdicTopology A]
    (ρ : GaloisRepAdic A) (b : Module.Basis (Fin 2) A ρ.V) :
    Continuous (fun σ : AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ =>
      (Units.map (LinearMap.toMatrixAlgEquiv b).toMonoidHom (ρ.ρ.toHomUnits σ) :
        GL (Fin 2) A)) := by p2m_exact_reverting @_root_.P2MW.S_GaloisRepAdic_continuous_unitsMap_toMatrix_of_isAdicContinuous.solution
