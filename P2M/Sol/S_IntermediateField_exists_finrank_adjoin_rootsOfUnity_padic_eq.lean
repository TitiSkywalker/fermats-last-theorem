module

public import Mathlib
public import Definitions.Def_ExtCitation_LocalLevelResidues
public import Theorems.Thm_ExtCitation_LocalLevel_exists_ramification_inertia_Rw
public import Theorems.Thm_IntermediateField_finrank_adjoin_rootsOfUnity_padic_eq_orderOf
public import P2M.Sol.S_orderOf_unitOfCoprime_pow_sub_one
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_IntermediateField_exists_finrank_adjoin_rootsOfUnity_padic_eq

set_option autoImplicit false
set_option maxHeartbeats 1600000
open IntermediateField
open ExtCitation.LocalLevel

set_option synthInstance.maxHeartbeats 1600000 in
theorem solution (q : ℕ) [Fact q.Prime]
    (K : IntermediateField ℚ_[q] (PadicAlgCl q)) [FiniteDimensional ℚ_[q] K] (n : ℕ) (hn : 0 < n) :
    ∃ N : ℕ, 0 < N ∧
      Module.finrank K (IntermediateField.adjoin K {ζ : PadicAlgCl q | ζ ^ (q ^ N - 1) = 1}) = n := by
  classical
  have hq : q.Prime := Fact.out
  obtain ⟨e, f, he, hf, -, hcardκ, -⟩ := ExtCitation.LocalLevel.exists_ramification_inertia_Rw q K
  have hN : 0 < f * n := Nat.mul_pos hf hn
  refine ⟨f * n, hN, ?_⟩
  rw [IntermediateField.finrank_adjoin_rootsOfUnity_padic_eq_orderOf q K (f * n) hN, hcardκ]
  have hQ1 : 1 < q ^ f := Nat.one_lt_pow hf.ne' hq.one_lt
  have hndvd : ¬ q ∣ q ^ (f * n) - 1 := by
    intro h
    have h1 : q ∣ q ^ (f * n) := dvd_pow_self q hN.ne'
    have h2 : 1 < q ^ (f * n) := Nat.one_lt_pow hN.ne' hq.one_lt
    have : q ∣ q ^ (f * n) - (q ^ (f * n) - 1) := Nat.dvd_sub h1 h
    rw [Nat.sub_sub_self h2.le] at this
    exact hq.one_lt.ne' (Nat.dvd_one.1 this)
  have hcop : (q ^ f).Coprime ((q ^ f) ^ n - 1) := by
    rw [← pow_mul]
    exact Nat.Coprime.pow_left f ((Nat.Prime.coprime_iff_not_dvd hq).2 hndvd)
  have hm : q ^ (f * n) - 1 = (q ^ f) ^ n - 1 := by rw [pow_mul]
  suffices H : ∀ M : ℕ, M = (q ^ f) ^ n - 1 → orderOf ((q ^ f : ℕ) : ZMod M) = n from H _ hm
  rintro M rfl
  have key := orderOf_unitOfCoprime_pow_sub_one (q ^ f) n hQ1 hn hcop
  rwa [← orderOf_units, ZMod.coe_unitOfCoprime] at key

end S_IntermediateField_exists_finrank_adjoin_rootsOfUnity_padic_eq
end P2MW
end

-- merged from Theorems/Thm_IntermediateField_exists_finrank_adjoin_rootsOfUnity_padic_eq.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
attribute [-instance] ExtCitation.LocalLevel.compactGw ExtCitation.LocalLevel.isInvariant_gal ExtCitation.LocalLevel.algRwOO ExtCitation.LocalLevel.finiteIndex_fixingSubgroup_s17 ExtCitation.LocalLevel.smulCommOO ExtCitation.LocalLevel.continuousSMulDiscrete_gal ExtCitation.LocalLevel.charP_kbar ExtCitation.LocalLevel.algZModKbar ExtCitation.LocalLevel.smulCommRw ExtCitation.LocalLevel.isInvariantOO ExtCitation.LocalLevel.csdRw ExtCitation.LocalLevel.compactSpace_gal ExtCitation.LocalLevel.isInvariantRw ExtCitation.LocalLevel.actOO ExtCitation.LocalLevel.algOO ExtCitation.LocalLevel.finiteIndex_op_s17 ExtCitation.LocalLevel.csdOO ExtCitation.LocalLevel.smulOO ExtCitation.instGroupExtArithLocalGroups ExtCitation.instFintypeExtArithIndex ExtCitation.instGroupPrimeLocalGaloisGroup groupCohomology.finiteDimensional_selmerAdm_of_adm instDecEqAlgebraicClosureRat WeierstrassCurve.Affine.Point.instDistribMulActionAlgEquiv WeierstrassCurve.Affine.Point.instModuleZModTorsionBy WeierstrassCurve.Affine.Point.instSMulTorsionBy WeierstrassCurve.Affine.Point.instDistribMulActionTorsionBy WeierstrassCurve.Affine.Point.instSMulAlgEquiv JacobiSumStickelberger.instModuleZModModP WeierstrassCurve.Affine.Point.instSMulCommClassAlgEquivZModTorsionBy instContinuousSMulOfDiscreteTopologyOfContinuousSMulDiscrete
attribute [-simp] ExtCitation.LocalLevel.coe_smul_OO ExtCitation.pPrime_coe ExtCitation.extArithLoc_inr ExtCitation.extArithLoc_inl groupCohomology.selmerAdm_top groupCohomology.selmerAdm_bot groupCohomology.mem_orthogonal_iff Representation.twist_one groupCohomology.orthogonal_bot FreyPackage.mk.sizeOf_spec FreyPackage.mk.injEq Stickelberger.mem_exponentSet ExtCitation.archimedeanLoc_archimedeanGen complexConjAlgEquiv_apply galRestrictionDatum_apply Ideal.coe_mapNonZero algAutToRingAut_apply JacobiSumStickelberger.mem_nsmulRange JacobiSumStickelberger.ModP.mapEnd_proj JacobiSumStickelberger.clEnd_clProj JacobiSumStickelberger.ModP.proj_apply JacobiSumStickelberger.ModP.mapHom_proj WeierstrassCurve.Affine.Point.galoisRepModuleEnd_apply

set_option autoImplicit false
open IntermediateField
theorem IntermediateField.exists_finrank_adjoin_rootsOfUnity_padic_eq (q : ℕ) [Fact q.Prime]
    (K : IntermediateField ℚ_[q] (PadicAlgCl q)) [FiniteDimensional ℚ_[q] K] (n : ℕ) (hn : 0 < n) :
    ∃ N : ℕ, 0 < N ∧
      Module.finrank K (IntermediateField.adjoin K {ζ : PadicAlgCl q | ζ ^ (q ^ N - 1) = 1}) = n := by p2m_exact_reverting @_root_.P2MW.S_IntermediateField_exists_finrank_adjoin_rootsOfUnity_padic_eq.solution

end
