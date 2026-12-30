module

public import Mathlib
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_exists_isAlgClosed_algHom_algHom_of_injective

set_option autoImplicit false

open TensorProduct

theorem solution
    (D : Type) [CommRing D] [IsDomain D]
    (E₁ E₂ : Type) [Field E₁] [Field E₂] [Algebra D E₁] [Algebra D E₂]
    (h₁ : Function.Injective (algebraMap D E₁)) (h₂ : Function.Injective (algebraMap D E₂)) :
    ∃ (Ω' : Type) (_ : Field Ω') (_ : IsAlgClosed Ω') (_ : Algebra D Ω'),
      Nonempty (E₁ →ₐ[D] Ω') ∧ Nonempty (E₂ →ₐ[D] Ω') := by
  classical
  let F := FractionRing D

  letI alg₁ : Algebra F E₁ := (IsFractionRing.lift (K := F) h₁).toAlgebra
  letI alg₂ : Algebra F E₂ := (IsFractionRing.lift (K := F) h₂).toAlgebra
  haveI st₁ : IsScalarTower D F E₁ := IsScalarTower.of_algebraMap_eq (fun d => by
    show algebraMap D E₁ d = IsFractionRing.lift h₁ (algebraMap D F d)
    rw [IsFractionRing.lift_algebraMap])
  haveI st₂ : IsScalarTower D F E₂ := IsScalarTower.of_algebraMap_eq (fun d => by
    show algebraMap D E₂ d = IsFractionRing.lift h₂ (algebraMap D F d)
    rw [IsFractionRing.lift_algebraMap])

  let T := E₁ ⊗[F] E₂
  haveI : Nontrivial T := inferInstance
  obtain ⟨m, hm⟩ := Ideal.exists_maximal T
  let Ω₀ := T ⧸ m
  letI : Field Ω₀ := Ideal.Quotient.field m
  let Ω' := AlgebraicClosure Ω₀

  letI algT : Algebra D T := ((algebraMap F T).comp (algebraMap D F)).toAlgebra
  let toΩ : T →+* Ω' := (algebraMap Ω₀ Ω').comp (Ideal.Quotient.mk m)
  letI algΩ : Algebra D Ω' := (toΩ.comp (algebraMap D T)).toAlgebra
  refine ⟨Ω', inferInstance, inferInstance, algΩ, ⟨?_⟩, ⟨?_⟩⟩
  · refine { toRingHom := toΩ.comp (Algebra.TensorProduct.includeLeft (R := F) (S := F) (A := E₁) (B := E₂)).toRingHom,
             commutes' := fun d => ?_ }
    show toΩ (Algebra.TensorProduct.includeLeft (R := F) (S := F) (algebraMap D E₁ d)) = toΩ (algebraMap F T (algebraMap D F d))
    congr 1
    rw [IsScalarTower.algebraMap_apply D F E₁, AlgHom.commutes]
  · refine { toRingHom := toΩ.comp (Algebra.TensorProduct.includeRight (R := F) (A := E₁) (B := E₂)).toRingHom,
             commutes' := fun d => ?_ }
    show toΩ (Algebra.TensorProduct.includeRight (R := F) (A := E₁) (algebraMap D E₂ d)) = toΩ (algebraMap F T (algebraMap D F d))
    congr 1
    rw [IsScalarTower.algebraMap_apply D F E₂, AlgHom.commutes]

end S_exists_isAlgClosed_algHom_algHom_of_injective
end P2MW
end

-- merged from Theorems/Thm_exists_isAlgClosed_algHom_algHom_of_injective.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

theorem exists_isAlgClosed_algHom_algHom_of_injective
    (D : Type) [CommRing D] [IsDomain D]
    (E₁ E₂ : Type) [Field E₁] [Field E₂] [Algebra D E₁] [Algebra D E₂]
    (h₁ : Function.Injective (algebraMap D E₁)) (h₂ : Function.Injective (algebraMap D E₂)) :
    ∃ (Ω' : Type) (_ : Field Ω') (_ : IsAlgClosed Ω') (_ : Algebra D Ω'),
      Nonempty (E₁ →ₐ[D] Ω') ∧ Nonempty (E₂ →ₐ[D] Ω') := by p2m_exact_reverting @_root_.P2MW.S_exists_isAlgClosed_algHom_algHom_of_injective.solution

end
