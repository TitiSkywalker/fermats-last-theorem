module
public import Mathlib
public import Definitions.Def_ModularForm_EisensteinChiNegThree
public import P2M.Util
public import P2M.Sol.S_EisensteinWeightOne_chiNegThree_mul
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open EisensteinWeightOne
theorem EisensteinWeightOne.chiNegThree_mul (m n : ℕ) :
  EisensteinWeightOne.chiNegThree (m * n) =
    EisensteinWeightOne.chiNegThree m * EisensteinWeightOne.chiNegThree n := by p2m_exact_reverting @_root_.P2MW.S_EisensteinWeightOne_chiNegThree_mul.solution
