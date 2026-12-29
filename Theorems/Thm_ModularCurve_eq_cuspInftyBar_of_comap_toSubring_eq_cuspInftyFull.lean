module
public import Mathlib
public import Definitions.Def_HeckeGalois_EichlerShimura
public import Definitions.Def_CuspForm_IntegralStructure
public import Definitions.Def_CuspForm_HeckeLocal
public import Definitions.Def_ModularCurve_HeckeProj
public import Definitions.Def_ModularCurve_HeckeDifferential
public import Definitions.Def_GaloisRep_Flat
public import Definitions.Def_AlgebraicGeometry_TwoAffineOpenCoverKaehler
public import Definitions.Def_AlgebraicCurve_CurveModel
public import Definitions.Def_ModularCurve_ReductionModL
public import Definitions.Def_ModularCurve_GeometricBaseChange
public import Definitions.Def_JacJ1Iface
public import Definitions.Def_ModularCurve_QAdicPlace
public import Definitions.Def_ModularCurve_CuspidalClass
public import P2M.Sol.S_ModularCurve_eq_cuspInftyBar_of_comap_toSubring_eq_cuspInftyFull
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open scoped TensorProduct
open CategoryTheory CategoryTheory.Limits AlgebraicGeometry NeronModelInfra ModularCurve AlgebraicCurve IsLocalRing CuspForm

theorem ModularCurve.eq_cuspInftyBar_of_comap_toSubring_eq_cuspInftyFull
    (N : ℕ) [NeZero N] (w : Place (AlgebraicClosure ℚ) (modularFunctionFieldBar N))
    (hw : w.toValuationSubring.toSubring.comap
        ((baseChangeEquiv (AlgebraicClosure ℚ) (modularFunctionFieldFull N)).toAlgHom.toRingHom.comp
          (Algebra.TensorProduct.includeRight (R := ℚ) (A := AlgebraicClosure ℚ)
            (B := ↥(modularFunctionFieldFull N))).toRingHom) =
      (cuspInftyFull N).toValuationSubring.toSubring) :
    w = cuspInftyBar N := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_eq_cuspInftyBar_of_comap_toSubring_eq_cuspInftyFull.solution
