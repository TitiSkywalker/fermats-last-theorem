module
public import Definitions.Def_QuaternionAlgebra_QMPeriodLattice
public import Definitions.Def_QuaternionAlgebra_EichlerOrder
public import Definitions.Def_CerednikDrinfeld_ShimuraCurve
public import P2M.Util
public import P2M.Sol.S_QuaternionAlgebra_IsEichlerOrder_exists_smul_qmPeriodLattice_pair_eq_iff_exists_fuchsianGroup_smul_eq
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open scoped Quaternion MatrixGroups Pointwise
open QuaternionAlgebra CerednikDrinfeld
theorem QuaternionAlgebra.IsEichlerOrder.exists_smul_qmPeriodLattice_pair_eq_iff_exists_fuchsianGroup_smul_eq
    {N q q' : ℕ} [NeZero N] [Fact q.Prime] [Fact q'.Prime] (hqN : ¬ q ∣ N) (hq'N : ¬ q' ∣ N) (hqq' : q' ≠ q)
    {a b : ℚ} (hB : IsIndefiniteRamifiedExactlyAt a b q q')
    (Λ : Submodule ℤ ℍ[ℚ, a, b]) (hΛ : IsMaximalOrder Λ)
    (hN : Squarefree N) (R : Submodule ℤ ℍ[ℚ, a, b]) (hR : IsEichlerOrder R N) (hRΛ : R ≤ Λ)
    (ι : ℍ[ℚ, a, b] →ₐ[ℚ] Matrix (Fin 2) (Fin 2) ℝ) (hι : Function.Injective ι)
    (J' : Submodule ℤ ℍ[ℚ, a, b])
    (hJ' : Λ ≤ J' ∧ (∀ x ∈ Λ, ∀ y ∈ J', x * y ∈ J') ∧ (∀ y ∈ J', ((N : ℤ) • y) ∈ Λ) ∧
      Λ.toAddSubgroup.relIndex J'.toAddSubgroup = N ^ 2 ∧ (∀ x ∈ Λ, x ∈ R ↔ ∀ y ∈ J', y * x ∈ J'))
    (τ τ' : UpperHalfPlane) :
    (∃ c : ℂ, c ≠ 0 ∧ c • qmPeriodLattice ι Λ τ = qmPeriodLattice ι Λ τ' ∧ c • qmPeriodLattice ι J' τ = qmPeriodLattice ι J' τ') ↔
      ∃ γ ∈ fuchsianGroup R ι, γ • τ = τ' := by p2m_exact_reverting @_root_.P2MW.S_QuaternionAlgebra_IsEichlerOrder_exists_smul_qmPeriodLattice_pair_eq_iff_exists_fuchsianGroup_smul_eq.solution
