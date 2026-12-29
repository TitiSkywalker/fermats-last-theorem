module
public import Definitions.Def_CuspForm_HeckeAlgebra
public import Definitions.Def_CuspForm_IntegralStructure
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_CuspForm_HasIntegralStructure_eq_zero_of_forall_mem_intLattice

noncomputable section

open ModularForm ModularFormClass

p2m_open "CuspForm ModularForm.CuspForm"

theorem solution {N : ℕ} {k : ℤ} (hN : CuspForm.HasIntegralStructure N k) (t : Module.End ℂ (CuspForm (CongruenceSubgroup.Gamma0 N) k)) (h : ∀ f ∈ CuspForm.intLattice N k, t f = 0) : t = 0 :=
  LinearMap.ext_on hN fun f hf => by rw [LinearMap.zero_apply]; exact h f hf

end
