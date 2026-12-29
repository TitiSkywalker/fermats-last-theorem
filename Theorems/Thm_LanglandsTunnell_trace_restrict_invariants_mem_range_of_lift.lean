module
public import Mathlib
public import Definitions.Def_GaloisRep_Residual
public import Definitions.Def_GaloisRep_ComplexConjugation
public import Definitions.Def_Deformations_MatrixRepresentation
public import Definitions.Def_LanglandsTunnell_ExplicitLift
public import Definitions.Def_GaloisRep_ModThreeCyclotomic
public import Definitions.Def_ModularForm_EisensteinChiNegThree
public import P2M.Util
public import P2M.Sol.S_LanglandsTunnell_trace_restrict_invariants_mem_range_of_lift
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open WeierstrassCurve FLT.ExplicitLift EisensteinWeightOne

local notation "Γℚ" => (AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ)

theorem LanglandsTunnell.trace_restrict_invariants_mem_range_of_lift
    (ρ : Γℚ →* GL (Fin 2) (ZMod 3))
    (Ψ : GL (Fin 2) (ZMod 3) →* GL (Fin 2) (ℤ√(-2)))
    (hΨ : ∀ g, Matrix.GeneralLinearGroup.map red (Ψ g) = g) (ι : ℤ√(-2) →+* ℂ)
    (ℓ : ℕ) (hℓ : ℓ.Prime) (A : ValuationSubring (AlgebraicClosure ℚ)) (hA : A.LiesOverPrime ℓ)
    (σ : Γℚ) (hσ : A.IsFrobeniusAt σ ℓ)
    (hpres : ∀ v ∈ Representation.invariants
        ((Deformation.matrixRepresentation
            ((Matrix.GeneralLinearGroup.map (n := Fin 2) ι).comp (Ψ.comp ρ))).comp
          (A.inertiaSubgroupIn ℚ).subtype),
      Deformation.matrixRepresentation
          ((Matrix.GeneralLinearGroup.map (n := Fin 2) ι).comp (Ψ.comp ρ)) σ v ∈
        Representation.invariants
          ((Deformation.matrixRepresentation
              ((Matrix.GeneralLinearGroup.map (n := Fin 2) ι).comp (Ψ.comp ρ))).comp
            (A.inertiaSubgroupIn ℚ).subtype)) :
    LinearMap.trace ℂ _
        ((Deformation.matrixRepresentation
            ((Matrix.GeneralLinearGroup.map (n := Fin 2) ι).comp (Ψ.comp ρ)) σ).restrict hpres) ∈
      Set.range (ι : ℤ√(-2) → ℂ) := by p2m_exact_reverting @_root_.P2MW.S_LanglandsTunnell_trace_restrict_invariants_mem_range_of_lift.solution
