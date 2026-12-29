module
public import Definitions.Def_CuspForm_PrimitiveFormGamma1
public import Definitions.Def_CuspForm_AdelicLiftGamma1
public import Definitions.Def_CuspForm_AdelicLift
public import Definitions.Def_CuspForm_Newforms
public import Definitions.Def_AutomorphicForm_CuspidalConstituent
public import P2M.Util
public import P2M.Sol.S_CuspForm_IsNormalizedEigenform_isEigenformWith_one_of_coe_eq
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

theorem CuspForm.IsNormalizedEigenform.isEigenformWith_one_of_coe_eq
    {N : ℕ} {g : CuspForm (CongruenceSubgroup.Gamma0 N) 2} (hg : g.IsNormalizedEigenform)
    (g₁ : CuspForm (CongruenceSubgroup.Gamma1 N) 2) (hg₁ : (⇑g₁ : UpperHalfPlane → ℂ) = ⇑g) :
    CuspForm.IsEigenformWith (1 : DirichletCharacter ℂ N) g₁ := by p2m_exact_reverting @_root_.P2MW.S_CuspForm_IsNormalizedEigenform_isEigenformWith_one_of_coe_eq.solution
