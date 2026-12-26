module
public import Mathlib
public import Definitions.Def_FLTPrelim_FreyPackage
public import Definitions.Def_ModularCurve_ArithmeticGalois
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

noncomputable section

namespace ModularCurve

open AlgebraicCurve

def JZeroTorsionFinite (M : ℕ) [NeZero M] (n : ℕ) : Prop :=
  Finite (Pic0.torsion (AlgebraicClosure ℚ) (modularFunctionFieldBar M) n)

end ModularCurve

namespace FreyPackage

open ModularCurve

end FreyPackage

end
