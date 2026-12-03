import Mathlib.Algebra.GradedMonoid
import Mathlib.Analysis.InnerProductSpace.Basic
import Mathlib.Combinatorics.Matroid.Init
import Mathlib.MeasureTheory.Integral.Bochner.Basic
import Definitions.Def_ModularCurve_PeriodMap
import Mathlib.Analysis.Complex.UpperHalfPlane.FunctionsBoundedAtInfty
import Mathlib.Analysis.InnerProductSpace.Defs
import Mathlib.LinearAlgebra.SesquilinearForm.Basic
import Mathlib.MeasureTheory.Integral.Bochner.L1
import P2M.Util
import P2M.Sol.S_ModularCurve_Period_IsEquivariantPrimitive_isParabolicHom_periodHom

open scoped MatrixGroups
theorem ModularCurve.Period.IsEquivariantPrimitive.isParabolicHom_periodHom {Γ : Subgroup SL(2, ℤ)}
    {F : UpperHalfPlane → ℂ} (hF : ModularCurve.Period.IsEquivariantPrimitive Γ F)
    (hlim : ∀ δ : SL(2, ℤ), ∃ L : ℂ,
      Filter.Tendsto (fun w : UpperHalfPlane => F (δ • w)) UpperHalfPlane.atImInfty (nhds L)) :
    ModularCurve.Period.IsParabolicHom Γ hF.periodHom := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_Period_IsEquivariantPrimitive_isParabolicHom_periodHom.solution
