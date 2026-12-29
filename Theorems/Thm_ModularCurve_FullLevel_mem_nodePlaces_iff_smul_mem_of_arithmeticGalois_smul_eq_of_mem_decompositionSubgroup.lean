module
public import Definitions.Def_ModularCurve_FullLevelSemistableCovering
public import Definitions.Def_ModularCurve_SupersingularNodePlaces
public import Definitions.Def_AlgebraicCurve_RegularProlongation
public import Definitions.Def_ModularCurve_UVCrossingModel
public import Definitions.Def_GaloisRep_TameCharacter
public import Definitions.Def_AlgebraicCurve_ResidueDiscs
public import Definitions.Def_ModularCurve_PlaceWidthChar
public import Definitions.Def_ModularCurve_FullLevelSemistableCoveringW2
public import P2M.Sol.S_ModularCurve_FullLevel_mem_nodePlaces_iff_smul_mem_of_arithmeticGalois_smul_eq_of_mem_decompositionSubgroup
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open AlgebraicCurve ModularCurve ModularCurve.FullLevel IsLocalRing CongruenceSubgroup ModularCurve.UVCrossingModel
open scoped MatrixGroups

attribute [local instance] ModularCurve.instDecidableEqResidueFieldSemistable
  ModularCurve.instAlgebraResidueFieldModularFunctionFieldCSemistable
set_option synthInstance.maxHeartbeats 400000 in
set_option maxHeartbeats 800000 in

theorem ModularCurve.FullLevel.mem_nodePlaces_iff_smul_mem_of_arithmeticGalois_smul_eq_of_mem_decompositionSubgroup
    (q : ℕ) [Fact q.Prime] (M' : ℕ) [NeZero M']
    (A : ValuationSubring (AlgebraicClosure ℚ))
    (k₀ : IntermediateField ℚ (AlgebraicClosure ℚ)) :
    letI : Algebra ↥k₀ ↥(fieldBar q M') :=
      ((algebraMap (AlgebraicClosure ℚ) ↥(fieldBar q M')).comp (algebraMap ↥k₀ (AlgebraicClosure ℚ))).toAlgebra
    ∀ (F₀ : IntermediateField ↥k₀ ↥(fieldBar q M'))

      (O : Subring ↥F₀) (S : Set (Place (AlgebraicClosure ℚ) ↥(fieldBar q M'))),
      (∀ P : Place (AlgebraicClosure ℚ) ↥(fieldBar q M'), P ∈ S ↔
        (∀ f : ↥F₀, f ∈ O → (f : ↥(fieldBar q M')) ∈ P.toValuationSubring) ∧
        (∀ (f : ↥F₀) (hfO : f ∈ O), ¬ IsUnit (⟨f, hfO⟩ : ↥O) →
          ∃ h : P.evalAt (f : ↥(fieldBar q M')) ∈ A, (⟨_, h⟩ : ↥A) ∈ IsLocalRing.maximalIdeal ↥A)) →

      (∀ P : Place (AlgebraicClosure ℚ) ↥(fieldBar q M'), P.IsRational) →

    ∀ (τ : AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ), τ ∈ A.decompositionSubgroup ℚ →
      (∀ f : ↥F₀, f ∈ O → ModularCurve.arithmeticGalois (xHFunctionField (q ^ 2 * M') (levelH q M')) τ • (f : ↥(fieldBar q M')) = (f : ↥(fieldBar q M'))) →
      ∀ P : Place (AlgebraicClosure ℚ) (fieldBar q M'), P ∈ S ↔ ModularCurve.arithmeticGalois (xHFunctionField (q ^ 2 * M') (levelH q M')) τ • P ∈ S := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_FullLevel_mem_nodePlaces_iff_smul_mem_of_arithmeticGalois_smul_eq_of_mem_decompositionSubgroup.solution
