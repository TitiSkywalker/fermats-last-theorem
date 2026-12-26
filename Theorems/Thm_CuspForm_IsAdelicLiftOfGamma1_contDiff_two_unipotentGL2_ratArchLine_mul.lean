module
public import Definitions.Def_CuspForm_PrimitiveFormGamma1
public import Definitions.Def_CuspForm_AdelicLiftGamma1
public import Definitions.Def_CuspForm_AdelicLift
public import Definitions.Def_NumberField_AdelicTraceProducer
public import P2M.Util
public import P2M.Sol.S_CuspForm_IsAdelicLiftOfGamma1_contDiff_two_unipotentGL2_ratArchLine_mul
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open IsDedekindDomain NumberField
open NumberField.AdelicBox NumberField.StandardAddChar AutomorphicForm

theorem CuspForm.IsAdelicLiftOfGamma1.contDiff_two_unipotentGL2_ratArchLine_mul
    {M : ℕ} [NeZero M] {h : CuspForm (CongruenceSubgroup.Gamma1 M) 2}
    {Φ : AdelicGL2 (𝓞 ℚ) ℚ → ℂ} (hΦ : CuspForm.IsAdelicLiftOfGamma1 h Φ) (g : AdelicGL2 (𝓞 ℚ) ℚ) :
    ContDiff ℝ 2 (fun t : ℝ => Φ (unipotentGL2 (R := AdeleRing (𝓞 ℚ) ℚ) (ratArchLine t, 0) * g)) := by p2m_exact_reverting @_root_.P2MW.S_CuspForm_IsAdelicLiftOfGamma1_contDiff_two_unipotentGL2_ratArchLine_mul.solution
