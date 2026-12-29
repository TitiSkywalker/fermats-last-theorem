module
public import Definitions.Def_AutomorphicForm_TwistedOrbital
public import Definitions.Def_NumberField_PrincipalLevel
public import Definitions.Def_NumberField_TateGlobalZeta
public import Definitions.Def_LanglandsTunnell_ConverseData
public import Definitions.Def_LocalLanglands_HeckeCosetLocal
public import Definitions.Def_AutomorphicForm_AdelicKernel
public import Definitions.Def_AutomorphicForm_CanonicalTruncationDomain
public import Definitions.Def_AutomorphicForm_GeometricRemainder
public import P2M.Util
public import P2M.Sol.S_AutomorphicForm_mul_ideleNorm_det_rpow_mem_archCutSubmodule
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open MeasureTheory NumberField NumberField.AdelicLevel NumberField.AdelicBox NumberField.AdelicHaar
open AutomorphicForm.WindowedSiegel AutomorphicForm.SiegelCovering
open IsDedekindDomain
open scoped ComplexConjugate

attribute [local instance] NumberField.AdelicHaar.glBorel

theorem AutomorphicForm.mul_ideleNorm_det_rpow_mem_archCutSubmodule
    (K : Type) [Field K] [NumberField K] (tysK : ArchTypeFamily K) (w : ℝ)
    (φ : AdelicGL2 (𝓞 K) K → ℂ) (hφ : φ ∈ archCutSubmodule K tysK) :
    (fun g : AdelicGL2 (𝓞 K) K => φ g * (((NumberField.TateGlobal.ideleNorm K (Matrix.GeneralLinearGroup.det g)) ^ (-(w / 2)) : ℝ) : ℂ)) ∈ archCutSubmodule K tysK := by p2m_exact_reverting @_root_.P2MW.S_AutomorphicForm_mul_ideleNorm_det_rpow_mem_archCutSubmodule.solution
