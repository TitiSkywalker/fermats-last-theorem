module

public import Mathlib
public import P2M.Sol.S_HopfAlgebra_exists_algEquiv_mvPolynomial_quotient_X_pow_of_isNilpotent
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_HopfAlgebra_exists_algEquiv_mvPolynomial_quotient_span_pow_of_isLocalRing_of_perfectField
attribute [-instance] HopfAlgebra.HopfKerHopf.instHopfAlgebra HopfAlgebra.HopfKerHopf.instCoalgebra HopfAlgebra.HopfKerHopf.instIsCocomm HopfAlgebra.HopfKerHopf.instBialgebra HopfAlgebra.IsHopfTower.refl
attribute [-simp] HopfAlgebra.canAlgHom_tmul HopfAlgebra.canMap_tmul HopfAlgebra.HopfKerHopf.ι₂_comulK HopfAlgebra.HopfKerHopf.ι₃_tmul HopfAlgebra.HopfKerHopf.counitK_apply HopfAlgebra.HopfKerHopf.coe_antipodeK HopfAlgebra.HopfKerHopf.ι₂_tmul HopfAlgebra.HopfKerHopf.coe_antipode HopfAlgebra.HopfKerHopf.hopfKerVal_apply HopfAlgebra.HopfKerHopf.valL_apply HopfAlgebra.HopfKerHopf.ι₂_comul HopfAlgebra.HopfTower.quotientMap_mk HopfAlgebra.IsHopfSubalgebra.ι₂_comulK HopfAlgebra.IsHopfTower.toBialgHom_apply HopfAlgebra.IsHopfTower.reprMap_right HopfAlgebra.IsHopfSubalgebra.counitK_apply HopfAlgebra.IsHopfSubalgebra.coe_antipodeK HopfAlgebra.HopfTower.galoisInv_tmul HopfAlgebra.HopfTower.galoisFwd_tmul HopfAlgebra.mem_augIdeal HopfAlgebra.IsHopfTower.reprMap_index HopfAlgebra.HopfTower.antipodeAlgHom_apply HopfAlgebra.IsHopfTower.reprMap_left HopfAlgebra.IsHopfSubalgebra.ι₂_tmul HopfAlgebra.HopfTower.θ₁_tmul HopfAlgebra.HopfTower.fwdB_apply HopfAlgebra.HopfTower.invQuot_mk HopfAlgebra.HopfTower.translateEquiv_apply HopfAlgebra.HopfTower.θ₂_tmul HopfAlgebra.IsHopfSubalgebra.ι₃_tmul

set_option autoImplicit false
set_option maxHeartbeats 800000
set_option synthInstance.maxHeartbeats 80000

universe u

theorem solution
    (k : Type u) [Field k] [PerfectField k] (p : ℕ) [Fact p.Prime] [CharP k p]
    (B : Type u) [CommRing B] [HopfAlgebra k B] [Module.Finite k B] [IsLocalRing B] :
    ∃ (r : ℕ) (e : Fin r → ℕ), (∀ i, 0 < e i) ∧
      Nonempty (B ≃ₐ[k] (MvPolynomial (Fin r) k ⧸ Ideal.span (Set.range fun i => (MvPolynomial.X i : MvPolynomial (Fin r) k) ^ p ^ e i))) := by
  classical

  have hnil : ∀ x : B, Coalgebra.counit (R := k) x = 0 → IsNilpotent x := by
    intro x hx
    haveI : IsArtinianRing B := IsArtinianRing.of_finite k B
    have hxm : x ∈ IsLocalRing.maximalIdeal B := by
      rw [IsLocalRing.mem_maximalIdeal, mem_nonunits_iff]
      intro hu
      have h1 : IsUnit ((Bialgebra.counitAlgHom k B) x) := hu.map (Bialgebra.counitAlgHom k B)
      have h2 : (Bialgebra.counitAlgHom k B) x = 0 := hx
      rw [h2] at h1
      exact not_isUnit_zero h1
    obtain ⟨n, hn⟩ := IsArtinianRing.isNilpotent_jacobson_bot (R := B)
    refine ⟨n, ?_⟩
    have hj : x ∈ (⊥ : Ideal B).jacobson := by
      rw [IsLocalRing.jacobson_eq_maximalIdeal ⊥ bot_ne_top]; exact hxm
    have : x ^ n ∈ (⊥ : Ideal B).jacobson ^ n := Ideal.pow_mem_pow hj n
    rw [hn] at this
    exact this

  obtain ⟨d, e, ⟨φ⟩⟩ :=
    HopfAlgebra.exists_algEquiv_mvPolynomial_quotient_X_pow_of_isNilpotent k p B hnil
  exact ⟨d, fun i => e i + 1, fun i => Nat.succ_pos (e i), ⟨φ⟩⟩

end S_HopfAlgebra_exists_algEquiv_mvPolynomial_quotient_span_pow_of_isLocalRing_of_perfectField
end P2MW
end

-- merged from Theorems/Thm_HopfAlgebra_exists_algEquiv_mvPolynomial_quotient_span_pow_of_isLocalRing_of_perfectField.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
attribute [-instance] HopfAlgebra.HopfKerHopf.instHopfAlgebra HopfAlgebra.HopfKerHopf.instCoalgebra HopfAlgebra.HopfKerHopf.instIsCocomm HopfAlgebra.HopfKerHopf.instBialgebra HopfAlgebra.IsHopfTower.refl
attribute [-simp] HopfAlgebra.canAlgHom_tmul HopfAlgebra.canMap_tmul HopfAlgebra.HopfKerHopf.ι₂_comulK HopfAlgebra.HopfKerHopf.ι₃_tmul HopfAlgebra.HopfKerHopf.counitK_apply HopfAlgebra.HopfKerHopf.coe_antipodeK HopfAlgebra.HopfKerHopf.ι₂_tmul HopfAlgebra.HopfKerHopf.coe_antipode HopfAlgebra.HopfKerHopf.hopfKerVal_apply HopfAlgebra.HopfKerHopf.valL_apply HopfAlgebra.HopfKerHopf.ι₂_comul HopfAlgebra.HopfTower.quotientMap_mk HopfAlgebra.IsHopfSubalgebra.ι₂_comulK HopfAlgebra.IsHopfTower.toBialgHom_apply HopfAlgebra.IsHopfTower.reprMap_right HopfAlgebra.IsHopfSubalgebra.counitK_apply HopfAlgebra.IsHopfSubalgebra.coe_antipodeK HopfAlgebra.HopfTower.galoisInv_tmul HopfAlgebra.HopfTower.galoisFwd_tmul HopfAlgebra.mem_augIdeal HopfAlgebra.IsHopfTower.reprMap_index HopfAlgebra.HopfTower.antipodeAlgHom_apply HopfAlgebra.IsHopfTower.reprMap_left HopfAlgebra.IsHopfSubalgebra.ι₂_tmul HopfAlgebra.HopfTower.θ₁_tmul HopfAlgebra.HopfTower.fwdB_apply HopfAlgebra.HopfTower.invQuot_mk HopfAlgebra.HopfTower.translateEquiv_apply HopfAlgebra.HopfTower.θ₂_tmul HopfAlgebra.IsHopfSubalgebra.ι₃_tmul

set_option autoImplicit false

universe u

theorem HopfAlgebra.exists_algEquiv_mvPolynomial_quotient_span_pow_of_isLocalRing_of_perfectField
    (k : Type u) [Field k] [PerfectField k] (p : ℕ) [Fact p.Prime] [CharP k p]
    (B : Type u) [CommRing B] [HopfAlgebra k B] [Module.Finite k B] [IsLocalRing B] :
    ∃ (r : ℕ) (e : Fin r → ℕ), (∀ i, 0 < e i) ∧
      Nonempty (B ≃ₐ[k] (MvPolynomial (Fin r) k ⧸ Ideal.span (Set.range fun i => (MvPolynomial.X i : MvPolynomial (Fin r) k) ^ p ^ e i))) := by p2m_exact_reverting @_root_.P2MW.S_HopfAlgebra_exists_algEquiv_mvPolynomial_quotient_span_pow_of_isLocalRing_of_perfectField.solution

end
