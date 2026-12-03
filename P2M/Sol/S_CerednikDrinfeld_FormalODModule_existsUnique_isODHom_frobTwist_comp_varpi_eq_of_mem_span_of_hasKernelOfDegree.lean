import Mathlib
import Definitions.Def_MvFormalGroup_NegV2
import Definitions.Def_CerednikDrinfeld_SpecialFormalModule
import Definitions.Def_CerednikDrinfeld_ODModuleFrobeniusTwist
import Definitions.Def_AlgebraicGeometry_FormalGroupAlongSection
import Theorems.Thm_MvFormalGroup_mem_span_of_forall_nilEval_eq_zero
import Theorems.Thm_MvFormalGroup_nilEval_subst_of_mem
import Theorems.Thm_MvFormalGroup_nilEval_X_of_mem
import Theorems.Thm_MvFormalGroup_subst_injective_and_exists_eq_subst_of_subst_toPowerSeries_sub_mem_span_of_X_pow_mem_span
import Theorems.Thm_CerednikDrinfeld_FormalODModule_exists_X_pow_mem_span_of_hasKernelOfDegree
import P2M.Util
import Definitions.Def_CerednikDrinfeld_BruhatTitsTree
import Definitions.Def_MvFormalGroup_TwoCocycle
import Lean
import Theorems.Thm_CerednikDrinfeld_SpecialFormalODModule_finite_and_finrank_kerAlgebra_varpi
namespace P2MW.S_CerednikDrinfeld_FormalODModule_existsUnique_isODHom_frobTwist_comp_varpi_eq_of_mem_span_of_hasKernelOfDegree
attribute [-instance] instTopologicallyFGOfFiniteType

set_option autoImplicit false

open MvPowerSeries CerednikDrinfeld CerednikDrinfeld.SpecialFormal

namespace P2mQU

open MvPowerSeries (subst HasSubst constantCoeff subst_comp_subst_apply subst_X hasSubst_of_constantCoeff_zero
  constantCoeff_subst_eq_zero constantCoeff_X)

section NilEval
variable {B : Type} [CommRing B] {σ : Type} [Fintype σ] [DecidableEq σ]
variable {C : Type} [CommRing C] [Algebra B C]

end NilEval

section Dbl
variable {B : Type} [CommRing B]

end Dbl

section Cancel
variable {B : Type} [CommRing B]

end Cancel

end P2mQU

