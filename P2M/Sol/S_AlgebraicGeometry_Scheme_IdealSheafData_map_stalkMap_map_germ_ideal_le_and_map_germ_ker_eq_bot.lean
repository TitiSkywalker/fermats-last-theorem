module

public import Mathlib
public import Definitions.Def_AlgebraicCurve_RelCartier
public import Definitions.Def_AlgebraicGeometry_IdealSheafHom
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_AlgebraicGeometry_Scheme_IdealSheafData_map_stalkMap_map_germ_ideal_le_and_map_germ_ker_eq_bot

set_option autoImplicit false

universe u

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry TopologicalSpace

namespace GermFunct

theorem map_stalkMap_map_germ_le {X X' : Scheme.{u}} (f : X' ⟶ X) (I : X.IdealSheafData) (x' : X') (U : X.affineOpens)
    (hU : f.base x' ∈ (U : X.Opens)) (U' : X'.affineOpens) (hU' : x' ∈ (U' : X'.Opens)) (hle : (U' : X'.Opens) ≤ f ⁻¹ᵁ (U : X.Opens)) :
    Ideal.map (f.stalkMap x').hom (Ideal.map (X.presheaf.germ (U : X.Opens) (f.base x') hU).hom (I.ideal U)) ≤
      Ideal.map (X'.presheaf.germ (U' : X'.Opens) x' hU').hom ((I.comap f).ideal U') := by
  rw [Ideal.map_map, Ideal.map_le_iff_le_comap]
  intro a ha
  rw [Ideal.mem_comap]

  have hcomp : ((f.stalkMap x').hom.comp (X.presheaf.germ (U : X.Opens) (f.base x') hU).hom) a =
      (X'.presheaf.germ (U' : X'.Opens) x' hU').hom (f.appLE (U : X.Opens) (U' : X'.Opens) hle a) := by
    rw [RingHom.comp_apply, Scheme.Hom.germ_stalkMap_apply]
    change _ = (X'.presheaf.germ (U' : X'.Opens) x' hU').hom ((f.app (U : X.Opens) ≫ X'.presheaf.map (homOfLE hle).op).hom a)
    rw [CommRingCat.comp_apply, TopCat.Presheaf.germ_res_apply X'.presheaf (homOfLE hle) x' hU']
  rw [hcomp]
  exact Ideal.mem_map_of_mem _ (Scheme.IdealSheafData.IdealHom.appLE_mem_comap_ideal f U U' hle ⟨a, ha⟩)

theorem map_stalkMap_map_germ_ker_eq_bot {C X : Scheme.{u}} (φ : C ⟶ X) (c : C) (U : X.affineOpens)
    (hU : φ.base c ∈ (U : X.Opens)) :
    Ideal.map (φ.stalkMap c).hom (Ideal.map (X.presheaf.germ (U : X.Opens) (φ.base c) hU).hom (φ.ker.ideal U)) = ⊥ := by
  rw [Ideal.map_map, Ideal.map_eq_bot_iff_le_ker]
  intro a ha
  rw [RingHom.mem_ker, RingHom.comp_apply, Scheme.Hom.germ_stalkMap_apply]
  have h0 : (φ.app (U : X.Opens)).hom a = 0 := RingHom.mem_ker.mp (Scheme.Hom.ideal_ker_le φ U ha)
  rw [h0, map_zero]

end GermFunct

theorem solution :

    (∀ {X X' : Scheme.{u}} (f : X' ⟶ X) (I : X.IdealSheafData) (x' : X') (U : X.affineOpens) (hU : f.base x' ∈ (U : X.Opens))
        (U' : X'.affineOpens) (hU' : x' ∈ (U' : X'.Opens)) (hle : (U' : X'.Opens) ≤ f ⁻¹ᵁ (U : X.Opens)),
        Ideal.map (f.stalkMap x').hom (Ideal.map (X.presheaf.germ (U : X.Opens) (f.base x') hU).hom (I.ideal U)) ≤
          Ideal.map (X'.presheaf.germ (U' : X'.Opens) x' hU').hom ((I.comap f).ideal U')) ∧
    (∀ {C X : Scheme.{u}} (φ : C ⟶ X) (c : C) (U : X.affineOpens) (hU : φ.base c ∈ (U : X.Opens)),
        Ideal.map (φ.stalkMap c).hom (Ideal.map (X.presheaf.germ (U : X.Opens) (φ.base c) hU).hom (φ.ker.ideal U)) = ⊥) :=
  ⟨fun f I x' U hU U' hU' hle => GermFunct.map_stalkMap_map_germ_le f I x' U hU U' hU' hle,
   fun φ c U hU => GermFunct.map_stalkMap_map_germ_ker_eq_bot φ c U hU⟩

end S_AlgebraicGeometry_Scheme_IdealSheafData_map_stalkMap_map_germ_ideal_le_and_map_germ_ker_eq_bot
end P2MW
end

-- merged from Theorems/Thm_AlgebraicGeometry_Scheme_IdealSheafData_map_stalkMap_map_germ_ideal_le_and_map_germ_ker_eq_bot.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
attribute [-instance] AlgebraicGeometry.Scheme.IdealSheafData.IdealHom.instNeg AlgebraicGeometry.Scheme.IdealSheafData.IdealHom.instSMulInt AlgebraicGeometry.Scheme.IdealSheafData.IdealHom.instAddCommGroup AlgebraicGeometry.Scheme.IdealSheafData.IdealHom.instAdd AlgebraicGeometry.Scheme.IdealSheafData.IdealHom.instSub AlgebraicGeometry.Scheme.IdealSheafData.IdealHom.instModuleCarrierObjOppositeOpensCarrierCarrierCommRingCatPresheafOpOpensTop AlgebraicGeometry.Scheme.IdealSheafData.IdealHom.instSMulCarrierObjOppositeOpensCarrierCarrierCommRingCatPresheafOpOpensTop AlgebraicGeometry.Scheme.IdealSheafData.IdealHom.instSMulNat AlgebraicGeometry.Scheme.IdealSheafData.IdealHom.instZero
attribute [-simp] AlgebraicGeometry.Scheme.IdealSheafData.IdealHom.sub_app AlgebraicGeometry.Scheme.IdealSheafData.sres_sresTop AlgebraicGeometry.Scheme.IdealSheafData.IdealHom.add_app AlgebraicGeometry.Scheme.IdealSheafData.IdealHom.mk.sizeOf_spec AlgebraicGeometry.Scheme.IdealSheafData.coe_resLE AlgebraicGeometry.Scheme.IdealSheafData.IdealHom.smul_app AlgebraicGeometry.Scheme.IdealSheafData.IdealHom.coe_ofLE_app AlgebraicGeometry.Scheme.IdealSheafData.IdealHom.ideal_range AlgebraicGeometry.Scheme.IdealSheafData.IdealHom.zero_app AlgebraicGeometry.Scheme.IdealSheafData.sres_sres AlgebraicGeometry.Scheme.IdealSheafData.IdealHom.comp_app AlgebraicGeometry.Scheme.IdealSheafData.IdealHom.neg_app AlgebraicGeometry.Scheme.IdealSheafData.IdealHom.id_app AlgebraicGeometry.Scheme.IdealSheafData.IdealHom.coe_mulRight_app AlgebraicGeometry.Scheme.IdealSheafData.IdealHom.nsmul_app AlgebraicGeometry.Scheme.IdealSheafData.IdealHom.mk.injEq AlgebraicGeometry.Scheme.IdealSheafData.IdealHom.zsmul_app AlgebraicCurve.RelEffDivisor.mk.sizeOf_spec AlgebraicCurve.mapOnProd_fst AlgebraicCurve.mapOnProd_fst_assoc AlgebraicCurve.mapOnProd_snd AlgebraicCurve.UnivDivisorPack.mk.injEq AlgebraicCurve.RelEffDivisor.mk.injEq AlgebraicCurve.UnivDivisorPack.mk.sizeOf_spec AlgebraicCurve.mapOnProd_snd_assoc

set_option autoImplicit false

universe u

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry TopologicalSpace

theorem AlgebraicGeometry.Scheme.IdealSheafData.map_stalkMap_map_germ_ideal_le_and_map_germ_ker_eq_bot :
    (∀ {X X' : Scheme.{u}} (f : X' ⟶ X) (I : X.IdealSheafData) (x' : X') (U : X.affineOpens) (hU : f.base x' ∈ (U : X.Opens))
        (U' : X'.affineOpens) (hU' : x' ∈ (U' : X'.Opens)) (hle : (U' : X'.Opens) ≤ f ⁻¹ᵁ (U : X.Opens)),
        Ideal.map (f.stalkMap x').hom (Ideal.map (X.presheaf.germ (U : X.Opens) (f.base x') hU).hom (I.ideal U)) ≤
          Ideal.map (X'.presheaf.germ (U' : X'.Opens) x' hU').hom ((I.comap f).ideal U')) ∧
    (∀ {C X : Scheme.{u}} (φ : C ⟶ X) (c : C) (U : X.affineOpens) (hU : φ.base c ∈ (U : X.Opens)),
        Ideal.map (φ.stalkMap c).hom (Ideal.map (X.presheaf.germ (U : X.Opens) (φ.base c) hU).hom (φ.ker.ideal U)) = ⊥) := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_Scheme_IdealSheafData_map_stalkMap_map_germ_ideal_le_and_map_germ_ker_eq_bot.solution

end
