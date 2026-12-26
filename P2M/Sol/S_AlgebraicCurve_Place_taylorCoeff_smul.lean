module
public import Definitions.Def_AlgebraicCurve_PlaceTaylorCoeff
public import Definitions.Def_AlgebraicCurve_PlaceEvaluationAlgebra
public import Theorems.Thm_AlgebraicCurve_Place_taylorRem_mem_toValuationSubring
public import Theorems.Thm_AlgebraicCurve_Place_taylorRem_smul
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_AlgebraicCurve_Place_taylorCoeff_smul

set_option autoImplicit false

open AlgebraicCurve AlgebraicCurve.Place

namespace P2MJetT4
open AlgebraicCurve AlgebraicCurve.Place
variable {K F : Type*} [Field K] [Field F] [Algebra K F]

theorem evalAt_smul_of_mem (v : Place K F) (hv : v.IsRational) (c : K) {f : F}
    (hf : f ∈ v.toValuationSubring) : v.evalAt (c • f) = c * v.evalAt f := by
  rw [Algebra.smul_def, v.evalAt_mul_of_mem hv (v.algebraMap_mem' c) hf, v.evalAt_algebraMap_eq]

end P2MJetT4

open P2MJetT4 in
theorem solution
    {K F : Type*} [Field K] [Field F] [Algebra K F]
    (v : Place K F) (hv : v.IsRational) {t : F} (ht : v.ord t = 1) {f : F}
    (hf : f ∈ v.toValuationSubring) (c : K) (r : ℕ) :
    taylorCoeff v t r (c • f) = c * taylorCoeff v t r f := by
  rw [taylorCoeff_eq, taylorCoeff_eq, taylorRem_smul v hv ht hf c r]
  exact evalAt_smul_of_mem v hv c (taylorRem_mem_toValuationSubring v hv ht hf r)
