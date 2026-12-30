module

public import Mathlib
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_AbsoluteValue_Completion_isUltrametricDist_of_isNonarchimedean

set_option autoImplicit false
set_option maxHeartbeats 800000
set_option synthInstance.maxHeartbeats 80000

theorem solution
    {K : Type*} [Field K] (v : AbsoluteValue K ℝ) (hv : IsNonarchimedean v) :
    IsUltrametricDist v.Completion := by
  refine IsUltrametricDist.isUltrametricDist_of_forall_norm_natCast_le_one fun n => ?_
  have h1 : ((n : WithAbs v) : v.Completion) = (n : v.Completion) :=
    map_natCast UniformSpace.Completion.coeRingHom n
  have h2 : (n : WithAbs v).ofAbs = (n : K) := map_natCast (WithAbs.equiv v) n
  rw [← h1, UniformSpace.Completion.norm_coe, WithAbs.norm_eq_apply_ofAbs, h2]
  exact hv.apply_natCast_le_one

end S_AbsoluteValue_Completion_isUltrametricDist_of_isNonarchimedean
end P2MW
end

-- merged from Theorems/Thm_AbsoluteValue_Completion_isUltrametricDist_of_isNonarchimedean.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

theorem AbsoluteValue.Completion.isUltrametricDist_of_isNonarchimedean
    {K : Type*} [Field K] (v : AbsoluteValue K ℝ) (hv : IsNonarchimedean v) :
    IsUltrametricDist v.Completion := by p2m_exact_reverting @_root_.P2MW.S_AbsoluteValue_Completion_isUltrametricDist_of_isNonarchimedean.solution

end
