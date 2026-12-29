module
public import Definitions.Def_EllipticCurve_TateModule
public import Definitions.Def_GaloisRep_LocalConditions
public import Theorems.Thm_WeierstrassCurve_tateModuleRep_isUnipotentOnInertiaAt
public import Theorems.Thm_WeierstrassCurve_smul_smul_sub_eq_of_mem_inertiaSubgroupIn_of_multiplicativeReduction
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_WeierstrassCurve_tateModuleRep_isUnipotentOnInertiaAt_of_multiplicativeReduction

open WeierstrassCurve WeierstrassCurve.Affine WeierstrassCurve.Affine.Point

theorem solution
    (W : WeierstrassCurve ℤ) (p : ℕ) [Fact p.Prime]
    (hcard : ∀ n : ℕ, Nat.card (Submodule.torsionBy ℤ
      ((W.map (Int.castRingHom ℚ))⁄(AlgebraicClosure ℚ)).Point ((p ^ n : ℕ) : ℤ)) = (p ^ n) ^ 2)
    {q : ℕ} (hq : q.Prime) (hqp : q ≠ p) (hΔ : W.Δ ≠ 0) (hqΔ : (q : ℤ) ∣ W.Δ) (hqc₄ : ¬ (q : ℤ) ∣ W.c₄) :
    ((W.map (Int.castRingHom ℚ)).tateModuleRep p hcard).IsUnipotentOnInertiaAt q :=
  WeierstrassCurve.tateModuleRep_isUnipotentOnInertiaAt (W.map (Int.castRingHom ℚ)) p hcard
    fun A hA σ hσ n P hP =>
      WeierstrassCurve.smul_smul_sub_eq_of_mem_inertiaSubgroupIn_of_multiplicativeReduction W hq hΔ
        hqΔ hqc₄ A hA (n := p ^ n)
        (fun h => hqp ((Nat.prime_dvd_prime_iff_eq hq Fact.out).mp (hq.dvd_of_dvd_pow h))) hσ hσ P
        (by rw [← Nat.cast_smul_eq_nsmul ℤ]; exact (Submodule.mem_torsionBy_iff _ _).mp hP)
