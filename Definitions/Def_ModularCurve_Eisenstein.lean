import Definitions.Def_HeckeGalois_EichlerShimura
import Definitions.Def_ModularCurve_ArithmeticGalois
import Definitions.Def_AlgebraicCurve_BaseChangeGalois
import Definitions.Def_ModularCurve_LaurentCoeff
import Definitions.Def_ModularCurve_X0

set_option autoImplicit false

noncomputable section

namespace ModularCurve

open AlgebraicCurve

def EisensteinQuotientInvariantsFiniteAt (p : ℕ) [NeZero p]
    (inst : Module HeckeAlg (JZero p)) : Prop :=
  letI := inst
  EisensteinQuotientInvariantsFinite
    (G := AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ) (JZero p) (eisensteinIdeal p)

end ModularCurve
