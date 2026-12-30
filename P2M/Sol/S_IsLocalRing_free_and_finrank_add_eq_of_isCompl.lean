module

public import Mathlib
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_IsLocalRing_free_and_finrank_add_eq_of_isCompl

set_option autoImplicit false

namespace OrdLat
namespace FreeLocal

theorem free_of_isCompl {C : Type} [CommRing C] [IsLocalRing C] {N : Type} [AddCommGroup N] [Module C N]
    [Module.Finite C N] [Module.Free C N] (N0 N1 : Submodule C N) (h : IsCompl N0 N1) :
    Module.Free C N0 ∧ Module.Finite C N0 := by
  have hproj : Module.Projective C N0 :=
    Module.Projective.of_split N0.subtype (Submodule.projectionOnto N0 N1 h)
      (Submodule.projectionOnto_comp_subtype h)
  have hfin : Module.Finite C N0 :=
    Module.Finite.of_surjective (Submodule.projectionOnto N0 N1 h)
      (Submodule.projectionOnto_surjective h)
  have hflat : Module.Flat C N0 := Module.Flat.of_projective
  exact ⟨Module.free_of_flat_of_isLocalRing, hfin⟩

theorem finrank_add_finrank_of_isCompl {C : Type} [CommRing C] [IsLocalRing C] {N : Type} [AddCommGroup N]
    [Module C N] [Module.Finite C N] [Module.Free C N] (N0 N1 : Submodule C N) (h : IsCompl N0 N1) :
    Module.finrank C N0 + Module.finrank C N1 = Module.finrank C N := by
  obtain ⟨hfr0, hfi0⟩ := free_of_isCompl N0 N1 h
  obtain ⟨hfr1, hfi1⟩ := free_of_isCompl N1 N0 h.symm
  rw [← Module.finrank_prod, LinearEquiv.finrank_eq (Submodule.prodEquivOfIsCompl N0 N1 h)]

end OrdLat.FreeLocal

theorem solution
    {C : Type} [CommRing C] [IsLocalRing C] {N : Type} [AddCommGroup N] [Module C N]
    [Module.Finite C N] [Module.Free C N] (N0 N1 : Submodule C N) (h : IsCompl N0 N1) :
    Module.Free C N0 ∧ Module.Finite C N0 ∧ Module.Free C N1 ∧ Module.Finite C N1 ∧
      Module.finrank C N0 + Module.finrank C N1 = Module.finrank C N :=
  ⟨(OrdLat.FreeLocal.free_of_isCompl N0 N1 h).1, (OrdLat.FreeLocal.free_of_isCompl N0 N1 h).2,
   (OrdLat.FreeLocal.free_of_isCompl N1 N0 h.symm).1, (OrdLat.FreeLocal.free_of_isCompl N1 N0 h.symm).2,
   OrdLat.FreeLocal.finrank_add_finrank_of_isCompl N0 N1 h⟩

end S_IsLocalRing_free_and_finrank_add_eq_of_isCompl
end P2MW
end

-- merged from Theorems/Thm_IsLocalRing_free_and_finrank_add_eq_of_isCompl.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

theorem IsLocalRing.free_and_finrank_add_eq_of_isCompl
    {C : Type} [CommRing C] [IsLocalRing C] {N : Type} [AddCommGroup N] [Module C N]
    [Module.Finite C N] [Module.Free C N] (N0 N1 : Submodule C N) (h : IsCompl N0 N1) :
    Module.Free C N0 ∧ Module.Finite C N0 ∧ Module.Free C N1 ∧ Module.Finite C N1 ∧
      Module.finrank C N0 + Module.finrank C N1 = Module.finrank C N := by p2m_exact_reverting @_root_.P2MW.S_IsLocalRing_free_and_finrank_add_eq_of_isCompl.solution

end
