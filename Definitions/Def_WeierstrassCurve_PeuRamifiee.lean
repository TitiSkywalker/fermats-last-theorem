module
public import Mathlib.NumberTheory.Padics.PadicVal.Basic
public import Mathlib.AlgebraicGeometry.EllipticCurve.Weierstrass
public import Definitions.Def_ModularCurve_AtPPackage
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open scoped Classical in
section

namespace WeierstrassCurve

def IsPeuRamifieeAt (W : WeierstrassCurve ℚ) (p ℓ : ℕ) : Prop :=
  (p : ℤ) ∣ padicValRat ℓ W.Δ

end WeierstrassCurve

namespace ModularCurve

end ModularCurve

end
