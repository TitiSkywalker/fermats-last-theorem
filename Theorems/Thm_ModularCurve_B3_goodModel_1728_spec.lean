module
public import Definitions.Def_ModularCurve_SpecialisationVocab
public import P2M.Util
public import P2M.Sol.S_ModularCurve_B3_goodModel_1728_spec
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem ModularCurve.B3.goodModel_1728_spec :
    IntegralCoeffs (goodModel 1728) ∧ (goodModel 1728).Δ.orderTop = 0 ∧
      ∃ _ : (specialFibre (goodModel 1728)).IsElliptic,
        (specialFibre (goodModel 1728)).j = 1728 := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_B3_goodModel_1728_spec.solution
