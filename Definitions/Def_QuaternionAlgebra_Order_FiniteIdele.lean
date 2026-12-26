module
public import Mathlib
public import Definitions.Def_Submodule_FiniteAdeleBox
public import Definitions.Def_QuaternionAlgebra_Order
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open scoped TensorProduct Pointwise Quaternion
open IsDedekindDomain NumberField

noncomputable section

namespace QuaternionAlgebra

variable {a b : ℚ}

end QuaternionAlgebra

end
