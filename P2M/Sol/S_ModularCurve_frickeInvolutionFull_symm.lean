module
public import Definitions.Def_ModularCurve_AtkinLehner
public import Theorems.Thm_ModularCurve_frickeInvolutionFull_apply_apply
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_ModularCurve_frickeInvolutionFull_symm

set_option autoImplicit false

open ModularCurve AlgebraicCurve IntermediateField

noncomputable section

theorem solution (N : ℕ) [NeZero N] : (frickeInvolutionFull N).symm = frickeInvolutionFull N := by
  apply AlgEquiv.ext
  intro x
  rw [AlgEquiv.symm_apply_eq, ModularCurve.frickeInvolutionFull_apply_apply]

end
