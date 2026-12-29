module
public import Mathlib
public import Definitions.Def_ModularCurve_DRModelPackage
public import Definitions.Def_ModularCurve_DRModelLegTwoInput
public import Definitions.Def_AlgebraicGeometry_RelPicardAlgEquivZeroGroupCut
public import Definitions.Def_AlgebraicCurve_IsCurveOver
public import Definitions.Def_AlgebraicGeometry_IdealSheafModule
public import Definitions.Def_AlgebraicGeometry_RelEffCartierDivOfPoint
public import Definitions.Def_AlgebraicGeometry_RelSubPicBaseChange
public import Definitions.Def_AlgebraicGeometry_RelativePic0DesignationBaseChange
public import Definitions.Def_ModularCurve_NodeDepth
public import Definitions.Def_ModularCurve_LevelOneGlueData
public import Definitions.Def_ModularCurve_JWidth
public import Definitions.Def_ModularCurve_ModularUnit

public import Definitions.Def_ModularCurve_DRResolvedModelPackageV4
public import P2M.Sol.S_ModularCurve_DRResolvedModelPackage_ne_edgePt_and_mem_smoothOffEdges_and_existsUnique_mem_comp_support_of_section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits MonoidalCategory AlgebraicGeometry NeronModelInfra GoodReductionJacobian
  ModularCurve AlgebraicGeometry.RelPicard AlgebraicGeometry.SmoothProperCurve AlgebraicCurve
open AlgebraicCurve IsLocalRing ModularCurve.PlaceSpecialization

open AlgebraicGeometry.RelPicard

set_option maxHeartbeats 400000 in

theorem ModularCurve.DRResolvedModelPackage.ne_edgePt_and_mem_smoothOffEdges_and_existsUnique_mem_comp_support_of_section
    (p : ℕ) [Fact p.Prime] (𝔛 : DRModelPackage p)
    (O : Type) [CommRing O] [IsDomain O] [IsDiscreteValuationRing O]
    (hϖ : IsLocalRing.maximalIdeal O = Ideal.span {((p : ℕ) : O)})
    (κ : Type) [Field κ] [CharP κ p] [IsAlgClosed κ] (toκ : O →+* κ)
    (𝔛reg : DRResolvedModelPackage p 𝔛 O κ toκ)
    (σ : SchemeHomOver (𝟙 (Spec (CommRingCat.of O))) 𝔛reg.toBase) :
    (∀ (n : 𝔛reg.node) (d : Fin (𝔛reg.width n)), σ.1.base (IsLocalRing.closedPoint O) ≠ 𝔛reg.edgePt n d) ∧
      σ.1.base (IsLocalRing.closedPoint O) ∈ 𝔛reg.smoothOffEdges ∧
      ∃! c : X0MqComponents 𝔛reg.width, σ.1.base (IsLocalRing.closedPoint O) ∈ (𝔛reg.comp c).support := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_DRResolvedModelPackage_ne_edgePt_and_mem_smoothOffEdges_and_existsUnique_mem_comp_support_of_section.solution
