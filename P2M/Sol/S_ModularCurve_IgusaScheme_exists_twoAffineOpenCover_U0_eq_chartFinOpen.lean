module
public import Mathlib
public import Definitions.Def_ModularCurve_IgusaScheme
public import Definitions.Def_AlgebraicGeometry_TwoAffineOpenCover
public import Theorems.Thm_ModularCurve_IgusaScheme_exists_chartFinOpen_inf_chartInfOpen_eq_basicOpen_and_mul_eq_one
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_ModularCurve_IgusaScheme_exists_twoAffineOpenCover_U0_eq_chartFinOpen

set_option autoImplicit false
set_option maxHeartbeats 3200000
set_option synthInstance.maxHeartbeats 1600000

open CategoryTheory CategoryTheory.Limits Opposite AlgebraicGeometry ModularCurve ModularCurve.IgusaScheme

theorem solution (N : ℕ) [NeZero N] (ℓ : ℕ) [Fact ℓ.Prime] :
    ∃ 𝒱 : (IgusaScheme N ℓ).TwoAffineOpenCover, 𝒱.U0 = chartFinOpen N ℓ ∧ 𝒱.U1 = chartInfOpen N ℓ := by
  obtain ⟨f, g, hf, -, -⟩ := ModularCurve.IgusaScheme.exists_chartFinOpen_inf_chartInfOpen_eq_basicOpen_and_mul_eq_one N ℓ
  exact ⟨{ U0 := chartFinOpen N ℓ, U1 := chartInfOpen N ℓ,
           isAffineOpen_U0 := isAffineOpen_chartFinOpen N ℓ, isAffineOpen_U1 := isAffineOpen_chartInfOpen N ℓ,
           sup_eq_top := igusaCover N ℓ,
           isAffineOpen_inf := by rw [hf]; exact (isAffineOpen_chartFinOpen N ℓ).basicOpen f }, rfl, rfl⟩
