module
public import Mathlib
public import Definitions.Def_CuspForm_HeckeAlgebra
public import Theorems.Thm_CuspForm_moduleFinite_heckeAlgebra_two
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_CuspForm_fg_toSubmodule_heckeAlgebra
attribute [-simp] PowerSeries.coeff_heckeV PowerSeries.coeff_heckeU

theorem solution (N : ℕ) [NeZero N] (S : Set ℕ) :
    (Subalgebra.toSubmodule (CuspForm.heckeAlgebra N 2 S)).FG :=
  Module.Finite.iff_fg.mp (CuspForm.moduleFinite_heckeAlgebra_two N S)
