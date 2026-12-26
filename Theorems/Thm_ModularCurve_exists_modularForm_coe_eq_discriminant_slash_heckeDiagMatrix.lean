module
public import Definitions.Def_ModularForm_HeckeOperator
public import Mathlib.NumberTheory.ModularForms.Discriminant
public import P2M.Util
public import P2M.Sol.S_ModularCurve_exists_modularForm_coe_eq_discriminant_slash_heckeDiagMatrix
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open scoped ModularForm

theorem ModularCurve.exists_modularForm_coe_eq_discriminant_slash_heckeDiagMatrix (p : ℕ) [NeZero p] : ∃ D : ModularForm (CongruenceSubgroup.Gamma0 p) 12, ⇑D = ModularForm.discriminant ∣[(12 : ℤ)] ModularForm.heckeDiagMatrix p := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_exists_modularForm_coe_eq_discriminant_slash_heckeDiagMatrix.solution
