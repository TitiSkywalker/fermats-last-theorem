module
public import Mathlib
public import Definitions.Def_TateCurve_TateParameter
public import Definitions.Def_FLTPrelim_GaloisRep
public import P2M.Util
public import P2M.Sol.S_Padic_exists_complete_algClosed_isometry_algebraicClosure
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
