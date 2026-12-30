module
public import Definitions.Def_CerednikDrinfeld_MumfordGlue
public import Theorems.Thm_CerednikDrinfeld_FormalOmega_MumfordGlue_locallyOfFiniteType_and_quasiCompact
public import Theorems.Thm_CerednikDrinfeld_FormalOmega_MumfordGlue_specialLevel_isField_isReduced_dim_infinite
public import P2M.Sol.S_AlgebraicGeometry_isReduced_and_isClosed_or_mem_irreducibleComponents_and_infinite_of_openCover
public import Theorems.Thm_CerednikDrinfeld_FormalOmega_chartERing_infinite_setOf_le_of_mem_minimalPrimes_quotient_level_zero
public import Theorems.Thm_CerednikDrinfeld_FormalOmega_chartERing_isMaximal_or_mem_minimalPrimes_quotient_level_zero
public import Theorems.Thm_CerednikDrinfeld_FormalOmega_chartERing_isReduced_quotient_level_zero
public import Theorems.Thm_CerednikDrinfeld_FormalOmega_MumfordGlue_exists_isClosedImmersion_isIntegral_smoothOfRelativeDimension_one_of_mem_irreducibleComponents_zero
public import P2M.Sol.S_AlgebraicGeometry_exists_isAffineOpen_of_finite_of_isProper_of_forall_smoothOfRelativeDimension_one
public import Theorems.Thm_CerednikDrinfeld_FormalOmega_MumfordGlue_isProper_zb
public import Definitions.Def_CerednikDrinfeld_MumfordTower
public import Definitions.Def_CerednikDrinfeld_SchottkyTreeAction
public import Theorems.Thm_CerednikDrinfeld_FormalOmega_DeligneDatum_edgeNondegAt_pullback_act_inv
public import Theorems.Thm_CerednikDrinfeld_FormalOmega_DeligneDatum_exists_algHom_chartERing_line_eq_of_inEdgeChart_of_finite
public import Theorems.Thm_CerednikDrinfeld_FormalOmega_DeligneDatum_exists_finite_cover_isPullback_inEdgeChart_of_finite
public import Theorems.Thm_CerednikDrinfeld_FormalOmega_DeligneDatum_exists_isBaseChange_of_valuationRing_of_map_eq_zero
public import Theorems.Thm_CerednikDrinfeld_FormalOmega_DeligneDatum_inEdgeChart_of_edgeNondegAt_maximalIdeal
public import Theorems.Thm_CerednikDrinfeld_FormalOmega_edgeNondegAt_stdEdge_of_isUnit
public import Theorems.Thm_CerednikDrinfeld_FormalOmega_exists_act_stdFullLattice_eq_and_act_act_eq_of_lt_of_lt
public import Theorems.Thm_CerednikDrinfeld_FormalOmega_exists_deligneDatum_line_eq_inEdgeChart_of_isNilpotent
public import Theorems.Thm_CerednikDrinfeld_FormalOmega_exists_fullLattice_lt_and_lt
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_CerednikDrinfeld_FormalOmega_MumfordGlue_affineNbhd_zero
attribute [-instance] AlgebraicCurve.CurveModel.isProper AlgebraicCurve.CurveModel.isIntegral AlgebraicCurve.CurveModel.smooth CerednikDrinfeld.FormalOmega.DrinfeldDatum.invertible₀ CerednikDrinfeld.FormalOmega.DrinfeldDatum.addCommGroup₁ CerednikDrinfeld.FormalOmega.DrinfeldDatum.invertible₁ CerednikDrinfeld.FormalOmega.DrinfeldDatum.module₀ CerednikDrinfeld.FormalOmega.DrinfeldDatum.module₁ CerednikDrinfeld.FormalOmega.DrinfeldDatum.addCommGroup₀
attribute [-simp] AlgebraicCurve.CurveModel.mk.injEq AlgebraicCurve.CurveModel.mk.sizeOf_spec CerednikDrinfeld.Mumford.smulHom_apply CerednikDrinfeld.Mumford.smulHom_mapDart CerednikDrinfeld.Mumford.walkCycle_nil

set_option autoImplicit false

open scoped TensorProduct MatrixGroups
open CategoryTheory AlgebraicGeometry LT.LatticeTree CerednikDrinfeld CerednikDrinfeld.FormalOmega

theorem solution
    {r : ℕ} [Fact r.Prime]
    (𝒪 : Type) [CommRing 𝒪] [IsDomain 𝒪] (hdvr : IsDiscreteValuationRing 𝒪)
    (π : 𝒪) (hπ : Irreducible π) (hres : Nat.card (𝒪 ⧸ Ideal.span {π}) = r)
    (K₀ : Type) [Field K₀] [Algebra 𝒪 K₀] [IsFractionRing 𝒪 K₀]
    (g₁ : Matrix.GeneralLinearGroup (Fin 2) K₀) (hg₁ : (g₁ : Matrix (Fin 2) (Fin 2) K₀) = Matrix.diagonal ![algebraMap 𝒪 K₀ π, 1])
    (N : Subgroup (PGL(2, K₀)))
    (Gl : MumfordGlue 𝒪 π K₀ r g₁ N)
    (S : Set (Gl.Z 0)) (hS : S.Finite) :
    ∃ U : (Gl.Z 0).Opens, IsAffineOpen U ∧ S ⊆ (U : Set (Gl.Z 0)) := by
  classical
  obtain ⟨hfield, hred, hdim, hinf⟩ :=
    CerednikDrinfeld.FormalOmega.MumfordGlue.specialLevel_isField_isReduced_dim_infinite 𝒪 hdvr π hπ hres K₀ g₁ hg₁ N Gl
  have hcomp := CerednikDrinfeld.FormalOmega.MumfordGlue.exists_isClosedImmersion_isIntegral_smoothOfRelativeDimension_one_of_mem_irreducibleComponents_zero 𝒪 hdvr π hπ hres K₀ g₁ hg₁ N Gl
  obtain ⟨hft, hqc⟩ := CerednikDrinfeld.FormalOmega.MumfordGlue.locallyOfFiniteType_and_quasiCompact 𝒪 hdvr π hπ hres K₀ g₁ hg₁ N Gl 0
  have hprop := CerednikDrinfeld.FormalOmega.MumfordGlue.isProper_zb 𝒪 hdvr π hπ hres K₀ g₁ hg₁ N Gl 0
  exact AlgebraicGeometry.exists_isAffineOpen_of_finite_of_isProper_of_forall_smoothOfRelativeDimension_one (𝒪 ⧸ Ideal.span {π ^ (0 + 1)}) hfield (Gl.Z 0)
    (Gl.zb 0) (Gl.zb_isSeparated 0) hqc hft hred hprop hcomp hdim hinf S hS
