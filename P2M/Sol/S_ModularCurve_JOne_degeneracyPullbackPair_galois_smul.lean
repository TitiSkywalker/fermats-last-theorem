import Mathlib
import Definitions.Def_ModularCurve_X1DegeneracyPullback
import Theorems.Thm_AlgebraicCurve_SemilinearAut_pullbackAlong_smul
import P2M.Util
import Definitions.Def_ModularCurve_JqCoeff
import Definitions.Def_ModularCurve_ShimuraSubgroup
import Lean
namespace P2MW.S_ModularCurve_JOne_degeneracyPullbackPair_galois_smul

set_option autoImplicit false

noncomputable section

namespace X1DegPort

open ModularCurve AlgebraicCurve AlgebraicCurve.SemilinearAut HahnSeries

section Generic

variable {K F F' : Type*} [Field K] [Field F] [Field F'] [Algebra K F] [Algebra K F']
  [HasPrincipalDivisors K F']

end Generic

section Intertwine

variable (L : Type*) [Field L] [Algebra ℚ L] {N N' : ℕ} (σ : L ≃ₐ[ℚ] L)

end Intertwine

section Pair

variable (N N' t : ℕ) [NeZero t] (σ : AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ) (x : JOne N)

end Pair

end X1DegPort

end

