module
public import Mathlib
public import Definitions.Def_Gamma0HeckeOperatorHom
public import Definitions.Def_ModularCurve_PeriodMap
public import Definitions.Def_Gamma0CoeffCohomology
public import Definitions.Def_ProjectiveLineMatrixAction
public import Definitions.Def_IharaIota
public import Theorems.Thm_Int_exists_modEq_and_modEq_and_isCoprime
public import Theorems.Thm_Function_exists_eq_apply_sub_of_sum_range_minimalPeriod_eq_zero
public import Theorems.Thm_HeckeEis_mem_coeffCoboundaries_of_forall_apply_infty_eq_zero
public import Theorems.Thm_HeckeEis_exists_mem_coeffParabolicCocycles_forall_apply_infty_eq
public import Theorems.Thm_HeckeEis_coeffHeckeFun_mem_coeffCocycles
public import Theorems.Thm_HeckeEis_coeffHeckeFun_projLineAlphaAdj_apply_iota0_infty_eq_heckeOperatorHom
public import Theorems.Thm_ModularCurve_Period_heckeOperatorHom_preserves_parabolic
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_HeckeEis_exists_coeffH1par_projLineRepSL_equiv_parabolicHoms

set_option autoImplicit false

open scoped MatrixGroups

noncomputable section

set_option autoImplicit false

namespace HeckeEis
p2m_export "HeckeEis" "heckeConjMat heckeConjMat_apply_zero_zero heckeConjMat_apply_zero_one heckeConjMat_apply_one_zero heckeConjMat_apply_one_one heckeUpper mem_heckeUpper coe_heckeConjSL heckeConj coe_heckeConj pullbackHom pullbackHom_apply heckeOperatorHom heckeOperatorHom_apply coeffCocycles coeffCoboundaryMap coeffCoboundaryMap_apply coeffCoboundaries IsParabolicCocycle coeffParabolicCocycles coeffCoboundaries_le_coeffParabolicCocycles coeffH1par coeffH1parMk coeffH1parMk_surjective coeffH1parMk_eq_zero_iff coeffHeckeFun redMat projLineAct projLineAct_of_isUnit isUnit_det_redMat_coe projLineAct_one projLineAct_mul projLineAct_coe_mul projLineRepSL projLineAlphaAdj projLineAlphaAdj_apply mem_coeffCoboundaries_of_forall_apply_infty_eq_zero exists_mem_coeffParabolicCocycles_forall_apply_infty_eq coeffHeckeFun_mem_coeffCocycles coeffHeckeFun_projLineAlphaAdj_apply_iota0_infty_eq_heckeOperatorHom"
p2m_open "HeckeEis"
namespace Sh1t
open CongruenceSubgroup Matrix ModularCurve
open scoped MatrixGroups

def infty (p : ℕ) : ProjectiveLine (ZMod p) :=
  ⟦⟨((0 : ZMod p), (1 : ZMod p)), isUnimodularRow_one_right (0 : ZMod p)⟩⟧

theorem redMat_apply (p : ℕ) (M : Matrix (Fin 2) (Fin 2) ℤ) (i j : Fin 2) :
    redMat p M i j = ((M i j : ℤ) : ZMod p) := rfl

theorem redMat_det_coe (p : ℕ) (g : SL(2, ℤ)) : (redMat p (g : Matrix (Fin 2) (Fin 2) ℤ)).det = 1 := by
  rw [redMat, ← RingHom.mapMatrix_apply, ← RingHom.map_det, g.det_coe, map_one]

theorem projLineAct_infty_eq_infty_iff (p : ℕ) (g : SL(2, ℤ)) :
    projLineAct p (g : Matrix (Fin 2) (Fin 2) ℤ) (infty p) = infty p ↔ (p : ℤ) ∣ (g : Matrix (Fin 2) (Fin 2) ℤ) 1 0 := by
  have hu := isUnit_det_redMat_coe p g
  rw [projLineAct_of_isUnit p _ hu, infty, ProjectiveLine.vecMul_mk]
  constructor
  · intro h
    obtain ⟨w, h1, -⟩ := Quotient.exact h
    simp only [ProjectiveLine.vecMulRow_fst, zero_mul, one_mul, zero_add] at h1

    have h0 : redMat p (g : Matrix (Fin 2) (Fin 2) ℤ) 1 0 = 0 := by
      have := congrArg (fun t => (↑w⁻¹ : ZMod p) * t) h1
      simpa using this
    rw [redMat_apply] at h0
    exact (ZMod.intCast_zmod_eq_zero_iff_dvd _ p).mp h0
  · intro hdvd
    apply Quotient.sound
    have h10 : redMat p (g : Matrix (Fin 2) (Fin 2) ℤ) 1 0 = 0 := by
      rw [redMat_apply]; exact (ZMod.intCast_zmod_eq_zero_iff_dvd _ p).mpr hdvd
    have hdet := redMat_det_coe p g
    rw [Matrix.det_fin_two, h10, mul_zero, sub_zero] at hdet
    refine ⟨Units.mkOfMulEqOne _ _ hdet, ?_, ?_⟩
    · simp only [ProjectiveLine.vecMulRow_fst, zero_mul, one_mul, zero_add, h10, mul_zero]
    · simp only [ProjectiveLine.vecMulRow_snd, zero_mul, one_mul, zero_add, Units.val_mkOfMulEqOne, hdet]

theorem projLineAct_infty_eq_infty_iff_mem (N p : ℕ) (hNp : Nat.Coprime N p) (g : Gamma0 N) :
    projLineAct p ((g : SL(2, ℤ)) : Matrix (Fin 2) (Fin 2) ℤ) (infty p) = infty p ↔
      (g : SL(2, ℤ)) ∈ Gamma0 (N * p) := by
  rw [projLineAct_infty_eq_infty_iff, Gamma0_mem, ZMod.intCast_zmod_eq_zero_iff_dvd]
  have hN : (N : ℤ) ∣ (g : SL(2, ℤ)) 1 0 := (ZMod.intCast_zmod_eq_zero_iff_dvd _ N).mp (Gamma0_mem.mp g.2)
  constructor
  · intro hp
    have := (Nat.isCoprime_iff_coprime.mpr hNp).mul_dvd hN hp
    exact_mod_cast this
  · intro h
    push_cast at h
    exact (dvd_mul_left (p : ℤ) N).trans h

end Sh1t
end HeckeEis

namespace HeckeEis
p2m_export "HeckeEis" "heckeConjMat heckeConjMat_apply_zero_zero heckeConjMat_apply_zero_one heckeConjMat_apply_one_zero heckeConjMat_apply_one_one heckeUpper mem_heckeUpper coe_heckeConjSL heckeConj coe_heckeConj pullbackHom pullbackHom_apply heckeOperatorHom heckeOperatorHom_apply coeffCocycles coeffCoboundaryMap coeffCoboundaryMap_apply coeffCoboundaries IsParabolicCocycle coeffParabolicCocycles coeffCoboundaries_le_coeffParabolicCocycles coeffH1par coeffH1parMk coeffH1parMk_surjective coeffH1parMk_eq_zero_iff coeffHeckeFun redMat projLineAct projLineAct_of_isUnit isUnit_det_redMat_coe projLineAct_one projLineAct_mul projLineAct_coe_mul projLineRepSL projLineAlphaAdj projLineAlphaAdj_apply mem_coeffCoboundaries_of_forall_apply_infty_eq_zero exists_mem_coeffParabolicCocycles_forall_apply_infty_eq coeffHeckeFun_mem_coeffCocycles coeffHeckeFun_projLineAlphaAdj_apply_iota0_infty_eq_heckeOperatorHom"
p2m_open "HeckeEis"
namespace Sh1
open CongruenceSubgroup Matrix ModularCurve Sh1t Function
open scoped MatrixGroups

variable (N p : ℕ) [NeZero p] (hpN : Nat.Coprime p N) (K : Type*) [CommRing K]

noncomputable abbrev rho : Representation K (Gamma0 N) (ProjectiveLine (ZMod p) → K) :=
  (projLineRepSL p K).comp (Gamma0 N).subtype

noncomputable abbrev act (g : Gamma0 N) (P : (ProjectiveLine (ZMod p))) : (ProjectiveLine (ZMod p)) := projLineAct p ((g : SL(2, ℤ)) : Matrix (Fin 2) (Fin 2) ℤ) P

theorem rho_apply (g : Gamma0 N) (f : (ProjectiveLine (ZMod p)) → K) (P : (ProjectiveLine (ZMod p))) : (rho N p K g) f P = f (act N p g P) := rfl

include hpN in
theorem act_infty_eq_iff (g : Gamma0 N) : act N p g (infty p) = infty p ↔ (g : SL(2, ℤ)) ∈ Gamma0 (N * p) :=
  projLineAct_infty_eq_infty_iff_mem N p hpN.symm g

include hpN in
theorem act_iota0_infty (γ : Gamma0 (N * p)) : act N p (Ihara.ι₀ N p γ) (infty p) = infty p :=
  (act_infty_eq_iff N p hpN _).mpr (by rw [Ihara.coe_iota0]; exact γ.2)

variable (σ : (ProjectiveLine (ZMod p)) → Gamma0 N) (hσ : ∀ P : (ProjectiveLine (ZMod p)), act N p (σ P) (infty p) = P)

end Sh1
end HeckeEis

namespace HeckeEis
p2m_export "HeckeEis" "heckeConjMat heckeConjMat_apply_zero_zero heckeConjMat_apply_zero_one heckeConjMat_apply_one_zero heckeConjMat_apply_one_one heckeUpper mem_heckeUpper coe_heckeConjSL heckeConj coe_heckeConj pullbackHom pullbackHom_apply heckeOperatorHom heckeOperatorHom_apply coeffCocycles coeffCoboundaryMap coeffCoboundaryMap_apply coeffCoboundaries IsParabolicCocycle coeffParabolicCocycles coeffCoboundaries_le_coeffParabolicCocycles coeffH1par coeffH1parMk coeffH1parMk_surjective coeffH1parMk_eq_zero_iff coeffHeckeFun redMat projLineAct projLineAct_of_isUnit isUnit_det_redMat_coe projLineAct_one projLineAct_mul projLineAct_coe_mul projLineRepSL projLineAlphaAdj projLineAlphaAdj_apply mem_coeffCoboundaries_of_forall_apply_infty_eq_zero exists_mem_coeffParabolicCocycles_forall_apply_infty_eq coeffHeckeFun_mem_coeffCocycles coeffHeckeFun_projLineAlphaAdj_apply_iota0_infty_eq_heckeOperatorHom"
p2m_open "HeckeEis"
namespace Sh3
open CongruenceSubgroup Matrix ModularCurve Sh1t Sh1
open scoped MatrixGroups

variable (N p : ℕ) [NeZero p] (hpN : Nat.Coprime p N) (K : Type*) [CommRing K] (ℓ : ℕ) [NeZero ℓ]

theorem alphaAdj_mul_heckeConjMat (g : Matrix (Fin 2) (Fin 2) ℤ) (hg : (ℓ : ℤ) ∣ g 0 1) :
    !![(ℓ : ℤ), 0; 0, 1] * heckeConjMat ℓ g = g * !![(ℓ : ℤ), 0; 0, 1] := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [Matrix.mul_apply, Fin.sum_univ_two, heckeConjMat_apply_zero_one,
      heckeConjMat_apply_one_zero, heckeConjMat_apply_one_one, Int.mul_ediv_cancel' hg, mul_comm]

include hpN in

theorem compat (hℓp : Nat.Coprime ℓ p) (u : ↥(heckeUpper N ℓ)) :
    projLineAlphaAdj p K ℓ ∘ₗ (rho N p K) (heckeConj N ℓ u) = (rho N p K) (u : Gamma0 N) ∘ₗ projLineAlphaAdj p K ℓ := by
  apply LinearMap.ext
  intro f
  funext P
  simp only [LinearMap.comp_apply, rho_apply]
  show f (projLineAct p ((heckeConj N ℓ u : Gamma0 N) : SL(2, ℤ)) (projLineAct p !![(ℓ : ℤ), 0; 0, 1] P))
    = f (projLineAct p !![(ℓ : ℤ), 0; 0, 1] (projLineAct p (((u : Gamma0 N) : SL(2, ℤ)) : Matrix (Fin 2) (Fin 2) ℤ) P))
  congr 1
  have hα : IsUnit (redMat p !![(ℓ : ℤ), 0; 0, 1]).det := by
    have : (redMat p !![(ℓ : ℤ), 0; 0, 1]).det = (ℓ : ZMod p) := by
      simp [redMat, Matrix.det_fin_two]
    rw [this]
    exact (ZMod.isUnit_iff_coprime ℓ p).mpr hℓp
  have hc := isUnit_det_redMat_coe p ((heckeConj N ℓ u : Gamma0 N) : SL(2, ℤ))
  have hu := isUnit_det_redMat_coe p ((u : Gamma0 N) : SL(2, ℤ))
  rw [← projLineAct_mul p _ _ hα hc, ← projLineAct_mul p _ _ hu hα]
  congr 1
  rw [coe_heckeConj, coe_heckeConjSL]
  exact alphaAdj_mul_heckeConjMat ℓ _ ((mem_heckeUpper N ℓ).mp u.2)

end Sh3
end HeckeEis

namespace HeckeEis
p2m_export "HeckeEis" "heckeConjMat heckeConjMat_apply_zero_zero heckeConjMat_apply_zero_one heckeConjMat_apply_one_zero heckeConjMat_apply_one_one heckeUpper mem_heckeUpper coe_heckeConjSL heckeConj coe_heckeConj pullbackHom pullbackHom_apply heckeOperatorHom heckeOperatorHom_apply coeffCocycles coeffCoboundaryMap coeffCoboundaryMap_apply coeffCoboundaries IsParabolicCocycle coeffParabolicCocycles coeffCoboundaries_le_coeffParabolicCocycles coeffH1par coeffH1parMk coeffH1parMk_surjective coeffH1parMk_eq_zero_iff coeffHeckeFun redMat projLineAct projLineAct_of_isUnit isUnit_det_redMat_coe projLineAct_one projLineAct_mul projLineAct_coe_mul projLineRepSL projLineAlphaAdj projLineAlphaAdj_apply mem_coeffCoboundaries_of_forall_apply_infty_eq_zero exists_mem_coeffParabolicCocycles_forall_apply_infty_eq coeffHeckeFun_mem_coeffCocycles coeffHeckeFun_projLineAlphaAdj_apply_iota0_infty_eq_heckeOperatorHom"
p2m_open "HeckeEis"
namespace C2c
open CongruenceSubgroup Matrix ModularCurve Sh1t Sh1
open scoped MatrixGroups

variable (N : ℕ) [NeZero N] (p : ℕ) [NeZero p] (hpN : Nat.Coprime p N) (K : Type*) [CommRing K]

local notation "Γ" => Gamma0 N
local notation "Γp" => Gamma0 (N * p)

noncomputable def evalHom (z : ↥(coeffParabolicCocycles (rho N p K))) : Additive (Gamma0 (N * p)) →+ K :=
  AddMonoidHom.mk' (fun γ => (z : Gamma0 N → ProjectiveLine (ZMod p) → K) (Ihara.ι₀ N p γ.toMul) (infty p))
    (by
      intro γ δ
      have hz := z.2.1 (Ihara.ι₀ N p γ.toMul) (Ihara.ι₀ N p δ.toMul)
      show (z : Gamma0 N → ProjectiveLine (ZMod p) → K) (Ihara.ι₀ N p (γ.toMul * δ.toMul)) (infty p) = _
      rw [map_mul, hz, Pi.add_apply, rho_apply, act_iota0_infty N p hpN])

theorem evalHom_apply (z : ↥(coeffParabolicCocycles (rho N p K))) (γ : Gamma0 (N * p)) :
    evalHom N p hpN K z (Additive.ofMul γ) = (z : Gamma0 N → ProjectiveLine (ZMod p) → K) (Ihara.ι₀ N p γ) (infty p) := rfl

include hpN in
theorem evalHom_mem (z : ↥(coeffParabolicCocycles (rho N p K))) :
    evalHom N p hpN K z ∈ ModularCurve.Period.parabolicHoms K (Gamma0 (N * p)) K := by
  rw [ModularCurve.Period.mem_parabolicHoms_iff]
  intro γ hγ
  rw [evalHom_apply]
  have hγ' : ((((Ihara.ι₀ N p γ : Gamma0 N)) : SL(2, ℤ)) : Matrix (Fin 2) (Fin 2) ℤ).trace ^ 2 = 4 := by
    rw [Ihara.coe_iota0]; exact hγ
  obtain ⟨f, hf⟩ := z.2.2 (Ihara.ι₀ N p γ) hγ'
  rw [← hf, LinearMap.sub_apply, Module.End.one_apply, Pi.sub_apply, rho_apply, act_iota0_infty N p hpN, sub_self]

noncomputable def Phi : ↥(coeffParabolicCocycles (rho N p K)) →ₗ[K] ↥(ModularCurve.Period.parabolicHoms K (Gamma0 (N * p)) K) where
  toFun z := ⟨evalHom N p hpN K z, evalHom_mem N p hpN K z⟩
  map_add' z w := by
    apply Subtype.ext; apply AddMonoidHom.ext; intro x
    rfl
  map_smul' c z := by
    apply Subtype.ext; apply AddMonoidHom.ext; intro x
    rfl

theorem Phi_apply (z : ↥(coeffParabolicCocycles (rho N p K))) (γ : Gamma0 (N * p)) :
    ((Phi N p hpN K z : ↥(ModularCurve.Period.parabolicHoms K (Gamma0 (N * p)) K)) : Additive (Gamma0 (N * p)) →+ K)
      (Additive.ofMul γ) = (z : Gamma0 N → ProjectiveLine (ZMod p) → K) (Ihara.ι₀ N p γ) (infty p) := rfl

include hpN in
theorem comap_le_ker : (coeffCoboundaries (rho N p K)).comap (coeffParabolicCocycles (rho N p K)).subtype
    ≤ LinearMap.ker (Phi N p hpN K) := by
  intro z hz
  rw [LinearMap.mem_ker]
  apply Subtype.ext; apply AddMonoidHom.ext; intro x
  obtain ⟨v, hv⟩ := (Submodule.mem_comap.mp hz)
  show (z : Gamma0 N → ProjectiveLine (ZMod p) → K) (Ihara.ι₀ N p x.toMul) (infty p) = 0
  rw [show (z : Gamma0 N → ProjectiveLine (ZMod p) → K) = coeffCoboundaryMap (rho N p K) v from hv.symm,
    coeffCoboundaryMap_apply, Pi.sub_apply, rho_apply, act_iota0_infty N p hpN, sub_self]

noncomputable def S0 : coeffH1par (rho N p K) →ₗ[K] ↥(ModularCurve.Period.parabolicHoms K (Gamma0 (N * p)) K) :=
  Submodule.liftQ _ (Phi N p hpN K) (comap_le_ker N p hpN K)

theorem S0_mk (z : ↥(coeffParabolicCocycles (rho N p K))) :
    S0 N p hpN K (coeffH1parMk (rho N p K) z) = Phi N p hpN K z := rfl

include hpN in
theorem S0_injective : Function.Injective (S0 N p hpN K) := by
  rw [← LinearMap.ker_eq_bot, LinearMap.ker_eq_bot']
  intro x hx
  obtain ⟨z, rfl⟩ := coeffH1parMk_surjective (rho N p K) x
  rw [S0_mk] at hx
  rw [coeffH1parMk_eq_zero_iff]
  apply HeckeEis.mem_coeffCoboundaries_of_forall_apply_infty_eq_zero N p hpN K z.2.1
  intro γ
  have := congrArg (fun ψ : ↥(ModularCurve.Period.parabolicHoms K (Gamma0 (N * p)) K) =>
    (ψ : Additive (Gamma0 (N * p)) →+ K) (Additive.ofMul γ)) hx
  simp [Phi_apply] at this
  exact this

include hpN in
theorem S0_surjective : Function.Surjective (S0 N p hpN K) := by
  intro φ
  obtain ⟨z, hzpar, hzφ⟩ := HeckeEis.exists_mem_coeffParabolicCocycles_forall_apply_infty_eq N p hpN K φ φ.2
  refine ⟨coeffH1parMk (rho N p K) ⟨z, hzpar⟩, ?_⟩
  rw [S0_mk]
  apply Subtype.ext; apply AddMonoidHom.ext; intro x
  exact hzφ x.toMul

noncomputable def S : coeffH1par (rho N p K) ≃ₗ[K] ↥(ModularCurve.Period.parabolicHoms K (Gamma0 (N * p)) K) :=
  LinearEquiv.ofBijective (S0 N p hpN K) ⟨S0_injective N p hpN K, S0_surjective N p hpN K⟩

theorem S_mk (z : ↥(coeffParabolicCocycles (rho N p K))) (γ : Gamma0 (N * p)) :
    ((S N p hpN K (coeffH1parMk (rho N p K) z) : ↥(ModularCurve.Period.parabolicHoms K (Gamma0 (N * p)) K)) :
      Additive (Gamma0 (N * p)) →+ K) (Additive.ofMul γ)
      = (z : Gamma0 N → ProjectiveLine (ZMod p) → K) (Ihara.ι₀ N p γ) (infty p) := by
  rw [S, LinearEquiv.ofBijective_apply, S0_mk, Phi_apply]

variable (ℓ : ℕ) [NeZero ℓ]

noncomputable def TNp : ↥(ModularCurve.Period.parabolicHoms K (Gamma0 (N * p)) K) →ₗ[K]
    ↥(ModularCurve.Period.parabolicHoms K (Gamma0 (N * p)) K) where
  toFun φ := ⟨heckeOperatorHom (N * p) ℓ K φ,
    ModularCurve.Period.mem_parabolicHoms_iff.mpr
      (ModularCurve.Period.heckeOperatorHom_preserves_parabolic (N * p) ℓ K φ
        (ModularCurve.Period.mem_parabolicHoms_iff.mp φ.2))⟩
  map_add' φ ψ := by
    apply Subtype.ext
    show heckeOperatorHom (N * p) ℓ K (φ + ψ) = heckeOperatorHom (N * p) ℓ K φ + heckeOperatorHom (N * p) ℓ K ψ
    exact map_add _ _ _
  map_smul' c φ := by
    apply Subtype.ext; apply AddMonoidHom.ext; intro x
    show heckeOperatorHom (N * p) ℓ K (c • (φ : Additive (Gamma0 (N * p)) →+ K)) x
      = c • heckeOperatorHom (N * p) ℓ K (φ : Additive (Gamma0 (N * p)) →+ K) x
    rw [show x = Additive.ofMul x.toMul from rfl, heckeOperatorHom_apply, heckeOperatorHom_apply]
    simp only [AddMonoidHom.smul_apply, Finset.smul_sum]

theorem coe_TNp (φ : ↥(ModularCurve.Period.parabolicHoms K (Gamma0 (N * p)) K)) :
    ((TNp N p K ℓ φ : ↥(ModularCurve.Period.parabolicHoms K (Gamma0 (N * p)) K)) : Additive (Gamma0 (N * p)) →+ K)
      = heckeOperatorHom (N * p) ℓ K φ := rfl

noncomputable def Tprime : coeffH1par (rho N p K) →ₗ[K] coeffH1par (rho N p K) :=
  (S N p hpN K).symm.toLinearMap ∘ₗ TNp N p K ℓ ∘ₗ (S N p hpN K).toLinearMap

theorem S_Tprime (x : coeffH1par (rho N p K)) :
    S N p hpN K (Tprime N p hpN K ℓ x) = TNp N p K ℓ (S N p hpN K x) := by
  rw [Tprime, LinearMap.comp_apply, LinearMap.comp_apply, LinearEquiv.coe_toLinearMap, LinearEquiv.coe_toLinearMap,
    LinearEquiv.apply_symm_apply]

include hpN in
theorem Tprime_induced (hℓ : Nat.Coprime ℓ (N * p)) (z : ↥(coeffParabolicCocycles (rho N p K))) :
    ∃ w : ↥(coeffParabolicCocycles (rho N p K)),
      (w : Gamma0 N → ProjectiveLine (ZMod p) → K)
        = coeffHeckeFun N ℓ (rho N p K) (projLineAlphaAdj p K ℓ) z ∧
      Tprime N p hpN K ℓ (coeffH1parMk _ z) = coeffH1parMk _ w := by
  have hℓp : Nat.Coprime ℓ p := Nat.Coprime.coprime_dvd_right (dvd_mul_left p N) hℓ
  have ha := Sh3.compat N p hpN K ℓ hℓp
  set wf := coeffHeckeFun N ℓ (rho N p K) (projLineAlphaAdj p K ℓ) z with hwf
  have hwc : wf ∈ coeffCocycles (rho N p K) :=
    HeckeEis.coeffHeckeFun_mem_coeffCocycles N ℓ (rho N p K) (projLineAlphaAdj p K ℓ) ha z.2.1

  set ψ := TNp N p K ℓ (S N p hpN K (coeffH1parMk _ z)) with hψ
  obtain ⟨z₁, hz₁par, hz₁⟩ := HeckeEis.exists_mem_coeffParabolicCocycles_forall_apply_infty_eq N p hpN K ψ ψ.2

  have hwfi : ∀ γ : Gamma0 (N * p), wf (Ihara.ι₀ N p γ) (infty p) = (ψ : Additive (Gamma0 (N * p)) →+ K) (Additive.ofMul γ) := by
    intro γ
    rw [hψ, coe_TNp, hwf]
    exact HeckeEis.coeffHeckeFun_projLineAlphaAdj_apply_iota0_infty_eq_heckeOperatorHom N p hpN K ℓ hℓ z.2.1
      _ (fun δ => S_mk N p hpN K z δ) γ

  have hdiff : wf - z₁ ∈ coeffCoboundaries (rho N p K) := by
    apply HeckeEis.mem_coeffCoboundaries_of_forall_apply_infty_eq_zero N p hpN K (Submodule.sub_mem _ hwc hz₁par.1)
    intro γ
    show wf (Ihara.ι₀ N p γ) (infty p) - z₁ (Ihara.ι₀ N p γ) (infty p) = 0
    rw [hwfi, show z₁ (Ihara.ι₀ N p γ) (infty p) = _ from hz₁ γ, sub_self]
  have hwpar : wf ∈ coeffParabolicCocycles (rho N p K) := by
    have : wf = (wf - z₁) + z₁ := by abel
    rw [this]
    exact Submodule.add_mem _ (coeffCoboundaries_le_coeffParabolicCocycles _ hdiff) hz₁par
  refine ⟨⟨wf, hwpar⟩, rfl, ?_⟩
  apply (S N p hpN K).injective
  rw [S_Tprime]
  apply Subtype.ext; apply AddMonoidHom.ext; intro x
  rw [show x = Additive.ofMul x.toMul from rfl, S_mk]
  exact (hwfi x.toMul).symm

include hpN in
theorem constants (φ : ↥(ModularCurve.Period.parabolicHoms K (Gamma0 N) K)) :
    ∃ z : ↥(coeffParabolicCocycles (rho N p K)),
      (z : Gamma0 N → ProjectiveLine (ZMod p) → K) = (fun g _ => (φ : Additive (Gamma0 N) →+ K) (Additive.ofMul g)) ∧
      ((S N p hpN K (coeffH1parMk _ z) : ↥(ModularCurve.Period.parabolicHoms K (Gamma0 (N * p)) K)) :
          Additive (Gamma0 (N * p)) →+ K)
        = pullbackHom (Ihara.ι₀ N p) (φ : Additive (Gamma0 N) →+ K) := by
  have hmem : (fun (g : Gamma0 N) (_ : ProjectiveLine (ZMod p)) => (φ : Additive (Gamma0 N) →+ K) (Additive.ofMul g))
      ∈ coeffParabolicCocycles (rho N p K) := by
    refine ⟨?_, ?_⟩
    · intro g h
      funext P
      simp only [Pi.add_apply, rho_apply, ofMul_mul, map_add]
    · intro γ hγ
      have h0 : (φ : Additive (Gamma0 N) →+ K) (Additive.ofMul γ) = 0 := (ModularCurve.Period.mem_parabolicHoms_iff.mp φ.2) γ hγ
      have : (fun _ : ProjectiveLine (ZMod p) => (φ : Additive (Gamma0 N) →+ K) (Additive.ofMul γ)) = 0 := by
        funext P; rw [h0]; rfl
      show (fun _ : ProjectiveLine (ZMod p) => (φ : Additive (Gamma0 N) →+ K) (Additive.ofMul γ)) ∈ _
      rw [this]
      exact Submodule.zero_mem _
  refine ⟨⟨_, hmem⟩, rfl, ?_⟩
  apply AddMonoidHom.ext; intro x
  rw [show x = Additive.ofMul x.toMul from rfl, S_mk, pullbackHom_apply]

include hpN in
theorem main :
    ∃ S : HeckeEis.coeffH1par ((HeckeEis.projLineRepSL p K).comp (CongruenceSubgroup.Gamma0 N).subtype) ≃ₗ[K]
        ↥(ModularCurve.Period.parabolicHoms K (CongruenceSubgroup.Gamma0 (N * p)) K),
      (∀ (z : ↥(HeckeEis.coeffParabolicCocycles
              ((HeckeEis.projLineRepSL p K).comp (CongruenceSubgroup.Gamma0 N).subtype)))
          (γ : CongruenceSubgroup.Gamma0 (N * p)),
        ((S (HeckeEis.coeffH1parMk _ z) :
            ↥(ModularCurve.Period.parabolicHoms K (CongruenceSubgroup.Gamma0 (N * p)) K)) :
            Additive (CongruenceSubgroup.Gamma0 (N * p)) →+ K) (Additive.ofMul γ)
          = (z : CongruenceSubgroup.Gamma0 N → ModularCurve.ProjectiveLine (ZMod p) → K) (Ihara.ι₀ N p γ)
              (⟦⟨((0 : ZMod p), (1 : ZMod p)), ModularCurve.isUnimodularRow_one_right (0 : ZMod p)⟩⟧)) ∧
      (∀ (ℓ : ℕ) [NeZero ℓ], Nat.Coprime ℓ (N * p) →
        ∃ T' : HeckeEis.coeffH1par ((HeckeEis.projLineRepSL p K).comp (CongruenceSubgroup.Gamma0 N).subtype) →ₗ[K]
            HeckeEis.coeffH1par ((HeckeEis.projLineRepSL p K).comp (CongruenceSubgroup.Gamma0 N).subtype),
          (∀ z : ↥(HeckeEis.coeffParabolicCocycles
                ((HeckeEis.projLineRepSL p K).comp (CongruenceSubgroup.Gamma0 N).subtype)),
            ∃ w : ↥(HeckeEis.coeffParabolicCocycles
                ((HeckeEis.projLineRepSL p K).comp (CongruenceSubgroup.Gamma0 N).subtype)),
              (w : CongruenceSubgroup.Gamma0 N → ModularCurve.ProjectiveLine (ZMod p) → K)
                  = HeckeEis.coeffHeckeFun N ℓ
                      ((HeckeEis.projLineRepSL p K).comp (CongruenceSubgroup.Gamma0 N).subtype)
                      (HeckeEis.projLineAlphaAdj p K ℓ) z ∧
              T' (HeckeEis.coeffH1parMk _ z) = HeckeEis.coeffH1parMk _ w) ∧
          ∀ x, ((S (T' x) : ↥(ModularCurve.Period.parabolicHoms K (CongruenceSubgroup.Gamma0 (N * p)) K)) :
                  Additive (CongruenceSubgroup.Gamma0 (N * p)) →+ K)
              = HeckeEis.heckeOperatorHom (N * p) ℓ K
                  ((S x : ↥(ModularCurve.Period.parabolicHoms K (CongruenceSubgroup.Gamma0 (N * p)) K)) :
                    Additive (CongruenceSubgroup.Gamma0 (N * p)) →+ K)) ∧
      (∀ φ : ↥(ModularCurve.Period.parabolicHoms K (CongruenceSubgroup.Gamma0 N) K),
        ∃ z : ↥(HeckeEis.coeffParabolicCocycles
              ((HeckeEis.projLineRepSL p K).comp (CongruenceSubgroup.Gamma0 N).subtype)),
          (z : CongruenceSubgroup.Gamma0 N → ModularCurve.ProjectiveLine (ZMod p) → K)
              = (fun g _ => (φ : Additive (CongruenceSubgroup.Gamma0 N) →+ K) (Additive.ofMul g)) ∧
          ((S (HeckeEis.coeffH1parMk _ z) :
              ↥(ModularCurve.Period.parabolicHoms K (CongruenceSubgroup.Gamma0 (N * p)) K)) :
              Additive (CongruenceSubgroup.Gamma0 (N * p)) →+ K)
            = HeckeEis.pullbackHom (Ihara.ι₀ N p) (φ : Additive (CongruenceSubgroup.Gamma0 N) →+ K)) := by
  refine ⟨S N p hpN K, fun z γ => S_mk N p hpN K z γ, ?_, fun φ => constants N p hpN K φ⟩
  intro ℓ _ hℓ
  exact ⟨Tprime N p hpN K ℓ, fun z => Tprime_induced N p hpN K ℓ hℓ z, fun x => by rw [S_Tprime]; rfl⟩

end C2c
end HeckeEis

end

theorem solution
    (N : ℕ) [NeZero N] (p : ℕ) [NeZero p] (hpN : Nat.Coprime p N)
    (K : Type*) [Field K] :
    ∃ S : HeckeEis.coeffH1par ((HeckeEis.projLineRepSL p K).comp (CongruenceSubgroup.Gamma0 N).subtype) ≃ₗ[K]
        ↥(ModularCurve.Period.parabolicHoms K (CongruenceSubgroup.Gamma0 (N * p)) K),

      (∀ (z : ↥(HeckeEis.coeffParabolicCocycles
              ((HeckeEis.projLineRepSL p K).comp (CongruenceSubgroup.Gamma0 N).subtype)))
          (γ : CongruenceSubgroup.Gamma0 (N * p)),
        ((S (HeckeEis.coeffH1parMk _ z) :
            ↥(ModularCurve.Period.parabolicHoms K (CongruenceSubgroup.Gamma0 (N * p)) K)) :
            Additive (CongruenceSubgroup.Gamma0 (N * p)) →+ K) (Additive.ofMul γ)
          = (z : CongruenceSubgroup.Gamma0 N → ModularCurve.ProjectiveLine (ZMod p) → K) (Ihara.ι₀ N p γ)
              (⟦⟨((0 : ZMod p), (1 : ZMod p)), ModularCurve.isUnimodularRow_one_right (0 : ZMod p)⟩⟧)) ∧

      (∀ (ℓ : ℕ) [NeZero ℓ], Nat.Coprime ℓ (N * p) →
        ∃ T' : HeckeEis.coeffH1par ((HeckeEis.projLineRepSL p K).comp (CongruenceSubgroup.Gamma0 N).subtype) →ₗ[K]
            HeckeEis.coeffH1par ((HeckeEis.projLineRepSL p K).comp (CongruenceSubgroup.Gamma0 N).subtype),
          (∀ z : ↥(HeckeEis.coeffParabolicCocycles
                ((HeckeEis.projLineRepSL p K).comp (CongruenceSubgroup.Gamma0 N).subtype)),
            ∃ w : ↥(HeckeEis.coeffParabolicCocycles
                ((HeckeEis.projLineRepSL p K).comp (CongruenceSubgroup.Gamma0 N).subtype)),
              (w : CongruenceSubgroup.Gamma0 N → ModularCurve.ProjectiveLine (ZMod p) → K)
                  = HeckeEis.coeffHeckeFun N ℓ
                      ((HeckeEis.projLineRepSL p K).comp (CongruenceSubgroup.Gamma0 N).subtype)
                      (HeckeEis.projLineAlphaAdj p K ℓ) z ∧
              T' (HeckeEis.coeffH1parMk _ z) = HeckeEis.coeffH1parMk _ w) ∧
          ∀ x, ((S (T' x) : ↥(ModularCurve.Period.parabolicHoms K (CongruenceSubgroup.Gamma0 (N * p)) K)) :
                  Additive (CongruenceSubgroup.Gamma0 (N * p)) →+ K)
              = HeckeEis.heckeOperatorHom (N * p) ℓ K
                  ((S x : ↥(ModularCurve.Period.parabolicHoms K (CongruenceSubgroup.Gamma0 (N * p)) K)) :
                    Additive (CongruenceSubgroup.Gamma0 (N * p)) →+ K)) ∧

      (∀ φ : ↥(ModularCurve.Period.parabolicHoms K (CongruenceSubgroup.Gamma0 N) K),
        ∃ z : ↥(HeckeEis.coeffParabolicCocycles
              ((HeckeEis.projLineRepSL p K).comp (CongruenceSubgroup.Gamma0 N).subtype)),
          (z : CongruenceSubgroup.Gamma0 N → ModularCurve.ProjectiveLine (ZMod p) → K)
              = (fun g _ => (φ : Additive (CongruenceSubgroup.Gamma0 N) →+ K) (Additive.ofMul g)) ∧
          ((S (HeckeEis.coeffH1parMk _ z) :
              ↥(ModularCurve.Period.parabolicHoms K (CongruenceSubgroup.Gamma0 (N * p)) K)) :
              Additive (CongruenceSubgroup.Gamma0 (N * p)) →+ K)
            = HeckeEis.pullbackHom (Ihara.ι₀ N p) (φ : Additive (CongruenceSubgroup.Gamma0 N) →+ K)) :=
  HeckeEis.C2c.main N p hpN K
