module
public import Mathlib
public import Definitions.Def_Gamma0HeckeOperatorHom
public import Definitions.Def_ModularCurve_PeriodMap
public import Definitions.Def_Gamma0CoeffCohomology
public import Definitions.Def_ProjectiveLineMatrixAction
public import Definitions.Def_IharaIota
public import Theorems.Thm_Int_exists_modEq_and_modEq_and_isCoprime
public import Theorems.Thm_Function_exists_eq_apply_sub_of_sum_range_minimalPeriod_eq_zero
public import Theorems.Thm_HeckeEis_sum_repr_sub_coeffHeckeFun_mem_coeffCoboundaries
public import Theorems.Thm_HeckeEis_exists_iota0_inv_mul_mem_heckeUpper
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_HeckeEis_coeffHeckeFun_projLineAlphaAdj_apply_iota0_infty_eq_heckeOperatorHom

set_option autoImplicit false

open scoped MatrixGroups

noncomputable section

set_option autoImplicit false

namespace HeckeEis
p2m_export "HeckeEis" "heckeConjMat heckeConjMat_apply_zero_zero heckeConjMat_apply_zero_one heckeConjMat_apply_one_zero heckeConjMat_apply_one_one heckeUpper mem_heckeUpper coe_heckeConjSL heckeConj coe_heckeConj transferAux coe_transferAux coresHom coresHom_apply pullbackHom_apply heckeOperatorHom coeffCocycles coeffCoboundaryMap_apply coeffCoboundaries IsParabolicCocycle coeffHeckeFun redMat projLineAct projLineAct_of_isUnit isUnit_det_redMat_coe projLineAct_one projLineAct_mul projLineAct_coe_mul projLineRepSL projLineAlphaAdj projLineAlphaAdj_apply sum_repr_sub_coeffHeckeFun_mem_coeffCoboundaries exists_iota0_inv_mul_mem_heckeUpper"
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
    simp only [ProjectiveLine.vecMulRow_fst, zero_mul, one_mul] at h1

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
p2m_export "HeckeEis" "heckeConjMat heckeConjMat_apply_zero_zero heckeConjMat_apply_zero_one heckeConjMat_apply_one_zero heckeConjMat_apply_one_one heckeUpper mem_heckeUpper coe_heckeConjSL heckeConj coe_heckeConj transferAux coe_transferAux coresHom coresHom_apply pullbackHom_apply heckeOperatorHom coeffCocycles coeffCoboundaryMap_apply coeffCoboundaries IsParabolicCocycle coeffHeckeFun redMat projLineAct projLineAct_of_isUnit isUnit_det_redMat_coe projLineAct_one projLineAct_mul projLineAct_coe_mul projLineRepSL projLineAlphaAdj projLineAlphaAdj_apply sum_repr_sub_coeffHeckeFun_mem_coeffCoboundaries exists_iota0_inv_mul_mem_heckeUpper"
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
p2m_export "HeckeEis" "heckeConjMat heckeConjMat_apply_zero_zero heckeConjMat_apply_zero_one heckeConjMat_apply_one_zero heckeConjMat_apply_one_one heckeUpper mem_heckeUpper coe_heckeConjSL heckeConj coe_heckeConj transferAux coe_transferAux coresHom coresHom_apply pullbackHom_apply heckeOperatorHom coeffCocycles coeffCoboundaryMap_apply coeffCoboundaries IsParabolicCocycle coeffHeckeFun redMat projLineAct projLineAct_of_isUnit isUnit_det_redMat_coe projLineAct_one projLineAct_mul projLineAct_coe_mul projLineRepSL projLineAlphaAdj projLineAlphaAdj_apply sum_repr_sub_coeffHeckeFun_mem_coeffCoboundaries exists_iota0_inv_mul_mem_heckeUpper"
p2m_open "HeckeEis"
section Repr

variable {G : Type*} [Group G] (H : Subgroup G)
variable {A : Type*} [AddCommGroup A]
variable {I : Type*}

def transferAuxRepr (e : I ≃ G ⧸ H) (ρ : I → G) (hρ : ∀ i, ((ρ i : G) : G ⧸ H) = e i)
    (g : G) (i : I) : H :=
  ⟨(ρ (e.symm (g • e i)))⁻¹ * (g * ρ i), by
    refine QuotientGroup.eq.mp ?_
    have h1 : ((ρ (e.symm (g • e i)) : G) : G ⧸ H) = g • e i := by
      rw [hρ, e.apply_symm_apply]
    have h2 : ((g * ρ i : G) : G ⧸ H) = g • e i := by
      rw [show ((g * ρ i : G) : G ⧸ H) = g • ((ρ i : G) : G ⧸ H) from rfl, hρ]
    exact h1.trans h2.symm⟩

@[scoped simp]
theorem coe_transferAuxRepr (e : I ≃ G ⧸ H) (ρ : I → G)
    (hρ : ∀ i, ((ρ i : G) : G ⧸ H) = e i) (g : G) (i : I) :
    (transferAuxRepr H e ρ hρ g i : G) = (ρ (e.symm (g • e i)))⁻¹ * (g * ρ i) :=
  rfl

noncomputable def reprDefect (e : I ≃ G ⧸ H) (ρ : I → G)
    (hρ : ∀ i, ((ρ i : G) : G ⧸ H) = e i) (i : I) : H :=
  ⟨(e i).out⁻¹ * ρ i, QuotientGroup.eq.mp ((QuotientGroup.out_eq' (e i)).trans (hρ i).symm)⟩

@[scoped simp]
theorem coe_reprDefect (e : I ≃ G ⧸ H) (ρ : I → G)
    (hρ : ∀ i, ((ρ i : G) : G ⧸ H) = e i) (i : I) :
    (reprDefect H e ρ hρ i : G) = (e i).out⁻¹ * ρ i :=
  rfl

theorem transferAuxRepr_eq (e : I ≃ G ⧸ H) (ρ : I → G)
    (hρ : ∀ i, ((ρ i : G) : G ⧸ H) = e i) (g : G) (i : I) :
    transferAuxRepr H e ρ hρ g i =
      (reprDefect H e ρ hρ (e.symm (g • e i)))⁻¹ *
        (transferAux H g (e i) * reprDefect H e ρ hρ i) := by
  refine Subtype.ext ?_
  push_cast [coe_transferAuxRepr, coe_transferAux, coe_reprDefect]
  rw [e.apply_symm_apply]
  group

variable [H.FiniteIndex]

theorem coresHom_apply_repr [Fintype I] (e : I ≃ G ⧸ H) (ρ : I → G)
    (hρ : ∀ i, ((ρ i : G) : G ⧸ H) = e i) (φ : Additive H →+ A) (g : G) :
    coresHom H φ (Additive.ofMul g) =
      ∑ i : I, φ (Additive.ofMul (transferAuxRepr H e ρ hρ g i)) := by
  letI := H.fintypeQuotientOfFiniteIndex
  have hperm : Function.Bijective (fun i : I => e.symm (g • e i)) :=
    (e.symm.bijective.comp (MulAction.bijective g)).comp e.bijective
  have hsum : ∑ i : I, φ (Additive.ofMul (reprDefect H e ρ hρ (e.symm (g • e i)))) =
      ∑ i : I, φ (Additive.ofMul (reprDefect H e ρ hρ i)) :=
    Fintype.sum_bijective _ hperm _ _ fun i => rfl
  calc coresHom H φ (Additive.ofMul g)
      = ∑ q : G ⧸ H, φ (Additive.ofMul (transferAux H g q)) := coresHom_apply H φ g
    _ = ∑ i : I, φ (Additive.ofMul (transferAux H g (e i))) :=
        (Fintype.sum_equiv e _ _ fun i => rfl).symm
    _ = ∑ i : I, φ (Additive.ofMul (transferAuxRepr H e ρ hρ g i)) := by
        simp_rw [transferAuxRepr_eq H e ρ hρ g, ofMul_mul, ofMul_inv, map_add, map_neg]
        rw [Finset.sum_add_distrib, Finset.sum_add_distrib, Finset.sum_neg_distrib, hsum]
        abel

end Repr

namespace Sh3
open CongruenceSubgroup Matrix ModularCurve Sh1t Sh1
open scoped MatrixGroups

variable (N p : ℕ) [NeZero p] (hpN : Nat.Coprime p N) (K : Type*) [CommRing K] (ℓ : ℕ) [NeZero ℓ]

theorem projLineAct_alphaAdj_infty : projLineAct p !![(ℓ : ℤ), 0; 0, 1] (infty p) = infty p := by
  classical
  unfold projLineAct
  split_ifs with h
  · rw [infty, ProjectiveLine.vecMul_mk]
    apply Quotient.sound
    refine ⟨1, ?_, ?_⟩
    · simp [redMat]
    · simp [redMat]
  · rfl

theorem alphaAdj_mul_heckeConjMat (g : Matrix (Fin 2) (Fin 2) ℤ) (hg : (ℓ : ℤ) ∣ g 0 1) :
    !![(ℓ : ℤ), 0; 0, 1] * heckeConjMat ℓ g = g * !![(ℓ : ℤ), 0; 0, 1] := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [Matrix.mul_apply, Fin.sum_univ_two, heckeConjMat_apply_zero_zero, heckeConjMat_apply_zero_one,
      heckeConjMat_apply_one_zero, Int.mul_ediv_cancel' hg, mul_comm]

include hpN in

theorem compat (hℓp : Nat.Coprime ℓ p) (u : ↥(heckeUpper N ℓ)) :
    projLineAlphaAdj p K ℓ ∘ₗ (rho N p K) (heckeConj N ℓ u) = (rho N p K) (u : Gamma0 N) ∘ₗ projLineAlphaAdj p K ℓ := by
  apply LinearMap.ext
  intro f
  funext P
  simp only [LinearMap.comp_apply, projLineAlphaAdj_apply]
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

variable (h : Gamma0 N ⧸ heckeUpper N ℓ → Gamma0 (N * p))
  (hh : ∀ q, (Ihara.ι₀ N p (h q))⁻¹ * q.out ∈ heckeUpper N ℓ)

include hh in
theorem mk_iota0_h (q : Gamma0 N ⧸ heckeUpper N ℓ) : ((Ihara.ι₀ N p (h q) : Gamma0 N) : Gamma0 N ⧸ heckeUpper N ℓ) = q := (QuotientGroup.eq.mpr (hh q)).trans (QuotientGroup.out_eq' q)

def tOf (g : Gamma0 N) (q : Gamma0 N ⧸ heckeUpper N ℓ) : ↥(heckeUpper N ℓ) :=
  ⟨(Ihara.ι₀ N p (h (g • q)))⁻¹ * (g * Ihara.ι₀ N p (h q)), by
    refine QuotientGroup.eq.mp ?_
    rw [mk_iota0_h N p ℓ h hh]
    show g • q = g • ((Ihara.ι₀ N p (h q) : Gamma0 N) : Gamma0 N ⧸ heckeUpper N ℓ)
    rw [mk_iota0_h N p ℓ h hh]⟩

theorem coe_tOf (g : Gamma0 N) (q : Gamma0 N ⧸ heckeUpper N ℓ) :
    (tOf N p ℓ h hh g q : Gamma0 N) = (Ihara.ι₀ N p (h (g • q)))⁻¹ * (g * Ihara.ι₀ N p (h q)) := rfl

def kOf (γ : Gamma0 (N * p)) (q : Gamma0 N ⧸ heckeUpper N ℓ) : ↥(heckeUpper (N * p) ℓ) :=
  ⟨(h ((Ihara.ι₀ N p γ) • q))⁻¹ * (γ * h q), by
    rw [mem_heckeUpper, ← Ihara.coe_iota0 N p, ← mem_heckeUpper]
    have := (tOf N p ℓ h hh (Ihara.ι₀ N p γ) q).2
    rw [coe_tOf] at this
    simpa [map_mul, map_inv] using this⟩

theorem iota0_kOf (γ : Gamma0 (N * p)) (q : Gamma0 N ⧸ heckeUpper N ℓ) :
    Ihara.ι₀ N p (kOf N p ℓ h hh γ q : Gamma0 (N * p)) = (tOf N p ℓ h hh (Ihara.ι₀ N p γ) q : Gamma0 N) := by
  rw [coe_tOf]
  show Ihara.ι₀ N p ((h ((Ihara.ι₀ N p γ) • q))⁻¹ * (γ * h q)) = _
  rw [map_mul, map_mul, map_inv]

theorem heckeConj_tOf (γ : Gamma0 (N * p)) (q : Gamma0 N ⧸ heckeUpper N ℓ) :
    heckeConj N ℓ (tOf N p ℓ h hh (Ihara.ι₀ N p γ) q) = Ihara.ι₀ N p (heckeConj (N * p) ℓ (kOf N p ℓ h hh γ q)) := by
  apply Subtype.ext
  apply Subtype.ext
  rw [coe_heckeConj, coe_heckeConjSL, Ihara.coe_iota0, coe_heckeConj, coe_heckeConjSL, ← iota0_kOf, Ihara.coe_iota0]

include hh in
theorem e_bijective : Function.Bijective
    (fun q : Gamma0 N ⧸ heckeUpper N ℓ => ((h q : Gamma0 (N * p)) : Gamma0 (N * p) ⧸ heckeUpper (N * p) ℓ)) := by
  constructor
  · intro q₁ q₂ e
    have hmem : (h q₁)⁻¹ * h q₂ ∈ heckeUpper (N * p) ℓ := QuotientGroup.eq.mp e
    rw [mem_heckeUpper, ← Ihara.coe_iota0 N p, ← mem_heckeUpper, map_mul, map_inv] at hmem
    have := QuotientGroup.eq.mpr hmem
    rwa [mk_iota0_h N p ℓ h hh, mk_iota0_h N p ℓ h hh] at this
  · intro r
    refine ⟨((Ihara.ι₀ N p r.out : Gamma0 N) : Gamma0 N ⧸ heckeUpper N ℓ), ?_⟩
    simp only
    rw [← QuotientGroup.out_eq' r]
    apply QuotientGroup.eq.mpr
    rw [mem_heckeUpper, ← Ihara.coe_iota0 N p, ← mem_heckeUpper, map_mul, map_inv, QuotientGroup.out_eq']
    apply QuotientGroup.eq.mp
    rw [mk_iota0_h N p ℓ h hh]

include hpN hh in
theorem main (hℓ : Nat.Coprime ℓ (N * p))
    {z : Gamma0 N → ProjectiveLine (ZMod p) → K} (hz : z ∈ coeffCocycles (rho N p K))
    (φ : Additive (Gamma0 (N * p)) →+ K) (hφ : ∀ γ, φ (Additive.ofMul γ) = z (Ihara.ι₀ N p γ) (infty p))
    (γ : Gamma0 (N * p)) :
    coeffHeckeFun N ℓ (rho N p K) (projLineAlphaAdj p K ℓ) z (Ihara.ι₀ N p γ) (infty p)
      = heckeOperatorHom (N * p) ℓ K φ (Additive.ofMul γ) := by
  letI := (heckeUpper N ℓ).fintypeQuotientOfFiniteIndex
  have hℓp : Nat.Coprime ℓ p := Nat.Coprime.coprime_dvd_right (dvd_mul_left p N) hℓ
  have ha := compat N p hpN K ℓ hℓp

  set s : Gamma0 N ⧸ heckeUpper N ℓ → Gamma0 N := fun q => Ihara.ι₀ N p (h q) with hs_def
  have hs : ∀ q, (s q : Gamma0 N ⧸ heckeUpper N ℓ) = q := mk_iota0_h N p ℓ h hh
  have hst : ∀ g q, s (g • q) * (tOf N p ℓ h hh g q : Gamma0 N) = g * s q := by
    intro g q; rw [coe_tOf, mul_inv_cancel_left]
  obtain ⟨F, hF⟩ := sum_repr_sub_coeffHeckeFun_mem_coeffCoboundaries N ℓ (rho N p K) (projLineAlphaAdj p K ℓ) ha
    s (tOf N p ℓ h hh) hs hst hz
  have hval := congrFun (congrFun hF (Ihara.ι₀ N p γ)) (infty p)
  simp only [coeffCoboundaryMap_apply, Pi.sub_apply, rho_apply, act_iota0_infty N p hpN, sub_self] at hval

  rw [eq_comm, sub_eq_zero] at hval
  rw [← hval]

  rw [Finset.sum_apply]
  have hterm : ∀ q : Gamma0 N ⧸ heckeUpper N ℓ,
      ((rho N p K) (s (Ihara.ι₀ N p γ • q))) (projLineAlphaAdj p K ℓ (z (heckeConj N ℓ (tOf N p ℓ h hh (Ihara.ι₀ N p γ) q)))) (infty p)
        = φ (Additive.ofMul (heckeConj (N * p) ℓ (kOf N p ℓ h hh γ q))) := by
    intro q
    rw [rho_apply, projLineAlphaAdj_apply, hs_def]
    simp only
    rw [act_iota0_infty N p hpN, projLineAct_alphaAdj_infty, heckeConj_tOf, hφ]
  rw [Finset.sum_congr rfl fun q _ => hterm q]

  rw [heckeOperatorHom, AddMonoidHom.comp_apply,
    coresHom_apply_repr (heckeUpper (N * p) ℓ) (Equiv.ofBijective _ (e_bijective N p ℓ h hh)) h (fun q => rfl)]
  refine Finset.sum_congr rfl fun q _ => ?_
  rw [pullbackHom_apply]
  congr 3
  apply Subtype.ext
  rw [coe_transferAuxRepr]
  show ((h ((Ihara.ι₀ N p γ) • q))⁻¹ * (γ * h q) : Gamma0 (N * p)) = _
  congr 3

  apply (Equiv.ofBijective _ (e_bijective N p ℓ h hh)).injective
  rw [Equiv.apply_symm_apply]
  show ((h ((Ihara.ι₀ N p γ) • q) : Gamma0 (N * p)) : Gamma0 (N * p) ⧸ heckeUpper (N * p) ℓ)
    = ((γ * h q : Gamma0 (N * p)) : Gamma0 (N * p) ⧸ heckeUpper (N * p) ℓ)
  exact QuotientGroup.eq.mpr (kOf N p ℓ h hh γ q).2

end Sh3
end HeckeEis
p2m_reactivate "P2MW.S_HeckeEis_coeffHeckeFun_projLineAlphaAdj_apply_iota0_infty_eq_heckeOperatorHom.HeckeEis"

end
p2m_reactivate "P2MW.S_HeckeEis_coeffHeckeFun_projLineAlphaAdj_apply_iota0_infty_eq_heckeOperatorHom.HeckeEis"

theorem solution (N p : ℕ) [NeZero p]
    (hpN : Nat.Coprime p N) (K : Type*) [CommRing K] (ℓ : ℕ) [NeZero ℓ] (hℓ : Nat.Coprime ℓ (N * p))
    {z : CongruenceSubgroup.Gamma0 N → ModularCurve.ProjectiveLine (ZMod p) → K}
    (hz : z ∈ HeckeEis.coeffCocycles ((HeckeEis.projLineRepSL p K).comp (CongruenceSubgroup.Gamma0 N).subtype))
    (φ : Additive (CongruenceSubgroup.Gamma0 (N * p)) →+ K)
    (hφ : ∀ γ : CongruenceSubgroup.Gamma0 (N * p),
      φ (Additive.ofMul γ) = z (Ihara.ι₀ N p γ) (⟦⟨((0 : ZMod p), (1 : ZMod p)), ModularCurve.isUnimodularRow_one_right (0 : ZMod p)⟩⟧ : ModularCurve.ProjectiveLine (ZMod p)))
    (γ : CongruenceSubgroup.Gamma0 (N * p)) :
    HeckeEis.coeffHeckeFun N ℓ ((HeckeEis.projLineRepSL p K).comp (CongruenceSubgroup.Gamma0 N).subtype) (HeckeEis.projLineAlphaAdj p K ℓ) z (Ihara.ι₀ N p γ) (⟦⟨((0 : ZMod p), (1 : ZMod p)), ModularCurve.isUnimodularRow_one_right (0 : ZMod p)⟩⟧ : ModularCurve.ProjectiveLine (ZMod p))
      = HeckeEis.heckeOperatorHom (N * p) ℓ K φ (Additive.ofMul γ) := by
  classical
  choose h hh using fun q : CongruenceSubgroup.Gamma0 N ⧸ HeckeEis.heckeUpper N ℓ =>
    HeckeEis.exists_iota0_inv_mul_mem_heckeUpper N p ℓ hℓ q.out
  exact HeckeEis.Sh3.main N p hpN K ℓ h hh hℓ hz φ hφ γ
