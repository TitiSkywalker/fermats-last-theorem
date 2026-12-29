module
public import Mathlib
public import Definitions.Def_TateCurve_TateParameter
public import P2M.Util
public import P2M.Sol.S_TateCurve_nnnorm_c_six
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open scoped NNReal
open scoped NNReal in
theorem TateCurve.nnnorm_c_six {K : Type*} [NontriviallyNormedField K] [IsUltrametricDist K]
    [CompleteSpace K] {q : K} (hq : ‖q‖₊ < 1) :
    ‖(TateCurve.curve q).c₆‖₊ = 1 := by p2m_exact_reverting @_root_.P2MW.S_TateCurve_nnnorm_c_six.solution
