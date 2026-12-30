module

public import Mathlib
public import Definitions.Def_TateCurve_TateParameter
public import Definitions.Def_FLTPrelim_GaloisRep
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_Padic_exists_complete_algClosed_isometry_algebraicClosure

open scoped NNReal

set_option maxHeartbeats 3200000

theorem solution
    (p : ℕ) [Fact p.Prime] :
    ∃ (K : Type) (_ : NontriviallyNormedField K) (_ : IsUltrametricDist K)
      (_ : CompleteSpace K) (_ : CharZero K) (_ : IsAlgClosed K) (_ : Algebra ℚ_[p] K),
      (∀ x : ℚ_[p], ‖algebraMap ℚ_[p] K x‖ = ‖x‖) ∧
      ∃ (ι : AlgebraicClosure ℚ_[p] →ₐ[ℚ_[p]] K),
        ∀ (σ : AlgebraicClosure ℚ_[p] ≃ₐ[ℚ_[p]] AlgebraicClosure ℚ_[p]),
          ∃ (σK : K →+* K), Isometry ⇑σK ∧ (∀ x, σK (ι x) = ι (σ x)) := by

  refine ⟨ℂ_[p], inferInstance, inferInstance, inferInstance, inferInstance, inferInstance,
    inferInstance, ?_, IsScalarTower.toAlgHom ℚ_[p] (PadicAlgCl p) ℂ_[p], ?_⟩
  ·
    intro x
    rw [IsScalarTower.algebraMap_apply ℚ_[p] (PadicAlgCl p) ℂ_[p], ← PadicComplex.coe_eq,
      PadicComplex.norm_extends]
    exact PadicAlgCl.norm_extends p x
  ·
    intro σ

    have hσ_norm : ∀ x : PadicAlgCl p, ‖σ x‖ = ‖x‖ := fun x =>
      (spectralNorm_eq_of_equiv σ x).symm
    have hσ_isom : Isometry (σ : PadicAlgCl p → PadicAlgCl p) :=
      AddMonoidHomClass.isometry_of_norm σ hσ_norm

    have hσ_cont : Continuous (⇑(σ : PadicAlgCl p →+* PadicAlgCl p)) := hσ_isom.continuous
    refine ⟨UniformSpace.Completion.mapRingHom (σ : PadicAlgCl p →+* PadicAlgCl p) hσ_cont, ?_, ?_⟩
    ·
      rw [UniformSpace.Completion.coe_mapRingHom]
      exact hσ_isom.completion_map
    ·
      intro x
      have hι : ∀ y, (IsScalarTower.toAlgHom ℚ_[p] (PadicAlgCl p) ℂ_[p]) y
          = (y : ℂ_[p]) := fun y => (PadicComplex.coe_eq p y).symm
      rw [hι, hι, UniformSpace.Completion.coe_mapRingHom]
      exact UniformSpace.Completion.map_coe hσ_isom.uniformContinuous x

end S_Padic_exists_complete_algClosed_isometry_algebraicClosure
end P2MW
end

-- merged from Theorems/Thm_Padic_exists_complete_algClosed_isometry_algebraicClosure.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open scoped NNReal
theorem Padic.exists_complete_algClosed_isometry_algebraicClosure
    (p : ℕ) [Fact p.Prime] :
    ∃ (K : Type) (_ : NontriviallyNormedField K) (_ : IsUltrametricDist K)
      (_ : CompleteSpace K) (_ : CharZero K) (_ : IsAlgClosed K) (_ : Algebra ℚ_[p] K),
      (∀ x : ℚ_[p], ‖algebraMap ℚ_[p] K x‖ = ‖x‖) ∧
      ∃ (ι : AlgebraicClosure ℚ_[p] →ₐ[ℚ_[p]] K),
        ∀ (σ : AlgebraicClosure ℚ_[p] ≃ₐ[ℚ_[p]] AlgebraicClosure ℚ_[p]),
          ∃ (σK : K →+* K), Isometry ⇑σK ∧ (∀ x, σK (ι x) = ι (σ x)) := by p2m_exact_reverting @_root_.P2MW.S_Padic_exists_complete_algClosed_isometry_algebraicClosure.solution

end
