module
public import Definitions.Def_HeckeGalois_EichlerShimura
public import Definitions.Def_ModularCurve_HeckeOperator
public import Definitions.Def_ModularCurve_CuspidalClass
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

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
