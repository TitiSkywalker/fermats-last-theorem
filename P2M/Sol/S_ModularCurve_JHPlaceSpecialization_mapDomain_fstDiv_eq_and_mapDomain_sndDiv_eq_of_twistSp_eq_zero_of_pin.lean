module
public import Mathlib
public import Definitions.Def_ModularCurve_JHNeronObjectAtP
public import Definitions.Def_ModularCurve_JHPlaceSpecialization
public import Definitions.Def_AlgebraicCurve_SemistableCharts
public import Definitions.Def_ModularCurve_JHNodeDepth
public import Definitions.Def_ModularCurve_JHNodeDepthInf
public import Definitions.Def_ModularCurve_JHTwistType
public import Definitions.Def_ModularCurve_JHTwistedDatum
public import Theorems.Thm_ModularCurve_JHPlaceSpecialization_exists_endOrder_ineq_and_coupledScalings_hasValue_of_isTwistOf_of_twistSp_eq_zero_of_annulus
public import Theorems.Thm_AlgebraicCurve_exists_eq_algebraMap_of_hasValue_pair_of_generalPosition
public import Theorems.Thm_AlgebraicCurve_carrier_hypotheses_of_endSlopes_of_nodePairs
public import Theorems.Thm_ModularCurve_JHPlaceSpecialization_ProlongationDatum_oneSidedDivisorLaw_and_oneSidedCuspLaw_of_isModel_of_unit
public import Theorems.Thm_ModularCurve_qExpFrobeniusPlaceModL_ofAlgAut_diamondActionModL_smul
public import Theorems.Thm_ModularCurve_image_qExpFrobeniusPlaceModL_ssPlacesQExp_eq
public import Theorems.Thm_ModularCurve_nonempty_ssPlacesQExp
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_ModularCurve_JHPlaceSpecialization_mapDomain_fstDiv_eq_and_mapDomain_sndDiv_eq_of_twistSp_eq_zero_of_pin
attribute [-instance] AlgebraicCurve.Place.instIsPrimeCenter AlgebraicCurve.Place.instIsFractionRingIntegralClosureAt AlgebraicCurve.Place.instIsTorsionFreeSubtypeMemValuationSubringToValuationSubringIntegralClosureAt AlgebraicCurve.Place.instIsDedekindDomainIntegralClosureAt AlgebraicCurve.Place.instFiniteSubtypeMemValuationSubringToValuationSubringIntegralClosureAt AlgebraicCurve.RationalFunctionField.instNontrivialSubtypeUnitsWithZeroMultiplicativeIntMemSubgroupValueGroupRatFuncValuationInftyValuation_definitions ModularCurve.PhiGen.instNeZeroPhiGenCosetA WeierstrassCurve.instIsEllipticBaseChange WeierstrassCurve.Univ.Affine.instAddGroupPointFieldBaseChangeMvPolynomialCoeffIntCurve WeierstrassCurve.Univ.instIsEllipticFieldPointedCurve WeierstrassCurve.Univ.instCommRingPoly
attribute [-simp] ModularCurve.baseAut_x1ArithFrobC_apply ModularCurve.coe_qExpCoeffRingAut_apply ModularCurve.qExpCoeffSemilinearAutHom_apply ModularCurve.baseAut_x1x0ArithFrobC_apply ModularCurve.baseAut_qExpArithFrobC_apply ModularCurve.baseAut_qExpCoeffSemilinearAut ModularCurve.toRingAut_qExpCoeffSemilinearAut AlgebraicCurve.Place.placeOfPrime_toValuationSubring AlgebraicCurve.Place.mem_fiberOver AlgebraicCurve.Place.fiberEquiv_symm_apply AlgebraicCurve.Place.fiberEquiv_apply AlgebraicCurve.Place.centerHeightOneSpectrum_asIdeal AlgebraicCurve.RationalFunctionField.placeInfty_toValuationSubring AlgebraicCurve.RationalFunctionField.placeEquivOption_placeInfty AlgebraicCurve.RationalFunctionField.placeEquivOption_symm_some AlgebraicCurve.RationalFunctionField.placeEquivOption_placeOfPoint AlgebraicCurve.RationalFunctionField.placeEquivOption_symm_none CohCarrier.frickeH1L_apply CohCarrier.frickeMat_apply_10 CohCarrier.frickeEquiv_symm_apply CohCarrier.frickeMat_apply_01 CohCarrier.coe_frickeHom CohCarrier.frickeMat_apply_00 CohCarrier.frickeMat_apply_11 CohCarrier.frickeEquiv_apply CohCarrier.frickeH1_apply ModularCurve.evalAtJqN_X ModularCurve.qTwistFun_coeff ModularCurve.swapBivar_C_X ModularCurve.PhiGen.cosetA_succ ModularCurve.qTwist_coeff ModularCurve.PhiGen.cosetB_zero ModularCurve.PhiGen.cosetA_zero ModularCurve.qTwist_single ModularCurve.swapBivar_X ModularCurve.aeval_toRingHom_X ModularCurve.PhiGen.cosetB_succ compl₂EDSAux_neg_two compl₂EDSAux_zero WeierstrassCurve.ωe_zero
attribute [-simp] WeierstrassCurve.Univ.pointedCurve_a₁ WeierstrassCurve.Univ.polyToField_polynomial WeierstrassCurve.Coeff.A₁.sizeOf_spec compl₂EDS_zero compl₂EDS_one WeierstrassCurve.Univ.Affine.smulY_zero Param.C.sizeOf_spec EllSequence.redInvarDenom_zero compl₂EDSAux_two compl₂EDSAux_neg_one compl₂EDSAux_one WeierstrassCurve.Coeff.A₆.sizeOf_spec WeierstrassCurve.ψc_neg WeierstrassCurve.Univ.Affine.smulY_one WeierstrassCurve.Univ.Affine.smulX_one WeierstrassCurve.Coeff.A₂.sizeOf_spec WeierstrassCurve.Univ.pointedCurve_a₄ compl₂EDS_neg WeierstrassCurve.Univ.pointedCurve_a₃ EllSequence.redInvarDenom_two WeierstrassCurve.Univ.pointedCurve_a₆ Param.D.sizeOf_spec WeierstrassCurve.ωe_one WeierstrassCurve.Univ.Affine.smulX_zero WeierstrassCurve.Coeff.A₃.sizeOf_spec EllSequence.redInvarDenom_one WeierstrassCurve.Coeff.A₄.sizeOf_spec WeierstrassCurve.Univ.pointedCurve_a₂ Param.B.sizeOf_spec compl₂EDS_two

set_option autoImplicit false

p2m_open "AlgebraicCurve P2MW.S_ModularCurve_JHPlaceSpecialization_mapDomain_fstDiv_eq_and_mapDomain_sndDiv_eq_of_twistSp_eq_zero_of_pin.AlgebraicCurve IsLocalRing ModularCurve ModularCurve.JHNeronObjectAtP"
open scoped MatrixGroups

namespace SndPin

variable {p M : ℕ} [Fact p.Prime] [NeZero M] {H : Subgroup (ZMod M)ˣ} {hpM : p ∣ M}
  {A : ValuationSubring (AlgebraicClosure ℚ)}
  [CharP (ResidueField ↥A) p] [IsAlgClosed (ResidueField ↥A)] [NeZero (M / p)]

open Classical in
set_option maxHeartbeats 3200000 in
theorem residue_bounds_offNodes
    (Psp : JHPlaceSpecialization p M H hpM A) {θ : ↥(xHFunctionFieldBar M H) ≃ₐ[AlgebraicClosure ℚ] ↥(xHFunctionFieldBar M H)} (Rpd : JHPlaceSpecialization.ProlongationDatum Psp θ)
    (α β : ↥(xHFunctionFieldBar (M / p) (infSubgroup p M H hpM)) →ₐ[AlgebraicClosure ℚ] ↥(xHFunctionFieldBar M H)) (hα : α.IsIntegral) (hβ : β.IsIntegral)
    (δ : Place (ResidueField ↥A) (JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A)) → Place (ResidueField ↥A) (JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A)))
    (SS : Finset (Place (ResidueField ↥A) (JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A)) × Place (ResidueField ↥A) (JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A))))

    (hFixφ : ∀ v, JHPlaceSpecialization.Fixed (p := p) (M := M) (H := H) (hpM := hpM) (A := A) δ (qExpFrobeniusPlaceModL (ResidueField ↥A) (JHNeronObjectAtP.ΓN p M H hpM) p v) ↔ JHPlaceSpecialization.Fixed (p := p) (M := M) (H := H) (hpM := hpM) (A := A) δ v)
    (hFixδ : ∀ v, JHPlaceSpecialization.Fixed (p := p) (M := M) (H := H) (hpM := hpM) (A := A) δ (δ v) ↔ JHPlaceSpecialization.Fixed (p := p) (M := M) (H := H) (hpM := hpM) (A := A) δ v)

    (hSSfix : ∀ s ∈ SS, JHPlaceSpecialization.Fixed (p := p) (M := M) (H := H) (hpM := hpM) (A := A) δ s.1 ∧ JHPlaceSpecialization.Fixed (p := p) (M := M) (H := H) (hpM := hpM) (A := A) δ s.2)

    (hOS₁ : ∀ (f : ↥(xHFunctionFieldBar M H)) (h₁ : f ∈ Rpd.R₁.integers), Rpd.R₁.residue ⟨f, h₁⟩ ≠ 0 →
      ∀ D : Divisor (AlgebraicClosure ℚ) ↥(xHFunctionFieldBar M H), (∀ W, D W = W.ord f) → ∀ v : Place (ResidueField ↥A) (JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A)), ¬ JHPlaceSpecialization.Fixed (p := p) (M := M) (H := H) (hpM := hpM) (A := A) δ v →
        Finsupp.mapDomain (Psp.reduceFst α hα) (Psp.fstDiv α β hα hβ δ D) v = v.ord (Rpd.R₁.residue ⟨f, h₁⟩ : JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A)))
    (hOS₂ : ∀ (f : ↥(xHFunctionFieldBar M H)) (h₂ : f ∈ Rpd.R₂.integers), Rpd.R₂.residue ⟨f, h₂⟩ ≠ 0 →
      ∀ D : Divisor (AlgebraicClosure ℚ) ↥(xHFunctionFieldBar M H), (∀ W, D W = W.ord f) → ∀ v : Place (ResidueField ↥A) (JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A)), ¬ JHPlaceSpecialization.Fixed (p := p) (M := M) (H := H) (hpM := hpM) (A := A) δ v →
        Finsupp.mapDomain (Psp.reduceSnd β hβ δ) (Psp.sndDiv α β hα hβ δ D) v = v.ord (Rpd.R₂.residue ⟨f, h₂⟩ : JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A)))

    (hCL₁ : ∀ (f : ↥(xHFunctionFieldBar M H)) (h₁ : f ∈ Rpd.R₁.integers), Rpd.R₁.residue ⟨f, h₁⟩ ≠ 0 →
      ∀ D : Divisor (AlgebraicClosure ℚ) ↥(xHFunctionFieldBar M H), (∀ W, D W = W.ord f) → ∀ c : Place (AlgebraicClosure ℚ) ↥(xHFunctionFieldBar M H), JHPlaceSpecialization.IsInftySide (p := p) (M := M) (H := H) (A := A) c →
        Finsupp.mapDomain (Psp.reduceFst α hα) (D.filter (JHPlaceSpecialization.IsInftySide (p := p) (M := M) (H := H) (A := A))) (Psp.reduceFst α hα c) = (Psp.reduceFst α hα c).ord (Rpd.R₁.residue ⟨f, h₁⟩ : JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A)))
    (hCL₂ : ∀ (f : ↥(xHFunctionFieldBar M H)) (h₂ : f ∈ Rpd.R₂.integers), Rpd.R₂.residue ⟨f, h₂⟩ ≠ 0 →
      ∀ D : Divisor (AlgebraicClosure ℚ) ↥(xHFunctionFieldBar M H), (∀ W, D W = W.ord f) → ∀ c : Place (AlgebraicClosure ℚ) ↥(xHFunctionFieldBar M H), JHPlaceSpecialization.IsZeroSide (p := p) (M := M) (H := H) (A := A) c →
        Finsupp.mapDomain (Psp.reduceSnd β hβ δ) (D.filter (JHPlaceSpecialization.IsZeroSide (p := p) (M := M) (H := H) (A := A))) (Psp.reduceSnd β hβ δ c) = (Psp.reduceSnd β hβ δ c).ord (Rpd.R₂.residue ⟨f, h₂⟩ : JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A)))

    (hFixRegFst : ∀ (g : ↥(xHFunctionFieldBar M H)) (hg : g ∈ Rpd.R₁.integers), Rpd.R₁.residue ⟨g, hg⟩ ≠ 0 →
      ∀ v : Place (ResidueField ↥A) (JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A)), JHPlaceSpecialization.Fixed (p := p) (M := M) (H := H) (hpM := hpM) (A := A) δ v → JHPlaceSpecialization.IsAffinePlace (p := p) (M := M) (H := H) (hpM := hpM) (A := A) v → (∀ s ∈ SS, v ≠ s.1) →
        (∀ V : Place (AlgebraicClosure ℚ) ↥(xHFunctionFieldBar M H), Psp.reduceFst α hα V = v → 0 ≤ V.ord g) → 0 ≤ v.ord (Rpd.R₁.residue ⟨g, hg⟩ : JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A)))
    (hFixRegSnd : ∀ (g : ↥(xHFunctionFieldBar M H)) (hg : g ∈ Rpd.R₂.integers), Rpd.R₂.residue ⟨g, hg⟩ ≠ 0 →
      ∀ v : Place (ResidueField ↥A) (JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A)), JHPlaceSpecialization.Fixed (p := p) (M := M) (H := H) (hpM := hpM) (A := A) δ v → JHPlaceSpecialization.IsAffinePlace (p := p) (M := M) (H := H) (hpM := hpM) (A := A) v → (∀ s ∈ SS, v ≠ s.2) →
        (∀ V : Place (AlgebraicClosure ℚ) ↥(xHFunctionFieldBar M H), Psp.reduceSnd β hβ δ V = v → 0 ≤ V.ord g) → 0 ≤ v.ord (Rpd.R₂.residue ⟨g, hg⟩ : JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A)))

    (hcusp : ∀ w : Place (ResidueField ↥A) (JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A)), ¬ JHPlaceSpecialization.IsAffinePlace (p := p) (M := M) (H := H) (hpM := hpM) (A := A) w →
        (∃ C, JHPlaceSpecialization.IsInftySide (p := p) (M := M) (H := H) (A := A) C ∧ Psp.reduceFst α hα C = w) ∧ (∃ C, JHPlaceSpecialization.IsZeroSide (p := p) (M := M) (H := H) (A := A) C ∧ Psp.reduceSnd β hβ δ C = w))

    {d₁ d₂ : ℕ} (Q₁ : Fin d₁ → Place (AlgebraicClosure ℚ) ↥(xHFunctionFieldBar M H)) (Q₂ : Fin d₂ → Place (AlgebraicClosure ℚ) ↥(xHFunctionFieldBar M H))
    (hQ₁ : ∀ i, Psp.IsStrictFst α β hα hβ δ (Q₁ i)) (hQ₂ : ∀ j, Psp.IsStrictSnd α β hα hβ δ (Q₂ j))
    (E D : Divisor (AlgebraicClosure ℚ) ↥(xHFunctionFieldBar M H)) (hE : 0 ≤ E)
    (hD₁ : ∀ V ∈ D.support, Psp.IsStrictFst α β hα hβ δ V ∨ Psp.IsStrictSnd α β hα hβ δ V ∨ ∃ s ∈ SS, Psp.reduceFst α hα V = s.1)
    (hD₂ : ∀ V ∈ D.support, Psp.IsStrictFst α β hα hβ δ V ∨ Psp.IsStrictSnd α β hα hβ δ V ∨ ∃ s ∈ SS, Psp.reduceSnd β hβ δ V = s.2)
    (G : ↥(xHFunctionFieldBar M H))
    (hdiv : ∀ V, (E - (∑ i, Finsupp.single (Q₁ i) (1 : ℤ) + ∑ j, Finsupp.single (Q₂ j) (1 : ℤ)) - D) V = V.ord G) :
    (∀ (h₁ : G ∈ Rpd.R₁.integers), Rpd.R₁.residue ⟨G, h₁⟩ ≠ 0 → ∀ v : Place (ResidueField ↥A) (JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A)), (∀ s ∈ SS, v ≠ s.1) →
      -Finsupp.mapDomain (Psp.reduceFst α hα) (∑ i, Finsupp.single (Q₁ i) (1 : ℤ)) v
        - Finsupp.mapDomain (Psp.reduceFst α hα) (Psp.fstDiv α β hα hβ δ D) v ≤ v.ord (Rpd.R₁.residue ⟨G, h₁⟩ : JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A))) ∧
    (∀ (h₂ : G ∈ Rpd.R₂.integers), Rpd.R₂.residue ⟨G, h₂⟩ ≠ 0 → ∀ v : Place (ResidueField ↥A) (JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A)), (∀ s ∈ SS, v ≠ s.2) →
      -Finsupp.mapDomain (Psp.reduceSnd β hβ δ) (∑ j, Finsupp.single (Q₂ j) (1 : ℤ)) v
        - Finsupp.mapDomain (Psp.reduceSnd β hβ δ) (Psp.sndDiv α β hα hβ δ D) v ≤ v.ord (Rpd.R₂.residue ⟨G, h₂⟩ : JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A))) := by

  obtain ⟨E₁, hE₁⟩ : ∃ E₁ : Divisor (AlgebraicClosure ℚ) ↥(xHFunctionFieldBar M H), E₁ = ∑ i, Finsupp.single (Q₁ i) (1 : ℤ) := ⟨_, rfl⟩
  obtain ⟨E₂, hE₂⟩ : ∃ E₂ : Divisor (AlgebraicClosure ℚ) ↥(xHFunctionFieldBar M H), E₂ = ∑ j, Finsupp.single (Q₂ j) (1 : ℤ) := ⟨_, rfl⟩
  rw [← hE₁, ← hE₂] at hdiv ⊢
  have hE' : ∀ W, 0 ≤ E W := fun W => Finsupp.le_def.mp hE W

  have hnf₁ : ∀ V, Psp.IsStrictFst α β hα hβ δ V ∨ Psp.IsStrictSnd α β hα hβ δ V → ¬ JHPlaceSpecialization.Fixed (p := p) (M := M) (H := H) (hpM := hpM) (A := A) δ (Psp.reduceFst α hα V) := by
    rintro V (hV | hV)
    · exact hV.2
    · have h1 : Psp.reduceFst α hα V = qExpFrobeniusPlaceModL (ResidueField ↥A) (JHNeronObjectAtP.ΓN p M H hpM) p (Psp.reduceSnd β hβ δ V) := hV.1
      rw [h1, hFixφ]; exact hV.2
  have hnf₂ : ∀ V, Psp.IsStrictFst α β hα hβ δ V ∨ Psp.IsStrictSnd α β hα hβ δ V → ¬ JHPlaceSpecialization.Fixed (p := p) (M := M) (H := H) (hpM := hpM) (A := A) δ (Psp.reduceSnd β hβ δ V) := by
    rintro V (hV | hV)
    · have h1 : δ (qExpFrobeniusPlaceModL (ResidueField ↥A) (JHNeronObjectAtP.ΓN p M H hpM) p (Psp.reduceFst α hα V)) = Psp.reduceSnd β hβ δ V := hV.1
      rw [← h1, hFixδ, hFixφ]; exact hV.2
    · exact hV.2
  have hexcl : ∀ V, Psp.IsStrictFst α β hα hβ δ V → Psp.IsStrictSnd α β hα hβ δ V → False := by
    intro V h1 h2
    apply h1.2
    have e1 : δ (qExpFrobeniusPlaceModL (ResidueField ↥A) (JHNeronObjectAtP.ΓN p M H hpM) p (Psp.reduceFst α hα V)) = Psp.reduceSnd β hβ δ V := h1.1
    have e2 : Psp.reduceFst α hα V = qExpFrobeniusPlaceModL (ResidueField ↥A) (JHNeronObjectAtP.ΓN p M H hpM) p (Psp.reduceSnd β hβ δ V) := h2.1
    show qExpFrobeniusPlaceModL (ResidueField ↥A) (JHNeronObjectAtP.ΓN p M H hpM) p
      (δ (qExpFrobeniusPlaceModL (ResidueField ↥A) (JHNeronObjectAtP.ΓN p M H hpM) p (Psp.reduceFst α hα V))) = Psp.reduceFst α hα V
    rw [e1, ← e2]

  have hE₁apply : ∀ V, E₁ V = ∑ i, if Q₁ i = V then (1 : ℤ) else 0 := fun V => by
    rw [hE₁, Finsupp.finsetSum_apply]; simp only [Finsupp.single_apply]
  have hE₂apply : ∀ V, E₂ V = ∑ j, if Q₂ j = V then (1 : ℤ) else 0 := fun V => by
    rw [hE₂, Finsupp.finsetSum_apply]; simp only [Finsupp.single_apply]
  have hE₁zero : ∀ V, (∀ i, Q₁ i ≠ V) → E₁ V = 0 := fun V h => by
    rw [hE₁apply]; exact Finset.sum_eq_zero fun i _ => if_neg (h i)
  have hE₂zero : ∀ V, (∀ j, Q₂ j ≠ V) → E₂ V = 0 := fun V h => by
    rw [hE₂apply]; exact Finset.sum_eq_zero fun j _ => if_neg (h j)
  have hE₁strict : ∀ V, E₁ V ≠ 0 → Psp.IsStrictFst α β hα hβ δ V := fun V hV => by
    by_contra h; exact hV (hE₁zero V fun i hi => h (hi ▸ hQ₁ i))
  have hE₂strict : ∀ V, E₂ V ≠ 0 → Psp.IsStrictSnd α β hα hβ δ V := fun V hV => by
    by_contra h; exact hV (hE₂zero V fun j hj => h (hj ▸ hQ₂ j))
  have hE₀strict : ∀ V, (E₁ + E₂) V ≠ 0 → Psp.IsStrictFst α β hα hβ δ V ∨ Psp.IsStrictSnd α β hα hβ δ V := by
    intro V hV
    rw [Finsupp.add_apply] at hV
    by_cases h1 : E₁ V = 0
    · rw [h1, zero_add] at hV; exact Or.inr (hE₂strict V hV)
    · exact Or.inl (hE₁strict V h1)
  have hDadm₁ : ∀ V, D V ≠ 0 → Psp.IsStrictFst α β hα hβ δ V ∨ Psp.IsStrictSnd α β hα hβ δ V ∨ ∃ s ∈ SS, Psp.reduceFst α hα V = s.1 :=
    fun V hV => hD₁ V (Finsupp.mem_support_iff.mpr hV)
  have hDadm₂ : ∀ V, D V ≠ 0 → Psp.IsStrictFst α β hα hβ δ V ∨ Psp.IsStrictSnd α β hα hβ δ V ∨ ∃ s ∈ SS, Psp.reduceSnd β hβ δ V = s.2 :=
    fun V hV => hD₂ V (Finsupp.mem_support_iff.mpr hV)

  have hDnf₁ : ∀ V v, D V ≠ 0 → (∀ s ∈ SS, v ≠ s.1) → Psp.reduceFst α hα V = v → ¬ JHPlaceSpecialization.Fixed (p := p) (M := M) (H := H) (hpM := hpM) (A := A) δ v := by
    intro V v hV hv hVv
    rcases hDadm₁ V hV with h | h | ⟨s, hs, h⟩
    · rw [← hVv]; exact hnf₁ V (Or.inl h)
    · rw [← hVv]; exact hnf₁ V (Or.inr h)
    · exact absurd (hVv.symm.trans h) (hv s hs)
  have hDnf₂ : ∀ V v, D V ≠ 0 → (∀ s ∈ SS, v ≠ s.2) → Psp.reduceSnd β hβ δ V = v → ¬ JHPlaceSpecialization.Fixed (p := p) (M := M) (H := H) (hpM := hpM) (A := A) δ v := by
    intro V v hV hv hVv
    rcases hDadm₂ V hV with h | h | ⟨s, hs, h⟩
    · rw [← hVv]; exact hnf₂ V (Or.inl h)
    · rw [← hVv]; exact hnf₂ V (Or.inr h)
    · exact absurd (hVv.symm.trans h) (hv s hs)
  have hE₁T1 : E₁.filter (Psp.IsStrictFst α β hα hβ δ) = E₁ := by
    rw [Finsupp.filter_eq_self_iff]; exact hE₁strict
  have hE₂T2 : E₂.filter (Psp.IsStrictSnd α β hα hβ δ) = E₂ := by
    rw [Finsupp.filter_eq_self_iff]; exact hE₂strict
  have hE₂T1 : E₂.filter (Psp.IsStrictFst α β hα hβ δ) = 0 := by
    rw [Finsupp.filter_eq_zero_iff]
    intro V hV; by_contra h; exact hexcl V hV (hE₂strict V h)
  have hE₁T2 : E₁.filter (Psp.IsStrictSnd α β hα hβ δ) = 0 := by
    rw [Finsupp.filter_eq_zero_iff]
    intro V hV; by_contra h; exact hexcl V (hE₁strict V h) hV

  have hfix₁ : ∀ V, JHPlaceSpecialization.Fixed (p := p) (M := M) (H := H) (hpM := hpM) (A := A) δ (Psp.reduceFst α hα V) → (∀ s ∈ SS, Psp.reduceFst α hα V ≠ s.1) → (E₁ + E₂) V = 0 ∧ D V = 0 := by
    intro V hV hVW
    exact ⟨by_contra fun h => hnf₁ V (hE₀strict V h) hV, by_contra fun h => hDnf₁ V _ h hVW rfl hV⟩
  have hfix₂ : ∀ V, JHPlaceSpecialization.Fixed (p := p) (M := M) (H := H) (hpM := hpM) (A := A) δ (Psp.reduceSnd β hβ δ V) → (∀ s ∈ SS, Psp.reduceSnd β hβ δ V ≠ s.2) → (E₁ + E₂) V = 0 ∧ D V = 0 := by
    intro V hV hVW
    exact ⟨by_contra fun h => hnf₂ V (hE₀strict V h) hV, by_contra fun h => hDnf₂ V _ h hVW rfl hV⟩
  have hGreg₁ : ∀ V, JHPlaceSpecialization.Fixed (p := p) (M := M) (H := H) (hpM := hpM) (A := A) δ (Psp.reduceFst α hα V) → (∀ s ∈ SS, Psp.reduceFst α hα V ≠ s.1) → 0 ≤ V.ord G := by
    intro V hV hVW
    rw [← hdiv V, Finsupp.sub_apply, Finsupp.sub_apply, (hfix₁ V hV hVW).1, (hfix₁ V hV hVW).2, sub_zero, sub_zero]
    exact hE' V
  have hGreg₂ : ∀ V, JHPlaceSpecialization.Fixed (p := p) (M := M) (H := H) (hpM := hpM) (A := A) δ (Psp.reduceSnd β hβ δ V) → (∀ s ∈ SS, Psp.reduceSnd β hβ δ V ≠ s.2) → 0 ≤ V.ord G := by
    intro V hV hVW
    rw [← hdiv V, Finsupp.sub_apply, Finsupp.sub_apply, (hfix₂ V hV hVW).1, (hfix₂ V hV hVW).2, sub_zero, sub_zero]
    exact hE' V

  have mapDomain_nonneg : ∀ (g : Place (AlgebraicClosure ℚ) ↥(xHFunctionFieldBar M H) → Place (ResidueField ↥A) (JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A))) (X : Divisor (AlgebraicClosure ℚ) ↥(xHFunctionFieldBar M H)), (∀ V, 0 ≤ X V) → ∀ v, 0 ≤ Finsupp.mapDomain g X v := by
    intro g X hX v
    rw [Finsupp.mapDomain, Finsupp.sum_apply, Finsupp.sum]
    exact Finset.sum_nonneg fun V _ => by
      simp only [Finsupp.single_apply]
      split_ifs
      · exact hX V
      · exact le_rfl
  have mapDomain_eq_zero : ∀ (g : Place (AlgebraicClosure ℚ) ↥(xHFunctionFieldBar M H) → Place (ResidueField ↥A) (JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A))) (X : Divisor (AlgebraicClosure ℚ) ↥(xHFunctionFieldBar M H)) (v : Place (ResidueField ↥A) (JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A))),
      (∀ V, X V ≠ 0 → g V ≠ v) → Finsupp.mapDomain g X v = 0 := by
    intro g X v h
    rw [Finsupp.mapDomain, Finsupp.sum_apply, Finsupp.sum]
    exact Finset.sum_eq_zero fun V hV => by
      simp only [Finsupp.single_apply]
      exact if_neg (h V (Finsupp.mem_support_iff.mp hV))
  have hfilter_nonneg : ∀ (q : Place (AlgebraicClosure ℚ) ↥(xHFunctionFieldBar M H) → Prop) [DecidablePred q] (V : Place (AlgebraicClosure ℚ) ↥(xHFunctionFieldBar M H)), 0 ≤ (E.filter q) V := by
    intro q _ V
    rw [Finsupp.filter_apply]
    split_ifs
    · exact hE' V
    · exact le_rfl
  have filter_ne_zero : ∀ (q : Place (AlgebraicClosure ℚ) ↥(xHFunctionFieldBar M H) → Prop) [DecidablePred q] (X : Divisor (AlgebraicClosure ℚ) ↥(xHFunctionFieldBar M H)) (V : Place (AlgebraicClosure ℚ) ↥(xHFunctionFieldBar M H)), (X.filter q) V ≠ 0 → X V ≠ 0 := by
    intro q _ X V h hX
    apply h
    rw [Finsupp.filter_apply, hX, ite_self]
  have hEbar₁ : ∀ v, Finsupp.mapDomain (Psp.reduceFst α hα) E₁ v = ∑ i, if Psp.reduceFst α hα (Q₁ i) = v then (1 : ℤ) else 0 := by
    intro v
    rw [hE₁, Finsupp.mapDomain_finsetSum, Finsupp.finsetSum_apply]
    simp only [Finsupp.mapDomain_single, Finsupp.single_apply]
  have hEbar₂ : ∀ v, Finsupp.mapDomain (Psp.reduceSnd β hβ δ) E₂ v = ∑ j, if Psp.reduceSnd β hβ δ (Q₂ j) = v then (1 : ℤ) else 0 := by
    intro v
    rw [hE₂, Finsupp.mapDomain_finsetSum, Finsupp.finsetSum_apply]
    simp only [Finsupp.mapDomain_single, Finsupp.single_apply]
  have hEbar₁_nn : ∀ v, 0 ≤ Finsupp.mapDomain (Psp.reduceFst α hα) E₁ v := fun v => by
    rw [hEbar₁]; exact Finset.sum_nonneg fun i _ => by split_ifs <;> norm_num
  have hEbar₂_nn : ∀ v, 0 ≤ Finsupp.mapDomain (Psp.reduceSnd β hβ δ) E₂ v := fun v => by
    rw [hEbar₂]; exact Finset.sum_nonneg fun j _ => by split_ifs <;> norm_num

  have hfst0 : ∀ v, JHPlaceSpecialization.Fixed (p := p) (M := M) (H := H) (hpM := hpM) (A := A) δ v → Finsupp.mapDomain (Psp.reduceFst α hα) (Psp.fstDiv α β hα hβ δ D) v = 0 := by
    intro v hv
    apply mapDomain_eq_zero
    intro V hV hVv
    rw [JHPlaceSpecialization.fstDiv, Finsupp.filter_apply] at hV
    split_ifs at hV with hT
    · exact hT.2 (by rw [hVv]; exact hv)
    · exact hV rfl
  have hsnd0 : ∀ v, JHPlaceSpecialization.Fixed (p := p) (M := M) (H := H) (hpM := hpM) (A := A) δ v → Finsupp.mapDomain (Psp.reduceSnd β hβ δ) (Psp.sndDiv α β hα hβ δ D) v = 0 := by
    intro v hv
    apply mapDomain_eq_zero
    intro V hV hVv
    rw [JHPlaceSpecialization.sndDiv, Finsupp.filter_apply] at hV
    split_ifs at hV with hT
    · exact hT.2 (by rw [hVv]; exact hv)
    · exact hV rfl
  have hdiv' : ∀ V, (E - (E₁ + E₂) - D) V = V.ord G := hdiv

  have key₁ : ∀ (h₁ : G ∈ Rpd.R₁.integers), Rpd.R₁.residue ⟨G, h₁⟩ ≠ 0 → ∀ v : Place (ResidueField ↥A) (JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A)), (∀ s ∈ SS, v ≠ s.1) →
      -Finsupp.mapDomain (Psp.reduceFst α hα) E₁ v - Finsupp.mapDomain (Psp.reduceFst α hα) (Psp.fstDiv α β hα hβ δ D) v ≤
        v.ord (Rpd.R₁.residue ⟨G, h₁⟩ : JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A)) := by
    intro h₁ hr v hvW
    by_cases hv : JHPlaceSpecialization.Fixed (p := p) (M := M) (H := H) (hpM := hpM) (A := A) δ v
    · rw [hfst0 v hv, sub_zero]
      refine le_trans (neg_nonpos.mpr (hEbar₁_nn v)) ?_
      by_cases haff : JHPlaceSpecialization.IsAffinePlace (p := p) (M := M) (H := H) (hpM := hpM) (A := A) v
      · exact hFixRegFst G h₁ hr v hv haff hvW (fun V hV => hGreg₁ V (by rw [hV]; exact hv) (by rw [hV]; exact hvW))
      · obtain ⟨⟨C, hC, hCv⟩, -⟩ := hcusp v haff
        have hlaw := hCL₁ G h₁ hr (E - (E₁ + E₂) - D) hdiv' C hC
        rw [hCv] at hlaw
        rw [← hlaw, Finsupp.filter_sub, Finsupp.filter_sub, Finsupp.mapDomain_sub, Finsupp.mapDomain_sub, Finsupp.sub_apply, Finsupp.sub_apply,
          mapDomain_eq_zero (Psp.reduceFst α hα) ((E₁ + E₂).filter _) v
            (fun V hV hVv => hnf₁ V (hE₀strict V (filter_ne_zero _ _ V hV)) (by rw [hVv]; exact hv)),
          mapDomain_eq_zero (Psp.reduceFst α hα) (D.filter _) v
            (fun V hV hVv => hDnf₁ V v (filter_ne_zero _ _ V hV) hvW hVv hv),
          sub_zero, sub_zero]
        exact mapDomain_nonneg _ _ (hfilter_nonneg _) _
    · have hlaw := hOS₁ G h₁ hr (E - (E₁ + E₂) - D) hdiv' v hv
      rw [← hlaw]
      unfold JHPlaceSpecialization.fstDiv
      rw [Finsupp.filter_sub, Finsupp.filter_sub, Finsupp.filter_add, hE₁T1, hE₂T1, add_zero,
        Finsupp.mapDomain_sub, Finsupp.mapDomain_sub, Finsupp.sub_apply, Finsupp.sub_apply]
      linarith [mapDomain_nonneg (Psp.reduceFst α hα) (E.filter (Psp.IsStrictFst α β hα hβ δ)) (hfilter_nonneg _) v]

  have key₂ : ∀ (h₂ : G ∈ Rpd.R₂.integers), Rpd.R₂.residue ⟨G, h₂⟩ ≠ 0 → ∀ v : Place (ResidueField ↥A) (JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A)), (∀ s ∈ SS, v ≠ s.2) →
      -Finsupp.mapDomain (Psp.reduceSnd β hβ δ) E₂ v - Finsupp.mapDomain (Psp.reduceSnd β hβ δ) (Psp.sndDiv α β hα hβ δ D) v ≤
        v.ord (Rpd.R₂.residue ⟨G, h₂⟩ : JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A)) := by
    intro h₂ hr v hvW
    by_cases hv : JHPlaceSpecialization.Fixed (p := p) (M := M) (H := H) (hpM := hpM) (A := A) δ v
    · rw [hsnd0 v hv, sub_zero]
      refine le_trans (neg_nonpos.mpr (hEbar₂_nn v)) ?_
      by_cases haff : JHPlaceSpecialization.IsAffinePlace (p := p) (M := M) (H := H) (hpM := hpM) (A := A) v
      · exact hFixRegSnd G h₂ hr v hv haff hvW (fun V hV => hGreg₂ V (by rw [hV]; exact hv) (by rw [hV]; exact hvW))
      · obtain ⟨-, ⟨C, hC, hCv⟩⟩ := hcusp v haff
        have hlaw := hCL₂ G h₂ hr (E - (E₁ + E₂) - D) hdiv' C hC
        rw [hCv] at hlaw
        rw [← hlaw, Finsupp.filter_sub, Finsupp.filter_sub, Finsupp.mapDomain_sub, Finsupp.mapDomain_sub, Finsupp.sub_apply, Finsupp.sub_apply,
          mapDomain_eq_zero (Psp.reduceSnd β hβ δ) ((E₁ + E₂).filter _) v
            (fun V hV hVv => hnf₂ V (hE₀strict V (filter_ne_zero _ _ V hV)) (by rw [hVv]; exact hv)),
          mapDomain_eq_zero (Psp.reduceSnd β hβ δ) (D.filter _) v
            (fun V hV hVv => hDnf₂ V v (filter_ne_zero _ _ V hV) hvW hVv hv),
          sub_zero, sub_zero]
        exact mapDomain_nonneg _ _ (hfilter_nonneg _) _
    · have hlaw := hOS₂ G h₂ hr (E - (E₁ + E₂) - D) hdiv' v hv
      rw [← hlaw]
      unfold JHPlaceSpecialization.sndDiv
      rw [Finsupp.filter_sub, Finsupp.filter_sub, Finsupp.filter_add, hE₁T2, hE₂T2, zero_add,
        Finsupp.mapDomain_sub, Finsupp.mapDomain_sub, Finsupp.sub_apply, Finsupp.sub_apply]
      linarith [mapDomain_nonneg (Psp.reduceSnd β hβ δ) (E.filter (Psp.IsStrictSnd α β hα hβ δ)) (hfilter_nonneg _) v]
  exact ⟨key₁, key₂⟩

end SndPin

namespace StableChartLite
variable {p M : ℕ} [Fact p.Prime] [NeZero M] {H : Subgroup (ZMod M)ˣ} {hpM : p ∣ M}
  {A : ValuationSubring (AlgebraicClosure ℚ)} [CharP (ResidueField ↥A) p] [IsAlgClosed (ResidueField ↥A)] [NeZero (M / p)]

theorem not_both (Psp : JHPlaceSpecialization p M H hpM A)
    (α β : ↥(xHFunctionFieldBar (M / p) (infSubgroup p M H hpM)) →ₐ[AlgebraicClosure ℚ] ↥(xHFunctionFieldBar M H)) (hα : α.IsIntegral) (hβ : β.IsIntegral)
    (δ : Place (ResidueField ↥A) (Fbar p M H hpM (ResidueField ↥A)) → Place (ResidueField ↥A) (Fbar p M H hpM (ResidueField ↥A))) (V : Place (AlgebraicClosure ℚ) ↥(xHFunctionFieldBar M H)) :
    ¬ (Psp.IsStrictFst α β hα hβ δ V ∧ Psp.IsStrictSnd α β hα hβ δ V) := by
  rintro ⟨⟨h1, h1'⟩, ⟨h2, -⟩⟩
  exact h1' (show qExpFrobeniusPlaceModL (ResidueField ↥A) (JHNeronObjectAtP.ΓN p M H hpM) p (δ (qExpFrobeniusPlaceModL (ResidueField ↥A) (JHNeronObjectAtP.ΓN p M H hpM) p (Psp.reduceFst α hα V))) = Psp.reduceFst α hα V by rw [h1, ← h2])
end StableChartLite

namespace PinAux
p2m_open "AlgebraicCurve P2MW.S_ModularCurve_JHPlaceSpecialization_mapDomain_fstDiv_eq_and_mapDomain_sndDiv_eq_of_twistSp_eq_zero_of_pin.AlgebraicCurve IsLocalRing"
variable {K F : Type*} [Field K] [Field F] [Algebra K F] (v : Place K F)

end PinAux

namespace ChainMP

end ChainMP

namespace ChartOkA2

variable {k F : Type*} [Field k] [Field F] [Algebra k F]

end ChartOkA2

namespace ChartOkO4

p2m_open "AlgebraicCurve P2MW.S_ModularCurve_JHPlaceSpecialization_mapDomain_fstDiv_eq_and_mapDomain_sndDiv_eq_of_twistSp_eq_zero_of_pin.AlgebraicCurve"
open Classical

set_option autoImplicit false

variable {K F : Type*} [Field K] [Field F] [Algebra K F]

end ChartOkO4

namespace ChartOkO4

p2m_open "AlgebraicCurve P2MW.S_ModularCurve_JHPlaceSpecialization_mapDomain_fstDiv_eq_and_mapDomain_sndDiv_eq_of_twistSp_eq_zero_of_pin.AlgebraicCurve"
open Classical

set_option autoImplicit false

variable {K F : Type*} [Field K] [Field F] [Algebra K F]

end ChartOkO4

namespace ChartOkO4

p2m_open "AlgebraicCurve P2MW.S_ModularCurve_JHPlaceSpecialization_mapDomain_fstDiv_eq_and_mapDomain_sndDiv_eq_of_twistSp_eq_zero_of_pin.AlgebraicCurve ModularCurve"
open Classical

set_option autoImplicit false

theorem mapDomain_apply_eq_zero_of_forall_ne {α β : Type*} (E : α →₀ ℤ) (r : α → β) (b : β)
    (h : ∀ a ∈ E.support, r a ≠ b) : Finsupp.mapDomain r E b = 0 := by
  rw [Finsupp.mapDomain, Finsupp.sum_apply, Finsupp.sum]
  refine Finset.sum_eq_zero fun a ha => ?_
  rw [Finsupp.single_apply, if_neg (h a ha)]
end ChartOkO4

namespace ChartOkO4

p2m_open "AlgebraicCurve P2MW.S_ModularCurve_JHPlaceSpecialization_mapDomain_fstDiv_eq_and_mapDomain_sndDiv_eq_of_twistSp_eq_zero_of_pin.AlgebraicCurve ModularCurve"
open Classical

set_option autoImplicit false

section Unif
variable {K F : Type*} [Field K] [Field F] [Algebra K F]

theorem ne_zero_of_ord_ne_zero {v : Place K F} {g : F} (h : v.ord g ≠ 0) : g ≠ 0 := by
  rintro rfl; exact h (Place.ord_zero v)

end Unif

section Effective
variable {α β : Type*}

theorem mapDomain_apply_nonneg (E : α →₀ ℤ) (r : α → β) (hE : ∀ a, 0 ≤ E a) (b : β) :
    0 ≤ Finsupp.mapDomain r E b := by
  rw [Finsupp.mapDomain, Finsupp.sum_apply, Finsupp.sum]
  exact Finset.sum_nonneg fun a _ => by
    rw [Finsupp.single_apply]; split_ifs <;> [exact hE a; exact le_rfl]

theorem filter_apply_nonneg (E : α →₀ ℤ) (p : α → Prop) [DecidablePred p] (hE : ∀ a, 0 ≤ E a) (a : α) :
    0 ≤ (E.filter p) a := by
  rw [Finsupp.filter_apply]; split_ifs <;> [exact hE a; exact le_rfl]

end Effective

end ChartOkO4

namespace ChartOkO4

open Classical

set_option autoImplicit false

theorem mapDomain_sum_single_apply {ι α β : Type*} [Fintype ι] (Q : ι → α) (r : α → β)
    (hinj : Function.Injective fun i => r (Q i)) (v : β) :
    Finsupp.mapDomain r (∑ i, Finsupp.single (Q i) (1 : ℤ)) v = if (∃ i, r (Q i) = v) then 1 else 0 := by
  rw [Finsupp.mapDomain_finset_sum]
  simp only [Finsupp.mapDomain_single, Finsupp.finset_sum_apply, Finsupp.single_apply]
  split_ifs with h
  · obtain ⟨i, hi⟩ := h
    rw [Finset.sum_eq_single i]
    · rw [if_pos hi]
    · intro j _ hji
      rw [if_neg]
      intro hj
      exact hji (hinj (hj.trans hi.symm))
    · intro hi'; exact absurd (Finset.mem_univ i) hi'
  · push Not at h
    exact Finset.sum_eq_zero fun i _ => if_neg (h i)

theorem mapDomain_sum_single_eq_indicator {ι α β : Type*} [Fintype ι] (Q : ι → α) (r : α → β)
    (hinj : Function.Injective fun i => r (Q i)) (T : Finset β) (hT : ∀ v, v ∈ T ↔ ∃ i, r (Q i) = v) (v : β) :
    Finsupp.mapDomain r (∑ i, Finsupp.single (Q i) (1 : ℤ)) v = if v ∈ T then 1 else 0 := by
  rw [mapDomain_sum_single_apply Q r hinj v]
  by_cases h : v ∈ T
  · rw [if_pos ((hT v).mp h), if_pos h]
  · rw [if_neg (fun h' => h ((hT v).mpr h')), if_neg h]

end ChartOkO4

namespace AlgebraicCurve
p2m_export "AlgebraicCurve" "Place Place.ord_zero Place.ord_one Place.ord_mul Divisor Divisor.degree Divisor.degZero SemilinearAut SemilinearAut.ofAlgAut GluingData GluingData.admissible GluingData.mem_admissible GluedPic0 GluedPic0.mk GluedPic0.mk_eq_zero_iff ConstantReduction ConstantReduction.ord_smul genusFF Annulus Annulus.IsAttached exists_eq_algebraMap_of_hasValue_pair_of_generalPosition carrier_hypotheses_of_endSlopes_of_nodePairs"
namespace Place
p2m_export "AlgebraicCurve.Place" "ext ResidueField ord ord_zero ord_one ord_mul ord_coe_unit ord_zpow ord_unit_smul_zpow exists_unit_mul_zpow ord_smul algebraMap_mem' toValuationSubring mk HasValue hasValue_algebraMap evalAt"
p2m_open "AlgebraicCurve.Place AlgebraicCurve"
set_option autoImplicit false
end AlgebraicCurve.Place

namespace PinH

theorem not_dvd_div (p M : ℕ) [Fact p.Prime] [NeZero M] (H : Subgroup (ZMod M)ˣ) (hpM : p ∣ M) (hpM2 : ¬ p ^ 2 ∣ M) : ¬ p ∣ M / p := by
  intro h
  apply hpM2
  obtain ⟨c, hc⟩ := h
  refine ⟨c, ?_⟩
  have hM : M = p * (M / p) := (Nat.mul_div_cancel' hpM).symm
  rw [hM, hc]; ring

theorem phi_injective (p M : ℕ) [Fact p.Prime] [NeZero M] (H : Subgroup (ZMod M)ˣ) (hpM : p ∣ M) [NeZero (M / p)]
    (A : ValuationSubring (AlgebraicClosure ℚ)) [CharP (ResidueField ↥A) p] [IsAlgClosed (ResidueField ↥A)] : Function.Injective (qExpFrobeniusPlaceModL (ResidueField ↥A) (ΓN p M H hpM) p) :=
  (ModularCurve.qExpFrobeniusPlaceModL_bijective (ResidueField ↥A) p (ΓN p M H hpM)).1

theorem delta_comm (p M : ℕ) [Fact p.Prime] [NeZero M] (H : Subgroup (ZMod M)ˣ) (hpM : p ∣ M) [NeZero (M / p)]
    (A : ValuationSubring (AlgebraicClosure ℚ)) [CharP (ResidueField ↥A) p] [IsAlgClosed (ResidueField ↥A)] (hpM2 : ¬ p ^ 2 ∣ M)
    (pb : (ZMod (M / p))ˣ)
    (δ : Place (ResidueField ↥A) (Fbar p M H hpM (ResidueField ↥A)) → Place (ResidueField ↥A) (Fbar p M H hpM (ResidueField ↥A)))
    (hδ : ∀ v, δ v = SemilinearAut.ofAlgAut (diamondActionModL (ResidueField ↥A) (M / p) (infSubgroup p M H hpM) (CuspForm.gammaLift (M / p) pb)) • v) :
    ∀ v, δ (qExpFrobeniusPlaceModL (ResidueField ↥A) (ΓN p M H hpM) p v) = qExpFrobeniusPlaceModL (ResidueField ↥A) (ΓN p M H hpM) p (δ v) := by
  intro v
  rw [hδ, hδ]
  exact (qExpFrobeniusPlaceModL_ofAlgAut_diamondActionModL_smul (ResidueField ↥A) p (M / p) (not_dvd_div p M H hpM hpM2)
    (infSubgroup p M H hpM) (CuspForm.gammaLift (M / p) pb) v).symm

theorem delta_injective (p M : ℕ) [Fact p.Prime] [NeZero M] (H : Subgroup (ZMod M)ˣ) (hpM : p ∣ M) [NeZero (M / p)]
    (A : ValuationSubring (AlgebraicClosure ℚ)) [CharP (ResidueField ↥A) p] [IsAlgClosed (ResidueField ↥A)]
    (pb : (ZMod (M / p))ˣ)
    (δ : Place (ResidueField ↥A) (Fbar p M H hpM (ResidueField ↥A)) → Place (ResidueField ↥A) (Fbar p M H hpM (ResidueField ↥A)))
    (hδ : ∀ v, δ v = SemilinearAut.ofAlgAut (diamondActionModL (ResidueField ↥A) (M / p) (infSubgroup p M H hpM) (CuspForm.gammaLift (M / p) pb)) • v) : Function.Injective δ := by
  have e : δ = fun w => SemilinearAut.ofAlgAut (diamondActionModL (ResidueField ↥A) (M / p) (infSubgroup p M H hpM) (CuspForm.gammaLift (M / p) pb)) • w :=
    funext hδ
  rw [e]
  exact MulAction.injective _

theorem fixed_phi_iff (p M : ℕ) [Fact p.Prime] [NeZero M] (H : Subgroup (ZMod M)ˣ) (hpM : p ∣ M) [NeZero (M / p)]
    (A : ValuationSubring (AlgebraicClosure ℚ)) [CharP (ResidueField ↥A) p] [IsAlgClosed (ResidueField ↥A)] (hpM2 : ¬ p ^ 2 ∣ M)
    (pb : (ZMod (M / p))ˣ)
    (δ : Place (ResidueField ↥A) (Fbar p M H hpM (ResidueField ↥A)) → Place (ResidueField ↥A) (Fbar p M H hpM (ResidueField ↥A)))
    (hδ : ∀ v, δ v = SemilinearAut.ofAlgAut (diamondActionModL (ResidueField ↥A) (M / p) (infSubgroup p M H hpM) (CuspForm.gammaLift (M / p) pb)) • v) (v : Place (ResidueField ↥A) (Fbar p M H hpM (ResidueField ↥A))) :
    JHPlaceSpecialization.Fixed p M H hpM A δ (qExpFrobeniusPlaceModL (ResidueField ↥A) (ΓN p M H hpM) p v) ↔ JHPlaceSpecialization.Fixed p M H hpM A δ v := by
  have hinj := phi_injective p M H hpM A
  have hcomm := delta_comm p M H hpM A hpM2 pb δ hδ
  unfold JHPlaceSpecialization.Fixed
  constructor
  · intro h
    apply hinj
    rw [← hcomm]; exact h
  · intro h
    rw [hcomm, h]

theorem fixed_delta_iff (p M : ℕ) [Fact p.Prime] [NeZero M] (H : Subgroup (ZMod M)ˣ) (hpM : p ∣ M) [NeZero (M / p)]
    (A : ValuationSubring (AlgebraicClosure ℚ)) [CharP (ResidueField ↥A) p] [IsAlgClosed (ResidueField ↥A)] (hpM2 : ¬ p ^ 2 ∣ M)
    (pb : (ZMod (M / p))ˣ)
    (δ : Place (ResidueField ↥A) (Fbar p M H hpM (ResidueField ↥A)) → Place (ResidueField ↥A) (Fbar p M H hpM (ResidueField ↥A)))
    (hδ : ∀ v, δ v = SemilinearAut.ofAlgAut (diamondActionModL (ResidueField ↥A) (M / p) (infSubgroup p M H hpM) (CuspForm.gammaLift (M / p) pb)) • v) (v : Place (ResidueField ↥A) (Fbar p M H hpM (ResidueField ↥A))) :
    JHPlaceSpecialization.Fixed p M H hpM A δ (δ v) ↔ JHPlaceSpecialization.Fixed p M H hpM A δ v := by
  have hδinj := delta_injective p M H hpM A pb δ hδ
  have hcomm := delta_comm p M H hpM A hpM2 pb δ hδ
  unfold JHPlaceSpecialization.Fixed
  have key : ∀ w, qExpFrobeniusPlaceModL (ResidueField ↥A) (ΓN p M H hpM) p (δ w) = δ (qExpFrobeniusPlaceModL (ResidueField ↥A) (ΓN p M H hpM) p w) := fun w => (hcomm w).symm
  rw [key (qExpFrobeniusPlaceModL (ResidueField ↥A) (ΓN p M H hpM) p (δ v)), key v]
  exact hδinj.eq_iff

theorem ss_fst_eq_snd (p M : ℕ) [Fact p.Prime] [NeZero M] (H : Subgroup (ZMod M)ˣ) (hpM : p ∣ M) [NeZero (M / p)]
    (A : ValuationSubring (AlgebraicClosure ℚ)) [CharP (ResidueField ↥A) p] [IsAlgClosed (ResidueField ↥A)]
    (SS : Finset (Place (ResidueField ↥A) (Fbar p M H hpM (ResidueField ↥A)) × Place (ResidueField ↥A) (Fbar p M H hpM (ResidueField ↥A))))
    (hSS : ∀ s, s ∈ SS ↔ s ∈ ssNodePairsQExp (ResidueField ↥A) (ΓN p M H hpM) p) :
    ∀ s ∈ SS, ∃ t ∈ SS, t.2 = s.1 := by
  intro s hs
  obtain ⟨hss2, hs1⟩ := (ModularCurve.mem_ssNodePairsQExp_iff s).mp ((hSS s).mp hs)
  have himg := ModularCurve.image_qExpFrobeniusPlaceModL_ssPlacesQExp_eq (ResidueField ↥A) p (ΓN p M H hpM)
  have h1 : s.1 ∈ ssPlacesQExp (ResidueField ↥A) (ΓN p M H hpM) p := by
    rw [← himg, hs1]; exact Set.mem_image_of_mem _ hss2
  exact ⟨(qExpFrobeniusPlaceModL (ResidueField ↥A) (ΓN p M H hpM) p s.1, s.1), (hSS _).mpr (ModularCurve.frob_mk_mem_ssNodePairsQExp h1), rfl⟩

theorem ss_snd_eq_fst (p M : ℕ) [Fact p.Prime] [NeZero M] (H : Subgroup (ZMod M)ˣ) (hpM : p ∣ M) [NeZero (M / p)]
    (A : ValuationSubring (AlgebraicClosure ℚ)) [CharP (ResidueField ↥A) p] [IsAlgClosed (ResidueField ↥A)]
    (SS : Finset (Place (ResidueField ↥A) (Fbar p M H hpM (ResidueField ↥A)) × Place (ResidueField ↥A) (Fbar p M H hpM (ResidueField ↥A))))
    (hSS : ∀ s, s ∈ SS ↔ s ∈ ssNodePairsQExp (ResidueField ↥A) (ΓN p M H hpM) p) :
    ∀ s ∈ SS, ∃ t ∈ SS, t.1 = s.2 := by
  intro s hs
  obtain ⟨hss2, -⟩ := (ModularCurve.mem_ssNodePairsQExp_iff s).mp ((hSS s).mp hs)
  have himg := ModularCurve.image_qExpFrobeniusPlaceModL_ssPlacesQExp_eq (ResidueField ↥A) p (ΓN p M H hpM)
  have h2 : s.2 ∈ qExpFrobeniusPlaceModL (ResidueField ↥A) (ΓN p M H hpM) p '' ssPlacesQExp (ResidueField ↥A) (ΓN p M H hpM) p := by rw [himg]; exact hss2
  obtain ⟨y, hy, hφy⟩ := h2
  exact ⟨(qExpFrobeniusPlaceModL (ResidueField ↥A) (ΓN p M H hpM) p y, y), (hSS _).mpr (ModularCurve.frob_mk_mem_ssNodePairsQExp hy), hφy⟩

theorem ss_nonempty (p M : ℕ) [Fact p.Prime] [NeZero M] (H : Subgroup (ZMod M)ˣ) (hpM : p ∣ M) [NeZero (M / p)]
    (A : ValuationSubring (AlgebraicClosure ℚ)) [CharP (ResidueField ↥A) p] [IsAlgClosed (ResidueField ↥A)] (hpM2 : ¬ p ^ 2 ∣ M)
    (SS : Finset (Place (ResidueField ↥A) (Fbar p M H hpM (ResidueField ↥A)) × Place (ResidueField ↥A) (Fbar p M H hpM (ResidueField ↥A))))
    (hSS : ∀ s, s ∈ SS ↔ s ∈ ssNodePairsQExp (ResidueField ↥A) (ΓN p M H hpM) p) :
    SS.Nonempty := by
  obtain ⟨y, hy⟩ := ModularCurve.nonempty_ssPlacesQExp (M / p) (ΓN p M H hpM)
    (ModularCurve.Gamma1_le_GammaH (M / p) (infSubgroup p M H hpM)) (CohCarrier.GammaH_le_Gamma0 (infSubgroup p M H hpM))
    p (not_dvd_div p M H hpM hpM2) (ResidueField ↥A)
  exact ⟨(qExpFrobeniusPlaceModL (ResidueField ↥A) (ΓN p M H hpM) p y, y), (hSS _).mpr (ModularCurve.frob_mk_mem_ssNodePairsQExp hy)⟩

section L7generic
variable {K F : Type*} [Field K] [Field F] [Algebra K F]

theorem ord_prod_zpow_univ {ι : Type*} [Fintype ι] (v : Place K F) (f : ι → F) (n : ι → ℤ) (hf : ∀ i, f i ≠ 0) :
    v.ord (∏ i, f i ^ n i) = ∑ i, n i * v.ord (f i) := by
  classical
  have key : ∀ s : Finset ι, v.ord (∏ i ∈ s, f i ^ n i) = ∑ i ∈ s, n i * v.ord (f i) := by
    intro s
    induction s using Finset.induction_on with
    | empty => simp
    | insert i s hi ih =>
      rw [Finset.prod_insert hi, Finset.sum_insert hi,
        v.ord_mul (zpow_ne_zero _ (hf i)) (Finset.prod_ne_zero_iff.mpr fun j _ => zpow_ne_zero _ (hf j)), v.ord_zpow, ih]
  exact key Finset.univ

end L7generic

theorem ord_corrected_atNode_fst (p M : ℕ) [Fact p.Prime] [NeZero M] (H : Subgroup (ZMod M)ˣ) (hpM : p ∣ M) [NeZero (M / p)]
    (A : ValuationSubring (AlgebraicClosure ℚ)) [CharP (ResidueField ↥A) p] [IsAlgClosed (ResidueField ↥A)]
    (Psp : JHPlaceSpecialization p M H hpM A)
    (α β : ↥(xHFunctionFieldBar (M / p) (infSubgroup p M H hpM)) →ₐ[AlgebraicClosure ℚ] ↥(xHFunctionFieldBar M H))
    (hα : α.IsIntegral) (hβ : β.IsIntegral)
    (δ : Place (ResidueField ↥A) (JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A)) → Place (ResidueField ↥A) (JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A)))
    (SS : Finset (Place (ResidueField ↥A) (JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A)) × Place (ResidueField ↥A) (JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A))))
    (e : ↥SS → ℕ) (An : ↥SS → AlgebraicCurve.Annulus A ↥(xHFunctionFieldBar M H))
    (pos : ↥SS → Place (AlgebraicClosure ℚ) ↥(xHFunctionFieldBar M H) → ℚ)
    (dat : JHPlaceSpecialization.TwistedFibreDatum (p := p) (M := M) (H := H) (hpM := hpM) (A := A) SS)
    (a : JHPlaceSpecialization.TwistVec ↥SS) (Xd : Divisor (AlgebraicClosure ℚ) ↥(xHFunctionFieldBar M H))
    (hinj : Set.InjOn (fun s : Place (ResidueField ↥A) (JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A)) × Place (ResidueField ↥A) (JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A)) => s.1) SS)
    (hunifFst : ∀ s : ↥SS,
      (∀ v : Place (ResidueField ↥A) (JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A)), (Finsupp.single (s : Place (ResidueField ↥A) (JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A)) × Place (ResidueField ↥A) (JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A))).1 (1 : ℤ) + dat.corrFst s) v = v.ord (dat.unifFst s)) ∧
      (∀ s' ∈ SS, dat.corrFst s s'.1 = 0 ∧ dat.corrFst s s'.2 = 0) ∧ Divisor.degree (dat.corrFst s) = -1)
    (hadm : Psp.twistSpData α β hα hβ δ SS e An pos dat a Xd ∈ GluingData.admissible SS)
    (ρ g : JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A)) (hρ : ρ ≠ 0) (hg : g ≠ 0)
    (hdivg : ∀ v, (Psp.twistSpData α β hα hβ δ SS e An pos dat a Xd).1 v = v.ord g)
    (s : ↥SS) :
    (s : Place (ResidueField ↥A) (JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A)) × Place (ResidueField ↥A) (JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A))).1.ord (ρ * g * ∏ s' : ↥SS, dat.unifFst s' ^ JHPlaceSpecialization.twistEndOrderFst SS e An pos a Xd s') =
      (s : Place (ResidueField ↥A) (JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A)) × Place (ResidueField ↥A) (JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A))).1.ord ρ + JHPlaceSpecialization.twistEndOrderFst SS e An pos a Xd s := by
  classical

  have hord : ∀ s' t : ↥SS, (t : Place (ResidueField ↥A) (JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A)) × Place (ResidueField ↥A) (JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A))).1.ord (dat.unifFst s') = if s' = t then 1 else 0 := by
    intro s' t
    rw [← (hunifFst s').1, Finsupp.add_apply, Finsupp.single_apply, ((hunifFst s').2.1 t.1 t.2).1, add_zero]
    by_cases h : s' = t
    · rw [if_pos h, if_pos (by rw [h])]
    · rw [if_neg h, if_neg]
      intro h1
      exact h (Subtype.ext (hinj s'.2 t.2 h1))
  have hne : ∀ s' : ↥SS, dat.unifFst s' ≠ 0 := by
    intro s' h0
    have h1 := hord s' s'
    rw [h0, Place.ord_zero, if_pos rfl] at h1
    exact zero_ne_one h1

  have hg0 : (s : Place (ResidueField ↥A) (JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A)) × Place (ResidueField ↥A) (JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A))).1.ord g = 0 := by
    rw [← hdivg]; exact ((GluingData.mem_admissible SS).mp hadm).2.2 s.1 s.2 |>.1
  rw [Place.ord_mul _ (mul_ne_zero hρ hg) (Finset.prod_ne_zero_iff.mpr fun s' _ => zpow_ne_zero _ (hne s')),
    Place.ord_mul _ hρ hg, hg0, add_zero, ord_prod_zpow_univ _ _ _ hne]
  congr 1
  rw [Finset.sum_congr rfl (fun s' _ => by rw [hord s' s, mul_ite, mul_one, mul_zero]), Finset.sum_ite_eq' Finset.univ s, if_pos (Finset.mem_univ _)]

theorem ord_corrected_atNode_snd (p M : ℕ) [Fact p.Prime] [NeZero M] (H : Subgroup (ZMod M)ˣ) (hpM : p ∣ M) [NeZero (M / p)]
    (A : ValuationSubring (AlgebraicClosure ℚ)) [CharP (ResidueField ↥A) p] [IsAlgClosed (ResidueField ↥A)]
    (Psp : JHPlaceSpecialization p M H hpM A)
    (α β : ↥(xHFunctionFieldBar (M / p) (infSubgroup p M H hpM)) →ₐ[AlgebraicClosure ℚ] ↥(xHFunctionFieldBar M H))
    (hα : α.IsIntegral) (hβ : β.IsIntegral)
    (δ : Place (ResidueField ↥A) (JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A)) → Place (ResidueField ↥A) (JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A)))
    (SS : Finset (Place (ResidueField ↥A) (JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A)) × Place (ResidueField ↥A) (JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A))))
    (e : ↥SS → ℕ) (An : ↥SS → AlgebraicCurve.Annulus A ↥(xHFunctionFieldBar M H))
    (pos : ↥SS → Place (AlgebraicClosure ℚ) ↥(xHFunctionFieldBar M H) → ℚ)
    (dat : JHPlaceSpecialization.TwistedFibreDatum (p := p) (M := M) (H := H) (hpM := hpM) (A := A) SS)
    (a : JHPlaceSpecialization.TwistVec ↥SS) (Xd : Divisor (AlgebraicClosure ℚ) ↥(xHFunctionFieldBar M H))
    (hinj₂ : Set.InjOn (fun s : Place (ResidueField ↥A) (JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A)) × Place (ResidueField ↥A) (JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A)) => s.2) SS)
    (hunifSnd : ∀ s : ↥SS,
      (∀ v : Place (ResidueField ↥A) (JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A)), (Finsupp.single (s : Place (ResidueField ↥A) (JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A)) × Place (ResidueField ↥A) (JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A))).2 (1 : ℤ) + dat.corrSnd s) v = v.ord (dat.unifSnd s)) ∧
      (∀ s' ∈ SS, dat.corrSnd s s'.1 = 0 ∧ dat.corrSnd s s'.2 = 0) ∧ Divisor.degree (dat.corrSnd s) = -1)
    (hadm : Psp.twistSpData α β hα hβ δ SS e An pos dat a Xd ∈ GluingData.admissible SS)
    (ρ g : JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A)) (hρ : ρ ≠ 0) (hg : g ≠ 0)
    (hdivg : ∀ v, (Psp.twistSpData α β hα hβ δ SS e An pos dat a Xd).2.1 v = v.ord g)
    (s : ↥SS) :
    (s : Place (ResidueField ↥A) (JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A)) × Place (ResidueField ↥A) (JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A))).2.ord (ρ * g * ∏ s' : ↥SS, dat.unifSnd s' ^ JHPlaceSpecialization.twistEndOrderSnd SS e An pos a Xd s') =
      (s : Place (ResidueField ↥A) (JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A)) × Place (ResidueField ↥A) (JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A))).2.ord ρ + JHPlaceSpecialization.twistEndOrderSnd SS e An pos a Xd s := by
  classical
  have hord : ∀ s' t : ↥SS, (t : Place (ResidueField ↥A) (JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A)) × Place (ResidueField ↥A) (JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A))).2.ord (dat.unifSnd s') = if s' = t then 1 else 0 := by
    intro s' t
    rw [← (hunifSnd s').1, Finsupp.add_apply, Finsupp.single_apply, ((hunifSnd s').2.1 t.1 t.2).2, add_zero]
    by_cases h : s' = t
    · rw [if_pos h, if_pos (by rw [h])]
    · rw [if_neg h, if_neg]
      intro h1
      exact h (Subtype.ext (hinj₂ s'.2 t.2 h1))
  have hne : ∀ s' : ↥SS, dat.unifSnd s' ≠ 0 := by
    intro s' h0
    have h1 := hord s' s'
    rw [h0, Place.ord_zero, if_pos rfl] at h1
    exact zero_ne_one h1
  have hg0 : (s : Place (ResidueField ↥A) (JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A)) × Place (ResidueField ↥A) (JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A))).2.ord g = 0 := by
    rw [← hdivg]; exact ((GluingData.mem_admissible SS).mp hadm).2.2 s.1 s.2 |>.2
  rw [Place.ord_mul _ (mul_ne_zero hρ hg) (Finset.prod_ne_zero_iff.mpr fun s' _ => zpow_ne_zero _ (hne s')),
    Place.ord_mul _ hρ hg, hg0, add_zero, ord_prod_zpow_univ _ _ _ hne]
  congr 1
  rw [Finset.sum_congr rfl (fun s' _ => by rw [hord s' s, mul_ite, mul_one, mul_zero]), Finset.sum_ite_eq' Finset.univ s, if_pos (Finset.mem_univ _)]

section OrdG
variable {p M : ℕ} [Fact p.Prime] [NeZero M] {H : Subgroup (ZMod M)ˣ} {hpM : p ∣ M}
  {A : ValuationSubring (AlgebraicClosure ℚ)} [CharP (ResidueField ↥A) p] [IsAlgClosed (ResidueField ↥A)] [NeZero (M / p)]

open Classical in
theorem ord_g_mul_unifFstProd_eq
    (Psp : JHPlaceSpecialization p M H hpM A)
    (α β : ↥(xHFunctionFieldBar (M / p) (infSubgroup p M H hpM)) →ₐ[AlgebraicClosure ℚ] ↥(xHFunctionFieldBar M H)) (hα : α.IsIntegral) (hβ : β.IsIntegral)
    (δ : Place (ResidueField ↥A) (Fbar p M H hpM (ResidueField ↥A)) → Place (ResidueField ↥A) (Fbar p M H hpM (ResidueField ↥A))) (SS : Finset (Place (ResidueField ↥A) (Fbar p M H hpM (ResidueField ↥A)) × Place (ResidueField ↥A) (Fbar p M H hpM (ResidueField ↥A))))
    (e : ↥SS → ℕ) (An : ↥SS → AlgebraicCurve.Annulus A ↥(xHFunctionFieldBar M H)) (pos : ↥SS → Place (AlgebraicClosure ℚ) ↥(xHFunctionFieldBar M H) → ℚ)
    (dat : JHPlaceSpecialization.TwistedFibreDatum (p := p) (M := M) (H := H) (hpM := hpM) (A := A) SS)
    (a : JHPlaceSpecialization.TwistVec ↥SS) (Xd : Divisor (AlgebraicClosure ℚ) ↥(xHFunctionFieldBar M H))
    (hunif : ∀ s : ↥SS, ∀ v : Place (ResidueField ↥A) (Fbar p M H hpM (ResidueField ↥A)), (Finsupp.single (s : Place (ResidueField ↥A) (Fbar p M H hpM (ResidueField ↥A)) × Place (ResidueField ↥A) (Fbar p M H hpM (ResidueField ↥A))).1 (1 : ℤ) + dat.corrFst s) v = v.ord (dat.unifFst s))
    (hπw : ∀ s : ↥SS, dat.unifFst s ≠ 0)
    (g : JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A)) (hg : g ≠ 0) (hdivg : ∀ v, (Psp.twistSpData α β hα hβ δ SS e An pos dat a Xd).1 v = v.ord g)
    (v : Place (ResidueField ↥A) (Fbar p M H hpM (ResidueField ↥A))) (hv : ∀ s : ↥SS, v ≠ (s : Place (ResidueField ↥A) (Fbar p M H hpM (ResidueField ↥A)) × Place (ResidueField ↥A) (Fbar p M H hpM (ResidueField ↥A))).1) :
    v.ord (g * ∏ s' : ↥SS, dat.unifFst s' ^ JHPlaceSpecialization.twistEndOrderFst SS e An pos a Xd s') =
      Finsupp.mapDomain (Psp.reduceFst α hα) (Psp.fstDiv α β hα hβ δ Xd) v := by
  have hπ0 : ∏ s' : ↥SS, dat.unifFst s' ^ JHPlaceSpecialization.twistEndOrderFst SS e An pos a Xd s' ≠ 0 :=
    Finset.prod_ne_zero_iff.mpr fun s _ => zpow_ne_zero _ (hπw s)
  rw [v.ord_mul hg hπ0, PinH.ord_prod_zpow_univ v _ _ hπw, ← hdivg v]
  have hord : ∀ s' : ↥SS, v.ord (dat.unifFst s') = dat.corrFst s' v := fun s' => by
    rw [← hunif s' v, Finsupp.add_apply, Finsupp.single_apply, if_neg (hv s').symm, zero_add]
  simp only [hord, JHPlaceSpecialization.twistSpData, Finsupp.sub_apply, Finsupp.coe_finset_sum, Finset.sum_apply, Finsupp.smul_apply, smul_eq_mul]
  ring

open Classical in
theorem ord_g_mul_unifSndProd_eq
    (Psp : JHPlaceSpecialization p M H hpM A)
    (α β : ↥(xHFunctionFieldBar (M / p) (infSubgroup p M H hpM)) →ₐ[AlgebraicClosure ℚ] ↥(xHFunctionFieldBar M H)) (hα : α.IsIntegral) (hβ : β.IsIntegral)
    (δ : Place (ResidueField ↥A) (Fbar p M H hpM (ResidueField ↥A)) → Place (ResidueField ↥A) (Fbar p M H hpM (ResidueField ↥A))) (SS : Finset (Place (ResidueField ↥A) (Fbar p M H hpM (ResidueField ↥A)) × Place (ResidueField ↥A) (Fbar p M H hpM (ResidueField ↥A))))
    (e : ↥SS → ℕ) (An : ↥SS → AlgebraicCurve.Annulus A ↥(xHFunctionFieldBar M H)) (pos : ↥SS → Place (AlgebraicClosure ℚ) ↥(xHFunctionFieldBar M H) → ℚ)
    (dat : JHPlaceSpecialization.TwistedFibreDatum (p := p) (M := M) (H := H) (hpM := hpM) (A := A) SS)
    (a : JHPlaceSpecialization.TwistVec ↥SS) (Xd : Divisor (AlgebraicClosure ℚ) ↥(xHFunctionFieldBar M H))
    (hunif : ∀ s : ↥SS, ∀ v : Place (ResidueField ↥A) (Fbar p M H hpM (ResidueField ↥A)), (Finsupp.single (s : Place (ResidueField ↥A) (Fbar p M H hpM (ResidueField ↥A)) × Place (ResidueField ↥A) (Fbar p M H hpM (ResidueField ↥A))).2 (1 : ℤ) + dat.corrSnd s) v = v.ord (dat.unifSnd s))
    (hπw : ∀ s : ↥SS, dat.unifSnd s ≠ 0)
    (g : JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A)) (hg : g ≠ 0) (hdivg : ∀ v, (Psp.twistSpData α β hα hβ δ SS e An pos dat a Xd).2.1 v = v.ord g)
    (v : Place (ResidueField ↥A) (Fbar p M H hpM (ResidueField ↥A))) (hv : ∀ s : ↥SS, v ≠ (s : Place (ResidueField ↥A) (Fbar p M H hpM (ResidueField ↥A)) × Place (ResidueField ↥A) (Fbar p M H hpM (ResidueField ↥A))).2) :
    v.ord (g * ∏ s' : ↥SS, dat.unifSnd s' ^ JHPlaceSpecialization.twistEndOrderSnd SS e An pos a Xd s') =
      Finsupp.mapDomain (Psp.reduceSnd β hβ δ) (Psp.sndDiv α β hα hβ δ Xd) v := by
  have hπ0 : ∏ s' : ↥SS, dat.unifSnd s' ^ JHPlaceSpecialization.twistEndOrderSnd SS e An pos a Xd s' ≠ 0 :=
    Finset.prod_ne_zero_iff.mpr fun s _ => zpow_ne_zero _ (hπw s)
  rw [v.ord_mul hg hπ0, PinH.ord_prod_zpow_univ v _ _ hπw, ← hdivg v]
  have hord : ∀ s' : ↥SS, v.ord (dat.unifSnd s') = dat.corrSnd s' v := fun s' => by
    rw [← hunif s' v, Finsupp.add_apply, Finsupp.single_apply, if_neg (hv s').symm, zero_add]
  simp only [hord, JHPlaceSpecialization.twistSpData, Finsupp.sub_apply, Finsupp.coe_finset_sum, Finset.sum_apply, Finsupp.smul_apply, smul_eq_mul]
  ring

end OrdG

section ReducedPair

variable {p M : ℕ} [Fact p.Prime] [NeZero M] {H : Subgroup (ZMod M)ˣ} {hpM : p ∣ M}
  {A : ValuationSubring (AlgebraicClosure ℚ)} [CharP (ResidueField ↥A) p] [IsAlgClosed (ResidueField ↥A)] [NeZero (M / p)]

open Classical in

theorem mapDomain_fstDiv_eq_and_mapDomain_sndDiv_eq_of_reducedPair
    (Psp : JHPlaceSpecialization p M H hpM A)
    (α β : ↥(xHFunctionFieldBar (M / p) (infSubgroup p M H hpM)) →ₐ[AlgebraicClosure ℚ] ↥(xHFunctionFieldBar M H)) (hα : α.IsIntegral) (hβ : β.IsIntegral)
    (δ : Place (ResidueField ↥A) (Fbar p M H hpM (ResidueField ↥A)) → Place (ResidueField ↥A) (Fbar p M H hpM (ResidueField ↥A)))
    (SS : Finset (Place (ResidueField ↥A) (Fbar p M H hpM (ResidueField ↥A)) × Place (ResidueField ↥A) (Fbar p M H hpM (ResidueField ↥A))))
    {d₁ d₂ : ℕ}
    (Q₁ : Fin d₁ → Place (AlgebraicClosure ℚ) ↥(xHFunctionFieldBar M H)) (Q₂ : Fin d₂ → Place (AlgebraicClosure ℚ) ↥(xHFunctionFieldBar M H))
    (hQ₁ : ∀ i, Psp.IsStrictFst α β hα hβ δ (Q₁ i)) (hQ₂ : ∀ j, Psp.IsStrictSnd α β hα hβ δ (Q₂ j))
    {T₁ T₂ : Finset (Place (ResidueField ↥A) (Fbar p M H hpM (ResidueField ↥A)))}
    (hgp₁ : ∀ h : JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A),
      (∀ v : Place (ResidueField ↥A) (Fbar p M H hpM (ResidueField ↥A)), v ∉ T₁ → 0 ≤ v.ord h) → (∀ v ∈ T₁, -1 ≤ v.ord h) →
      (∀ s ∈ SS, (s : Place (ResidueField ↥A) (Fbar p M H hpM (ResidueField ↥A)) × Place (ResidueField ↥A) (Fbar p M H hpM (ResidueField ↥A))).1.HasValue h 0) → h = 0)
    (hgp₂ : ∀ h : JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A),
      (∀ v : Place (ResidueField ↥A) (Fbar p M H hpM (ResidueField ↥A)), v ∉ T₂ → 0 ≤ v.ord h) → (∀ v ∈ T₂, -1 ≤ v.ord h) →
      ∃ c : ResidueField ↥A, h = algebraMap (ResidueField ↥A) (JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A)) c)
    (E : Divisor (AlgebraicClosure ℚ) ↥(xHFunctionFieldBar M H))
    (u₁ u₂ : JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A)) (hu₁0 : u₁ ≠ 0) (hu₂0 : u₂ ≠ 0)
    (hh₁ : ∀ v : Place (ResidueField ↥A) (Fbar p M H hpM (ResidueField ↥A)), v ∉ T₁ → 0 ≤ v.ord u₁) (hh₁' : ∀ v ∈ T₁, -1 ≤ v.ord u₁)
    (hh₂ : ∀ v : Place (ResidueField ↥A) (Fbar p M H hpM (ResidueField ↥A)), v ∉ T₂ → 0 ≤ v.ord u₂) (hh₂' : ∀ v ∈ T₂, -1 ≤ v.ord u₂)
    (hval : ∀ s ∈ SS, ∃ c : ResidueField ↥A, (s : Place (ResidueField ↥A) (Fbar p M H hpM (ResidueField ↥A)) × Place (ResidueField ↥A) (Fbar p M H hpM (ResidueField ↥A))).1.HasValue u₁ c ∧ (s : Place (ResidueField ↥A) (Fbar p M H hpM (ResidueField ↥A)) × Place (ResidueField ↥A) (Fbar p M H hpM (ResidueField ↥A))).2.HasValue u₂ c)
    (hlink₁ : ∀ v : Place (ResidueField ↥A) (Fbar p M H hpM (ResidueField ↥A)), ¬ JHPlaceSpecialization.Fixed (p := p) (M := M) (H := H) (hpM := hpM) (A := A) δ v →
      v.ord u₁ = Finsupp.mapDomain (Psp.reduceFst α hα) (Psp.fstDiv α β hα hβ δ E) v
        - Finsupp.mapDomain (Psp.reduceFst α hα) (∑ i, Finsupp.single (Q₁ i) (1 : ℤ)) v)
    (hlink₂ : ∀ v : Place (ResidueField ↥A) (Fbar p M H hpM (ResidueField ↥A)), ¬ JHPlaceSpecialization.Fixed (p := p) (M := M) (H := H) (hpM := hpM) (A := A) δ v →
      v.ord u₂ = Finsupp.mapDomain (Psp.reduceSnd β hβ δ) (Psp.sndDiv α β hα hβ δ E) v
        - Finsupp.mapDomain (Psp.reduceSnd β hβ δ) (∑ j, Finsupp.single (Q₂ j) (1 : ℤ)) v) :
    Finsupp.mapDomain (Psp.reduceFst α hα) (Psp.fstDiv α β hα hβ δ E) = ∑ i, Finsupp.single (Psp.reduceFst α hα (Q₁ i)) (1 : ℤ) ∧
    Finsupp.mapDomain (Psp.reduceSnd β hβ δ) (Psp.sndDiv α β hα hβ δ E) = ∑ j, Finsupp.single (Psp.reduceSnd β hβ δ (Q₂ j)) (1 : ℤ) := by

  obtain ⟨c, hc₁, hc₂⟩ := AlgebraicCurve.exists_eq_algebraMap_of_hasValue_pair_of_generalPosition
    SS T₁ T₂ hgp₁ hgp₂ u₁ u₂ hh₁ hh₁' hh₂ hh₂' hval
  have hc0 : c ≠ 0 := by
    rintro rfl
    exact hu₁0 (by rw [hc₁, map_zero])
  have hordu₁ : ∀ v : Place (ResidueField ↥A) (Fbar p M H hpM (ResidueField ↥A)), v.ord u₁ = 0 := fun v => by
    rw [hc₁]; exact (v.hasValue_algebraMap c).ord_eq_zero hc0
  have hordu₂ : ∀ v : Place (ResidueField ↥A) (Fbar p M H hpM (ResidueField ↥A)), v.ord u₂ = 0 := fun v => by
    rw [hc₂]; exact (v.hasValue_algebraMap c).ord_eq_zero hc0
  have mapDomain_apply_eq_sum : ∀ (g : Place (AlgebraicClosure ℚ) ↥(xHFunctionFieldBar M H) → Place (ResidueField ↥A) (Fbar p M H hpM (ResidueField ↥A))) (D : Divisor (AlgebraicClosure ℚ) ↥(xHFunctionFieldBar M H)) (v),
      Finsupp.mapDomain g D v = ∑ V ∈ D.support, if g V = v then D V else 0 := by
    intro g D v
    rw [Finsupp.mapDomain, Finsupp.sum_apply, Finsupp.sum]
    refine Finset.sum_congr rfl fun V _ => ?_
    rw [Finsupp.single_apply]
  have hbase₁ : Finsupp.mapDomain (Psp.reduceFst α hα) (∑ i, Finsupp.single (Q₁ i) (1 : ℤ) : Divisor (AlgebraicClosure ℚ) ↥(xHFunctionFieldBar M H)) =
      ∑ i, Finsupp.single (Psp.reduceFst α hα (Q₁ i)) (1 : ℤ) := by
    rw [Finsupp.mapDomain_finset_sum]; simp only [Finsupp.mapDomain_single]
  have hbase₂ : Finsupp.mapDomain (Psp.reduceSnd β hβ δ) (∑ j, Finsupp.single (Q₂ j) (1 : ℤ) : Divisor (AlgebraicClosure ℚ) ↥(xHFunctionFieldBar M H)) =
      ∑ j, Finsupp.single (Psp.reduceSnd β hβ δ (Q₂ j)) (1 : ℤ) := by
    rw [Finsupp.mapDomain_finset_sum]; simp only [Finsupp.mapDomain_single]
  refine ⟨?_, ?_⟩
  · ext v
    by_cases hv : JHPlaceSpecialization.Fixed (p := p) (M := M) (H := H) (hpM := hpM) (A := A) δ v
    · have lhs : Finsupp.mapDomain (Psp.reduceFst α hα) (Psp.fstDiv α β hα hβ δ E) v = 0 := by
        rw [mapDomain_apply_eq_sum]
        refine Finset.sum_eq_zero fun V hV => ?_
        rw [if_neg]
        rintro rfl
        rw [JHPlaceSpecialization.fstDiv, Finsupp.support_filter, Finset.mem_filter] at hV
        exact hV.2.2 hv
      have rhs : (∑ i, Finsupp.single (Psp.reduceFst α hα (Q₁ i)) (1 : ℤ)) v = 0 := by
        rw [Finsupp.finset_sum_apply]
        refine Finset.sum_eq_zero fun i _ => ?_
        rw [Finsupp.single_apply, if_neg]
        rintro rfl
        exact (hQ₁ i).2 hv
      rw [lhs, rhs]
    · have h := hlink₁ v hv
      rw [hordu₁ v, hbase₁] at h
      omega
  · ext v
    by_cases hv : JHPlaceSpecialization.Fixed (p := p) (M := M) (H := H) (hpM := hpM) (A := A) δ v
    · have lhs : Finsupp.mapDomain (Psp.reduceSnd β hβ δ) (Psp.sndDiv α β hα hβ δ E) v = 0 := by
        rw [mapDomain_apply_eq_sum]
        refine Finset.sum_eq_zero fun V hV => ?_
        rw [if_neg]
        rintro rfl
        rw [JHPlaceSpecialization.sndDiv, Finsupp.support_filter, Finset.mem_filter] at hV
        exact hV.2.2 hv
      have rhs : (∑ j, Finsupp.single (Psp.reduceSnd β hβ δ (Q₂ j)) (1 : ℤ)) v = 0 := by
        rw [Finsupp.finset_sum_apply]
        refine Finset.sum_eq_zero fun j _ => ?_
        rw [Finsupp.single_apply, if_neg]
        rintro rfl
        exact (hQ₂ j).2 hv
      rw [lhs, rhs]
    · have h := hlink₂ v hv
      rw [hordu₂ v, hbase₂] at h
      omega

end ReducedPair

open Classical in
set_option maxHeartbeats 3200000 in
set_option synthInstance.maxHeartbeats 1600000 in
theorem pin_harness
    (p M : ℕ) [Fact p.Prime] [NeZero M] (H : Subgroup (ZMod M)ˣ) (hpM : p ∣ M) (hpM2 : ¬ p ^ 2 ∣ M)
    (hHp : ∀ u : (ZMod M)ˣ, ZMod.unitsMap (Nat.div_dvd_of_dvd hpM) u = 1 → u ∈ H) [NeZero (M / p)]
    (A : ValuationSubring (AlgebraicClosure ℚ)) (hA : A.LiesOverPrime p)
    [CharP (ResidueField ↥A) p] [IsAlgClosed (ResidueField ↥A)]
    (θ : ↥(xHFunctionFieldBar M H) ≃ₐ[AlgebraicClosure ℚ] ↥(xHFunctionFieldBar M H))
    (α : ↥(xHFunctionFieldBar (M / p) (infSubgroup p M H hpM)) →ₐ[AlgebraicClosure ℚ] ↥(xHFunctionFieldBar M H))
    (hα : α.IsIntegral) (hβ : (θ.toAlgHom.comp α).IsIntegral)
    (hα_coe : ∀ u, ((α u : ↥(xHFunctionFieldBar M H)) : LaurentSeries (AlgebraicClosure ℚ)) = (u : LaurentSeries (AlgebraicClosure ℚ)))
    (pb : (ZMod (M / p))ˣ) (hpb : ((pb : (ZMod (M / p))ˣ) : ZMod (M / p)) = (p : ZMod (M / p)))
    (δ : Place (ResidueField ↥A) (Fbar p M H hpM (ResidueField ↥A)) → Place (ResidueField ↥A) (Fbar p M H hpM (ResidueField ↥A)))
    (hδ : ∀ v, δ v = SemilinearAut.ofAlgAut (diamondActionModL (ResidueField ↥A) (M / p) (infSubgroup p M H hpM) (CuspForm.gammaLift (M / p) pb)) • v)
    (SS : Finset (Place (ResidueField ↥A) (Fbar p M H hpM (ResidueField ↥A)) × Place (ResidueField ↥A) (Fbar p M H hpM (ResidueField ↥A))))
    (hSS : ∀ s, s ∈ SS ↔ s ∈ ssNodePairsQExp (ResidueField ↥A) (ΓN p M H hpM) p)
    (Psp : JHPlaceSpecialization p M H hpM A) (Rpd : JHPlaceSpecialization.ProlongationDatum Psp θ)

    (hFix : ∀ y ∈ ssPlacesQExp (ResidueField ↥A) (ΓN p M H hpM) p,
      JHPlaceSpecialization.Fixed p M H hpM A δ y ∧
        JHPlaceSpecialization.Fixed p M H hpM A δ (qExpFrobeniusPlaceModL (ResidueField ↥A) (ΓN p M H hpM) p y))
    (hTD : Psp.TypeDichotomy α (θ.toAlgHom.comp α) hα hβ δ)
    (hmodel : Rpd.IsModel α (θ.toAlgHom.comp α) hα hβ δ) (hO : Rpd.OrderLawFixed α (θ.toAlgHom.comp α) hα hβ δ)
    (hreg : Rpd.RegularityLaw α (θ.toAlgHom.comp α) hα hβ δ SS) (hnv : Rpd.NodeValueLaw α (θ.toAlgHom.comp α) hα hβ δ SS)

    (hθgal : ∀ (σ : AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ) (f : ↥(xHFunctionFieldBar M H)),
      θ (arithmeticGalois (L := AlgebraicClosure ℚ) (xHFunctionField M H) σ • f) =
        arithmeticGalois (L := AlgebraicClosure ℚ) (xHFunctionField M H) σ • θ f)
    (hβ_coe : ∀ u, (((θ.toAlgHom.comp α) u : ↥(xHFunctionFieldBar M H)) : LaurentSeries (AlgebraicClosure ℚ)) = qExpand (AlgebraicClosure ℚ) p (u : LaurentSeries (AlgebraicClosure ℚ)))

    (hFixFin : {v : Place (ResidueField ↥A) (JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A)) | JHPlaceSpecialization.Fixed (p := p) (M := M) (H := H) (hpM := hpM) (A := A) δ v}.Finite)

    (hLFst : ∀ (Q Q' : Place (AlgebraicClosure ℚ) ↥(xHFunctionFieldBar M H)), Psp.IsStrictFst α (θ.toAlgHom.comp α) hα hβ δ Q → Psp.IsStrictFst α (θ.toAlgHom.comp α) hα hβ δ Q' →
      Psp.reduceFst α hα Q' = Psp.reduceFst α hα Q → Q' ≠ Q → JHPlaceSpecialization.IsAffinePlace p M H hpM A (Psp.reduceFst α hα Q) →
      ∀ (n : ℕ), (n : (ResidueField ↥A)) ≠ 0 → ∀ (g : ↥(xHFunctionFieldBar M H)) (hg₁ : g ∈ Rpd.R₁.integers), Rpd.R₁.residue ⟨g, hg₁⟩ ≠ 0 →
      Q.ord g = -(n : ℤ) → Q'.ord g = n →
      (∀ W : Place (AlgebraicClosure ℚ) ↥(xHFunctionFieldBar M H), Psp.IsStrictFst α (θ.toAlgHom.comp α) hα hβ δ W → Psp.reduceFst α hα W = Psp.reduceFst α hα Q → W ≠ Q → W ≠ Q' → W.ord g = 0) →
      ∀ (e : ↥A) (ε : ↥(xHFunctionFieldBar M H)) (hε₁ : ε ∈ Rpd.R₁.integers), Rpd.R₁.residue ⟨ε, hε₁⟩ ≠ 0 →
      g = 1 + algebraMap (AlgebraicClosure ℚ) ↥(xHFunctionFieldBar M H) (e : AlgebraicClosure ℚ) * ε →
      -1 ≤ (Psp.reduceFst α hα Q).ord (Rpd.R₁.residue ⟨ε, hε₁⟩ : (JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A))))
    (hLSnd : ∀ (Q Q' : Place (AlgebraicClosure ℚ) ↥(xHFunctionFieldBar M H)), Psp.IsStrictSnd α (θ.toAlgHom.comp α) hα hβ δ Q → Psp.IsStrictSnd α (θ.toAlgHom.comp α) hα hβ δ Q' →
      Psp.reduceSnd (θ.toAlgHom.comp α) hβ δ Q' = Psp.reduceSnd (θ.toAlgHom.comp α) hβ δ Q → Q' ≠ Q → JHPlaceSpecialization.IsAffinePlace p M H hpM A (Psp.reduceSnd (θ.toAlgHom.comp α) hβ δ Q) →
      ∀ (n : ℕ), (n : (ResidueField ↥A)) ≠ 0 → ∀ (g : ↥(xHFunctionFieldBar M H)) (hg₂ : g ∈ Rpd.R₂.integers), Rpd.R₂.residue ⟨g, hg₂⟩ ≠ 0 →
      Q.ord g = -(n : ℤ) → Q'.ord g = n →
      (∀ W : Place (AlgebraicClosure ℚ) ↥(xHFunctionFieldBar M H), Psp.IsStrictSnd α (θ.toAlgHom.comp α) hα hβ δ W → Psp.reduceSnd (θ.toAlgHom.comp α) hβ δ W = Psp.reduceSnd (θ.toAlgHom.comp α) hβ δ Q → W ≠ Q → W ≠ Q' → W.ord g = 0) →
      ∀ (e : ↥A) (ε : ↥(xHFunctionFieldBar M H)) (hε₂ : ε ∈ Rpd.R₂.integers), Rpd.R₂.residue ⟨ε, hε₂⟩ ≠ 0 →
      g = 1 + algebraMap (AlgebraicClosure ℚ) ↥(xHFunctionFieldBar M H) (e : AlgebraicClosure ℚ) * ε →
      -1 ≤ (Psp.reduceSnd (θ.toAlgHom.comp α) hβ δ Q).ord (Rpd.R₂.residue ⟨ε, hε₂⟩ : (JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A))))

    (hUnit : ∃ (u₁ u₂ : ↥(xHFunctionFieldBar M H)) (D₁ D₂ : Divisor (AlgebraicClosure ℚ) ↥(xHFunctionFieldBar M H)),
      (∀ W, D₁ W = W.ord u₁) ∧ (∀ W, D₂ W = W.ord u₂) ∧

      (∃ h₁ : u₁ ∈ Rpd.R₁.integers, Rpd.R₁.residue ⟨u₁, h₁⟩ ≠ 0 ∧ u₁⁻¹ ∈ Rpd.R₁.integers ∧
        (∀ v : Place (ResidueField ↥A) (JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A)), ¬ JHPlaceSpecialization.Fixed (p := p) (M := M) (H := H) (hpM := hpM) (A := A) δ v →
          Finsupp.mapDomain (Psp.reduceFst α hα) (Psp.fstDiv α (θ.toAlgHom.comp α) hα hβ δ D₁) v = v.ord (Rpd.R₁.residue ⟨u₁, h₁⟩ : (JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A)))) ∧
        (∀ C : Place (AlgebraicClosure ℚ) ↥(xHFunctionFieldBar M H), JHPlaceSpecialization.IsInftySide (p := p) (M := M) (H := H) (A := A) C →
          Finsupp.mapDomain (Psp.reduceFst α hα) (D₁.filter (JHPlaceSpecialization.IsInftySide (p := p) (M := M) (H := H) (A := A))) (Psp.reduceFst α hα C) =
            (Psp.reduceFst α hα C).ord (Rpd.R₁.residue ⟨u₁, h₁⟩ : (JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A))))) ∧
      (∀ f : ↥(xHFunctionFieldBar M H), f ≠ 0 → ∃ (m : ℕ) (j : ℤ), m ≠ 0 ∧
        ∃ h₂ : f ^ m * u₁ ^ j ∈ Rpd.R₂.integers, Rpd.R₂.residue ⟨f ^ m * u₁ ^ j, h₂⟩ ≠ 0) ∧

      (∃ h₂ : u₂ ∈ Rpd.R₂.integers, Rpd.R₂.residue ⟨u₂, h₂⟩ ≠ 0 ∧ u₂⁻¹ ∈ Rpd.R₂.integers ∧
        (∀ v : Place (ResidueField ↥A) (JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A)), ¬ JHPlaceSpecialization.Fixed (p := p) (M := M) (H := H) (hpM := hpM) (A := A) δ v →
          Finsupp.mapDomain (Psp.reduceSnd (θ.toAlgHom.comp α) hβ δ) (Psp.sndDiv α (θ.toAlgHom.comp α) hα hβ δ D₂) v = v.ord (Rpd.R₂.residue ⟨u₂, h₂⟩ : (JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A)))) ∧
        (∀ C : Place (AlgebraicClosure ℚ) ↥(xHFunctionFieldBar M H), JHPlaceSpecialization.IsZeroSide (p := p) (M := M) (H := H) (A := A) C →
          Finsupp.mapDomain (Psp.reduceSnd (θ.toAlgHom.comp α) hβ δ) (D₂.filter (JHPlaceSpecialization.IsZeroSide (p := p) (M := M) (H := H) (A := A))) (Psp.reduceSnd (θ.toAlgHom.comp α) hβ δ C) =
            (Psp.reduceSnd (θ.toAlgHom.comp α) hβ δ C).ord (Rpd.R₂.residue ⟨u₂, h₂⟩ : (JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A))))) ∧
      (∀ f : ↥(xHFunctionFieldBar M H), f ≠ 0 → ∃ (m : ℕ) (j : ℤ), m ≠ 0 ∧
        ∃ h₁ : f ^ m * u₂ ^ j ∈ Rpd.R₁.integers, Rpd.R₁.residue ⟨f ^ m * u₂ ^ j, h₁⟩ ≠ 0))
    (hcusp : ∀ w : Place (ResidueField ↥A) (JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A)),
      ¬ (JHPlaceSpecialization.IsAffinePlace (p := p) (M := M) (H := H) (hpM := hpM) (A := A)) w →
        (∃ C, (JHPlaceSpecialization.IsInftySide (p := p) (M := M) (H := H) (A := A)) C ∧ Psp.reduceFst α hα C = w) ∧
        (∃ C, (JHPlaceSpecialization.IsZeroSide (p := p) (M := M) (H := H) (A := A)) C ∧ Psp.reduceSnd (θ.toAlgHom.comp α) hβ δ C = w))

    (horientInf : ∀ C : Place (AlgebraicClosure ℚ) ↥(xHFunctionFieldBar M H), JHPlaceSpecialization.IsInftySide (p := p) (M := M) (H := H) (A := A) C →
      δ (qExpFrobeniusPlaceModL (ResidueField ↥A) (JHNeronObjectAtP.ΓN p M H hpM) p (Psp.reduceFst α hα C)) = Psp.reduceSnd (θ.toAlgHom.comp α) hβ δ C)
    (horient0 : ∀ C : Place (AlgebraicClosure ℚ) ↥(xHFunctionFieldBar M H), JHPlaceSpecialization.IsZeroSide (p := p) (M := M) (H := H) (A := A) C →
      Psp.reduceFst α hα C = qExpFrobeniusPlaceModL (ResidueField ↥A) (JHNeronObjectAtP.ΓN p M H hpM) p (Psp.reduceSnd (θ.toAlgHom.comp α) hβ δ C))

    (e : ↥SS → ℕ) (he : ∀ s, 0 < e s)
    (hAnn : ∀ s : ↥SS, ∃ An : AlgebraicCurve.Annulus A ↥(xHFunctionFieldBar M H),
      (∀ W : Place (AlgebraicClosure ℚ) ↥(xHFunctionFieldBar M H),
        W ∈ An.dom ↔ (Psp.reduceFst α hα W = s.1.1 ∧ ¬ Psp.IsStrictFst α (θ.toAlgHom.comp α) hα hβ δ W ∧ ¬ Psp.IsStrictSnd α (θ.toAlgHom.comp α) hα hβ δ W)) ∧
      (∃ u : ↥A, IsUnit u ∧ An.modulus = ((p : ℕ) : ↥A) ^ (e s) * u) ∧
      (∀ σ : AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ, σ ∈ A.inertiaSubgroupIn ℚ →
        (arithmeticGalois (L := AlgebraicClosure ℚ) (xHFunctionField M H) σ) • An.param = An.param) ∧
      algebraMap (AlgebraicClosure ℚ) ↥(xHFunctionFieldBar M H) ((An.modulus : AlgebraicClosure ℚ))⁻¹ * An.param ∈ Rpd.R₁.integers ∧
      (∃ h₂ : An.param ∈ Rpd.R₂.integers, Rpd.R₂.residue ⟨An.param, h₂⟩ ≠ 0) ∧

      (∃ h₂ : An.param ∈ Rpd.R₂.integers, s.1.2.ord (Rpd.R₂.residue ⟨An.param, h₂⟩) = 1 ∧
        ∀ (f : ↥(xHFunctionFieldBar M H)) (hf : f ∈ Rpd.R₂.integers), Rpd.R₂.residue ⟨f, hf⟩ ≠ 0 →
          (∀ P ∈ An.dom, P.ord f = 0) → ∀ P ∈ An.dom,
            ∃ h : P.evalAt f * (P.evalAt An.param) ^ (-(s.1.2.ord (Rpd.R₂.residue ⟨f, hf⟩))) ∈ A, IsUnit (⟨_, h⟩ : ↥A)) ∧
      (∃ h₁ : algebraMap (AlgebraicClosure ℚ) ↥(xHFunctionFieldBar M H) ((An.modulus : ↥A) : AlgebraicClosure ℚ) * An.param⁻¹ ∈ Rpd.R₁.integers,
        s.1.1.ord (Rpd.R₁.residue ⟨_, h₁⟩) = 1 ∧
        ∀ (f : ↥(xHFunctionFieldBar M H)) (hf : f ∈ Rpd.R₁.integers), Rpd.R₁.residue ⟨f, hf⟩ ≠ 0 →
          (∀ P ∈ An.dom, P.ord f = 0) → ∀ P ∈ An.dom,
            ∃ h : P.evalAt f * (P.evalAt (algebraMap (AlgebraicClosure ℚ) ↥(xHFunctionFieldBar M H) ((An.modulus : ↥A) : AlgebraicClosure ℚ) * An.param⁻¹)) ^
              (-(s.1.1.ord (Rpd.R₁.residue ⟨f, hf⟩))) ∈ A, IsUnit (⟨_, h⟩ : ↥A)))

    (hVSlope : ∀ An : ↥SS → AlgebraicCurve.Annulus A ↥(xHFunctionFieldBar M H),
      (∀ s : ↥SS, ((∀ W : Place (AlgebraicClosure ℚ) ↥(xHFunctionFieldBar M H),
            W ∈ (An s).dom ↔ (Psp.reduceFst α hα W = s.1.1 ∧ ¬ Psp.IsStrictFst α (θ.toAlgHom.comp α) hα hβ δ W ∧ ¬ Psp.IsStrictSnd α (θ.toAlgHom.comp α) hα hβ δ W)) ∧
          (∃ u : ↥A, IsUnit u ∧ (An s).modulus = ((p : ℕ) : ↥A) ^ (e s) * u) ∧
          (∀ σ : AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ, σ ∈ A.inertiaSubgroupIn ℚ →
            (arithmeticGalois (L := AlgebraicClosure ℚ) (xHFunctionField M H) σ) • (An s).param = (An s).param) ∧
          algebraMap (AlgebraicClosure ℚ) ↥(xHFunctionFieldBar M H) (((An s).modulus : AlgebraicClosure ℚ))⁻¹ * (An s).param ∈ Rpd.R₁.integers ∧
          (∃ h₂ : (An s).param ∈ Rpd.R₂.integers, Rpd.R₂.residue ⟨(An s).param, h₂⟩ ≠ 0) ∧

          (∃ h₂ : (An s).param ∈ Rpd.R₂.integers, s.1.2.ord (Rpd.R₂.residue ⟨(An s).param, h₂⟩) = 1 ∧
            ∀ (f : ↥(xHFunctionFieldBar M H)) (hf : f ∈ Rpd.R₂.integers), Rpd.R₂.residue ⟨f, hf⟩ ≠ 0 →
              (∀ P ∈ (An s).dom, P.ord f = 0) → ∀ P ∈ (An s).dom,
                ∃ h : P.evalAt f * (P.evalAt (An s).param) ^ (-(s.1.2.ord (Rpd.R₂.residue ⟨f, hf⟩))) ∈ A, IsUnit (⟨_, h⟩ : ↥A)) ∧
          (∃ h₁ : algebraMap (AlgebraicClosure ℚ) ↥(xHFunctionFieldBar M H) (((An s).modulus : ↥A) : AlgebraicClosure ℚ) * (An s).param⁻¹ ∈ Rpd.R₁.integers,
            s.1.1.ord (Rpd.R₁.residue ⟨_, h₁⟩) = 1 ∧
            ∀ (f : ↥(xHFunctionFieldBar M H)) (hf : f ∈ Rpd.R₁.integers), Rpd.R₁.residue ⟨f, hf⟩ ≠ 0 →
              (∀ P ∈ (An s).dom, P.ord f = 0) → ∀ P ∈ (An s).dom,
                ∃ h : P.evalAt f * (P.evalAt (algebraMap (AlgebraicClosure ℚ) ↥(xHFunctionFieldBar M H) (((An s).modulus : ↥A) : AlgebraicClosure ℚ) * (An s).param⁻¹)) ^
                  (-(s.1.1.ord (Rpd.R₁.residue ⟨f, hf⟩))) ∈ A, IsUnit (⟨_, h⟩ : ↥A)))) →
      ∀ k : ℕ, (∀ s : ↥SS, e s ∣ k) →
        ∃ (f : ↥(xHFunctionFieldBar M H)) (c : AlgebraicClosure ℚ) (hc : c • f ∈ Rpd.R₁.integers),
          f ≠ 0 ∧ Rpd.R₁.residue ⟨c • f, hc⟩ ≠ 0 ∧
          (∀ G : Divisor (AlgebraicClosure ℚ) ↥(xHFunctionFieldBar M H), (∀ V, G V = V.ord f) → Psp.IsGoodDiv α (θ.toAlgHom.comp α) hα hβ δ G) ∧
          (∀ V : Place (AlgebraicClosure ℚ) ↥(xHFunctionFieldBar M H), JHPlaceSpecialization.Fixed (p := p) (M := M) (H := H) (hpM := hpM) (A := A) δ (Psp.reduceFst α hα V) →
            (∀ s ∈ SS, Psp.reduceFst α hα V ≠ s.1) → V.ord f = 0) ∧
          (∀ v : Place (ResidueField ↥A) (Fbar p M H hpM (ResidueField ↥A)), JHPlaceSpecialization.Fixed (p := p) (M := M) (H := H) (hpM := hpM) (A := A) δ v → (∀ s ∈ SS, v ≠ s.1) →
            v.ord (Rpd.R₁.residue ⟨c • f, hc⟩ : Fbar p M H hpM (ResidueField ↥A)) = 0) ∧
          (∀ s : ↥SS, ∃ a : AlgebraicClosure ℚ, a ≠ 0 ∧ ∀ P ∈ (An s).dom, P.ord f = 0 ∧
            ∃ h : P.evalAt f * a * (P.evalAt (An s).param) ^ (-((k / e s : ℕ) : ℤ)) ∈ A, IsUnit (⟨_, h⟩ : ↥A)))

    (hFixReadFst : ∀ (g : ↥(xHFunctionFieldBar M H)) (hg : g ∈ Rpd.R₁.integers), Rpd.R₁.residue ⟨g, hg⟩ ≠ 0 →
      ∀ v : Place (ResidueField ↥A) (Fbar p M H hpM (ResidueField ↥A)), JHPlaceSpecialization.Fixed (p := p) (M := M) (H := H) (hpM := hpM) (A := A) δ v → (∀ s ∈ SS, v ≠ s.1) →
        (∀ V : Place (AlgebraicClosure ℚ) ↥(xHFunctionFieldBar M H), Psp.reduceFst α hα V = v → V.ord g = 0) →
        v.ord (Rpd.R₁.residue ⟨g, hg⟩ : Fbar p M H hpM (ResidueField ↥A)) = 0)
    (hFixReadSnd : ∀ (g : ↥(xHFunctionFieldBar M H)) (hg : g ∈ Rpd.R₂.integers), Rpd.R₂.residue ⟨g, hg⟩ ≠ 0 →
      ∀ v : Place (ResidueField ↥A) (Fbar p M H hpM (ResidueField ↥A)), JHPlaceSpecialization.Fixed (p := p) (M := M) (H := H) (hpM := hpM) (A := A) δ v → (∀ s ∈ SS, v ≠ s.2) →
        (∀ V : Place (AlgebraicClosure ℚ) ↥(xHFunctionFieldBar M H), Psp.reduceSnd (θ.toAlgHom.comp α) hβ δ V = v → V.ord g = 0) →
        v.ord (Rpd.R₂.residue ⟨g, hg⟩ : Fbar p M H hpM (ResidueField ↥A)) = 0)

    (hFixRegFst : ∀ (g : ↥(xHFunctionFieldBar M H)) (hg : g ∈ Rpd.R₁.integers), Rpd.R₁.residue ⟨g, hg⟩ ≠ 0 →
      ∀ v : Place (ResidueField ↥A) (JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A)), JHPlaceSpecialization.Fixed (p := p) (M := M) (H := H) (hpM := hpM) (A := A) δ v → JHPlaceSpecialization.IsAffinePlace (p := p) (M := M) (H := H) (hpM := hpM) (A := A) v → (∀ s ∈ SS, v ≠ s.1) →
        (∀ V : Place (AlgebraicClosure ℚ) ↥(xHFunctionFieldBar M H), Psp.reduceFst α hα V = v → 0 ≤ V.ord g) →
        0 ≤ v.ord (Rpd.R₁.residue ⟨g, hg⟩ : JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A)))
    (hFixRegSnd : ∀ (g : ↥(xHFunctionFieldBar M H)) (hg : g ∈ Rpd.R₂.integers), Rpd.R₂.residue ⟨g, hg⟩ ≠ 0 →
      ∀ v : Place (ResidueField ↥A) (JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A)), JHPlaceSpecialization.Fixed (p := p) (M := M) (H := H) (hpM := hpM) (A := A) δ v → JHPlaceSpecialization.IsAffinePlace (p := p) (M := M) (H := H) (hpM := hpM) (A := A) v → (∀ s ∈ SS, v ≠ s.2) →
        (∀ V : Place (AlgebraicClosure ℚ) ↥(xHFunctionFieldBar M H), Psp.reduceSnd (θ.toAlgHom.comp α) hβ δ V = v → 0 ≤ V.ord g) →
        0 ≤ v.ord (Rpd.R₂.residue ⟨g, hg⟩ : JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A)))

    (An : ↥SS → AlgebraicCurve.Annulus A ↥(xHFunctionFieldBar M H))
    (hAn : ∀ s : ↥SS,
      (∀ W : Place (AlgebraicClosure ℚ) ↥(xHFunctionFieldBar M H),
        W ∈ (An s).dom ↔ (Psp.reduceFst α hα W = s.1.1 ∧ ¬ Psp.IsStrictFst α (θ.toAlgHom.comp α) hα hβ δ W ∧ ¬ Psp.IsStrictSnd α (θ.toAlgHom.comp α) hα hβ δ W)) ∧
      (∃ u : ↥A, IsUnit u ∧ (An s).modulus = ((p : ℕ) : ↥A) ^ (e s) * u) ∧
      (∀ σ : AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ, σ ∈ A.inertiaSubgroupIn ℚ →
        (arithmeticGalois (L := AlgebraicClosure ℚ) (xHFunctionField M H) σ) • (An s).param = (An s).param) ∧
      algebraMap (AlgebraicClosure ℚ) ↥(xHFunctionFieldBar M H) (((An s).modulus : AlgebraicClosure ℚ))⁻¹ * (An s).param ∈ Rpd.R₁.integers ∧
      (∃ h₂ : (An s).param ∈ Rpd.R₂.integers, Rpd.R₂.residue ⟨(An s).param, h₂⟩ ≠ 0) ∧

      (∃ h₂ : (An s).param ∈ Rpd.R₂.integers, s.1.2.ord (Rpd.R₂.residue ⟨(An s).param, h₂⟩) = 1 ∧
        ∀ (f : ↥(xHFunctionFieldBar M H)) (hf : f ∈ Rpd.R₂.integers), Rpd.R₂.residue ⟨f, hf⟩ ≠ 0 →
          (∀ P ∈ (An s).dom, P.ord f = 0) → ∀ P ∈ (An s).dom,
            ∃ h : P.evalAt f * (P.evalAt (An s).param) ^ (-(s.1.2.ord (Rpd.R₂.residue ⟨f, hf⟩))) ∈ A, IsUnit (⟨_, h⟩ : ↥A)) ∧
      (∃ h₁ : algebraMap (AlgebraicClosure ℚ) ↥(xHFunctionFieldBar M H) (((An s).modulus : ↥A) : AlgebraicClosure ℚ) * (An s).param⁻¹ ∈ Rpd.R₁.integers,
        s.1.1.ord (Rpd.R₁.residue ⟨_, h₁⟩) = 1 ∧
        ∀ (f : ↥(xHFunctionFieldBar M H)) (hf : f ∈ Rpd.R₁.integers), Rpd.R₁.residue ⟨f, hf⟩ ≠ 0 →
          (∀ P ∈ (An s).dom, P.ord f = 0) → ∀ P ∈ (An s).dom,
            ∃ h : P.evalAt f * (P.evalAt (algebraMap (AlgebraicClosure ℚ) ↥(xHFunctionFieldBar M H) (((An s).modulus : ↥A) : AlgebraicClosure ℚ) * (An s).param⁻¹)) ^
              (-(s.1.1.ord (Rpd.R₁.residue ⟨f, hf⟩))) ∈ A, IsUnit (⟨_, h⟩ : ↥A)))
    (pos : ↥SS → Place (AlgebraicClosure ℚ) ↥(xHFunctionFieldBar M H) → ℚ)
    (hpos : JHPlaceSpecialization.AnnulusPositionLaw SS e An pos)
    (hposσ : ∀ (s : ↥SS), ∀ σ ∈ A.inertiaSubgroupIn ℚ, ∀ V : Place (AlgebraicClosure ℚ) ↥(xHFunctionFieldBar M H),
      pos s ((arithmeticGalois (L := AlgebraicClosure ℚ) (xHFunctionField M H) σ) • V) = pos s V)
    (hposD : ∀ (s : ↥SS) (d : ℕ), 0 < d → d < e s → ∃ V ∈ (An s).dom,
      (∀ σ ∈ A.inertiaSubgroupIn ℚ, (arithmeticGalois (L := AlgebraicClosure ℚ) (xHFunctionField M H) σ) • V = V) ∧ pos s V = d)

    (dat : JHPlaceSpecialization.TwistedFibreDatum (p := p) (M := M) (H := H) (hpM := hpM) (A := A) SS)

    (hunifFst : ∀ s : ↥SS,
      (∀ v : Place (ResidueField ↥A) (JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A)), (Finsupp.single (s : Place (ResidueField ↥A) (JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A)) × Place (ResidueField ↥A) (JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A))).1 (1 : ℤ) + dat.corrFst s) v = v.ord (dat.unifFst s)) ∧
      (∀ s' ∈ SS, dat.corrFst s s'.1 = 0 ∧ dat.corrFst s s'.2 = 0) ∧ Divisor.degree (dat.corrFst s) = -1)
    (hunifSnd : ∀ s : ↥SS,
      (∀ v : Place (ResidueField ↥A) (JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A)), (Finsupp.single (s : Place (ResidueField ↥A) (JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A)) × Place (ResidueField ↥A) (JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A))).2 (1 : ℤ) + dat.corrSnd s) v = v.ord (dat.unifSnd s)) ∧
      (∀ s' ∈ SS, dat.corrSnd s s'.1 = 0 ∧ dat.corrSnd s s'.2 = 0) ∧ Divisor.degree (dat.corrSnd s) = -1)

    (hu0 : ∀ s : ↥SS, ∃ u : ↥A, IsUnit u ∧ (An s).modulus = ((p : ℕ) : ↥A) ^ (e s) * u ∧ IsLocalRing.residue ↥A u = dat.u0 s)

    (hlam : ∀ (s : ↥SS) (h₁ : JHPlaceSpecialization.flipParam SS An s ∈ Rpd.R₁.integers),
      (s : Place (ResidueField ↥A) (JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A)) × Place (ResidueField ↥A) (JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A))).1.HasValue
        ((Rpd.R₁.residue ⟨_, h₁⟩ : JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A)) / dat.unifFst s) (dat.lam s : ResidueField ↥A))
    (hmu : ∀ (s : ↥SS) (h₂ : (An s).param ∈ Rpd.R₂.integers),
      (s : Place (ResidueField ↥A) (JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A)) × Place (ResidueField ↥A) (JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A))).2.HasValue
        ((Rpd.R₂.residue ⟨_, h₂⟩ : JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A)) / dat.unifSnd s) (dat.mu s : ResidueField ↥A))
    (X : ↥(Divisor.degZero (K := AlgebraicClosure ℚ) (F := ↥(xHFunctionFieldBar M H))))
    (hXst : ∀ σ ∈ A.inertiaSubgroupIn ℚ, (arithmeticGalois (L := AlgebraicClosure ℚ) (xHFunctionField M H) σ) • (X : Divisor (AlgebraicClosure ℚ) ↥(xHFunctionFieldBar M H)) = X)
    (hXsupp : ∀ V ∈ (X : Divisor (AlgebraicClosure ℚ) ↥(xHFunctionFieldBar M H)).support,
      (Psp.IsStrictFst α (θ.toAlgHom.comp α) hα hβ δ V ∨ Psp.IsStrictSnd α (θ.toAlgHom.comp α) hα hβ δ V ∨ ∃ s ∈ SS, Psp.reduceFst α hα V = s.1))
    (a : JHPlaceSpecialization.TwistVec ↥SS)
    (ha : Psp.IsTwistOf α (θ.toAlgHom.comp α) hα hβ δ SS e An pos a (X : Divisor (AlgebraicClosure ℚ) ↥(xHFunctionFieldBar M H)))
    (hadm : Psp.twistSpData α (θ.toAlgHom.comp α) hα hβ δ SS e An pos dat a (X : Divisor (AlgebraicClosure ℚ) ↥(xHFunctionFieldBar M H)) ∈ GluingData.admissible SS)
    (hsp : GluedPic0.mk SS ⟨Psp.twistSpData α (θ.toAlgHom.comp α) hα hβ δ SS e An pos dat a (X : Divisor (AlgebraicClosure ℚ) ↥(xHFunctionFieldBar M H)), hadm⟩ = 0)

    {d₁ d₂ : ℕ}
    (Q₁ : Fin d₁ → Place (AlgebraicClosure ℚ) ↥(xHFunctionFieldBar M H)) (Q₂ : Fin d₂ → Place (AlgebraicClosure ℚ) ↥(xHFunctionFieldBar M H))
    (hQ₁ : ∀ i, Psp.IsStrictFst α (θ.toAlgHom.comp α) hα hβ δ (Q₁ i)) (hQ₂ : ∀ j, Psp.IsStrictSnd α (θ.toAlgHom.comp α) hα hβ δ (Q₂ j))
    (hinj₁ : Function.Injective fun i => Psp.reduceFst α hα (Q₁ i))
    (hinj₂ : Function.Injective fun j => Psp.reduceSnd (θ.toAlgHom.comp α) hβ δ (Q₂ j))
    (hQ₁I : ∀ i, (∀ σ ∈ A.inertiaSubgroupIn ℚ, (arithmeticGalois (L := AlgebraicClosure ℚ) (xHFunctionField M H) σ) • Q₁ i = Q₁ i)) (hQ₂I : ∀ j, (∀ σ ∈ A.inertiaSubgroupIn ℚ, (arithmeticGalois (L := AlgebraicClosure ℚ) (xHFunctionField M H) σ) • Q₂ j = Q₂ j))
    {T₁ T₂ : Finset (Place (ResidueField ↥A) (JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A)))}
    (hT₁ : ∀ v, v ∈ T₁ ↔ ∃ i, Psp.reduceFst α hα (Q₁ i) = v)
    (hT₂ : ∀ v, v ∈ T₂ ↔ ∃ j, Psp.reduceSnd (θ.toAlgHom.comp α) hβ δ (Q₂ j) = v)
    (hT₁aff : ∀ v ∈ T₁, JHPlaceSpecialization.IsAffinePlace (p := p) (M := M) (H := H) (hpM := hpM) (A := A) v)
    (hT₂aff : ∀ v ∈ T₂, JHPlaceSpecialization.IsAffinePlace (p := p) (M := M) (H := H) (hpM := hpM) (A := A) v)
    (B : Finset (Place (ResidueField ↥A) (JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A)))) (hB : ∀ s ∈ SS, s.1 ∈ B ∧ s.2 ∈ B)
    (hT₁B : Disjoint T₁ B) (hT₂B : Disjoint T₂ B)
    (hgp₁ : ∀ h : JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A),
      (∀ v : Place (ResidueField ↥A) (JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A)), v ∉ T₁ → 0 ≤ v.ord h) → (∀ v ∈ T₁, -1 ≤ v.ord h) →
      (∀ w ∈ (SS.image Prod.fst), w.HasValue h 0) → h = 0)
    (hgp₂ : ∀ h : JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A),
      (∀ v : Place (ResidueField ↥A) (JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A)), v ∉ T₂ → 0 ≤ v.ord h) → (∀ v ∈ T₂, -1 ≤ v.ord h) →
      ∃ c : ResidueField ↥A, h = algebraMap (ResidueField ↥A) (JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A)) c)
    (hdeg : d₁ + d₂ = genusFF (AlgebraicClosure ℚ) ↥(xHFunctionFieldBar M H))

    (E : Divisor (AlgebraicClosure ℚ) ↥(xHFunctionFieldBar M H)) (hE0 : 0 ≤ E)
    (f : ↥(xHFunctionFieldBar M H)) (hf0 : f ≠ 0)
    (hdivf : ∀ V, (E - (∑ i, Finsupp.single (Q₁ i) (1 : ℤ) + ∑ j, Finsupp.single (Q₂ j) (1 : ℤ)) - (X : Divisor (AlgebraicClosure ℚ) ↥(xHFunctionFieldBar M H))) V = V.ord f)

    (hCS : ∃ δ' : ℚ,

      (∀ (c : AlgebraicClosure ℚ) (h : c • f ∈ Rpd.R₁.integers), Rpd.R₁.residue ⟨c • f, h⟩ ≠ 0 →
        ∀ s : ↥SS, δ' ≤ (e s : ℚ) * ((((s : Place (ResidueField ↥A) (JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A)) × Place (ResidueField ↥A) (JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A))).1.ord (Rpd.R₁.residue ⟨c • f, h⟩ : JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A)) : ℤ) : ℚ) + (JHPlaceSpecialization.twistEndOrderFst SS e An pos a (X : Divisor (AlgebraicClosure ℚ) ↥(xHFunctionFieldBar M H)) s : ℚ))) ∧

      (∀ (c : AlgebraicClosure ℚ) (h : c • f ∈ Rpd.R₂.integers), Rpd.R₂.residue ⟨c • f, h⟩ ≠ 0 →
        ∀ s : ↥SS, -((e s : ℚ) * ((((s : Place (ResidueField ↥A) (JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A)) × Place (ResidueField ↥A) (JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A))).2.ord (Rpd.R₂.residue ⟨c • f, h⟩ : JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A)) : ℤ) : ℚ) + (JHPlaceSpecialization.twistEndOrderSnd SS e An pos a (X : Divisor (AlgebraicClosure ℚ) ↥(xHFunctionFieldBar M H)) s : ℚ))) ≤ δ') ∧

      (∃ (c₁ : AlgebraicClosure ℚ) (h₁ : c₁ • f ∈ Rpd.R₁.integers) (c₂ : AlgebraicClosure ℚ) (h₂ : c₂ • f ∈ Rpd.R₂.integers),
        Rpd.R₁.residue ⟨c₁ • f, h₁⟩ ≠ 0 ∧ Rpd.R₂.residue ⟨c₂ • f, h₂⟩ ≠ 0 ∧
        ∀ (g₁ g₂ : JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A)) (av bv : ↥SS → (ResidueField ↥A)ˣ),
          (∀ v, (Psp.twistSpData α (θ.toAlgHom.comp α) hα hβ δ SS e An pos dat a (X : Divisor (AlgebraicClosure ℚ) ↥(xHFunctionFieldBar M H))).1 v = v.ord g₁) →
          (∀ v, (Psp.twistSpData α (θ.toAlgHom.comp α) hα hβ δ SS e An pos dat a (X : Divisor (AlgebraicClosure ℚ) ↥(xHFunctionFieldBar M H))).2.1 v = v.ord g₂) →
          (∀ s : ↥SS,
            (s : Place (ResidueField ↥A) (JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A)) × Place (ResidueField ↥A) (JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A))).1.HasValue g₁ (av s) ∧ (s : Place (ResidueField ↥A) (JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A)) × Place (ResidueField ↥A) (JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A))).2.HasValue g₂ (bv s)) →
          ((Psp.twistSpData α (θ.toAlgHom.comp α) hα hβ δ SS e An pos dat a (X : Divisor (AlgebraicClosure ℚ) ↥(xHFunctionFieldBar M H))).2.2 = fun s => Additive.ofMul (av s / bv s)) →
          ∀ s : ↥SS, δ' = 0 →
            (s : Place (ResidueField ↥A) (JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A)) × Place (ResidueField ↥A) (JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A))).2.ord (Rpd.R₂.residue ⟨c₂ • f, h₂⟩ : JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A)) + JHPlaceSpecialization.twistEndOrderSnd SS e An pos a (X : Divisor (AlgebraicClosure ℚ) ↥(xHFunctionFieldBar M H)) s = 0 →
            ((s : Place (ResidueField ↥A) (JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A)) × Place (ResidueField ↥A) (JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A))).1.ord (Rpd.R₁.residue ⟨c₁ • f, h₁⟩ : JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A)) + JHPlaceSpecialization.twistEndOrderFst SS e An pos a (X : Divisor (AlgebraicClosure ℚ) ↥(xHFunctionFieldBar M H)) s = 0 ∧
             ∃ c : (ResidueField ↥A)ˣ,
               (s : Place (ResidueField ↥A) (JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A)) × Place (ResidueField ↥A) (JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A))).1.HasValue
                 ((Rpd.R₁.residue ⟨c₁ • f, h₁⟩ : JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A)) * g₁ * ∏ s' : ↥SS, dat.unifFst s' ^ JHPlaceSpecialization.twistEndOrderFst SS e An pos a (X : Divisor (AlgebraicClosure ℚ) ↥(xHFunctionFieldBar M H)) s') (c : ResidueField ↥A) ∧
               (s : Place (ResidueField ↥A) (JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A)) × Place (ResidueField ↥A) (JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A))).2.HasValue
                 ((Rpd.R₂.residue ⟨c₂ • f, h₂⟩ : JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A)) * g₂ * ∏ s' : ↥SS, dat.unifSnd s' ^ JHPlaceSpecialization.twistEndOrderSnd SS e An pos a (X : Divisor (AlgebraicClosure ℚ) ↥(xHFunctionFieldBar M H)) s') (c : ResidueField ↥A))) ) :
    Finsupp.mapDomain (Psp.reduceFst α hα) (Psp.fstDiv α (θ.toAlgHom.comp α) hα hβ δ E) = ∑ i, Finsupp.single (Psp.reduceFst α hα (Q₁ i)) (1 : ℤ) ∧
      Finsupp.mapDomain (Psp.reduceSnd (θ.toAlgHom.comp α) hβ δ) (Psp.sndDiv α (θ.toAlgHom.comp α) hα hβ δ E) = ∑ j, Finsupp.single (Psp.reduceSnd (θ.toAlgHom.comp α) hβ δ (Q₂ j)) (1 : ℤ) := by

  have hφinj : Function.Injective (qExpFrobeniusPlaceModL (ResidueField ↥A) (ΓN p M H hpM) p) :=
    (ModularCurve.qExpFrobeniusPlaceModL_bijective (ResidueField ↥A) p (ΓN p M H hpM)).1
  have hFixφ : ∀ v, JHPlaceSpecialization.Fixed (p := p) (M := M) (H := H) (hpM := hpM) (A := A) δ (qExpFrobeniusPlaceModL (ResidueField ↥A) (JHNeronObjectAtP.ΓN p M H hpM) p v) ↔ JHPlaceSpecialization.Fixed (p := p) (M := M) (H := H) (hpM := hpM) (A := A) δ v :=
    fun v => PinH.fixed_phi_iff p M H hpM A hpM2 pb δ hδ v
  have hFixδ : ∀ v, JHPlaceSpecialization.Fixed (p := p) (M := M) (H := H) (hpM := hpM) (A := A) δ (δ v) ↔ JHPlaceSpecialization.Fixed (p := p) (M := M) (H := H) (hpM := hpM) (A := A) δ v :=
    fun v => PinH.fixed_delta_iff p M H hpM A hpM2 pb δ hδ v
  have hSSfix : ∀ s ∈ SS, JHPlaceSpecialization.Fixed (p := p) (M := M) (H := H) (hpM := hpM) (A := A) δ s.1 ∧ JHPlaceSpecialization.Fixed (p := p) (M := M) (H := H) (hpM := hpM) (A := A) δ s.2 := by
    intro s hs
    have hs' := (hSS s).mp hs
    rw [ModularCurve.mem_ssNodePairsQExp_iff] at hs'
    obtain ⟨h2, h1⟩ := hFix _ hs'.1
    rw [← hs'.2] at h1
    exact ⟨h1, h2⟩
  have hS₁₂ : ∀ s ∈ SS, ∃ t ∈ SS, t.2 = s.1 := PinH.ss_fst_eq_snd p M H hpM A SS hSS
  have hS₂₁ : ∀ s ∈ SS, ∃ t ∈ SS, t.1 = s.2 := PinH.ss_snd_eq_fst p M H hpM A SS hSS
  have hSne : SS.Nonempty := PinH.ss_nonempty p M H hpM A hpM2 SS hSS
  have hinjfst : Set.InjOn (fun s : Place (ResidueField ↥A) (Fbar p M H hpM (ResidueField ↥A)) × Place (ResidueField ↥A) (Fbar p M H hpM (ResidueField ↥A)) => s.1) (SS : Set (Place (ResidueField ↥A) (Fbar p M H hpM (ResidueField ↥A)) × Place (ResidueField ↥A) (Fbar p M H hpM (ResidueField ↥A)))) := by
    intro s hs t ht hst
    have hs' := (hSS s).mp hs
    have ht' := (hSS t).mp ht
    rw [ModularCurve.mem_ssNodePairsQExp_iff] at hs' ht'
    have h2 : s.2 = t.2 := hφinj (by rw [← hs'.2, ← ht'.2]; exact hst)
    exact Prod.ext hst h2
  have hinjsnd : Set.InjOn (fun s : Place (ResidueField ↥A) (Fbar p M H hpM (ResidueField ↥A)) × Place (ResidueField ↥A) (Fbar p M H hpM (ResidueField ↥A)) => s.2) (SS : Set (Place (ResidueField ↥A) (Fbar p M H hpM (ResidueField ↥A)) × Place (ResidueField ↥A) (Fbar p M H hpM (ResidueField ↥A)))) := by
    intro s hs t ht hst
    have hs' := (hSS s).mp hs
    have ht' := (hSS t).mp ht
    rw [ModularCurve.mem_ssNodePairsQExp_iff] at hs' ht'
    have h1 : s.1 = t.1 := by rw [hs'.2, ht'.2]; exact congrArg _ hst
    exact Prod.ext h1 hst

  obtain ⟨δ', hA₁, hA₂, hB⟩ := hCS
  obtain ⟨c₁, h₁, c₂, h₂, hr₁, hr₂, hB'⟩ := hB

  obtain ⟨g₁, g₂, av, bv, hg₁0, hg₂0, hdivg₁, hdivg₂, hgvals, hgratio⟩ := (GluedPic0.mk_eq_zero_iff SS ⟨_, hadm⟩).mp hsp

  obtain ⟨hOS₁, hOS₂, hCL₁, hCL₂⟩ := ModularCurve.JHPlaceSpecialization.ProlongationDatum.oneSidedDivisorLaw_and_oneSidedCuspLaw_of_isModel_of_unit
    p M H hpM hpM2 hHp A hA θ α (θ.toAlgHom.comp α) hα hβ pb hpb δ hδ SS hSS Psp Rpd hTD hmodel hO hreg hnv hUnit

  obtain ⟨ρ₁, hρ₁⟩ : ∃ ρ₁ : JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A), ρ₁ = (Rpd.R₁.residue ⟨c₁ • f, h₁⟩ : JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A)) := ⟨_, rfl⟩
  obtain ⟨ρ₂, hρ₂⟩ : ∃ ρ₂ : JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A), ρ₂ = (Rpd.R₂.residue ⟨c₂ • f, h₂⟩ : JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A)) := ⟨_, rfl⟩
  obtain ⟨π₁, hπ₁⟩ : ∃ π₁ : JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A), π₁ = ∏ s' : ↥SS, dat.unifFst s' ^ JHPlaceSpecialization.twistEndOrderFst SS e An pos a (X : Divisor (AlgebraicClosure ℚ) ↥(xHFunctionFieldBar M H)) s' := ⟨_, rfl⟩
  obtain ⟨π₂, hπ₂⟩ : ∃ π₂ : JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A), π₂ = ∏ s' : ↥SS, dat.unifSnd s' ^ JHPlaceSpecialization.twistEndOrderSnd SS e An pos a (X : Divisor (AlgebraicClosure ℚ) ↥(xHFunctionFieldBar M H)) s' := ⟨_, rfl⟩
  obtain ⟨u₁, hu₁⟩ : ∃ u₁ : JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A), u₁ = ρ₁ * g₁ * π₁ := ⟨_, rfl⟩
  obtain ⟨u₂, hu₂⟩ : ∃ u₂ : JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A), u₂ = ρ₂ * g₂ * π₂ := ⟨_, rfl⟩
  have hρ₁0 : ρ₁ ≠ 0 := by rw [hρ₁]; exact hr₁
  have hρ₂0 : ρ₂ ≠ 0 := by rw [hρ₂]; exact hr₂
  have hπw₁ : ∀ s : ↥SS, dat.unifFst s ≠ 0 := fun s => by
    refine ChartOkO4.ne_zero_of_ord_ne_zero (v := (s : Place (ResidueField ↥A) (Fbar p M H hpM (ResidueField ↥A)) × Place (ResidueField ↥A) (Fbar p M H hpM (ResidueField ↥A))).1) ?_
    rw [← (hunifFst s).1 (s : Place (ResidueField ↥A) (Fbar p M H hpM (ResidueField ↥A)) × Place (ResidueField ↥A) (Fbar p M H hpM (ResidueField ↥A))).1, Finsupp.add_apply, Finsupp.single_eq_same, ((hunifFst s).2.1 s s.2).1]
    norm_num
  have hπw₂ : ∀ s : ↥SS, dat.unifSnd s ≠ 0 := fun s => by
    refine ChartOkO4.ne_zero_of_ord_ne_zero (v := (s : Place (ResidueField ↥A) (Fbar p M H hpM (ResidueField ↥A)) × Place (ResidueField ↥A) (Fbar p M H hpM (ResidueField ↥A))).2) ?_
    rw [← (hunifSnd s).1 (s : Place (ResidueField ↥A) (Fbar p M H hpM (ResidueField ↥A)) × Place (ResidueField ↥A) (Fbar p M H hpM (ResidueField ↥A))).2, Finsupp.add_apply, Finsupp.single_eq_same, ((hunifSnd s).2.1 s s.2).2]
    norm_num
  have hπ₁0 : π₁ ≠ 0 := by rw [hπ₁]; exact Finset.prod_ne_zero_iff.mpr fun s _ => zpow_ne_zero _ (hπw₁ s)
  have hπ₂0 : π₂ ≠ 0 := by rw [hπ₂]; exact Finset.prod_ne_zero_iff.mpr fun s _ => zpow_ne_zero _ (hπw₂ s)
  have hu₁0 : u₁ ≠ 0 := by rw [hu₁]; exact mul_ne_zero (mul_ne_zero hρ₁0 hg₁0) hπ₁0
  have hu₂0 : u₂ ≠ 0 := by rw [hu₂]; exact mul_ne_zero (mul_ne_zero hρ₂0 hg₂0) hπ₂0

  obtain ⟨Ebar₁, hEbar₁⟩ : ∃ Eb : Place (ResidueField ↥A) (Fbar p M H hpM (ResidueField ↥A)) → ℤ, Eb = fun v => if v ∈ T₁ then 1 else 0 := ⟨_, rfl⟩
  obtain ⟨Ebar₂, hEbar₂⟩ : ∃ Eb : Place (ResidueField ↥A) (Fbar p M H hpM (ResidueField ↥A)) → ℤ, Eb = fun v => if v ∈ T₂ then 1 else 0 := ⟨_, rfl⟩
  obtain ⟨EE₁, hEE₁⟩ : ∃ EE : Place (ResidueField ↥A) (Fbar p M H hpM (ResidueField ↥A)) → ℤ, EE = fun v => Finsupp.mapDomain (Psp.reduceFst α hα) (Psp.fstDiv α (θ.toAlgHom.comp α) hα hβ δ E) v := ⟨_, rfl⟩
  obtain ⟨EE₂, hEE₂⟩ : ∃ EE : Place (ResidueField ↥A) (Fbar p M H hpM (ResidueField ↥A)) → ℤ, EE = fun v => Finsupp.mapDomain (Psp.reduceSnd (θ.toAlgHom.comp α) hβ δ) (Psp.sndDiv α (θ.toAlgHom.comp α) hα hβ δ E) v := ⟨_, rfl⟩
  have hE' : ∀ V, 0 ≤ E V := fun V => Finsupp.le_def.mp hE0 V
  have hEE₁nn : ∀ v, 0 ≤ EE₁ v := fun v => by
    rw [hEE₁]; exact ChartOkO4.mapDomain_apply_nonneg _ _ (ChartOkO4.filter_apply_nonneg _ _ hE') v
  have hEE₂nn : ∀ v, 0 ≤ EE₂ v := fun v => by
    rw [hEE₂]; exact ChartOkO4.mapDomain_apply_nonneg _ _ (ChartOkO4.filter_apply_nonneg _ _ hE') v
  have hT₁nf : ∀ v ∈ T₁, ¬ JHPlaceSpecialization.Fixed (p := p) (M := M) (H := H) (hpM := hpM) (A := A) δ v := by
    intro v hv; obtain ⟨i, rfl⟩ := (hT₁ v).mp hv; exact (hQ₁ i).2
  have hT₂nf : ∀ v ∈ T₂, ¬ JHPlaceSpecialization.Fixed (p := p) (M := M) (H := H) (hpM := hpM) (A := A) δ v := by
    intro v hv; obtain ⟨j, rfl⟩ := (hT₂ v).mp hv; exact (hQ₂ j).2

  have hc₁0 : c₁ ≠ 0 := Rpd.R₁.smul_const_ne_zero h₁ hr₁
  have hc₂0 : c₂ ≠ 0 := Rpd.R₂.smul_const_ne_zero h₂ hr₂
  have hdiv₁ : ∀ V, (E - (∑ i, Finsupp.single (Q₁ i) (1 : ℤ) + ∑ j, Finsupp.single (Q₂ j) (1 : ℤ)) - (X : Divisor (AlgebraicClosure ℚ) ↥(xHFunctionFieldBar M H))) V = V.ord (c₁ • f) :=
    fun V => by rw [hdivf V]; exact (ConstantReduction.ord_smul V hc₁0 f).symm
  have hdiv₂ : ∀ V, (E - (∑ i, Finsupp.single (Q₁ i) (1 : ℤ) + ∑ j, Finsupp.single (Q₂ j) (1 : ℤ)) - (X : Divisor (AlgebraicClosure ℚ) ↥(xHFunctionFieldBar M H))) V = V.ord (c₂ • f) :=
    fun V => by rw [hdivf V]; exact (ConstantReduction.ord_smul V hc₂0 f).symm

  have hXsupp₂ : ∀ V ∈ (X : Divisor (AlgebraicClosure ℚ) ↥(xHFunctionFieldBar M H)).support, Psp.IsStrictFst α (θ.toAlgHom.comp α) hα hβ δ V ∨ Psp.IsStrictSnd α (θ.toAlgHom.comp α) hα hβ δ V ∨
      ∃ s ∈ SS, (Psp.reduceSnd (θ.toAlgHom.comp α) hβ δ) V = s.2 := by
    intro V hV
    rcases hXsupp V hV with h | h | ⟨s, hs, hVs⟩
    · exact Or.inl h
    · exact Or.inr (Or.inl h)
    · by_cases hF : Psp.IsStrictFst α (θ.toAlgHom.comp α) hα hβ δ V
      · exact Or.inl hF
      · by_cases hS : Psp.IsStrictSnd α (θ.toAlgHom.comp α) hα hβ δ V
        · exact Or.inr (Or.inl hS)
        · refine Or.inr (Or.inr ⟨s, hs, ?_⟩)
          have hs' := (hSS s).mp hs
          rw [ModularCurve.mem_ssNodePairsQExp_iff] at hs'
          rcases hTD V with h1 | h1
          ·
            rw [hVs, hs'.2] at h1
            exact (hφinj h1).symm
          ·

            have hfx : qExpFrobeniusPlaceModL (ResidueField ↥A) (JHNeronObjectAtP.ΓN p M H hpM) p (δ (qExpFrobeniusPlaceModL (ResidueField ↥A) (JHNeronObjectAtP.ΓN p M H hpM) p s.1)) = s.1 := (hSSfix s hs).1
            rw [hVs] at h1
            rw [h1] at hfx
            rw [hs'.2] at hfx
            exact hφinj hfx

  have hRB₁ := (SndPin.residue_bounds_offNodes Psp Rpd α (θ.toAlgHom.comp α) hα hβ δ SS hFixφ hFixδ hSSfix hOS₁ hOS₂ hCL₁ hCL₂
    hFixRegFst hFixRegSnd hcusp Q₁ Q₂ hQ₁ hQ₂ E (X : Divisor (AlgebraicClosure ℚ) ↥(xHFunctionFieldBar M H)) hE0 hXsupp hXsupp₂ (c₁ • f) hdiv₁).1 h₁ hr₁
  have hRB₂ := (SndPin.residue_bounds_offNodes Psp Rpd α (θ.toAlgHom.comp α) hα hβ δ SS hFixφ hFixδ hSSfix hOS₁ hOS₂ hCL₁ hCL₂
    hFixRegFst hFixRegSnd hcusp Q₁ Q₂ hQ₁ hQ₂ E (X : Divisor (AlgebraicClosure ℚ) ↥(xHFunctionFieldBar M H)) hE0 hXsupp hXsupp₂ (c₂ • f) hdiv₂).2 h₂ hr₂

  have O1₁ : ∀ v, ¬ JHPlaceSpecialization.Fixed (p := p) (M := M) (H := H) (hpM := hpM) (A := A) δ v → (v.ord u₁ : ℤ) = EE₁ v - Ebar₁ v := by
    intro v hv
    have hv' : ∀ s : ↥SS, v ≠ (s : Place (ResidueField ↥A) (Fbar p M H hpM (ResidueField ↥A)) × Place (ResidueField ↥A) (Fbar p M H hpM (ResidueField ↥A))).1 := fun s h => hv (h ▸ (hSSfix s s.2).1)
    have hgπ := PinH.ord_g_mul_unifFstProd_eq Psp α (θ.toAlgHom.comp α) hα hβ δ SS e An pos dat a (X : Divisor (AlgebraicClosure ℚ) ↥(xHFunctionFieldBar M H)) (fun s => (hunifFst s).1) hπw₁ g₁ hg₁0 hdivg₁ v hv'

    have hρv := hOS₁ (c₁ • f) h₁ hr₁ _ hdiv₁ v hv
    rw [← hρ₁] at hρv

    have hfQ₁ : Psp.fstDiv α (θ.toAlgHom.comp α) hα hβ δ (∑ i, Finsupp.single (Q₁ i) (1 : ℤ)) = ∑ i, Finsupp.single (Q₁ i) (1 : ℤ) := by
      rw [JHPlaceSpecialization.fstDiv, Finsupp.filter_eq_self_iff]
      intro V hV
      by_contra hc
      apply hV
      rw [Finsupp.finset_sum_apply]
      exact Finset.sum_eq_zero fun i _ => by rw [Finsupp.single_apply, if_neg]; rintro rfl; exact hc (hQ₁ i)
    have hfQ₂ : Psp.fstDiv α (θ.toAlgHom.comp α) hα hβ δ (∑ j, Finsupp.single (Q₂ j) (1 : ℤ)) = 0 := by
      rw [JHPlaceSpecialization.fstDiv, Finsupp.filter_eq_zero_iff]
      intro V hV
      rw [Finsupp.finset_sum_apply]
      exact Finset.sum_eq_zero fun j _ => by
        rw [Finsupp.single_apply, if_neg]
        rintro rfl
        exact StableChartLite.not_both Psp α (θ.toAlgHom.comp α) hα hβ δ _ ⟨hV, hQ₂ j⟩
    have hlin : Psp.fstDiv α (θ.toAlgHom.comp α) hα hβ δ (E - (∑ i, Finsupp.single (Q₁ i) (1 : ℤ) + ∑ j, Finsupp.single (Q₂ j) (1 : ℤ)) - (X : Divisor (AlgebraicClosure ℚ) ↥(xHFunctionFieldBar M H))) =
        Psp.fstDiv α (θ.toAlgHom.comp α) hα hβ δ E - ∑ i, Finsupp.single (Q₁ i) (1 : ℤ) - Psp.fstDiv α (θ.toAlgHom.comp α) hα hβ δ (X : Divisor (AlgebraicClosure ℚ) ↥(xHFunctionFieldBar M H)) := by
      simp only [JHPlaceSpecialization.fstDiv, Finsupp.filter_sub, Finsupp.filter_add] at hfQ₁ hfQ₂ ⊢
      rw [hfQ₁, hfQ₂, add_zero]
    rw [hlin, Finsupp.mapDomain_sub, Finsupp.mapDomain_sub, Finsupp.sub_apply, Finsupp.sub_apply,
      ChartOkO4.mapDomain_sum_single_eq_indicator Q₁ (Psp.reduceFst α hα) hinj₁ T₁ hT₁ v] at hρv
    rw [hu₁, hπ₁, mul_assoc, v.ord_mul hρ₁0 (by rw [← hπ₁]; exact mul_ne_zero hg₁0 hπ₁0), hgπ, ← hρv, hEE₁, hEbar₁]
    ring
  have O1₂ : ∀ v, ¬ JHPlaceSpecialization.Fixed (p := p) (M := M) (H := H) (hpM := hpM) (A := A) δ v → (v.ord u₂ : ℤ) = EE₂ v - Ebar₂ v := by
    intro v hv
    have hv' : ∀ s : ↥SS, v ≠ (s : Place (ResidueField ↥A) (Fbar p M H hpM (ResidueField ↥A)) × Place (ResidueField ↥A) (Fbar p M H hpM (ResidueField ↥A))).2 := fun s h => hv (h ▸ (hSSfix s s.2).2)
    have hgπ := PinH.ord_g_mul_unifSndProd_eq Psp α (θ.toAlgHom.comp α) hα hβ δ SS e An pos dat a (X : Divisor (AlgebraicClosure ℚ) ↥(xHFunctionFieldBar M H)) (fun s => (hunifSnd s).1) hπw₂ g₂ hg₂0 hdivg₂ v hv'
    have hρv := hOS₂ (c₂ • f) h₂ hr₂ _ hdiv₂ v hv
    rw [← hρ₂] at hρv
    have hsQ₂ : Psp.sndDiv α (θ.toAlgHom.comp α) hα hβ δ (∑ j, Finsupp.single (Q₂ j) (1 : ℤ)) = ∑ j, Finsupp.single (Q₂ j) (1 : ℤ) := by
      rw [JHPlaceSpecialization.sndDiv, Finsupp.filter_eq_self_iff]
      intro V hV
      by_contra hc
      apply hV
      rw [Finsupp.finset_sum_apply]
      exact Finset.sum_eq_zero fun j _ => by rw [Finsupp.single_apply, if_neg]; rintro rfl; exact hc (hQ₂ j)
    have hsQ₁ : Psp.sndDiv α (θ.toAlgHom.comp α) hα hβ δ (∑ i, Finsupp.single (Q₁ i) (1 : ℤ)) = 0 := by
      rw [JHPlaceSpecialization.sndDiv, Finsupp.filter_eq_zero_iff]
      intro V hV
      rw [Finsupp.finset_sum_apply]
      exact Finset.sum_eq_zero fun i _ => by
        rw [Finsupp.single_apply, if_neg]
        rintro rfl
        exact StableChartLite.not_both Psp α (θ.toAlgHom.comp α) hα hβ δ _ ⟨hQ₁ i, hV⟩
    have hlin : Psp.sndDiv α (θ.toAlgHom.comp α) hα hβ δ (E - (∑ i, Finsupp.single (Q₁ i) (1 : ℤ) + ∑ j, Finsupp.single (Q₂ j) (1 : ℤ)) - (X : Divisor (AlgebraicClosure ℚ) ↥(xHFunctionFieldBar M H))) =
        Psp.sndDiv α (θ.toAlgHom.comp α) hα hβ δ E - ∑ j, Finsupp.single (Q₂ j) (1 : ℤ) - Psp.sndDiv α (θ.toAlgHom.comp α) hα hβ δ (X : Divisor (AlgebraicClosure ℚ) ↥(xHFunctionFieldBar M H)) := by
      simp only [JHPlaceSpecialization.sndDiv, Finsupp.filter_sub, Finsupp.filter_add] at hsQ₁ hsQ₂ ⊢
      rw [hsQ₁, hsQ₂, zero_add]
    rw [hlin, Finsupp.mapDomain_sub, Finsupp.mapDomain_sub, Finsupp.sub_apply, Finsupp.sub_apply,
      ChartOkO4.mapDomain_sum_single_eq_indicator Q₂ (Psp.reduceSnd (θ.toAlgHom.comp α) hβ δ) hinj₂ T₂ hT₂ v] at hρv
    rw [hu₂, hπ₂, mul_assoc, v.ord_mul hρ₂0 (by rw [← hπ₂]; exact mul_ne_zero hg₂0 hπ₂0), hgπ, ← hρv, hEE₂, hEbar₂]
    ring
  have O2₁ : ∀ v, JHPlaceSpecialization.Fixed (p := p) (M := M) (H := H) (hpM := hpM) (A := A) δ v → (∀ s ∈ SS, v ≠ s.1) → 0 ≤ v.ord u₁ := by
    intro v hv hvS

    have hb := hRB₁ v hvS
    have hz1 : Finsupp.mapDomain (Psp.reduceFst α hα) (∑ i, Finsupp.single (Q₁ i) (1 : ℤ)) v = 0 := by
      rw [ChartOkO4.mapDomain_sum_single_eq_indicator Q₁ (Psp.reduceFst α hα) hinj₁ T₁ hT₁ v, if_neg]
      exact fun hvT => hT₁nf v hvT hv
    have hz2 : Finsupp.mapDomain (Psp.reduceFst α hα) (Psp.fstDiv α (θ.toAlgHom.comp α) hα hβ δ (X : Divisor (AlgebraicClosure ℚ) ↥(xHFunctionFieldBar M H))) v = 0 := by
      refine ChartOkO4.mapDomain_apply_eq_zero_of_forall_ne _ _ v fun V hV hVv => ?_
      rw [JHPlaceSpecialization.fstDiv, Finsupp.support_filter, Finset.mem_filter] at hV
      exact hV.2.2 (hVv ▸ hv)
    rw [hz1, hz2, neg_zero, sub_zero, ← hρ₁] at hb
    have hv' : ∀ s : ↥SS, v ≠ (s : Place (ResidueField ↥A) (Fbar p M H hpM (ResidueField ↥A)) × Place (ResidueField ↥A) (Fbar p M H hpM (ResidueField ↥A))).1 := fun s => hvS s s.2
    have hgπ := PinH.ord_g_mul_unifFstProd_eq Psp α (θ.toAlgHom.comp α) hα hβ δ SS e An pos dat a (X : Divisor (AlgebraicClosure ℚ) ↥(xHFunctionFieldBar M H)) (fun s => (hunifFst s).1) hπw₁ g₁ hg₁0 hdivg₁ v hv'
    rw [hz2] at hgπ
    rw [hu₁, hπ₁, mul_assoc, v.ord_mul hρ₁0 (by rw [← hπ₁]; exact mul_ne_zero hg₁0 hπ₁0), hgπ, add_zero]
    exact hb
  have O2₂ : ∀ v, JHPlaceSpecialization.Fixed (p := p) (M := M) (H := H) (hpM := hpM) (A := A) δ v → (∀ s ∈ SS, v ≠ s.2) → 0 ≤ v.ord u₂ := by
    intro v hv hvS
    have hb := hRB₂ v hvS
    have hz1 : Finsupp.mapDomain (Psp.reduceSnd (θ.toAlgHom.comp α) hβ δ) (∑ j, Finsupp.single (Q₂ j) (1 : ℤ)) v = 0 := by
      rw [ChartOkO4.mapDomain_sum_single_eq_indicator Q₂ (Psp.reduceSnd (θ.toAlgHom.comp α) hβ δ) hinj₂ T₂ hT₂ v, if_neg]
      exact fun hvT => hT₂nf v hvT hv
    have hz2 : Finsupp.mapDomain (Psp.reduceSnd (θ.toAlgHom.comp α) hβ δ) (Psp.sndDiv α (θ.toAlgHom.comp α) hα hβ δ (X : Divisor (AlgebraicClosure ℚ) ↥(xHFunctionFieldBar M H))) v = 0 := by
      refine ChartOkO4.mapDomain_apply_eq_zero_of_forall_ne _ _ v fun V hV hVv => ?_
      rw [JHPlaceSpecialization.sndDiv, Finsupp.support_filter, Finset.mem_filter] at hV
      exact hV.2.2 (hVv ▸ hv)
    rw [hz1, hz2, neg_zero, sub_zero, ← hρ₂] at hb
    have hv' : ∀ s : ↥SS, v ≠ (s : Place (ResidueField ↥A) (Fbar p M H hpM (ResidueField ↥A)) × Place (ResidueField ↥A) (Fbar p M H hpM (ResidueField ↥A))).2 := fun s => hvS s s.2
    have hgπ := PinH.ord_g_mul_unifSndProd_eq Psp α (θ.toAlgHom.comp α) hα hβ δ SS e An pos dat a (X : Divisor (AlgebraicClosure ℚ) ↥(xHFunctionFieldBar M H)) (fun s => (hunifSnd s).1) hπw₂ g₂ hg₂0 hdivg₂ v hv'
    rw [hz2] at hgπ
    rw [hu₂, hπ₂, mul_assoc, v.ord_mul hρ₂0 (by rw [← hπ₂]; exact mul_ne_zero hg₂0 hπ₂0), hgπ, add_zero]
    exact hb

  have hs₁ : ∀ s : ↥SS, (s : Place (ResidueField ↥A) (Fbar p M H hpM (ResidueField ↥A)) × Place (ResidueField ↥A) (Fbar p M H hpM (ResidueField ↥A))).1.ord u₁ = (s : Place (ResidueField ↥A) (Fbar p M H hpM (ResidueField ↥A)) × Place (ResidueField ↥A) (Fbar p M H hpM (ResidueField ↥A))).1.ord ρ₁ + JHPlaceSpecialization.twistEndOrderFst SS e An pos a (X : Divisor (AlgebraicClosure ℚ) ↥(xHFunctionFieldBar M H)) s := fun s => by
    rw [hu₁, hπ₁]
    exact PinH.ord_corrected_atNode_fst p M H hpM A Psp α (θ.toAlgHom.comp α) hα hβ δ SS e An pos dat a (X : Divisor (AlgebraicClosure ℚ) ↥(xHFunctionFieldBar M H)) hinjfst hunifFst hadm ρ₁ g₁ hρ₁0 hg₁0 hdivg₁ s
  have hs₂ : ∀ s : ↥SS, (s : Place (ResidueField ↥A) (Fbar p M H hpM (ResidueField ↥A)) × Place (ResidueField ↥A) (Fbar p M H hpM (ResidueField ↥A))).2.ord u₂ = (s : Place (ResidueField ↥A) (Fbar p M H hpM (ResidueField ↥A)) × Place (ResidueField ↥A) (Fbar p M H hpM (ResidueField ↥A))).2.ord ρ₂ + JHPlaceSpecialization.twistEndOrderSnd SS e An pos a (X : Divisor (AlgebraicClosure ℚ) ↥(xHFunctionFieldBar M H)) s := fun s => by
    rw [hu₂, hπ₂]
    exact PinH.ord_corrected_atNode_snd p M H hpM A Psp α (θ.toAlgHom.comp α) hα hβ δ SS e An pos dat a (X : Divisor (AlgebraicClosure ℚ) ↥(xHFunctionFieldBar M H)) hinjsnd hunifSnd hadm ρ₂ g₂ hρ₂0 hg₂0 hdivg₂ s

  obtain ⟨e', he'⟩ : ∃ e' : Place (ResidueField ↥A) (Fbar p M H hpM (ResidueField ↥A)) × Place (ResidueField ↥A) (Fbar p M H hpM (ResidueField ↥A)) → ℕ, e' = fun s => if h : s ∈ SS then e ⟨s, h⟩ else 0 := ⟨_, rfl⟩
  have he'1 : ∀ s ∈ SS, 1 ≤ e' s := fun s hs => by rw [he']; simp only [dif_pos hs]; exact he ⟨s, hs⟩
  have A₁' : ∀ s ∈ SS, δ' ≤ (e' s : ℚ) * ((s.1.ord u₁ : ℤ) : ℚ) := by
    intro s hs
    have h := hA₁ c₁ h₁ hr₁ ⟨s, hs⟩
    rw [he']
    simp only [dif_pos hs]
    rw [show s.1.ord u₁ = s.1.ord ρ₁ + JHPlaceSpecialization.twistEndOrderFst SS e An pos a (X : Divisor (AlgebraicClosure ℚ) ↥(xHFunctionFieldBar M H)) ⟨s, hs⟩ from hs₁ ⟨s, hs⟩, hρ₁]
    push_cast at h ⊢
    exact h
  have A₂' : ∀ s ∈ SS, -((e' s : ℚ) * ((s.2.ord u₂ : ℤ) : ℚ)) ≤ δ' := by
    intro s hs
    have h := hA₂ c₂ h₂ hr₂ ⟨s, hs⟩
    rw [he']
    simp only [dif_pos hs]
    rw [show s.2.ord u₂ = s.2.ord ρ₂ + JHPlaceSpecialization.twistEndOrderSnd SS e An pos a (X : Divisor (AlgebraicClosure ℚ) ↥(xHFunctionFieldBar M H)) ⟨s, hs⟩ from hs₂ ⟨s, hs⟩, hρ₂]
    push_cast at h ⊢
    exact h
  have B' : ∀ s ∈ SS, δ' = 0 → s.2.ord u₂ = 0 → s.1.ord u₁ = 0 ∧ ∃ c : ResidueField ↥A, s.1.HasValue u₁ c ∧ s.2.HasValue u₂ c := by
    intro s hs hδ0 h2
    have h2' : (s.2).ord (Rpd.R₂.residue ⟨c₂ • f, h₂⟩ : JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A)) + JHPlaceSpecialization.twistEndOrderSnd SS e An pos a (X : Divisor (AlgebraicClosure ℚ) ↥(xHFunctionFieldBar M H)) ⟨s, hs⟩ = 0 := by
      rw [← hρ₂, ← hs₂ ⟨s, hs⟩]; exact h2
    obtain ⟨h1, c, hc₁, hc₂⟩ := hB' g₁ g₂ av bv hdivg₁ hdivg₂ hgvals hgratio ⟨s, hs⟩ hδ0 h2'
    refine ⟨?_, (c : ResidueField ↥A), ?_, ?_⟩
    · rw [hs₁ ⟨s, hs⟩, hρ₁]; exact h1
    · rw [hu₁, hρ₁, hπ₁]; exact hc₁
    · rw [hu₂, hρ₂, hπ₂]; exact hc₂

  have hgp₁pair : ∀ h : JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A), (∀ v : Place (ResidueField ↥A) (Fbar p M H hpM (ResidueField ↥A)), v ∉ T₁ → 0 ≤ v.ord h) → (∀ v ∈ T₁, -1 ≤ v.ord h) →
      (∀ s ∈ SS, (s : Place (ResidueField ↥A) (Fbar p M H hpM (ResidueField ↥A)) × Place (ResidueField ↥A) (Fbar p M H hpM (ResidueField ↥A))).1.HasValue h 0) → h = 0 := by
    intro h hh hh' hs
    refine hgp₁ h hh hh' (fun w hw => ?_)
    obtain ⟨s, hsS, hsw⟩ := Finset.mem_image.mp hw
    rw [← hsw]
    exact hs s hsS

  obtain ⟨hh₁, hh₁', hh₂, hh₂', hval⟩ := AlgebraicCurve.carrier_hypotheses_of_endSlopes_of_nodePairs SS hSne hS₁₂ hS₂₁
    (JHPlaceSpecialization.Fixed (p := p) (M := M) (H := H) (hpM := hpM) (A := A) δ) hSSfix T₁ T₂ hT₁nf hT₂nf Ebar₁ Ebar₂ EE₁ EE₂ (fun v => by rw [hEbar₁]) (fun v => by rw [hEbar₂]) hEE₁nn hEE₂nn
    u₁ u₂ hu₁0 hu₂0 O1₁ O1₂ O2₁ O2₂ e' he'1 δ' A₁' A₂' B' hgp₁ hgp₂

  have hlink₁ : ∀ v, ¬ JHPlaceSpecialization.Fixed (p := p) (M := M) (H := H) (hpM := hpM) (A := A) δ v → v.ord u₁ = Finsupp.mapDomain (Psp.reduceFst α hα) (Psp.fstDiv α (θ.toAlgHom.comp α) hα hβ δ E) v - Finsupp.mapDomain (Psp.reduceFst α hα) (∑ i, Finsupp.single (Q₁ i) (1 : ℤ)) v := by
    intro v hv
    rw [O1₁ v hv, hEE₁, hEbar₁, ChartOkO4.mapDomain_sum_single_eq_indicator Q₁ (Psp.reduceFst α hα) hinj₁ T₁ hT₁ v]
  have hlink₂ : ∀ v, ¬ JHPlaceSpecialization.Fixed (p := p) (M := M) (H := H) (hpM := hpM) (A := A) δ v → v.ord u₂ = Finsupp.mapDomain (Psp.reduceSnd (θ.toAlgHom.comp α) hβ δ) (Psp.sndDiv α (θ.toAlgHom.comp α) hα hβ δ E) v - Finsupp.mapDomain (Psp.reduceSnd (θ.toAlgHom.comp α) hβ δ) (∑ j, Finsupp.single (Q₂ j) (1 : ℤ)) v := by
    intro v hv
    rw [O1₂ v hv, hEE₂, hEbar₂, ChartOkO4.mapDomain_sum_single_eq_indicator Q₂ (Psp.reduceSnd (θ.toAlgHom.comp α) hβ δ) hinj₂ T₂ hT₂ v]
  exact PinH.mapDomain_fstDiv_eq_and_mapDomain_sndDiv_eq_of_reducedPair Psp α (θ.toAlgHom.comp α) hα hβ δ SS Q₁ Q₂ hQ₁ hQ₂ hgp₁pair hgp₂ E
    u₁ u₂ hu₁0 hu₂0 hh₁ hh₁' hh₂ hh₂' hval hlink₁ hlink₂

end PinH

open Classical in
theorem solution
    (p M : ℕ) [Fact p.Prime] [NeZero M] (H : Subgroup (ZMod M)ˣ) (hpM : p ∣ M) (hpM2 : ¬ p ^ 2 ∣ M)
    (hHp : ∀ u : (ZMod M)ˣ, ZMod.unitsMap (Nat.div_dvd_of_dvd hpM) u = 1 → u ∈ H) [NeZero (M / p)]
    (A : ValuationSubring (AlgebraicClosure ℚ)) (hA : A.LiesOverPrime p)
    [CharP (ResidueField ↥A) p] [IsAlgClosed (ResidueField ↥A)]
    (θ : ↥(xHFunctionFieldBar M H) ≃ₐ[AlgebraicClosure ℚ] ↥(xHFunctionFieldBar M H))
    (α : ↥(xHFunctionFieldBar (M / p) (infSubgroup p M H hpM)) →ₐ[AlgebraicClosure ℚ] ↥(xHFunctionFieldBar M H))
    (hα : α.IsIntegral) (hβ : (θ.toAlgHom.comp α).IsIntegral)
    (hα_coe : ∀ u, ((α u : ↥(xHFunctionFieldBar M H)) : LaurentSeries (AlgebraicClosure ℚ)) = (u : LaurentSeries (AlgebraicClosure ℚ)))
    (pb : (ZMod (M / p))ˣ) (hpb : ((pb : (ZMod (M / p))ˣ) : ZMod (M / p)) = (p : ZMod (M / p)))
    (δ : Place (ResidueField ↥A) (Fbar p M H hpM (ResidueField ↥A)) → Place (ResidueField ↥A) (Fbar p M H hpM (ResidueField ↥A)))
    (hδ : ∀ v, δ v = SemilinearAut.ofAlgAut (diamondActionModL (ResidueField ↥A) (M / p) (infSubgroup p M H hpM) (CuspForm.gammaLift (M / p) pb)) • v)
    (SS : Finset (Place (ResidueField ↥A) (Fbar p M H hpM (ResidueField ↥A)) × Place (ResidueField ↥A) (Fbar p M H hpM (ResidueField ↥A))))
    (hSS : ∀ s, s ∈ SS ↔ s ∈ ssNodePairsQExp (ResidueField ↥A) (ΓN p M H hpM) p)
    (Psp : JHPlaceSpecialization p M H hpM A) (Rpd : JHPlaceSpecialization.ProlongationDatum Psp θ)

    (hFix : ∀ y ∈ ssPlacesQExp (ResidueField ↥A) (ΓN p M H hpM) p,
      JHPlaceSpecialization.Fixed p M H hpM A δ y ∧
        JHPlaceSpecialization.Fixed p M H hpM A δ (qExpFrobeniusPlaceModL (ResidueField ↥A) (ΓN p M H hpM) p y))
    (hTD : Psp.TypeDichotomy α (θ.toAlgHom.comp α) hα hβ δ)
    (hmodel : Rpd.IsModel α (θ.toAlgHom.comp α) hα hβ δ) (hO : Rpd.OrderLawFixed α (θ.toAlgHom.comp α) hα hβ δ)
    (hreg : Rpd.RegularityLaw α (θ.toAlgHom.comp α) hα hβ δ SS) (hnv : Rpd.NodeValueLaw α (θ.toAlgHom.comp α) hα hβ δ SS)

    (hθgal : ∀ (σ : AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ) (f : ↥(xHFunctionFieldBar M H)),
      θ (arithmeticGalois (L := AlgebraicClosure ℚ) (xHFunctionField M H) σ • f) =
        arithmeticGalois (L := AlgebraicClosure ℚ) (xHFunctionField M H) σ • θ f)
    (hβ_coe : ∀ u, (((θ.toAlgHom.comp α) u : ↥(xHFunctionFieldBar M H)) : LaurentSeries (AlgebraicClosure ℚ)) = qExpand (AlgebraicClosure ℚ) p (u : LaurentSeries (AlgebraicClosure ℚ)))

    (hFixFin : {v : Place (ResidueField ↥A) (JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A)) | JHPlaceSpecialization.Fixed (p := p) (M := M) (H := H) (hpM := hpM) (A := A) δ v}.Finite)

    (hLFst : ∀ (Q Q' : Place (AlgebraicClosure ℚ) ↥(xHFunctionFieldBar M H)), Psp.IsStrictFst α (θ.toAlgHom.comp α) hα hβ δ Q → Psp.IsStrictFst α (θ.toAlgHom.comp α) hα hβ δ Q' →
      Psp.reduceFst α hα Q' = Psp.reduceFst α hα Q → Q' ≠ Q → JHPlaceSpecialization.IsAffinePlace p M H hpM A (Psp.reduceFst α hα Q) →
      ∀ (n : ℕ), (n : (ResidueField ↥A)) ≠ 0 → ∀ (g : ↥(xHFunctionFieldBar M H)) (hg₁ : g ∈ Rpd.R₁.integers), Rpd.R₁.residue ⟨g, hg₁⟩ ≠ 0 →
      Q.ord g = -(n : ℤ) → Q'.ord g = n →
      (∀ W : Place (AlgebraicClosure ℚ) ↥(xHFunctionFieldBar M H), Psp.IsStrictFst α (θ.toAlgHom.comp α) hα hβ δ W → Psp.reduceFst α hα W = Psp.reduceFst α hα Q → W ≠ Q → W ≠ Q' → W.ord g = 0) →
      ∀ (e : ↥A) (ε : ↥(xHFunctionFieldBar M H)) (hε₁ : ε ∈ Rpd.R₁.integers), Rpd.R₁.residue ⟨ε, hε₁⟩ ≠ 0 →
      g = 1 + algebraMap (AlgebraicClosure ℚ) ↥(xHFunctionFieldBar M H) (e : AlgebraicClosure ℚ) * ε →
      -1 ≤ (Psp.reduceFst α hα Q).ord (Rpd.R₁.residue ⟨ε, hε₁⟩ : (JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A))))
    (hLSnd : ∀ (Q Q' : Place (AlgebraicClosure ℚ) ↥(xHFunctionFieldBar M H)), Psp.IsStrictSnd α (θ.toAlgHom.comp α) hα hβ δ Q → Psp.IsStrictSnd α (θ.toAlgHom.comp α) hα hβ δ Q' →
      Psp.reduceSnd (θ.toAlgHom.comp α) hβ δ Q' = Psp.reduceSnd (θ.toAlgHom.comp α) hβ δ Q → Q' ≠ Q → JHPlaceSpecialization.IsAffinePlace p M H hpM A (Psp.reduceSnd (θ.toAlgHom.comp α) hβ δ Q) →
      ∀ (n : ℕ), (n : (ResidueField ↥A)) ≠ 0 → ∀ (g : ↥(xHFunctionFieldBar M H)) (hg₂ : g ∈ Rpd.R₂.integers), Rpd.R₂.residue ⟨g, hg₂⟩ ≠ 0 →
      Q.ord g = -(n : ℤ) → Q'.ord g = n →
      (∀ W : Place (AlgebraicClosure ℚ) ↥(xHFunctionFieldBar M H), Psp.IsStrictSnd α (θ.toAlgHom.comp α) hα hβ δ W → Psp.reduceSnd (θ.toAlgHom.comp α) hβ δ W = Psp.reduceSnd (θ.toAlgHom.comp α) hβ δ Q → W ≠ Q → W ≠ Q' → W.ord g = 0) →
      ∀ (e : ↥A) (ε : ↥(xHFunctionFieldBar M H)) (hε₂ : ε ∈ Rpd.R₂.integers), Rpd.R₂.residue ⟨ε, hε₂⟩ ≠ 0 →
      g = 1 + algebraMap (AlgebraicClosure ℚ) ↥(xHFunctionFieldBar M H) (e : AlgebraicClosure ℚ) * ε →
      -1 ≤ (Psp.reduceSnd (θ.toAlgHom.comp α) hβ δ Q).ord (Rpd.R₂.residue ⟨ε, hε₂⟩ : (JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A))))

    (hUnit : ∃ (u₁ u₂ : ↥(xHFunctionFieldBar M H)) (D₁ D₂ : Divisor (AlgebraicClosure ℚ) ↥(xHFunctionFieldBar M H)),
      (∀ W, D₁ W = W.ord u₁) ∧ (∀ W, D₂ W = W.ord u₂) ∧

      (∃ h₁ : u₁ ∈ Rpd.R₁.integers, Rpd.R₁.residue ⟨u₁, h₁⟩ ≠ 0 ∧ u₁⁻¹ ∈ Rpd.R₁.integers ∧
        (∀ v : Place (ResidueField ↥A) (JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A)), ¬ JHPlaceSpecialization.Fixed (p := p) (M := M) (H := H) (hpM := hpM) (A := A) δ v →
          Finsupp.mapDomain (Psp.reduceFst α hα) (Psp.fstDiv α (θ.toAlgHom.comp α) hα hβ δ D₁) v = v.ord (Rpd.R₁.residue ⟨u₁, h₁⟩ : (JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A)))) ∧
        (∀ C : Place (AlgebraicClosure ℚ) ↥(xHFunctionFieldBar M H), JHPlaceSpecialization.IsInftySide (p := p) (M := M) (H := H) (A := A) C →
          Finsupp.mapDomain (Psp.reduceFst α hα) (D₁.filter (JHPlaceSpecialization.IsInftySide (p := p) (M := M) (H := H) (A := A))) (Psp.reduceFst α hα C) =
            (Psp.reduceFst α hα C).ord (Rpd.R₁.residue ⟨u₁, h₁⟩ : (JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A))))) ∧
      (∀ f : ↥(xHFunctionFieldBar M H), f ≠ 0 → ∃ (m : ℕ) (j : ℤ), m ≠ 0 ∧
        ∃ h₂ : f ^ m * u₁ ^ j ∈ Rpd.R₂.integers, Rpd.R₂.residue ⟨f ^ m * u₁ ^ j, h₂⟩ ≠ 0) ∧

      (∃ h₂ : u₂ ∈ Rpd.R₂.integers, Rpd.R₂.residue ⟨u₂, h₂⟩ ≠ 0 ∧ u₂⁻¹ ∈ Rpd.R₂.integers ∧
        (∀ v : Place (ResidueField ↥A) (JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A)), ¬ JHPlaceSpecialization.Fixed (p := p) (M := M) (H := H) (hpM := hpM) (A := A) δ v →
          Finsupp.mapDomain (Psp.reduceSnd (θ.toAlgHom.comp α) hβ δ) (Psp.sndDiv α (θ.toAlgHom.comp α) hα hβ δ D₂) v = v.ord (Rpd.R₂.residue ⟨u₂, h₂⟩ : (JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A)))) ∧
        (∀ C : Place (AlgebraicClosure ℚ) ↥(xHFunctionFieldBar M H), JHPlaceSpecialization.IsZeroSide (p := p) (M := M) (H := H) (A := A) C →
          Finsupp.mapDomain (Psp.reduceSnd (θ.toAlgHom.comp α) hβ δ) (D₂.filter (JHPlaceSpecialization.IsZeroSide (p := p) (M := M) (H := H) (A := A))) (Psp.reduceSnd (θ.toAlgHom.comp α) hβ δ C) =
            (Psp.reduceSnd (θ.toAlgHom.comp α) hβ δ C).ord (Rpd.R₂.residue ⟨u₂, h₂⟩ : (JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A))))) ∧
      (∀ f : ↥(xHFunctionFieldBar M H), f ≠ 0 → ∃ (m : ℕ) (j : ℤ), m ≠ 0 ∧
        ∃ h₁ : f ^ m * u₂ ^ j ∈ Rpd.R₁.integers, Rpd.R₁.residue ⟨f ^ m * u₂ ^ j, h₁⟩ ≠ 0))
    (hcusp : ∀ w : Place (ResidueField ↥A) (JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A)),
      ¬ (JHPlaceSpecialization.IsAffinePlace (p := p) (M := M) (H := H) (hpM := hpM) (A := A)) w →
        (∃ C, (JHPlaceSpecialization.IsInftySide (p := p) (M := M) (H := H) (A := A)) C ∧ Psp.reduceFst α hα C = w) ∧
        (∃ C, (JHPlaceSpecialization.IsZeroSide (p := p) (M := M) (H := H) (A := A)) C ∧ Psp.reduceSnd (θ.toAlgHom.comp α) hβ δ C = w))

    (horientInf : ∀ C : Place (AlgebraicClosure ℚ) ↥(xHFunctionFieldBar M H), JHPlaceSpecialization.IsInftySide (p := p) (M := M) (H := H) (A := A) C →
      δ (qExpFrobeniusPlaceModL (ResidueField ↥A) (JHNeronObjectAtP.ΓN p M H hpM) p (Psp.reduceFst α hα C)) = Psp.reduceSnd (θ.toAlgHom.comp α) hβ δ C)
    (horient0 : ∀ C : Place (AlgebraicClosure ℚ) ↥(xHFunctionFieldBar M H), JHPlaceSpecialization.IsZeroSide (p := p) (M := M) (H := H) (A := A) C →
      Psp.reduceFst α hα C = qExpFrobeniusPlaceModL (ResidueField ↥A) (JHNeronObjectAtP.ΓN p M H hpM) p (Psp.reduceSnd (θ.toAlgHom.comp α) hβ δ C))

    (e : ↥SS → ℕ) (he : ∀ s, 0 < e s)
    (hAnn : ∀ s : ↥SS, ∃ An : AlgebraicCurve.Annulus A ↥(xHFunctionFieldBar M H),
      (∀ W : Place (AlgebraicClosure ℚ) ↥(xHFunctionFieldBar M H),
        W ∈ An.dom ↔ (Psp.reduceFst α hα W = s.1.1 ∧ ¬ Psp.IsStrictFst α (θ.toAlgHom.comp α) hα hβ δ W ∧ ¬ Psp.IsStrictSnd α (θ.toAlgHom.comp α) hα hβ δ W)) ∧
      (∃ u : ↥A, IsUnit u ∧ An.modulus = ((p : ℕ) : ↥A) ^ (e s) * u) ∧
      (∀ σ : AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ, σ ∈ A.inertiaSubgroupIn ℚ →
        (arithmeticGalois (L := AlgebraicClosure ℚ) (xHFunctionField M H) σ) • An.param = An.param) ∧
      algebraMap (AlgebraicClosure ℚ) ↥(xHFunctionFieldBar M H) ((An.modulus : AlgebraicClosure ℚ))⁻¹ * An.param ∈ Rpd.R₁.integers ∧
      (∃ h₂ : An.param ∈ Rpd.R₂.integers, Rpd.R₂.residue ⟨An.param, h₂⟩ ≠ 0) ∧

      (∃ h₂ : An.param ∈ Rpd.R₂.integers, s.1.2.ord (Rpd.R₂.residue ⟨An.param, h₂⟩) = 1 ∧
        ∀ (f : ↥(xHFunctionFieldBar M H)) (hf : f ∈ Rpd.R₂.integers), Rpd.R₂.residue ⟨f, hf⟩ ≠ 0 →
          (∀ P ∈ An.dom, P.ord f = 0) → ∀ P ∈ An.dom,
            ∃ h : P.evalAt f * (P.evalAt An.param) ^ (-(s.1.2.ord (Rpd.R₂.residue ⟨f, hf⟩))) ∈ A, IsUnit (⟨_, h⟩ : ↥A)) ∧
      (∃ h₁ : algebraMap (AlgebraicClosure ℚ) ↥(xHFunctionFieldBar M H) ((An.modulus : ↥A) : AlgebraicClosure ℚ) * An.param⁻¹ ∈ Rpd.R₁.integers,
        s.1.1.ord (Rpd.R₁.residue ⟨_, h₁⟩) = 1 ∧
        ∀ (f : ↥(xHFunctionFieldBar M H)) (hf : f ∈ Rpd.R₁.integers), Rpd.R₁.residue ⟨f, hf⟩ ≠ 0 →
          (∀ P ∈ An.dom, P.ord f = 0) → ∀ P ∈ An.dom,
            ∃ h : P.evalAt f * (P.evalAt (algebraMap (AlgebraicClosure ℚ) ↥(xHFunctionFieldBar M H) ((An.modulus : ↥A) : AlgebraicClosure ℚ) * An.param⁻¹)) ^
              (-(s.1.1.ord (Rpd.R₁.residue ⟨f, hf⟩))) ∈ A, IsUnit (⟨_, h⟩ : ↥A)))

    (hVSlope : ∀ An : ↥SS → AlgebraicCurve.Annulus A ↥(xHFunctionFieldBar M H),
      (∀ s : ↥SS, ((∀ W : Place (AlgebraicClosure ℚ) ↥(xHFunctionFieldBar M H),
            W ∈ (An s).dom ↔ (Psp.reduceFst α hα W = s.1.1 ∧ ¬ Psp.IsStrictFst α (θ.toAlgHom.comp α) hα hβ δ W ∧ ¬ Psp.IsStrictSnd α (θ.toAlgHom.comp α) hα hβ δ W)) ∧
          (∃ u : ↥A, IsUnit u ∧ (An s).modulus = ((p : ℕ) : ↥A) ^ (e s) * u) ∧
          (∀ σ : AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ, σ ∈ A.inertiaSubgroupIn ℚ →
            (arithmeticGalois (L := AlgebraicClosure ℚ) (xHFunctionField M H) σ) • (An s).param = (An s).param) ∧
          algebraMap (AlgebraicClosure ℚ) ↥(xHFunctionFieldBar M H) (((An s).modulus : AlgebraicClosure ℚ))⁻¹ * (An s).param ∈ Rpd.R₁.integers ∧
          (∃ h₂ : (An s).param ∈ Rpd.R₂.integers, Rpd.R₂.residue ⟨(An s).param, h₂⟩ ≠ 0) ∧

          (∃ h₂ : (An s).param ∈ Rpd.R₂.integers, s.1.2.ord (Rpd.R₂.residue ⟨(An s).param, h₂⟩) = 1 ∧
            ∀ (f : ↥(xHFunctionFieldBar M H)) (hf : f ∈ Rpd.R₂.integers), Rpd.R₂.residue ⟨f, hf⟩ ≠ 0 →
              (∀ P ∈ (An s).dom, P.ord f = 0) → ∀ P ∈ (An s).dom,
                ∃ h : P.evalAt f * (P.evalAt (An s).param) ^ (-(s.1.2.ord (Rpd.R₂.residue ⟨f, hf⟩))) ∈ A, IsUnit (⟨_, h⟩ : ↥A)) ∧
          (∃ h₁ : algebraMap (AlgebraicClosure ℚ) ↥(xHFunctionFieldBar M H) (((An s).modulus : ↥A) : AlgebraicClosure ℚ) * (An s).param⁻¹ ∈ Rpd.R₁.integers,
            s.1.1.ord (Rpd.R₁.residue ⟨_, h₁⟩) = 1 ∧
            ∀ (f : ↥(xHFunctionFieldBar M H)) (hf : f ∈ Rpd.R₁.integers), Rpd.R₁.residue ⟨f, hf⟩ ≠ 0 →
              (∀ P ∈ (An s).dom, P.ord f = 0) → ∀ P ∈ (An s).dom,
                ∃ h : P.evalAt f * (P.evalAt (algebraMap (AlgebraicClosure ℚ) ↥(xHFunctionFieldBar M H) (((An s).modulus : ↥A) : AlgebraicClosure ℚ) * (An s).param⁻¹)) ^
                  (-(s.1.1.ord (Rpd.R₁.residue ⟨f, hf⟩))) ∈ A, IsUnit (⟨_, h⟩ : ↥A)))) →
      ∀ k : ℕ, (∀ s : ↥SS, e s ∣ k) →
        ∃ (f : ↥(xHFunctionFieldBar M H)) (c : AlgebraicClosure ℚ) (hc : c • f ∈ Rpd.R₁.integers),
          f ≠ 0 ∧ Rpd.R₁.residue ⟨c • f, hc⟩ ≠ 0 ∧
          (∀ G : Divisor (AlgebraicClosure ℚ) ↥(xHFunctionFieldBar M H), (∀ V, G V = V.ord f) → Psp.IsGoodDiv α (θ.toAlgHom.comp α) hα hβ δ G) ∧
          (∀ V : Place (AlgebraicClosure ℚ) ↥(xHFunctionFieldBar M H), JHPlaceSpecialization.Fixed (p := p) (M := M) (H := H) (hpM := hpM) (A := A) δ (Psp.reduceFst α hα V) →
            (∀ s ∈ SS, Psp.reduceFst α hα V ≠ s.1) → V.ord f = 0) ∧
          (∀ v : Place (ResidueField ↥A) (Fbar p M H hpM (ResidueField ↥A)), JHPlaceSpecialization.Fixed (p := p) (M := M) (H := H) (hpM := hpM) (A := A) δ v → (∀ s ∈ SS, v ≠ s.1) →
            v.ord (Rpd.R₁.residue ⟨c • f, hc⟩ : Fbar p M H hpM (ResidueField ↥A)) = 0) ∧
          (∀ s : ↥SS, ∃ a : AlgebraicClosure ℚ, a ≠ 0 ∧ ∀ P ∈ (An s).dom, P.ord f = 0 ∧
            ∃ h : P.evalAt f * a * (P.evalAt (An s).param) ^ (-((k / e s : ℕ) : ℤ)) ∈ A, IsUnit (⟨_, h⟩ : ↥A)))

    (hFixReadFst : ∀ (g : ↥(xHFunctionFieldBar M H)) (hg : g ∈ Rpd.R₁.integers), Rpd.R₁.residue ⟨g, hg⟩ ≠ 0 →
      ∀ v : Place (ResidueField ↥A) (Fbar p M H hpM (ResidueField ↥A)), JHPlaceSpecialization.Fixed (p := p) (M := M) (H := H) (hpM := hpM) (A := A) δ v → (∀ s ∈ SS, v ≠ s.1) →
        (∀ V : Place (AlgebraicClosure ℚ) ↥(xHFunctionFieldBar M H), Psp.reduceFst α hα V = v → V.ord g = 0) →
        v.ord (Rpd.R₁.residue ⟨g, hg⟩ : Fbar p M H hpM (ResidueField ↥A)) = 0)
    (hFixReadSnd : ∀ (g : ↥(xHFunctionFieldBar M H)) (hg : g ∈ Rpd.R₂.integers), Rpd.R₂.residue ⟨g, hg⟩ ≠ 0 →
      ∀ v : Place (ResidueField ↥A) (Fbar p M H hpM (ResidueField ↥A)), JHPlaceSpecialization.Fixed (p := p) (M := M) (H := H) (hpM := hpM) (A := A) δ v → (∀ s ∈ SS, v ≠ s.2) →
        (∀ V : Place (AlgebraicClosure ℚ) ↥(xHFunctionFieldBar M H), Psp.reduceSnd (θ.toAlgHom.comp α) hβ δ V = v → V.ord g = 0) →
        v.ord (Rpd.R₂.residue ⟨g, hg⟩ : Fbar p M H hpM (ResidueField ↥A)) = 0)

    (hFixRegFst : ∀ (g : ↥(xHFunctionFieldBar M H)) (hg : g ∈ Rpd.R₁.integers), Rpd.R₁.residue ⟨g, hg⟩ ≠ 0 →
      ∀ v : Place (ResidueField ↥A) (JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A)), JHPlaceSpecialization.Fixed (p := p) (M := M) (H := H) (hpM := hpM) (A := A) δ v → JHPlaceSpecialization.IsAffinePlace (p := p) (M := M) (H := H) (hpM := hpM) (A := A) v → (∀ s ∈ SS, v ≠ s.1) →
        (∀ V : Place (AlgebraicClosure ℚ) ↥(xHFunctionFieldBar M H), Psp.reduceFst α hα V = v → 0 ≤ V.ord g) →
        0 ≤ v.ord (Rpd.R₁.residue ⟨g, hg⟩ : JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A)))
    (hFixRegSnd : ∀ (g : ↥(xHFunctionFieldBar M H)) (hg : g ∈ Rpd.R₂.integers), Rpd.R₂.residue ⟨g, hg⟩ ≠ 0 →
      ∀ v : Place (ResidueField ↥A) (JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A)), JHPlaceSpecialization.Fixed (p := p) (M := M) (H := H) (hpM := hpM) (A := A) δ v → JHPlaceSpecialization.IsAffinePlace (p := p) (M := M) (H := H) (hpM := hpM) (A := A) v → (∀ s ∈ SS, v ≠ s.2) →
        (∀ V : Place (AlgebraicClosure ℚ) ↥(xHFunctionFieldBar M H), Psp.reduceSnd (θ.toAlgHom.comp α) hβ δ V = v → 0 ≤ V.ord g) →
        0 ≤ v.ord (Rpd.R₂.residue ⟨g, hg⟩ : JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A)))

    (An : ↥SS → AlgebraicCurve.Annulus A ↥(xHFunctionFieldBar M H))
    (hAn : ∀ s : ↥SS,
      (∀ W : Place (AlgebraicClosure ℚ) ↥(xHFunctionFieldBar M H),
        W ∈ (An s).dom ↔ (Psp.reduceFst α hα W = s.1.1 ∧ ¬ Psp.IsStrictFst α (θ.toAlgHom.comp α) hα hβ δ W ∧ ¬ Psp.IsStrictSnd α (θ.toAlgHom.comp α) hα hβ δ W)) ∧
      (∃ u : ↥A, IsUnit u ∧ (An s).modulus = ((p : ℕ) : ↥A) ^ (e s) * u) ∧
      (∀ σ : AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ, σ ∈ A.inertiaSubgroupIn ℚ →
        (arithmeticGalois (L := AlgebraicClosure ℚ) (xHFunctionField M H) σ) • (An s).param = (An s).param) ∧
      algebraMap (AlgebraicClosure ℚ) ↥(xHFunctionFieldBar M H) (((An s).modulus : AlgebraicClosure ℚ))⁻¹ * (An s).param ∈ Rpd.R₁.integers ∧
      (∃ h₂ : (An s).param ∈ Rpd.R₂.integers, Rpd.R₂.residue ⟨(An s).param, h₂⟩ ≠ 0) ∧

      (∃ h₂ : (An s).param ∈ Rpd.R₂.integers, s.1.2.ord (Rpd.R₂.residue ⟨(An s).param, h₂⟩) = 1 ∧
        ∀ (f : ↥(xHFunctionFieldBar M H)) (hf : f ∈ Rpd.R₂.integers), Rpd.R₂.residue ⟨f, hf⟩ ≠ 0 →
          (∀ P ∈ (An s).dom, P.ord f = 0) → ∀ P ∈ (An s).dom,
            ∃ h : P.evalAt f * (P.evalAt (An s).param) ^ (-(s.1.2.ord (Rpd.R₂.residue ⟨f, hf⟩))) ∈ A, IsUnit (⟨_, h⟩ : ↥A)) ∧
      (∃ h₁ : algebraMap (AlgebraicClosure ℚ) ↥(xHFunctionFieldBar M H) (((An s).modulus : ↥A) : AlgebraicClosure ℚ) * (An s).param⁻¹ ∈ Rpd.R₁.integers,
        s.1.1.ord (Rpd.R₁.residue ⟨_, h₁⟩) = 1 ∧
        ∀ (f : ↥(xHFunctionFieldBar M H)) (hf : f ∈ Rpd.R₁.integers), Rpd.R₁.residue ⟨f, hf⟩ ≠ 0 →
          (∀ P ∈ (An s).dom, P.ord f = 0) → ∀ P ∈ (An s).dom,
            ∃ h : P.evalAt f * (P.evalAt (algebraMap (AlgebraicClosure ℚ) ↥(xHFunctionFieldBar M H) (((An s).modulus : ↥A) : AlgebraicClosure ℚ) * (An s).param⁻¹)) ^
              (-(s.1.1.ord (Rpd.R₁.residue ⟨f, hf⟩))) ∈ A, IsUnit (⟨_, h⟩ : ↥A)))
    (pos : ↥SS → Place (AlgebraicClosure ℚ) ↥(xHFunctionFieldBar M H) → ℚ)
    (hpos : JHPlaceSpecialization.AnnulusPositionLaw SS e An pos)
    (hposσ : ∀ (s : ↥SS), ∀ σ ∈ A.inertiaSubgroupIn ℚ, ∀ V : Place (AlgebraicClosure ℚ) ↥(xHFunctionFieldBar M H),
      pos s ((arithmeticGalois (L := AlgebraicClosure ℚ) (xHFunctionField M H) σ) • V) = pos s V)
    (hposD : ∀ (s : ↥SS) (d : ℕ), 0 < d → d < e s → ∃ V ∈ (An s).dom,
      (∀ σ ∈ A.inertiaSubgroupIn ℚ, (arithmeticGalois (L := AlgebraicClosure ℚ) (xHFunctionField M H) σ) • V = V) ∧ pos s V = d)

    (dat : JHPlaceSpecialization.TwistedFibreDatum (p := p) (M := M) (H := H) (hpM := hpM) (A := A) SS)

    (hunifFst : ∀ s : ↥SS,
      (∀ v : Place (ResidueField ↥A) (JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A)), (Finsupp.single (s : Place (ResidueField ↥A) (JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A)) × Place (ResidueField ↥A) (JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A))).1 (1 : ℤ) + dat.corrFst s) v = v.ord (dat.unifFst s)) ∧
      (∀ s' ∈ SS, dat.corrFst s s'.1 = 0 ∧ dat.corrFst s s'.2 = 0) ∧ Divisor.degree (dat.corrFst s) = -1)
    (hunifSnd : ∀ s : ↥SS,
      (∀ v : Place (ResidueField ↥A) (JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A)), (Finsupp.single (s : Place (ResidueField ↥A) (JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A)) × Place (ResidueField ↥A) (JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A))).2 (1 : ℤ) + dat.corrSnd s) v = v.ord (dat.unifSnd s)) ∧
      (∀ s' ∈ SS, dat.corrSnd s s'.1 = 0 ∧ dat.corrSnd s s'.2 = 0) ∧ Divisor.degree (dat.corrSnd s) = -1)

    (hu0 : ∀ s : ↥SS, ∃ u : ↥A, IsUnit u ∧ (An s).modulus = ((p : ℕ) : ↥A) ^ (e s) * u ∧ IsLocalRing.residue ↥A u = dat.u0 s)

    (hlam : ∀ (s : ↥SS) (h₁ : JHPlaceSpecialization.flipParam SS An s ∈ Rpd.R₁.integers),
      (s : Place (ResidueField ↥A) (JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A)) × Place (ResidueField ↥A) (JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A))).1.HasValue
        ((Rpd.R₁.residue ⟨_, h₁⟩ : JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A)) / dat.unifFst s) (dat.lam s : ResidueField ↥A))
    (hmu : ∀ (s : ↥SS) (h₂ : (An s).param ∈ Rpd.R₂.integers),
      (s : Place (ResidueField ↥A) (JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A)) × Place (ResidueField ↥A) (JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A))).2.HasValue
        ((Rpd.R₂.residue ⟨_, h₂⟩ : JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A)) / dat.unifSnd s) (dat.mu s : ResidueField ↥A))
    (X : ↥(Divisor.degZero (K := AlgebraicClosure ℚ) (F := ↥(xHFunctionFieldBar M H))))
    (hXst : ∀ σ ∈ A.inertiaSubgroupIn ℚ, (arithmeticGalois (L := AlgebraicClosure ℚ) (xHFunctionField M H) σ) • (X : Divisor (AlgebraicClosure ℚ) ↥(xHFunctionFieldBar M H)) = X)
    (hXsupp : ∀ V ∈ (X : Divisor (AlgebraicClosure ℚ) ↥(xHFunctionFieldBar M H)).support,
      (Psp.IsStrictFst α (θ.toAlgHom.comp α) hα hβ δ V ∨ Psp.IsStrictSnd α (θ.toAlgHom.comp α) hα hβ δ V ∨ ∃ s ∈ SS, Psp.reduceFst α hα V = s.1))
    (a : JHPlaceSpecialization.TwistVec ↥SS)
    (ha : Psp.IsTwistOf α (θ.toAlgHom.comp α) hα hβ δ SS e An pos a (X : Divisor (AlgebraicClosure ℚ) ↥(xHFunctionFieldBar M H)))
    (hadm : Psp.twistSpData α (θ.toAlgHom.comp α) hα hβ δ SS e An pos dat a (X : Divisor (AlgebraicClosure ℚ) ↥(xHFunctionFieldBar M H)) ∈ GluingData.admissible SS)
    (hsp : GluedPic0.mk SS ⟨Psp.twistSpData α (θ.toAlgHom.comp α) hα hβ δ SS e An pos dat a (X : Divisor (AlgebraicClosure ℚ) ↥(xHFunctionFieldBar M H)), hadm⟩ = 0)

    {d₁ d₂ : ℕ}
    (Q₁ : Fin d₁ → Place (AlgebraicClosure ℚ) ↥(xHFunctionFieldBar M H)) (Q₂ : Fin d₂ → Place (AlgebraicClosure ℚ) ↥(xHFunctionFieldBar M H))
    (hQ₁ : ∀ i, Psp.IsStrictFst α (θ.toAlgHom.comp α) hα hβ δ (Q₁ i)) (hQ₂ : ∀ j, Psp.IsStrictSnd α (θ.toAlgHom.comp α) hα hβ δ (Q₂ j))
    (hinj₁ : Function.Injective fun i => Psp.reduceFst α hα (Q₁ i))
    (hinj₂ : Function.Injective fun j => Psp.reduceSnd (θ.toAlgHom.comp α) hβ δ (Q₂ j))
    (hQ₁I : ∀ i, (∀ σ ∈ A.inertiaSubgroupIn ℚ, (arithmeticGalois (L := AlgebraicClosure ℚ) (xHFunctionField M H) σ) • Q₁ i = Q₁ i)) (hQ₂I : ∀ j, (∀ σ ∈ A.inertiaSubgroupIn ℚ, (arithmeticGalois (L := AlgebraicClosure ℚ) (xHFunctionField M H) σ) • Q₂ j = Q₂ j))
    {T₁ T₂ : Finset (Place (ResidueField ↥A) (JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A)))}
    (hT₁ : ∀ v, v ∈ T₁ ↔ ∃ i, Psp.reduceFst α hα (Q₁ i) = v)
    (hT₂ : ∀ v, v ∈ T₂ ↔ ∃ j, Psp.reduceSnd (θ.toAlgHom.comp α) hβ δ (Q₂ j) = v)
    (hT₁aff : ∀ v ∈ T₁, JHPlaceSpecialization.IsAffinePlace (p := p) (M := M) (H := H) (hpM := hpM) (A := A) v)
    (hT₂aff : ∀ v ∈ T₂, JHPlaceSpecialization.IsAffinePlace (p := p) (M := M) (H := H) (hpM := hpM) (A := A) v)
    (B : Finset (Place (ResidueField ↥A) (JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A)))) (hB : ∀ s ∈ SS, s.1 ∈ B ∧ s.2 ∈ B)
    (hT₁B : Disjoint T₁ B) (hT₂B : Disjoint T₂ B)
    (hgp₁ : ∀ h : JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A),
      (∀ v : Place (ResidueField ↥A) (JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A)), v ∉ T₁ → 0 ≤ v.ord h) → (∀ v ∈ T₁, -1 ≤ v.ord h) →
      (∀ w ∈ (SS.image Prod.fst), w.HasValue h 0) → h = 0)
    (hgp₂ : ∀ h : JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A),
      (∀ v : Place (ResidueField ↥A) (JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A)), v ∉ T₂ → 0 ≤ v.ord h) → (∀ v ∈ T₂, -1 ≤ v.ord h) →
      ∃ c : ResidueField ↥A, h = algebraMap (ResidueField ↥A) (JHNeronObjectAtP.Fbar p M H hpM (ResidueField ↥A)) c)
    (hdeg : d₁ + d₂ = genusFF (AlgebraicClosure ℚ) ↥(xHFunctionFieldBar M H))

    (E : Divisor (AlgebraicClosure ℚ) ↥(xHFunctionFieldBar M H)) (hE0 : 0 ≤ E)
    (f : ↥(xHFunctionFieldBar M H)) (hf0 : f ≠ 0)
    (hdivf : ∀ V, (E - (∑ i, Finsupp.single (Q₁ i) (1 : ℤ) + ∑ j, Finsupp.single (Q₂ j) (1 : ℤ)) - (X : Divisor (AlgebraicClosure ℚ) ↥(xHFunctionFieldBar M H))) V = V.ord f) :
    Finsupp.mapDomain (Psp.reduceFst α hα) (Psp.fstDiv α (θ.toAlgHom.comp α) hα hβ δ E) = ∑ i, Finsupp.single (Psp.reduceFst α hα (Q₁ i)) (1 : ℤ) ∧
      Finsupp.mapDomain (Psp.reduceSnd (θ.toAlgHom.comp α) hβ δ) (Psp.sndDiv α (θ.toAlgHom.comp α) hα hβ δ E) = ∑ j, Finsupp.single (Psp.reduceSnd (θ.toAlgHom.comp α) hβ δ (Q₂ j)) (1 : ℤ) := by
  exact PinH.pin_harness p M H hpM hpM2 hHp A hA θ α hα hβ hα_coe pb hpb δ hδ SS hSS Psp Rpd hFix hTD hmodel hO hreg hnv hθgal hβ_coe hFixFin hLFst hLSnd hUnit hcusp horientInf horient0 e he hAnn hVSlope hFixReadFst hFixReadSnd hFixRegFst hFixRegSnd An hAn pos hpos hposσ hposD dat hunifFst hunifSnd hu0 hlam hmu X hXst hXsupp a ha hadm hsp Q₁ Q₂ hQ₁ hQ₂ hinj₁ hinj₂ hQ₁I hQ₂I hT₁ hT₂ hT₁aff hT₂aff B hB hT₁B hT₂B hgp₁ hgp₂ hdeg E hE0 f hf0 hdivf
    (ModularCurve.JHPlaceSpecialization.exists_endOrder_ineq_and_coupledScalings_hasValue_of_isTwistOf_of_twistSp_eq_zero_of_annulus p M H hpM hpM2 hHp A hA θ α hα hβ hα_coe pb hpb δ hδ SS hSS Psp Rpd hFix hTD hmodel hO hreg hnv hθgal hβ_coe hFixFin hLFst hLSnd hUnit hcusp horientInf horient0 e he hAnn hVSlope hFixReadFst hFixReadSnd hFixRegFst hFixRegSnd An hAn pos hpos hposσ hposD dat hunifFst hunifSnd hu0 hlam hmu X hXst hXsupp a ha hadm hsp Q₁ Q₂ hQ₁ hQ₂ E hE0 f hf0 hdivf)
