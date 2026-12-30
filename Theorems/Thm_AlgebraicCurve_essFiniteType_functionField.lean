module
public import Definitions.Def_AlgebraicCurve_CurveModel
public import Mathlib.FieldTheory.RatFunc.Basic
public import P2M.Util
public import P2M.Sol.S_AlgebraicCurve_essFiniteType_functionField
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

universe u

open CategoryTheory AlgebraicGeometry AlgebraicCurve

theorem AlgebraicCurve.essFiniteType_functionField
    {K : Type u} [Field K] {C : Scheme.{u}} (c : C ⟶ Spec (CommRingCat.of K))
    [IsIntegral C] [LocallyOfFiniteType c] :
    letI := (baseToFunctionField c).toAlgebra
    Algebra.EssFiniteType K C.functionField := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicCurve_essFiniteType_functionField.solution
