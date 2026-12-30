module
public import Definitions.Def_TateCurve_QSeries
public import Mathlib
public import P2M.Util
public import P2M.Sol.S_TateCurve_nnnorm_c4
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open TateCurve NNReal
open scoped NNReal
namespace TateCurve
variable {K : Type*} [NontriviallyNormedField K] [IsUltrametricDist K] [CompleteSpace K] {q : K}
theorem nnnorm_c4 (hq : ‖q‖₊ < 1) : ‖(curve q).c₄‖₊ = 1 := by p2m_exact_reverting @_root_.P2MW.S_TateCurve_nnnorm_c4.solution
end TateCurve
