module
public import Definitions.Def_LanglandsTunnell_CubicInduction_PrincipalSeries3
public import Definitions.Def_UnramifiedWhittaker_HeckeRecursion
public import Definitions.Def_AutomorphicForm_LocalOrbitalBase
public import Definitions.Def_LanglandsTunnell_CubicInduction_LocalZeta31
public import Definitions.Def_LanglandsTunnell_RSCarrier
public import Definitions.Def_LanglandsTunnell_CubicLambda
public import Definitions.Def_M4aHerbrand_GenuineDescent
public import Definitions.Def_AutomorphicForm_SmoothingKernel
public import P2M.Util
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_LanglandsTunnell_CubicInduction_exists_finset_typeIntegral_eq_zero_of_forall_exists_finset_eq_zero_betaFinCS

set_option autoImplicit false

open IsDedekindDomain NumberField AutomorphicForm MeasureTheory Matrix

namespace LanglandsTunnell
p2m_export "LanglandsTunnell" "TateLocal.HasConductorExponentAt"
namespace CubicInduction
p2m_export "LanglandsTunnell.CubicInduction" "transposeInv3 embedMat2 iotaGL coe_iotaGL localMaximalCompact3 mem_localMaximalCompact3_iff LocalGL3 diagUnitGL2 longWeyl3 dualWhittakerFn3 dualWhittakerFn3_apply"
namespace ShallowTypeFiniteness
p2m_open "LanglandsTunnell.CubicInduction LanglandsTunnell"

section TransposeInv

variable {F : Type*} [CommRing F]

end TransposeInv

section Integral

variable (K : Type*) [Field K] [NumberField K] (v : HeightOneSpectrum (𝓞 K))

end Integral

end LanglandsTunnell.CubicInduction.ShallowTypeFiniteness

open IsDedekindDomain NumberField AutomorphicForm LanglandsTunnell.RankinSelberg MeasureTheory LanglandsTunnell.TateLocal NumberField.TateGlobal UnramifiedWhittaker LanglandsTunnell.Converse

open scoped nonZeroDivisors

