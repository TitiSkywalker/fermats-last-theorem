module

public import Mathlib
public import Theorems.Thm_IntermediateField_exists_frobenius_adjoin_rootsOfUnity_padic
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_PadicAlgCl_exists_algEquiv_apply_eq_pow_of_pow_eq_one

set_option autoImplicit false

theorem solution (p : ℕ) [Fact p.Prime] (N : ℕ) (hN : 0 < N) :
    ∃ φ : (PadicAlgCl p ≃ₐ[ℚ_[p]] PadicAlgCl p), ∀ w : PadicAlgCl p, w ^ (p ^ N - 1) = 1 → φ w = w ^ p := by
  obtain ⟨φ, a, -, hcard, hφ⟩ :=
    IntermediateField.exists_frobenius_adjoin_rootsOfUnity_padic p ⊥ N hN
  obtain ⟨e, f, -, hf, -, hcard', hef⟩ :=
    ExtCitation.LocalLevel.exists_ramification_inertia_Rw p (⊥ : IntermediateField ℚ_[p] (PadicAlgCl p))

  rw [IntermediateField.finrank_bot] at hef
  have hf1 : f = 1 := by
    have hle : f ≤ 1 := Nat.le_of_dvd Nat.one_pos (Dvd.intro_left e hef)
    omega
  rw [hf1, pow_one] at hcard'
  have ha1 : a = 1 := by
    apply Nat.pow_right_injective (Fact.out : p.Prime).two_le
    show p ^ a = p ^ 1
    rw [pow_one, ← hcard, hcard']

  refine ⟨(φ.liftNormal (PadicAlgCl p)).restrictScalars ℚ_[p], fun w hw => ?_⟩
  have hwmem : w ∈ IntermediateField.adjoin (⊥ : IntermediateField ℚ_[p] (PadicAlgCl p))
      {ζ : PadicAlgCl p | ζ ^ (p ^ N - 1) = 1} :=
    IntermediateField.subset_adjoin _ _ hw
  have key := hφ ⟨w, hwmem⟩ hw
  rw [ha1, pow_one] at key
  have h1 : φ.liftNormal (PadicAlgCl p) w =
      ((φ ⟨w, hwmem⟩ : IntermediateField.adjoin (⊥ : IntermediateField ℚ_[p] (PadicAlgCl p))
        {ζ : PadicAlgCl p | ζ ^ (p ^ N - 1) = 1}) : PadicAlgCl p) :=
    AlgEquiv.liftNormal_commutes φ (PadicAlgCl p) ⟨w, hwmem⟩
  show φ.liftNormal (PadicAlgCl p) w = w ^ p
  rw [h1, key]

end S_PadicAlgCl_exists_algEquiv_apply_eq_pow_of_pow_eq_one
end P2MW
end

-- merged from Theorems/Thm_PadicAlgCl_exists_algEquiv_apply_eq_pow_of_pow_eq_one.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
attribute [-instance] ExtCitation.LocalLevel.compactGw ExtCitation.LocalLevel.isInvariant_gal ExtCitation.LocalLevel.algRwOO ExtCitation.LocalLevel.finiteIndex_fixingSubgroup_s17 ExtCitation.LocalLevel.smulCommOO ExtCitation.LocalLevel.continuousSMulDiscrete_gal ExtCitation.LocalLevel.charP_kbar ExtCitation.LocalLevel.algZModKbar ExtCitation.LocalLevel.smulCommRw ExtCitation.LocalLevel.isInvariantOO ExtCitation.LocalLevel.csdRw ExtCitation.LocalLevel.compactSpace_gal ExtCitation.LocalLevel.isInvariantRw ExtCitation.LocalLevel.actOO ExtCitation.LocalLevel.algOO ExtCitation.LocalLevel.finiteIndex_op_s17 ExtCitation.LocalLevel.csdOO ExtCitation.LocalLevel.smulOO ExtCitation.instGroupExtArithLocalGroups ExtCitation.instFintypeExtArithIndex ExtCitation.instGroupPrimeLocalGaloisGroup groupCohomology.finiteDimensional_selmerAdm_of_adm instDecEqAlgebraicClosureRat WeierstrassCurve.Affine.Point.instDistribMulActionAlgEquiv WeierstrassCurve.Affine.Point.instModuleZModTorsionBy WeierstrassCurve.Affine.Point.instSMulTorsionBy WeierstrassCurve.Affine.Point.instDistribMulActionTorsionBy WeierstrassCurve.Affine.Point.instSMulAlgEquiv JacobiSumStickelberger.instModuleZModModP WeierstrassCurve.Affine.Point.instSMulCommClassAlgEquivZModTorsionBy instContinuousSMulOfDiscreteTopologyOfContinuousSMulDiscrete
attribute [-simp] ExtCitation.LocalLevel.coe_smul_OO ExtCitation.pPrime_coe ExtCitation.extArithLoc_inr ExtCitation.extArithLoc_inl groupCohomology.selmerAdm_top groupCohomology.selmerAdm_bot groupCohomology.mem_orthogonal_iff Representation.twist_one groupCohomology.orthogonal_bot FreyPackage.mk.sizeOf_spec FreyPackage.mk.injEq Stickelberger.mem_exponentSet ExtCitation.archimedeanLoc_archimedeanGen complexConjAlgEquiv_apply galRestrictionDatum_apply Ideal.coe_mapNonZero algAutToRingAut_apply JacobiSumStickelberger.mem_nsmulRange JacobiSumStickelberger.ModP.mapEnd_proj JacobiSumStickelberger.clEnd_clProj JacobiSumStickelberger.ModP.proj_apply JacobiSumStickelberger.ModP.mapHom_proj WeierstrassCurve.Affine.Point.galoisRepModuleEnd_apply

set_option autoImplicit false
theorem PadicAlgCl.exists_algEquiv_apply_eq_pow_of_pow_eq_one (p : ℕ) [Fact p.Prime] (N : ℕ) (hN : 0 < N) :
    ∃ φ : (PadicAlgCl p ≃ₐ[ℚ_[p]] PadicAlgCl p), ∀ w : PadicAlgCl p, w ^ (p ^ N - 1) = 1 → φ w = w ^ p := by p2m_exact_reverting @_root_.P2MW.S_PadicAlgCl_exists_algEquiv_apply_eq_pow_of_pow_eq_one.solution

end
