module
public import Definitions.Def_ModularForm_KatzLevelOne
public import P2M.Util
public import P2M.Sol.S_KatzModularForm_toFun_eq_zero_of_weight_two_of_isUnit_six
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
set_option autoImplicit false
theorem KatzModularForm.toFun_eq_zero_of_weight_two_of_isUnit_six
    (R : Type) [CommRing R] (h6 : IsUnit (6 : R)) (F : KatzModularForm R 2)
    (g : PowerSeries R) (hg : F.qExpansion = HahnSeries.ofPowerSeries ℤ R g)
    (A : Type) [CommRing A] [Algebra R A] (W : WeierstrassCurve A) (hW : IsUnit W.Δ) :
    F.toFun W hW = 0 := by p2m_exact_reverting @_root_.P2MW.S_KatzModularForm_toFun_eq_zero_of_weight_two_of_isUnit_six.solution
