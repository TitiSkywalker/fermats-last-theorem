module
public import Mathlib.AlgebraicGeometry.EllipticCurve.Affine.Point
public import Mathlib.Data.Fintype.EquivFin
public import Mathlib.Data.Fintype.Option
public import Mathlib.Data.Finite.Prod
public import P2M.Util
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_WeierstrassCurve_Affine_Point_finite_of_finite_field

open WeierstrassCurve WeierstrassCurve.Affine WeierstrassCurve.Affine.Point

private def twfPointToPair {F : Type*} [Field F] (W : Affine F) :
    W.Point → Option (F × F)
  | .zero => none
  | .some x y _ => some (x, y)

private theorem twfPointToPair_injective {F : Type*} [Field F] (W : Affine F) :
    Function.Injective (twfPointToPair W) := by
  rintro (_ | ⟨x₁, y₁, h₁⟩) (_ | ⟨x₂, y₂, h₂⟩) h
  · rfl
  · simp [twfPointToPair] at h
  · simp [twfPointToPair] at h
  · simp only [twfPointToPair, Option.some.injEq, Prod.mk.injEq] at h
    obtain ⟨rfl, rfl⟩ := h
    rfl

theorem solution
    {F : Type*} [Field F] [DecidableEq F] [Finite F] (W : Affine F) :
    Finite W.Point :=
  Finite.of_injective (twfPointToPair W) (twfPointToPair_injective W)
