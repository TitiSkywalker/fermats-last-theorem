module
public import Mathlib.FieldTheory.IsAlgClosed.Basic
public import Definitions.Def_ModularCurve_SupersingularNodePlaces
public import Definitions.Def_ModularCurve_SupersingularNodes
public import Definitions.Def_ModularCurve_CoeffSemilinearAut
public import P2M.Sol.S_ModularCurve_exists_nodePairsOfPlaces_arithFrobC_eq_nodePairsOf
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
attribute [-instance] AlgebraicCurve.RationalFunctionField.instNontrivialSubtypeUnitsWithZeroMultiplicativeIntMemSubgroupValueGroupRatFuncValuationInftyValuation_definitions
attribute [-simp] AlgebraicCurve.RationalFunctionField.placeInfty_toValuationSubring AlgebraicCurve.RationalFunctionField.placeEquivOption_placeInfty AlgebraicCurve.RationalFunctionField.placeEquivOption_symm_some AlgebraicCurve.RationalFunctionField.placeEquivOption_placeOfPoint AlgebraicCurve.RationalFunctionField.placeEquivOption_symm_none
set_option autoImplicit false

open AlgebraicCurve ModularCurve

theorem ModularCurve.exists_nodePairsOfPlaces_arithFrobC_eq_nodePairsOf
    (q : ℕ) [Fact q.Prime] (k : Type*) [Field k] [CharP k q] [IsAlgClosed k] [DecidableEq k]
    (S₀ : Finset k) (hS₀ : ∀ a, a ∈ S₀ ↔ a ∈ ssJSet q k) :
    ∃ W : Finset (Place k (modularFunctionFieldC k 1)),
      (∀ w, w ∈ W ↔ w ∈ ssPlaces q 1 k) ∧
        nodePairsOfPlaces (arithFrobC q k 1) W = nodePairsOf q S₀ := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_exists_nodePairsOfPlaces_arithFrobC_eq_nodePairsOf.solution
