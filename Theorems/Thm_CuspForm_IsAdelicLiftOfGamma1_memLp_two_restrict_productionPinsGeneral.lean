module
public import Definitions.Def_CuspForm_PrimitiveFormGamma1
public import Definitions.Def_CuspForm_AdelicLiftGamma1
public import Definitions.Def_CuspForm_AdelicLift
public import Definitions.Def_CuspForm_Newforms
public import Definitions.Def_AutomorphicForm_CuspidalConstituent
public import P2M.Util
public import P2M.Sol.S_CuspForm_IsAdelicLiftOfGamma1_memLp_two_restrict_productionPinsGeneral
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open MeasureTheory NumberField IsDedekindDomain
open NumberField.AdelicHaar NumberField.AdelicLevel NumberField.AdelicBox
open AutomorphicForm AutomorphicForm.WindowedSiegel AutomorphicForm.SiegelCovering
open scoped ModularForm

theorem CuspForm.IsAdelicLiftOfGamma1.memLp_two_restrict_productionPinsGeneral
    {M : ℕ} [NeZero M] {h : CuspForm (CongruenceSubgroup.Gamma1 M) 2}
    {Φ : AdelicGL2 (𝓞 ℚ) ℚ → ℂ} (hΦ : CuspForm.IsAdelicLiftOfGamma1 h Φ) :
    letI := (productionPinsGeneral ℚ).mS
    MemLp Φ 2 (((productionPinsGeneral ℚ).μ).restrict (productionPinsGeneral ℚ).D) := by p2m_exact_reverting @_root_.P2MW.S_CuspForm_IsAdelicLiftOfGamma1_memLp_two_restrict_productionPinsGeneral.solution
