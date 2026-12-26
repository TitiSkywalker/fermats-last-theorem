module
public import Definitions.Def_TateCurve_XMultSeparation
public import Theorems.Thm_TateCurve_symAdd_sum_allParams_unconditional
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_TateCurve_symAddHyps_unconditional

open TateCurve
open scoped NNReal

theorem solution {K : Type*} [NontriviallyNormedField K] [IsUltrametricDist K] [CompleteSpace K]
    [CharZero K] [DecidableEq K] [IsAlgClosed K] {q : K} (hq0 : q ≠ 0) (hq : ‖q‖₊ < 1) :
    SymAddHyps q := by
  have hqR : ‖q‖ < 1 := by exact_mod_cast hq
  exact symAddHyps_of_sum_diff_of_isAlgClosed hq0 hq
    (symAdd_sum_allParams_unconditional hq0 hqR)
    (diffHyp_unconditional hq0 hqR)
