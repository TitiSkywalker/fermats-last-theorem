module
public import Definitions.Def_AlgebraicCurve_PlaceTaylorCoeff
public import Definitions.Def_AlgebraicCurve_PlaceEvaluationAlgebra
public import Definitions.Def_AlgebraicCurve_Repartitions
public import Theorems.Thm_AlgebraicCurve_Place_taylorCoeff_succ_eq_taylorCoeff_taylorRem_one
public import Theorems.Thm_AlgebraicCurve_Place_taylorRem_mem_toValuationSubring
public import Theorems.Thm_AlgebraicCurve_Place_taylorCoeff_add
public import Theorems.Thm_AlgebraicCurve_Place_taylorCoeff_smul
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_AlgebraicCurve_Place_taylorCoeff_mul

set_option autoImplicit false

open AlgebraicCurve AlgebraicCurve.Place

namespace P2MJetT6
open AlgebraicCurve AlgebraicCurve.Place
variable {K F : Type*} [Field K] [Field F] [Algebra K F]

theorem taylorRem_one (v : Place K F) (t f : F) :
    taylorRem v t f 1 = (f - algebraMap K F (v.evalAt f)) * t⁻¹ := rfl

end P2MJetT6

open P2MJetT6 in
theorem solution
    {K F : Type*} [Field K] [Field F] [Algebra K F]
    (v : Place K F) (hv : v.IsRational) {t : F} (ht : v.ord t = 1) {f g : F}
    (hf : f ∈ v.toValuationSubring) (hg : g ∈ v.toValuationSubring) (r : ℕ) :
    taylorCoeff v t r (f * g)
      = ∑ x ∈ Finset.HasAntidiagonal.antidiagonal r, taylorCoeff v t x.1 f * taylorCoeff v t x.2 g := by
  induction r generalizing f g with
  | zero =>
    rw [Finset.Nat.antidiagonal_zero, Finset.sum_singleton, taylorCoeff_zero, taylorCoeff_zero,
      taylorCoeff_zero]
    exact v.evalAt_mul_of_mem hv hf hg
  | succ r ih =>
    have hf1 : taylorRem v t f 1 ∈ v.toValuationSubring := taylorRem_mem_toValuationSubring v hv ht hf 1
    have hg1 : taylorRem v t g 1 ∈ v.toValuationSubring := taylorRem_mem_toValuationSubring v hv ht hg 1
    have hrem : taylorRem v t (f * g) 1
        = f * taylorRem v t g 1 + (v.evalAt g) • taylorRem v t f 1 := by
      rw [taylorRem_one, taylorRem_one, taylorRem_one, v.evalAt_mul_of_mem hv hf hg, map_mul,
        Algebra.smul_def]
      ring
    have hsm : (v.evalAt g) • taylorRem v t f 1 ∈ v.toValuationSubring := by
      rw [Algebra.smul_def]; exact mul_mem (v.algebraMap_mem' _) hf1
    rw [taylorCoeff_succ_eq_taylorCoeff_taylorRem_one, hrem,
      taylorCoeff_add v hv ht (mul_mem hf hg1) hsm r, taylorCoeff_smul v hv ht hf1 _ r,
      ih hf hg1, Finset.Nat.antidiagonal_succ', Finset.sum_cons, Finset.sum_map]
    simp only [Function.Embedding.coe_prodMap, Function.Embedding.coeFn_mk, Prod.map_fst, Prod.map_snd,
      Function.Embedding.coe_refl, id_eq, Nat.succ_eq_add_one,
      taylorCoeff_succ_eq_taylorCoeff_taylorRem_one, taylorCoeff_zero]
    ring
