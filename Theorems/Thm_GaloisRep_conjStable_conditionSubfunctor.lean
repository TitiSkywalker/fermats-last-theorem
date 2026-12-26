module
public import Mathlib
public import Definitions.Def_GaloisRep_DeformationCondition
public import Definitions.Def_GaloisRep_ConditionLifts
public import Definitions.Def_Deformations_ConjQuotSubfunctor
public import P2M.Util
public import P2M.Sol.S_GaloisRep_conjStable_conditionSubfunctor
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open CategoryTheory IsLocalRing
theorem GaloisRep.conjStable_conditionSubfunctor
    (𝒪 : Type) [CommRing 𝒪] [IsLocalRing 𝒪]
    (𝒟 : ∀ ⦃A : Type⦄ [CommRing A] [IsLocalRing A] [Algebra 𝒪 A], GaloisRepAdic A → Prop)
    (ρ₀ : (Deformation.repnFunctor (Fin 2) (AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ) 𝒪).obj
      Deformation.ProartinianCat.residueField) :
    Deformation.ConjStable (Fin 2) (GaloisRep.conditionSubfunctor 𝒪 𝒟 ρ₀) := by p2m_exact_reverting @_root_.P2MW.S_GaloisRep_conjStable_conditionSubfunctor.solution
