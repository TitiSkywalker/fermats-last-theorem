import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Basic
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Order.CompletePartialOrder
import Definitions.Def_ModularCurve_UVCrossingModel
import Theorems.Thm_ModularCurve_UVCrossingModel_U_mul_V
namespace P2MW.S_ModularCurve_UVCrossingModel_U_quadratic

open ModularCurve ModularCurve.UVCrossingModel in
theorem solution {W : Type*} [CommRing W] (π : W) :
    U π ^ 2 - S π * U π + const π π = 0 :=
  by
  rw [← ModularCurve.UVCrossingModel.U_mul_V, S_def]; ring
