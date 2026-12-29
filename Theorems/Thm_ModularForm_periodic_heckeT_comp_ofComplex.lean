module
public import Mathlib
public import Definitions.Def_ModularForm_HeckeOperator
public import Definitions.Def_FLTPrelim_Modularity
public import P2M.Util
public import P2M.Sol.S_ModularForm_periodic_heckeT_comp_ofComplex
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

theorem ModularForm.periodic_heckeT_comp_ofComplex {f : UpperHalfPlane → ℂ} (hf : Function.Periodic (f ∘ UpperHalfPlane.ofComplex) 1) (k : ℤ) (p : ℕ) : Function.Periodic (ModularForm.heckeT k p f ∘ UpperHalfPlane.ofComplex) 1 := by p2m_exact_reverting @_root_.P2MW.S_ModularForm_periodic_heckeT_comp_ofComplex.solution
