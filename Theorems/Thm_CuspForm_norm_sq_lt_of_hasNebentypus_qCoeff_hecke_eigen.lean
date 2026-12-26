module
public import Mathlib
public import Definitions.Def_FLTPrelim_Modularity
public import Definitions.Def_CuspForm_PrimitiveFormGamma1
public import P2M.Util
public import P2M.Sol.S_CuspForm_norm_sq_lt_of_hasNebentypus_qCoeff_hecke_eigen
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
attribute [-instance] FLT.HyperbolicMeasure.instSMulInvariantMeasureSpecialLinearGroupFinOfNatNatIntUpperHalfPlaneVolume_definitions FLT.HyperbolicMeasure.instIsOpenPosMeasureUpperHalfPlaneVolume_definitions FLT.Gamma0FundamentalSet.instContinuousConstSMulSpecialLinearGroupFinOfNatNatIntUpperHalfPlane_definitions FLT.L2ProductionInstance.isFiniteMeasure_gamma0 FLT.L2ProductionInstance.countable_SL2Z FLT.L2ProductionInstance.countable_quotient FLT.L2ProductionInstance.nontrivial_gamma0L2
attribute [-simp] ModularForm.val_heckeDiagMatrix ModularForm.heckeU_zero ModularForm.heckeU_zero_left ModularForm.heckeT_zero ModularForm.val_heckeMatrix ModularForm.heckeMatrix_zero ModularForm.heckeT_zero_left ModularForm.heckeDiagMatrix_zero ModularForm.val_upperTriangularGL FLT.TruncatedDomainPartition.unipotentDiagonalSum_zero CuspForm.PeterssonCoset.mapGL_apply

set_option autoImplicit false

open CongruenceSubgroup
open scoped MatrixGroups

theorem CuspForm.norm_sq_lt_of_hasNebentypus_qCoeff_hecke_eigen
    (M : ℕ) [NeZero M] (k : ℤ) (ε : DirichletCharacter ℂ M) (g : CuspForm (Gamma1 M) k)
    (hg0 : g ≠ 0) (hg : CuspForm.HasNebentypus ε g) {p : ℕ} (hp : p.Prime) (hpM : ¬ p ∣ M) (a : ℂ)
    (ha : ∀ n : ℕ, ModularFormClass.qCoeff g (p * n)
      + ε (p : ZMod M) * (p : ℂ) ^ (k - 1) * (if p ∣ n then ModularFormClass.qCoeff g (n / p) else 0)
        = a * ModularFormClass.qCoeff g n) :
    ‖a‖ ^ 2 < ((p : ℝ) + 1) ^ 2 * (p : ℝ) ^ (k - 2) := by p2m_exact_reverting @_root_.P2MW.S_CuspForm_norm_sq_lt_of_hasNebentypus_qCoeff_hecke_eigen.solution
