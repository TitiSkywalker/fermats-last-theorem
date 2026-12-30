module

public import Mathlib
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_AlgebraicGeometry_Scheme_Modules_nonempty_pullback_obj_unit_iso_unit

set_option autoImplicit false

open CategoryTheory AlgebraicGeometry

universe u

namespace H2a2B1

theorem final_opensMap {X Y : Scheme.{u}} (f : X ⟶ Y) : (TopologicalSpace.Opens.map f.base).Final :=
  Functor.final_of_exists_of_isFiltered _ (fun U => ⟨⊤, ⟨homOfLE le_top⟩⟩)
    (fun {U} {V} s s' => ⟨V, 𝟙 V, by rw [Subsingleton.elim s s']⟩)

theorem main {X Y : Scheme.{u}} (g : X ⟶ Y) :
    Nonempty ((Scheme.Modules.pullback g).obj (SheafOfModules.unit Y.ringCatSheaf) ≅ SheafOfModules.unit X.ringCatSheaf) := by
  haveI := final_opensMap g
  have hiso : IsIso (SheafOfModules.pullbackObjUnitToUnit g.toRingCatSheafHom) := inferInstance
  exact ⟨@asIso _ _ _ _ (SheafOfModules.pullbackObjUnitToUnit g.toRingCatSheafHom) hiso⟩

end H2a2B1

theorem solution
    {X Y : Scheme.{u}} (g : X ⟶ Y) :
    Nonempty ((Scheme.Modules.pullback g).obj (SheafOfModules.unit Y.ringCatSheaf) ≅ SheafOfModules.unit X.ringCatSheaf) :=
  H2a2B1.main g

end S_AlgebraicGeometry_Scheme_Modules_nonempty_pullback_obj_unit_iso_unit
end P2MW
end

-- merged from Theorems/Thm_AlgebraicGeometry_Scheme_Modules_nonempty_pullback_obj_unit_iso_unit.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry

universe u

theorem AlgebraicGeometry.Scheme.Modules.nonempty_pullback_obj_unit_iso_unit
    {X Y : Scheme.{u}} (g : X ⟶ Y) :
    Nonempty ((Scheme.Modules.pullback g).obj (SheafOfModules.unit Y.ringCatSheaf) ≅ SheafOfModules.unit X.ringCatSheaf) := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_Scheme_Modules_nonempty_pullback_obj_unit_iso_unit.solution

end
