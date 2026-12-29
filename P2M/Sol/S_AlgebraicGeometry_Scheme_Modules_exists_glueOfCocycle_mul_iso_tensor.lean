module
public import Mathlib
public import Definitions.Def_AlgebraicGeometry_ModulesSectionsTensor
public import Definitions.Def_AlgebraicGeometry_ModulesGlueOfCocycle
public import Theorems.Thm_AlgebraicGeometry_Scheme_Modules_exists_iso_glueOfCocycle_app_eq_glueFrame
public import Theorems.Thm_AlgebraicGeometry_Scheme_Modules_IsFrameOn_tensorSections
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_AlgebraicGeometry_Scheme_Modules_exists_glueOfCocycle_mul_iso_tensor
attribute [-instance] SheafOfModules.isIso_ihomModelToIhom
attribute [-simp] PresheafOfModules.InternalHom.IsSheafAux.appAt_toPresheafHom SheafOfModules.ihomSectionsEquivFamily_unit AlgebraicGeometry.Scheme.Modules.restrictHomEquivFamily_apply SheafOfModules.ihomEval_unit_app AlgebraicGeometry.Scheme.Modules.ihomEval_zero_right AlgebraicGeometry.Scheme.Modules.ihomEval_zero_left AlgebraicGeometry.Scheme.Modules.homOfFamily_app_apply SheafOfModules.unit_ihomSectionsEquivFamily AlgebraicGeometry.Scheme.Modules.familyOfHom_app AlgebraicGeometry.Scheme.Modules.restrictUnitIso_hom_app_apply AlgebraicGeometry.Scheme.Modules.restrictUnitIso_inv_app_apply AlgebraicGeometry.Scheme.Modules.restrictHomOfFamily_app_apply AlgebraicGeometry.Scheme.Modules.restrictHomEquivFamily_symm_apply

set_option autoImplicit false

p2m_open "CategoryTheory Opposite TopologicalSpace CategoryTheory.MonoidalCategory AlgebraicGeometry P2MW.S_AlgebraicGeometry_Scheme_Modules_exists_glueOfCocycle_mul_iso_tensor.AlgebraicGeometry"

universe u

namespace AlgebraicGeometry
p2m_export "AlgebraicGeometry" "Scheme.Modules.Hom.comp_app Scheme.Modules.Hom Scheme Scheme.Modules.Hom.id_app Scheme.Modules Scheme.Modules.map_smul Scheme.Modules.tensorSections Scheme.Modules.tensorSections_smul_left Scheme.Modules.tensorSections_smul_right Scheme.Modules.map_tensorSections Scheme.Modules.UnitCocycle Scheme.Modules.glueOfCocycle Scheme.Modules.glueFrame Scheme.Modules.isFrameOn_glueFrame Scheme.Modules.map_glueFrame_eq_smul Scheme.Modules.exists_iso_glueOfCocycle_app_eq_glueFrame"
namespace Scheme
p2m_export "AlgebraicGeometry.Scheme" "Hom.id_app Hom Γ Modules.Hom.comp_app Modules.Hom Modules.Hom.id_app Hom.comp_app Modules Opens Modules.map_smul Modules.tensorSections Modules.tensorSections_smul_left Modules.tensorSections_smul_right Modules.map_tensorSections Modules.UnitCocycle Modules.glueOfCocycle Modules.glueFrame Modules.isFrameOn_glueFrame Modules.map_glueFrame_eq_smul Modules.exists_iso_glueOfCocycle_app_eq_glueFrame"
namespace Modules
p2m_export "AlgebraicGeometry.Scheme.Modules" "presheaf Hom.comp_app Hom Hom.id_app map_smul tensorSections tensorSections_smul_left tensorSections_smul_right map_tensorSections IsFrameOn UnitCocycle glueOfCocycle glueFrame isFrameOn_glueFrame map_glueFrame_eq_smul exists_iso_glueOfCocycle_app_eq_glueFrame"
namespace GlueRecon
p2m_open "AlgebraicGeometry.Scheme.Modules AlgebraicGeometry.Scheme AlgebraicGeometry"

p2m_open "AlgebraicGeometry.Scheme.Modules.GlueOfCocycle"

variable {X : Scheme.{u}} {M : X.Modules}

end AlgebraicGeometry.Scheme.Modules.GlueRecon

namespace AlgebraicGeometry
p2m_export "AlgebraicGeometry" "Scheme.Modules.Hom.comp_app Scheme.Modules.Hom Scheme Scheme.Modules.Hom.id_app Scheme.Modules Scheme.Modules.map_smul Scheme.Modules.tensorSections Scheme.Modules.tensorSections_smul_left Scheme.Modules.tensorSections_smul_right Scheme.Modules.map_tensorSections Scheme.Modules.UnitCocycle Scheme.Modules.glueOfCocycle Scheme.Modules.glueFrame Scheme.Modules.isFrameOn_glueFrame Scheme.Modules.map_glueFrame_eq_smul Scheme.Modules.exists_iso_glueOfCocycle_app_eq_glueFrame"
namespace Scheme
p2m_export "AlgebraicGeometry.Scheme" "Hom.id_app Hom Γ Modules.Hom.comp_app Modules.Hom Modules.Hom.id_app Hom.comp_app Modules Opens Modules.map_smul Modules.tensorSections Modules.tensorSections_smul_left Modules.tensorSections_smul_right Modules.map_tensorSections Modules.UnitCocycle Modules.glueOfCocycle Modules.glueFrame Modules.isFrameOn_glueFrame Modules.map_glueFrame_eq_smul Modules.exists_iso_glueOfCocycle_app_eq_glueFrame"
namespace Modules
p2m_export "AlgebraicGeometry.Scheme.Modules" "presheaf Hom.comp_app Hom Hom.id_app map_smul tensorSections tensorSections_smul_left tensorSections_smul_right map_tensorSections IsFrameOn UnitCocycle glueOfCocycle glueFrame isFrameOn_glueFrame map_glueFrame_eq_smul exists_iso_glueOfCocycle_app_eq_glueFrame"
namespace GlueRecon
p2m_open "AlgebraicGeometry.Scheme.Modules AlgebraicGeometry.Scheme AlgebraicGeometry"
theorem inv_app_hom_app {X : Scheme.{u}} {M N : X.Modules} (φ : M ≅ N) (U : X.Opens) (x : Γ(M, U)) :
    φ.inv.app U (φ.hom.app U x) = x := by
  rw [← CategoryTheory.comp_apply, ← Scheme.Modules.Hom.comp_app, Iso.hom_inv_id, Scheme.Modules.Hom.id_app]
  rfl
end AlgebraicGeometry.Scheme.Modules.GlueRecon

open _root_.AlgebraicGeometry.Scheme.Modules _root_.P2MW.S_AlgebraicGeometry_Scheme_Modules_exists_glueOfCocycle_mul_iso_tensor.AlgebraicGeometry.Scheme.Modules AlgebraicGeometry.Scheme.Modules.GlueRecon AlgebraicGeometry.Scheme.Modules.GlueOfCocycle in
theorem solution
    {X : Scheme.{u}} {ι : Type u} {U : ι → X.Opens} (hU : ⨆ i, U i = ⊤) (c c' : Scheme.Modules.UnitCocycle U) :
    ∃ φ : Scheme.Modules.glueOfCocycle (c.mul c') ≅ Scheme.Modules.glueOfCocycle c ⊗ Scheme.Modules.glueOfCocycle c',
      ∀ i, φ.hom.app (U i) (Scheme.Modules.glueFrame (c.mul c') i) =
        Scheme.Modules.tensorSections (Scheme.Modules.glueFrame c i) (Scheme.Modules.glueFrame c' i) := by

  let e : ∀ i, Γ(Scheme.Modules.glueOfCocycle c ⊗ Scheme.Modules.glueOfCocycle c', U i) := fun i =>
    Scheme.Modules.tensorSections (Scheme.Modules.glueFrame c i) (Scheme.Modules.glueFrame c' i)
  have he : ∀ i, IsFrameOn (e i) (U i) := fun i =>
    (Scheme.Modules.isFrameOn_glueFrame c i).tensorSections (Scheme.Modules.isFrameOn_glueFrame c' i)

  have htrans : ∀ i j, (Scheme.Modules.glueOfCocycle c ⊗ Scheme.Modules.glueOfCocycle c').presheaf.map
        (homOfLE (inf_le_right : U i ⊓ U j ≤ U j)).op (e j) =
      (c.mul c').u i j • (Scheme.Modules.glueOfCocycle c ⊗ Scheme.Modules.glueOfCocycle c').presheaf.map
        (homOfLE (inf_le_left : U i ⊓ U j ≤ U i)).op (e i) := by
    intro i j
    simp only
    rw [Scheme.Modules.map_tensorSections, Scheme.Modules.map_tensorSections, Scheme.Modules.map_glueFrame_eq_smul,
      Scheme.Modules.map_glueFrame_eq_smul, Scheme.Modules.tensorSections_smul_left, Scheme.Modules.tensorSections_smul_right,
      smul_smul]
    rfl
  obtain ⟨φ, hφ⟩ := AlgebraicGeometry.Scheme.Modules.exists_iso_glueOfCocycle_app_eq_glueFrame hU (c.mul c') e he htrans
  refine ⟨φ.symm, fun i => ?_⟩
  rw [Iso.symm_hom, ← hφ i, inv_app_hom_app]
