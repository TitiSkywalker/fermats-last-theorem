module
public import Definitions.Def_FLTPrelim_Modularity
public import Mathlib.NumberTheory.ModularForms.LevelOne.DimensionFormula
public import P2M.Util
public import P2M.Sol.S_ModularForm_levelOne_weight_four_qCoeff_one
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open scoped MatrixGroups

theorem ModularForm.levelOne_weight_four_qCoeff_one (Y : ModularForm 𝒮ℒ 4) : ModularFormClass.qCoeff ⇑Y 1 = 240 * ModularFormClass.qCoeff ⇑Y 0 := by p2m_exact_reverting @_root_.P2MW.S_ModularForm_levelOne_weight_four_qCoeff_one.solution
