module
public import Definitions.Def_ModularCurve_FullLevelJacobian
public import Definitions.Def_GaloisRep_TameCharacter
public import Theorems.Thm_ValuationSubring_apply_eq_self_of_pow_eq_one_of_tameCharacter_eq_one
public import Theorems.Thm_ModularCurve_FullLevel_arithmeticGalois_mul_ofAlgAut_levelAutBar_inv_smul
public import P2M.Sol.S_ModularCurve_exists_mvPolynomial_mul_aeval_fricke_eq_of_qExpansion_coeff_mem
public import P2M.Sol.S_PowerSeries_mem_range_map_of_monic_of_mul_mem_range
public import P2M.Sol.S_WLight_exists_monicRel_j_K_of_mdifferentiable_frickeQuotient
public import Theorems.Thm_ModularCurve_exists_isIntegralQExp_smul_of_ratCast_qExpansion
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_ModularCurve_FullLevel_arithmeticGalois_mul_ofAlgAut_levelAutBar_of_tameCharacter_eq_one

set_option autoImplicit false

open ModularCurve ModularCurve.FullLevel AlgebraicCurve
open scoped MatrixGroups

theorem solution
    (q : ℕ) [Fact q.Prime] (M' : ℕ) [NeZero M'] (hqM' : ¬ q ∣ M')
    (P : ValuationSubring (AlgebraicClosure ℚ)) (hP : P.LiesOverPrime q)
    (π : AlgebraicClosure ℚ) (hπ : π ^ (q ^ 2 - 1) = (q : AlgebraicClosure ℚ))
    {τ : AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ} (hτ : τ ∈ P.inertiaSubgroupIn ℚ)
    (hτπ : P.tameCharacter π τ = 1) (ζ : Idx q)
    (γ : SL(2, ℤ)) (hγ : γ ∈ CongruenceSubgroup.Gamma0 M') :
    arithmeticGalois (xHFunctionField (q ^ 2 * M') (levelH q M')) τ *
        SemilinearAut.ofAlgAut (levelAutBar q M' ζ γ) =
      SemilinearAut.ofAlgAut (levelAutBar q M' ζ γ) *
        arithmeticGalois (xHFunctionField (q ^ 2 * M') (levelH q M')) τ := by
  have hfix : τ ζ.val = ζ.val :=
    ValuationSubring.apply_eq_self_of_pow_eq_one_of_tameCharacter_eq_one q P hP π hπ hτ hτπ
      (ζ.isPrimitiveRoot.pow_eq_one)
  have hinv : τ⁻¹ • ζ = ζ := Idx.ext (by
    rw [Idx.val_smul, AlgEquiv.aut_inv, AlgEquiv.symm_apply_eq]
    exact hfix.symm)
  have h := ModularCurve.FullLevel.arithmeticGalois_mul_ofAlgAut_levelAutBar_inv_smul q M' hqM' τ ζ γ hγ
  rwa [hinv] at h
