module
public import Definitions.Def_HopfAlgebra_HopfKer
public import Theorems.Thm_HopfAlgebra_exists_isIdempotentElem_mem_hopfKer_mul_eq_of_finitePartIdempotent
public import Theorems.Thm_HopfAlgebra_finiteType_hopfKer_of_finitePartIdempotent
public import Theorems.Thm_HopfAlgebra_faithfullyFlat_hopfKer_of_finitePartIdempotent
public import P2M.Sol.S_Algebra_TensorProduct_exists_eq_one_tmul_of_map_eq_one_tmul_of_mul_one_tmul_eq
public import P2M.Sol.S_BialgHom_exists_comp_eq_comp_of_surjective_of_ker_le
public import P2M.Sol.S_HopfAlgebra_antipode_finitePartIdempotent
public import P2M.Sol.S_HopfAlgebra_exists_hopfAlgebra_bialgHom_surjective_ker_eq_span_one_sub_of_finitePartIdempotent
public import P2M.Sol.S_IsLocalRing_exists_smul_mul_one_sub_eq_of_map_maximalIdeal_eq_top
public import P2M.Sol.S_Module_FaithfullyFlat_of_isLocalized_span
public import P2M.Sol.S_Module_Flat_of_module_fractionRing_of_isReduced_baseChange
public import Theorems.Thm_HopfAlgebra_faithfullyFlat_quotient_span_orbitIdempotent_baseChange_of_finitePartIdempotent
public import Theorems.Thm_HopfAlgebra_mem_hopfKer_iff_one_tmul_mem_hopfKer_baseChange_fractionRing
public import Theorems.Thm_HopfAlgebra_isHopfGalois_of_finitePartIdempotent
public import Theorems.Thm_HopfAlgebra_isHopfGalois_of_isCocomm_of_finiteType_of_surjective
public import Theorems.Thm_HopfAlgebra_isHopfGalois_of_isHopfGalois_baseChange_of_flat
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_HopfAlgebra_isHopfGalois_and_faithfullyFlat_and_finiteType_hopfKer_of_finitePartIdempotent
attribute [-instance] HopfAlgebra.HopfKerHopf.instHopfAlgebra HopfAlgebra.HopfKerHopf.instCoalgebra HopfAlgebra.HopfKerHopf.instIsCocomm HopfAlgebra.HopfKerHopf.instBialgebra
attribute [-simp] HopfAlgebra.HopfKerHopf.ι₂_comulK HopfAlgebra.HopfKerHopf.ι₃_tmul HopfAlgebra.HopfKerHopf.counitK_apply HopfAlgebra.HopfKerHopf.coe_antipodeK HopfAlgebra.HopfKerHopf.ι₂_tmul HopfAlgebra.HopfKerHopf.coe_antipode HopfAlgebra.HopfKerHopf.hopfKerVal_apply HopfAlgebra.HopfKerHopf.valL_apply HopfAlgebra.HopfKerHopf.ι₂_comul

set_option autoImplicit false

theorem solution
    (R : Type) [CommRing R] [IsDomain R] [IsPrincipalIdealRing R] [IsLocalRing R]
    (K : Type) [Field K] [Algebra R K] [IsFractionRing R K] [CharZero K]
    (H : Type) [CommRing H] [HopfAlgebra R H] [Algebra.FiniteType R H] [Module.Flat R H]
    [Coalgebra.IsCocomm R H] [Module.Finite K (TensorProduct R K H)]
    (H' : Type) [CommRing H'] [HopfAlgebra R H'] [Module.Flat R H']
    (qc : H →ₐc[R] H') (hqc : Function.Surjective qc)
    (e : H) (he : IsIdempotentElem e) (hfin : Module.Finite R (Localization.Away e))
    (hgen : Ideal.map (algebraMap R (Localization.Away (1 - e))) (IsLocalRing.maximalIdeal R) = ⊤)
    (e' : H') (he' : IsIdempotentElem e') (hfin' : Module.Finite R (Localization.Away e'))
    (hgen' : Ideal.map (algebraMap R (Localization.Away (1 - e'))) (IsLocalRing.maximalIdeal R) = ⊤)
    (hee' : qc e = e') :
    HopfAlgebra.IsHopfGalois qc ∧
      Module.FaithfullyFlat ↥(HopfAlgebra.hopfKer qc) H ∧
      Algebra.FiniteType R ↥(HopfAlgebra.hopfKer qc) := by
  obtain ⟨f, hf, hfK, hfe, hmin⟩ :=
    HopfAlgebra.exists_isIdempotentElem_mem_hopfKer_mul_eq_of_finitePartIdempotent
      R K H H' qc hqc e he hfin hgen e' he' hfin' hgen' hee'
  exact ⟨HopfAlgebra.isHopfGalois_of_finitePartIdempotent R K H H' qc hqc e he hfin hgen e' he' hfin' hgen' hee' f hf hfK hfe hmin,
    HopfAlgebra.faithfullyFlat_hopfKer_of_finitePartIdempotent R K H H' qc hqc e he hfin hgen e' he' hfin' hgen' hee' f hf hfK hfe hmin,
    HopfAlgebra.finiteType_hopfKer_of_finitePartIdempotent R K H H' qc hqc e he hfin hgen e' he' hfin' hgen' hee' f hf hfK hfe hmin⟩
