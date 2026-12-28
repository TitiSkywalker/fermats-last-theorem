module
public import Mathlib
public import Definitions.Def_CerednikDrinfeld_FormalUpperHalfPlaneFrame
public import P2M.Util
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_CerednikDrinfeld_FormalOmega_DeligneDatum_inEdgeChart_act_scalarGL_iff

set_option autoImplicit false

open scoped TensorProduct MatrixGroups
p2m_open "LT.LatticeTree CerednikDrinfeld P2MW.S_CerednikDrinfeld_FormalOmega_DeligneDatum_inEdgeChart_act_scalarGL_iff.CerednikDrinfeld CerednikDrinfeld.FormalOmega P2MW.S_CerednikDrinfeld_FormalOmega_DeligneDatum_inEdgeChart_act_scalarGL_iff.CerednikDrinfeld.FormalOmega CerednikDrinfeld.Omega"

namespace CerednikDrinfeld
p2m_export "CerednikDrinfeld" "Omega.moebius Omega.pmoebius Omega.pmoebius_mk"
namespace FormalOmega
p2m_export "CerednikDrinfeld.FormalOmega" "IsAdicFrame DeligneDatum.VertexNondegAt DeligneDatum.EdgeNondegAt DeligneDatum.InEdgeChart modPow span_pow_succ_le modPowTransition AdicPoint stdFullLattice stdBasisVec coordToTensor AdicPoint.mem_stdLine_iff AdicPoint.act_pt AdicPoint.lineC AdicPoint.vecCons_toOmega_mem coe_ofEq_apply coe_latticeMapEquiv_apply actBaseChange_tmul rTensor_one_tmul rTensor_smul_left DeligneDatum.map Omega latticeBaseChange inclBaseChange latticeMapEquiv FullLattice.act actBaseChange DeligneDatum lineBaseChange"
namespace LevelAux
p2m_open "CerednikDrinfeld.FormalOmega CerednikDrinfeld"

open TensorProduct

variable {𝒪 : Type} [CommRing 𝒪] {K : Type} [Field K] [Algebra 𝒪 K] {π : 𝒪}
variable {B : Type} [CommRing B] [Algebra 𝒪 B] {B' : Type} [CommRing B'] [Algebra 𝒪 B']

variable {R : Type} [CommRing R] [Algebra 𝒪 R]

private theorem span_pow_le_span_one (π : 𝒪) (n : ℕ) :
    Ideal.span {algebraMap 𝒪 R π ^ (n + 1)} ≤ Ideal.span {algebraMap 𝒪 R π ^ (0 + 1)} :=
  Ideal.span_singleton_le_span_singleton.mpr (pow_dvd_pow _ (Nat.succ_le_succ (Nat.zero_le n)))

private def red (π : 𝒪) (n : ℕ) : modPow π R n →ₐ[𝒪] modPow π R 0 :=
  Ideal.Quotient.factorₐ 𝒪 (span_pow_le_span_one π n)

end CerednikDrinfeld.FormalOmega.LevelAux

namespace CerednikDrinfeld
p2m_export "CerednikDrinfeld" "Omega.moebius Omega.pmoebius Omega.pmoebius_mk"
namespace FormalOmega
p2m_export "CerednikDrinfeld.FormalOmega" "IsAdicFrame DeligneDatum.VertexNondegAt DeligneDatum.EdgeNondegAt DeligneDatum.InEdgeChart modPow span_pow_succ_le modPowTransition AdicPoint stdFullLattice stdBasisVec coordToTensor AdicPoint.mem_stdLine_iff AdicPoint.act_pt AdicPoint.lineC AdicPoint.vecCons_toOmega_mem coe_ofEq_apply coe_latticeMapEquiv_apply actBaseChange_tmul rTensor_one_tmul rTensor_smul_left DeligneDatum.map Omega latticeBaseChange inclBaseChange latticeMapEquiv FullLattice.act actBaseChange DeligneDatum lineBaseChange"
namespace T3Aux
p2m_open "CerednikDrinfeld.FormalOmega CerednikDrinfeld"

open TensorProduct

section Frame

variable {𝒪 : Type} [CommRing 𝒪] {K : Type} [Field K] [Algebra 𝒪 K] {π : 𝒪}
  {C : Type} [Field C] [Algebra K C] {Γ₀ : Type} [LinearOrderedCommGroupWithZero Γ₀] [Valued C Γ₀]
  {R : Type} [CommRing R] [Algebra 𝒪 R] [Algebra R C] [Algebra 𝒪 C] [IsScalarTower 𝒪 R C] [IsScalarTower 𝒪 K C]
  {ϖ : PseudoUniformizer K C}

private theorem isUnit_iff_v_eq_one (hF : IsAdicFrame π ϖ R) (r : R) : IsUnit r ↔ Valued.v (algebraMap R C r) = 1 := by
  constructor
  · intro hr
    obtain ⟨u, rfl⟩ := hr
    apply le_antisymm (hF.v_algebraMap_le_one _)
    have h1 : Valued.v (algebraMap R C (u : R)) * Valued.v (algebraMap R C (↑u⁻¹ : R)) = 1 := by
      rw [← map_mul, ← map_mul, Units.mul_inv, map_one, map_one]
    have h2 := hF.v_algebraMap_le_one (↑u⁻¹ : R)
    by_contra hlt
    have hlt' : Valued.v (algebraMap R C (u : R)) < 1 := not_le.mp hlt
    have : Valued.v (algebraMap R C (u : R)) * Valued.v (algebraMap R C (↑u⁻¹ : R)) < 1 :=
      mul_lt_one_of_lt_of_le hlt' h2
    rw [h1] at this
    exact lt_irrefl _ this
  · intro hv
    have hne : algebraMap R C r ≠ 0 := fun h => by rw [h, map_zero] at hv; exact zero_ne_one hv
    obtain ⟨s, hs⟩ := (hF.range_eq (algebraMap R C r)⁻¹).mp (by rw [map_inv₀, hv, inv_one])
    refine ⟨⟨r, s, hF.injective ?_, hF.injective ?_⟩, rfl⟩
    · rw [map_mul, hs, mul_inv_cancel₀ hne, map_one]
    · rw [map_mul, hs, inv_mul_cancel₀ hne, map_one]

private theorem mem_nonunits_iff' (hF : IsAdicFrame π ϖ R) (r : R) : r ∈ nonunits R ↔ Valued.v (algebraMap R C r) < 1 := by
  rw [mem_nonunits_iff, isUnit_iff_v_eq_one hF]
  exact ⟨fun h => lt_of_le_of_ne (hF.v_algebraMap_le_one r) h, fun h => h.ne⟩

private theorem nontrivial (hF : IsAdicFrame π ϖ R) : Nontrivial R :=
  ⟨⟨0, 1, fun h => by
    have := congrArg (algebraMap R C) h
    rw [map_zero, map_one] at this
    exact zero_ne_one this⟩⟩

private theorem isLocalRing (hF : IsAdicFrame π ϖ R) : IsLocalRing R := by
  haveI := nontrivial hF
  refine IsLocalRing.of_nonunits_add fun a b ha hb => ?_
  rw [mem_nonunits_iff' hF] at ha hb ⊢
  rw [map_add]
  exact lt_of_le_of_lt (Valuation.map_add _ _ _) (max_lt ha hb)

end Frame

section StdBasis

variable {𝒪 : Type} [CommRing 𝒪] [IsDomain 𝒪] (K : Type) [Field K] [Algebra 𝒪 K] [IsFractionRing 𝒪 K]

variable (B : Type) [CommRing B] [Algebra 𝒪 B]

end StdBasis

section Coord

variable {𝒪 : Type} [CommRing 𝒪] [IsDomain 𝒪] (K : Type) [Field K] [Algebra 𝒪 K] [IsFractionRing 𝒪 K] (π : 𝒪)
  (R : Type) [CommRing R] [Algebra 𝒪 R]

end Coord

section LocalLine

variable {B : Type} [CommRing B]

def vec (a b : B) : Fin 2 → B := a • Pi.single 0 1 + b • Pi.single 1 1

@[scoped simp] theorem vec_apply_zero (a b : B) : vec a b 0 = a := by simp [vec]
@[scoped simp] theorem vec_apply_one (a b : B) : vec a b 1 = b := by simp [vec]

variable [IsLocalRing B]

end LocalLine

section SpanVec

variable {B : Type} [CommRing B] {B' : Type} [CommRing B']

end SpanVec

section Levels

variable {𝒪 : Type} [CommRing 𝒪] [IsDomain 𝒪] {K : Type} [Field K] [Algebra 𝒪 K] [IsFractionRing 𝒪 K] {π : 𝒪}
variable {B : Type} [CommRing B] [Algebra 𝒪 B] {B' : Type} [CommRing B'] [Algebra 𝒪 B']

variable {R : Type} [CommRing R] [Algebra 𝒪 R]

end Levels

section Sequence

variable {𝒪 : Type} [CommRing 𝒪] [IsDomain 𝒪] {K : Type} [Field K] [Algebra 𝒪 K] [IsFractionRing 𝒪 K] {π : 𝒪}
variable {R : Type} [CommRing R] [Algebra 𝒪 R]

end Sequence

section Limit

variable {𝒪 : Type} [CommRing 𝒪] [IsDomain 𝒪] {K : Type} [Field K] [Algebra 𝒪 K] [IsFractionRing 𝒪 K] {π : 𝒪}
  {C : Type} [Field C] [Algebra K C] {Γ₀ : Type} [LinearOrderedCommGroupWithZero Γ₀] [Valued C Γ₀]
  {R : Type} [CommRing R] [Algebra 𝒪 R] [Algebra R C] [Algebra 𝒪 C] [IsScalarTower 𝒪 R C] [IsScalarTower 𝒪 K C]
  {ϖ : PseudoUniformizer K C}

end Limit

section Bounds

variable {𝒪 : Type} [CommRing 𝒪] [IsDomain 𝒪] [IsDiscreteValuationRing 𝒪] {K : Type} [Field K] [Algebra 𝒪 K]
  [IsFractionRing 𝒪 K] {π : 𝒪}

end Bounds

section Primitive

variable {𝒪 : Type} [CommRing 𝒪] [IsDomain 𝒪] [IsDiscreteValuationRing 𝒪] {K : Type} [Field K] [Algebra 𝒪 K]
  [IsFractionRing 𝒪 K] {π : 𝒪}

end Primitive

section Key

open CerednikDrinfeld.FormalOmega.LevelAux

variable {𝒪 : Type} [CommRing 𝒪] [IsDomain 𝒪] [IsDiscreteValuationRing 𝒪] {K : Type} [Field K] [Algebra 𝒪 K]
  [IsFractionRing 𝒪 K] {π : 𝒪}
  {C : Type} [Field C] [Algebra K C] {Γ₀ : Type} [LinearOrderedCommGroupWithZero Γ₀] [Valued C Γ₀]
  {R : Type} [CommRing R] [Algebra 𝒪 R] [Algebra R C] [Algebra 𝒪 C] [IsScalarTower 𝒪 R C] [IsScalarTower 𝒪 K C]
  {ϖ : PseudoUniformizer K C}

end Key

section Key2

open CerednikDrinfeld.FormalOmega.LevelAux

variable {𝒪 : Type} [CommRing 𝒪] [IsDomain 𝒪] [IsDiscreteValuationRing 𝒪] {K : Type} [Field K] [Algebra 𝒪 K]
  [IsFractionRing 𝒪 K] {π : 𝒪}
  {C : Type} [Field C] [Algebra K C] {Γ₀ : Type} [LinearOrderedCommGroupWithZero Γ₀] [Valued C Γ₀]
  {R : Type} [CommRing R] [Algebra 𝒪 R] [Algebra R C] [Algebra 𝒪 C] [IsScalarTower 𝒪 R C] [IsScalarTower 𝒪 K C]
  {ϖ : PseudoUniformizer K C}

end Key2

section Assembly

variable {𝒪 : Type} [CommRing 𝒪] [IsDomain 𝒪] {K : Type} [Field K] [Algebra 𝒪 K] [IsFractionRing 𝒪 K] {π : 𝒪}
  {R : Type} [CommRing R] [Algebra 𝒪 R] {C : Type} [Field C] [Algebra R C]

end Assembly

end CerednikDrinfeld.FormalOmega.T3Aux
p2m_reactivate "P2MW.S_CerednikDrinfeld_FormalOmega_DeligneDatum_inEdgeChart_act_scalarGL_iff.CerednikDrinfeld P2MW.S_CerednikDrinfeld_FormalOmega_DeligneDatum_inEdgeChart_act_scalarGL_iff.CerednikDrinfeld.FormalOmega P2MW.S_CerednikDrinfeld_FormalOmega_DeligneDatum_inEdgeChart_act_scalarGL_iff.CerednikDrinfeld.FormalOmega.T3Aux"
p2m_reactivate "P2MW.S_CerednikDrinfeld_FormalOmega_DeligneDatum_inEdgeChart_act_scalarGL_iff.CerednikDrinfeld P2MW.S_CerednikDrinfeld_FormalOmega_DeligneDatum_inEdgeChart_act_scalarGL_iff.CerednikDrinfeld.FormalOmega"
p2m_reactivate "P2MW.S_CerednikDrinfeld_FormalOmega_DeligneDatum_inEdgeChart_act_scalarGL_iff.CerednikDrinfeld"

namespace CerednikDrinfeld
p2m_export "CerednikDrinfeld" "Omega.moebius Omega.pmoebius Omega.pmoebius_mk"
namespace FormalOmega
p2m_export "CerednikDrinfeld.FormalOmega" "IsAdicFrame DeligneDatum.VertexNondegAt DeligneDatum.EdgeNondegAt DeligneDatum.InEdgeChart modPow span_pow_succ_le modPowTransition AdicPoint stdFullLattice stdBasisVec coordToTensor AdicPoint.mem_stdLine_iff AdicPoint.act_pt AdicPoint.lineC AdicPoint.vecCons_toOmega_mem coe_ofEq_apply coe_latticeMapEquiv_apply actBaseChange_tmul rTensor_one_tmul rTensor_smul_left DeligneDatum.map Omega latticeBaseChange inclBaseChange latticeMapEquiv FullLattice.act actBaseChange DeligneDatum lineBaseChange"
namespace T3Aux
p2m_open "CerednikDrinfeld.FormalOmega CerednikDrinfeld"

open TensorProduct CerednikDrinfeld.FormalOmega.LevelAux

section PrimitiveU

variable {𝒪 : Type} [CommRing 𝒪] [IsDomain 𝒪] [IsDiscreteValuationRing 𝒪] {K : Type} [Field K] [Algebra 𝒪 K]
  [IsFractionRing 𝒪 K] {π : 𝒪}

end PrimitiveU
p2m_reactivate "P2MW.S_CerednikDrinfeld_FormalOmega_DeligneDatum_inEdgeChart_act_scalarGL_iff.CerednikDrinfeld P2MW.S_CerednikDrinfeld_FormalOmega_DeligneDatum_inEdgeChart_act_scalarGL_iff.CerednikDrinfeld.FormalOmega P2MW.S_CerednikDrinfeld_FormalOmega_DeligneDatum_inEdgeChart_act_scalarGL_iff.CerednikDrinfeld.FormalOmega.T3Aux"

section KeyU

variable {𝒪 : Type} [CommRing 𝒪] [IsDomain 𝒪] [IsDiscreteValuationRing 𝒪] {K : Type} [Field K] [Algebra 𝒪 K]
  [IsFractionRing 𝒪 K] {π : 𝒪}
  {C : Type} [Field C] [Algebra K C] {Γ₀ : Type} [LinearOrderedCommGroupWithZero Γ₀] [Valued C Γ₀]
  {R : Type} [CommRing R] [Algebra 𝒪 R] [Algebra R C] [Algebra 𝒪 C] [IsScalarTower 𝒪 R C] [IsScalarTower 𝒪 K C]
  {ϖ : PseudoUniformizer K C}

end KeyU
p2m_reactivate "P2MW.S_CerednikDrinfeld_FormalOmega_DeligneDatum_inEdgeChart_act_scalarGL_iff.CerednikDrinfeld P2MW.S_CerednikDrinfeld_FormalOmega_DeligneDatum_inEdgeChart_act_scalarGL_iff.CerednikDrinfeld.FormalOmega P2MW.S_CerednikDrinfeld_FormalOmega_DeligneDatum_inEdgeChart_act_scalarGL_iff.CerednikDrinfeld.FormalOmega.T3Aux"

end CerednikDrinfeld.FormalOmega.T3Aux
p2m_reactivate "P2MW.S_CerednikDrinfeld_FormalOmega_DeligneDatum_inEdgeChart_act_scalarGL_iff.CerednikDrinfeld P2MW.S_CerednikDrinfeld_FormalOmega_DeligneDatum_inEdgeChart_act_scalarGL_iff.CerednikDrinfeld.FormalOmega P2MW.S_CerednikDrinfeld_FormalOmega_DeligneDatum_inEdgeChart_act_scalarGL_iff.CerednikDrinfeld.FormalOmega.T3Aux"
p2m_reactivate "P2MW.S_CerednikDrinfeld_FormalOmega_DeligneDatum_inEdgeChart_act_scalarGL_iff.CerednikDrinfeld P2MW.S_CerednikDrinfeld_FormalOmega_DeligneDatum_inEdgeChart_act_scalarGL_iff.CerednikDrinfeld.FormalOmega P2MW.S_CerednikDrinfeld_FormalOmega_DeligneDatum_inEdgeChart_act_scalarGL_iff.CerednikDrinfeld.FormalOmega.T3Aux"
p2m_reactivate "P2MW.S_CerednikDrinfeld_FormalOmega_DeligneDatum_inEdgeChart_act_scalarGL_iff.CerednikDrinfeld P2MW.S_CerednikDrinfeld_FormalOmega_DeligneDatum_inEdgeChart_act_scalarGL_iff.CerednikDrinfeld.FormalOmega P2MW.S_CerednikDrinfeld_FormalOmega_DeligneDatum_inEdgeChart_act_scalarGL_iff.CerednikDrinfeld.FormalOmega.T3Aux"

namespace CerednikDrinfeld
p2m_export "CerednikDrinfeld" "Omega.moebius Omega.pmoebius Omega.pmoebius_mk"
namespace FormalOmega
p2m_export "CerednikDrinfeld.FormalOmega" "IsAdicFrame DeligneDatum.VertexNondegAt DeligneDatum.EdgeNondegAt DeligneDatum.InEdgeChart modPow span_pow_succ_le modPowTransition AdicPoint stdFullLattice stdBasisVec coordToTensor AdicPoint.mem_stdLine_iff AdicPoint.act_pt AdicPoint.lineC AdicPoint.vecCons_toOmega_mem coe_ofEq_apply coe_latticeMapEquiv_apply actBaseChange_tmul rTensor_one_tmul rTensor_smul_left DeligneDatum.map Omega latticeBaseChange inclBaseChange latticeMapEquiv FullLattice.act actBaseChange DeligneDatum lineBaseChange"
namespace T3Aux
p2m_open "CerednikDrinfeld.FormalOmega CerednikDrinfeld"

open TensorProduct CerednikDrinfeld.FormalOmega.LevelAux

section ActCoord

variable {𝒪 : Type} [CommRing 𝒪] [IsDomain 𝒪] [IsDiscreteValuationRing 𝒪] {K : Type} [Field K] [Algebra 𝒪 K]
  [IsFractionRing 𝒪 K] {π : 𝒪}
variable {R : Type} [CommRing R] [Algebra 𝒪 R]

variable (g : GL (Fin 2) K) (A : ℕ)
  (hA : ∀ i j, IsLocalization.IsInteger 𝒪 (algebraMap 𝒪 K (π ^ A) * (g : Matrix (Fin 2) (Fin 2) K) i j))

include hA

variable {B : Type} [CommRing B] [Algebra 𝒪 B]

end ActCoord
p2m_reactivate "P2MW.S_CerednikDrinfeld_FormalOmega_DeligneDatum_inEdgeChart_act_scalarGL_iff.CerednikDrinfeld P2MW.S_CerednikDrinfeld_FormalOmega_DeligneDatum_inEdgeChart_act_scalarGL_iff.CerednikDrinfeld.FormalOmega P2MW.S_CerednikDrinfeld_FormalOmega_DeligneDatum_inEdgeChart_act_scalarGL_iff.CerednikDrinfeld.FormalOmega.T3Aux"

end CerednikDrinfeld.FormalOmega.T3Aux
p2m_reactivate "P2MW.S_CerednikDrinfeld_FormalOmega_DeligneDatum_inEdgeChart_act_scalarGL_iff.CerednikDrinfeld P2MW.S_CerednikDrinfeld_FormalOmega_DeligneDatum_inEdgeChart_act_scalarGL_iff.CerednikDrinfeld.FormalOmega P2MW.S_CerednikDrinfeld_FormalOmega_DeligneDatum_inEdgeChart_act_scalarGL_iff.CerednikDrinfeld.FormalOmega.T3Aux"
p2m_reactivate "P2MW.S_CerednikDrinfeld_FormalOmega_DeligneDatum_inEdgeChart_act_scalarGL_iff.CerednikDrinfeld P2MW.S_CerednikDrinfeld_FormalOmega_DeligneDatum_inEdgeChart_act_scalarGL_iff.CerednikDrinfeld.FormalOmega P2MW.S_CerednikDrinfeld_FormalOmega_DeligneDatum_inEdgeChart_act_scalarGL_iff.CerednikDrinfeld.FormalOmega.T3Aux"
p2m_reactivate "P2MW.S_CerednikDrinfeld_FormalOmega_DeligneDatum_inEdgeChart_act_scalarGL_iff.CerednikDrinfeld P2MW.S_CerednikDrinfeld_FormalOmega_DeligneDatum_inEdgeChart_act_scalarGL_iff.CerednikDrinfeld.FormalOmega P2MW.S_CerednikDrinfeld_FormalOmega_DeligneDatum_inEdgeChart_act_scalarGL_iff.CerednikDrinfeld.FormalOmega.T3Aux"

namespace CerednikDrinfeld
p2m_export "CerednikDrinfeld" "Omega.moebius Omega.pmoebius Omega.pmoebius_mk"
namespace FormalOmega
p2m_export "CerednikDrinfeld.FormalOmega" "IsAdicFrame DeligneDatum.VertexNondegAt DeligneDatum.EdgeNondegAt DeligneDatum.InEdgeChart modPow span_pow_succ_le modPowTransition AdicPoint stdFullLattice stdBasisVec coordToTensor AdicPoint.mem_stdLine_iff AdicPoint.act_pt AdicPoint.lineC AdicPoint.vecCons_toOmega_mem coe_ofEq_apply coe_latticeMapEquiv_apply actBaseChange_tmul rTensor_one_tmul rTensor_smul_left DeligneDatum.map Omega latticeBaseChange inclBaseChange latticeMapEquiv FullLattice.act actBaseChange DeligneDatum lineBaseChange"
namespace T3Aux
p2m_open "CerednikDrinfeld.FormalOmega CerednikDrinfeld"

open TensorProduct CerednikDrinfeld.FormalOmega.LevelAux

section LimitVec

variable {𝒪 : Type} [CommRing 𝒪] [IsDomain 𝒪] [IsDiscreteValuationRing 𝒪] {K : Type} [Field K] [Algebra 𝒪 K]
  [IsFractionRing 𝒪 K] {π : 𝒪}
  {C : Type} [Field C] [Algebra K C] [DecidableEq C] {Γ₀ : Type} [LinearOrderedCommGroupWithZero Γ₀] [Valued C Γ₀]
  {R : Type} [CommRing R] [Algebra 𝒪 R] [Algebra R C] [Algebra 𝒪 C] [IsScalarTower 𝒪 R C] [IsScalarTower 𝒪 K C]
  {ϖ : PseudoUniformizer K C}

end LimitVec
p2m_reactivate "P2MW.S_CerednikDrinfeld_FormalOmega_DeligneDatum_inEdgeChart_act_scalarGL_iff.CerednikDrinfeld P2MW.S_CerednikDrinfeld_FormalOmega_DeligneDatum_inEdgeChart_act_scalarGL_iff.CerednikDrinfeld.FormalOmega P2MW.S_CerednikDrinfeld_FormalOmega_DeligneDatum_inEdgeChart_act_scalarGL_iff.CerednikDrinfeld.FormalOmega.T3Aux"

end CerednikDrinfeld.FormalOmega.T3Aux
p2m_reactivate "P2MW.S_CerednikDrinfeld_FormalOmega_DeligneDatum_inEdgeChart_act_scalarGL_iff.CerednikDrinfeld P2MW.S_CerednikDrinfeld_FormalOmega_DeligneDatum_inEdgeChart_act_scalarGL_iff.CerednikDrinfeld.FormalOmega P2MW.S_CerednikDrinfeld_FormalOmega_DeligneDatum_inEdgeChart_act_scalarGL_iff.CerednikDrinfeld.FormalOmega.T3Aux"
p2m_reactivate "P2MW.S_CerednikDrinfeld_FormalOmega_DeligneDatum_inEdgeChart_act_scalarGL_iff.CerednikDrinfeld P2MW.S_CerednikDrinfeld_FormalOmega_DeligneDatum_inEdgeChart_act_scalarGL_iff.CerednikDrinfeld.FormalOmega P2MW.S_CerednikDrinfeld_FormalOmega_DeligneDatum_inEdgeChart_act_scalarGL_iff.CerednikDrinfeld.FormalOmega.T3Aux"
p2m_reactivate "P2MW.S_CerednikDrinfeld_FormalOmega_DeligneDatum_inEdgeChart_act_scalarGL_iff.CerednikDrinfeld P2MW.S_CerednikDrinfeld_FormalOmega_DeligneDatum_inEdgeChart_act_scalarGL_iff.CerednikDrinfeld.FormalOmega P2MW.S_CerednikDrinfeld_FormalOmega_DeligneDatum_inEdgeChart_act_scalarGL_iff.CerednikDrinfeld.FormalOmega.T3Aux"

namespace CerednikDrinfeld p2m_export "CerednikDrinfeld" "Omega.moebius Omega.pmoebius Omega.pmoebius_mk" namespace FormalOmega p2m_export "CerednikDrinfeld.FormalOmega" "IsAdicFrame DeligneDatum.VertexNondegAt DeligneDatum.EdgeNondegAt DeligneDatum.InEdgeChart modPow span_pow_succ_le modPowTransition AdicPoint stdFullLattice stdBasisVec coordToTensor AdicPoint.mem_stdLine_iff AdicPoint.act_pt AdicPoint.lineC AdicPoint.vecCons_toOmega_mem coe_ofEq_apply coe_latticeMapEquiv_apply actBaseChange_tmul rTensor_one_tmul rTensor_smul_left DeligneDatum.map Omega latticeBaseChange inclBaseChange latticeMapEquiv FullLattice.act actBaseChange DeligneDatum lineBaseChange" namespace T3Aux end CerednikDrinfeld.FormalOmega.T3Aux
namespace CerednikDrinfeld
p2m_export "CerednikDrinfeld" "Omega.moebius Omega.pmoebius Omega.pmoebius_mk"
namespace FormalOmega
p2m_export "CerednikDrinfeld.FormalOmega" "IsAdicFrame DeligneDatum.VertexNondegAt DeligneDatum.EdgeNondegAt DeligneDatum.InEdgeChart modPow span_pow_succ_le modPowTransition AdicPoint stdFullLattice stdBasisVec coordToTensor AdicPoint.mem_stdLine_iff AdicPoint.act_pt AdicPoint.lineC AdicPoint.vecCons_toOmega_mem coe_ofEq_apply coe_latticeMapEquiv_apply actBaseChange_tmul rTensor_one_tmul rTensor_smul_left DeligneDatum.map Omega latticeBaseChange inclBaseChange latticeMapEquiv FullLattice.act actBaseChange DeligneDatum lineBaseChange"
namespace T3Aux
p2m_open "CerednikDrinfeld.FormalOmega CerednikDrinfeld"

section LatticeBasis

variable {𝒪 : Type} [CommRing 𝒪] [IsDomain 𝒪] [IsDiscreteValuationRing 𝒪] {K : Type} [Field K] [Algebra 𝒪 K]
  [IsFractionRing 𝒪 K] {π : 𝒪}

end LatticeBasis
p2m_reactivate "P2MW.S_CerednikDrinfeld_FormalOmega_DeligneDatum_inEdgeChart_act_scalarGL_iff.CerednikDrinfeld P2MW.S_CerednikDrinfeld_FormalOmega_DeligneDatum_inEdgeChart_act_scalarGL_iff.CerednikDrinfeld.FormalOmega P2MW.S_CerednikDrinfeld_FormalOmega_DeligneDatum_inEdgeChart_act_scalarGL_iff.CerednikDrinfeld.FormalOmega.T3Aux"

end CerednikDrinfeld.FormalOmega.T3Aux
p2m_reactivate "P2MW.S_CerednikDrinfeld_FormalOmega_DeligneDatum_inEdgeChart_act_scalarGL_iff.CerednikDrinfeld P2MW.S_CerednikDrinfeld_FormalOmega_DeligneDatum_inEdgeChart_act_scalarGL_iff.CerednikDrinfeld.FormalOmega P2MW.S_CerednikDrinfeld_FormalOmega_DeligneDatum_inEdgeChart_act_scalarGL_iff.CerednikDrinfeld.FormalOmega.T3Aux"
p2m_reactivate "P2MW.S_CerednikDrinfeld_FormalOmega_DeligneDatum_inEdgeChart_act_scalarGL_iff.CerednikDrinfeld P2MW.S_CerednikDrinfeld_FormalOmega_DeligneDatum_inEdgeChart_act_scalarGL_iff.CerednikDrinfeld.FormalOmega P2MW.S_CerednikDrinfeld_FormalOmega_DeligneDatum_inEdgeChart_act_scalarGL_iff.CerednikDrinfeld.FormalOmega.T3Aux"
p2m_reactivate "P2MW.S_CerednikDrinfeld_FormalOmega_DeligneDatum_inEdgeChart_act_scalarGL_iff.CerednikDrinfeld P2MW.S_CerednikDrinfeld_FormalOmega_DeligneDatum_inEdgeChart_act_scalarGL_iff.CerednikDrinfeld.FormalOmega P2MW.S_CerednikDrinfeld_FormalOmega_DeligneDatum_inEdgeChart_act_scalarGL_iff.CerednikDrinfeld.FormalOmega.T3Aux"

namespace CerednikDrinfeld
p2m_export "CerednikDrinfeld" "Omega.moebius Omega.pmoebius Omega.pmoebius_mk"
namespace FormalOmega
p2m_export "CerednikDrinfeld.FormalOmega" "IsAdicFrame DeligneDatum.VertexNondegAt DeligneDatum.EdgeNondegAt DeligneDatum.InEdgeChart modPow span_pow_succ_le modPowTransition AdicPoint stdFullLattice stdBasisVec coordToTensor AdicPoint.mem_stdLine_iff AdicPoint.act_pt AdicPoint.lineC AdicPoint.vecCons_toOmega_mem coe_ofEq_apply coe_latticeMapEquiv_apply actBaseChange_tmul rTensor_one_tmul rTensor_smul_left DeligneDatum.map Omega latticeBaseChange inclBaseChange latticeMapEquiv FullLattice.act actBaseChange DeligneDatum lineBaseChange"
namespace T3Aux
p2m_open "CerednikDrinfeld.FormalOmega CerednikDrinfeld"

section Injective

variable {𝒪 : Type} [CommRing 𝒪] [IsDomain 𝒪] [IsDiscreteValuationRing 𝒪] {K : Type} [Field K] [Algebra 𝒪 K]
  [IsFractionRing 𝒪 K] {π : 𝒪}
  {C : Type} [Field C] [Algebra K C] [DecidableEq C] {Γ₀ : Type} [LinearOrderedCommGroupWithZero Γ₀] [Valued C Γ₀]
  {R : Type} [CommRing R] [Algebra 𝒪 R] [Algebra R C] [Algebra 𝒪 C] [IsScalarTower 𝒪 R C] [IsScalarTower 𝒪 K C]
  {ϖ : PseudoUniformizer K C}

end Injective
p2m_reactivate "P2MW.S_CerednikDrinfeld_FormalOmega_DeligneDatum_inEdgeChart_act_scalarGL_iff.CerednikDrinfeld P2MW.S_CerednikDrinfeld_FormalOmega_DeligneDatum_inEdgeChart_act_scalarGL_iff.CerednikDrinfeld.FormalOmega P2MW.S_CerednikDrinfeld_FormalOmega_DeligneDatum_inEdgeChart_act_scalarGL_iff.CerednikDrinfeld.FormalOmega.T3Aux"

end CerednikDrinfeld.FormalOmega.T3Aux
p2m_reactivate "P2MW.S_CerednikDrinfeld_FormalOmega_DeligneDatum_inEdgeChart_act_scalarGL_iff.CerednikDrinfeld P2MW.S_CerednikDrinfeld_FormalOmega_DeligneDatum_inEdgeChart_act_scalarGL_iff.CerednikDrinfeld.FormalOmega P2MW.S_CerednikDrinfeld_FormalOmega_DeligneDatum_inEdgeChart_act_scalarGL_iff.CerednikDrinfeld.FormalOmega.T3Aux"
p2m_reactivate "P2MW.S_CerednikDrinfeld_FormalOmega_DeligneDatum_inEdgeChart_act_scalarGL_iff.CerednikDrinfeld P2MW.S_CerednikDrinfeld_FormalOmega_DeligneDatum_inEdgeChart_act_scalarGL_iff.CerednikDrinfeld.FormalOmega P2MW.S_CerednikDrinfeld_FormalOmega_DeligneDatum_inEdgeChart_act_scalarGL_iff.CerednikDrinfeld.FormalOmega.T3Aux"
p2m_reactivate "P2MW.S_CerednikDrinfeld_FormalOmega_DeligneDatum_inEdgeChart_act_scalarGL_iff.CerednikDrinfeld P2MW.S_CerednikDrinfeld_FormalOmega_DeligneDatum_inEdgeChart_act_scalarGL_iff.CerednikDrinfeld.FormalOmega P2MW.S_CerednikDrinfeld_FormalOmega_DeligneDatum_inEdgeChart_act_scalarGL_iff.CerednikDrinfeld.FormalOmega.T3Aux"

namespace CerednikDrinfeld
p2m_export "CerednikDrinfeld" "Omega.moebius Omega.pmoebius Omega.pmoebius_mk"
namespace FormalOmega
p2m_export "CerednikDrinfeld.FormalOmega" "IsAdicFrame DeligneDatum.VertexNondegAt DeligneDatum.EdgeNondegAt DeligneDatum.InEdgeChart modPow span_pow_succ_le modPowTransition AdicPoint stdFullLattice stdBasisVec coordToTensor AdicPoint.mem_stdLine_iff AdicPoint.act_pt AdicPoint.lineC AdicPoint.vecCons_toOmega_mem coe_ofEq_apply coe_latticeMapEquiv_apply actBaseChange_tmul rTensor_one_tmul rTensor_smul_left DeligneDatum.map Omega latticeBaseChange inclBaseChange latticeMapEquiv FullLattice.act actBaseChange DeligneDatum lineBaseChange"
namespace T3Aux
p2m_open "CerednikDrinfeld.FormalOmega CerednikDrinfeld"

open TensorProduct

section Residue

variable {𝒪 : Type} [CommRing 𝒪] [IsDomain 𝒪] [IsDiscreteValuationRing 𝒪] {K : Type} [Field K] [Algebra 𝒪 K]
  [IsFractionRing 𝒪 K] {π : 𝒪}

end Residue
p2m_reactivate "P2MW.S_CerednikDrinfeld_FormalOmega_DeligneDatum_inEdgeChart_act_scalarGL_iff.CerednikDrinfeld P2MW.S_CerednikDrinfeld_FormalOmega_DeligneDatum_inEdgeChart_act_scalarGL_iff.CerednikDrinfeld.FormalOmega P2MW.S_CerednikDrinfeld_FormalOmega_DeligneDatum_inEdgeChart_act_scalarGL_iff.CerednikDrinfeld.FormalOmega.T3Aux"

section HomothetyInv

variable {𝒪 : Type} [CommRing 𝒪] {K : Type} [Field K] [Algebra 𝒪 K] {π : 𝒪} {B : Type} [CommRing B] [Algebra 𝒪 B]

theorem map_mem_smul_top {X Y : Type} [AddCommGroup X] [Module B X] [AddCommGroup Y] [Module B Y]
    (f : X →ₗ[B] Y) (𝔭 : Ideal B) {p : X} (hp : p ∈ (𝔭 • ⊤ : Submodule B X)) : f p ∈ (𝔭 • ⊤ : Submodule B Y) := by
  refine Submodule.smul_induction_on (p := fun p => f p ∈ (𝔭 • ⊤ : Submodule B Y)) hp (fun r hr x _ => ?_)
    (fun x y hx hy => ?_)
  · show f (r • x) ∈ _
    rw [map_smul]; exact Submodule.smul_mem_smul hr Submodule.mem_top
  · show f (x + y) ∈ _
    rw [map_add]; exact add_mem hx hy

theorem one_tmul_mem_sup_act_iff (d : DeligneDatum (K := K) π B) (M : FullLattice 𝒪 K) (c : Kˣ) (𝔭 : Ideal B)
    (v : ↥M.1) :
    (1 : B) ⊗ₜ[𝒪] latticeMapEquiv (scalarGL c) M.1 v ∈
        d.line (FullLattice.act (scalarGL c) M) ⊔ (𝔭 • ⊤ : Submodule B (latticeBaseChange 𝒪 K B (FullLattice.act (scalarGL c) M))) ↔
      (1 : B) ⊗ₜ[𝒪] v ∈ d.line M ⊔ (𝔭 • ⊤ : Submodule B (latticeBaseChange 𝒪 K B M)) := by
  have hA : (1 : B) ⊗ₜ[𝒪] latticeMapEquiv (scalarGL c) M.1 v = actBaseChange B (scalarGL c) M ((1 : B) ⊗ₜ[𝒪] v) := rfl
  rw [hA, d.homothety c M]
  constructor
  · intro h
    have h' : actBaseChange B (scalarGL c) M ((1 : B) ⊗ₜ[𝒪] v) ∈
        ((d.line M).map (actBaseChange B (scalarGL c) M).toLinearMap ⊔ (𝔭 • ⊤ : Submodule B _) :
          Submodule B (latticeBaseChange 𝒪 K B (FullLattice.act (scalarGL c) M))) := h
    obtain ⟨n', hn', p', hp', hsum⟩ := (Submodule.mem_sup (R := B)
      (M := latticeBaseChange 𝒪 K B (FullLattice.act (scalarGL c) M))).mp h'
    obtain ⟨n, hn, rfl⟩ := (Submodule.mem_map (R := B) (R₂ := B) (M := latticeBaseChange 𝒪 K B M)
      (M₂ := latticeBaseChange 𝒪 K B (FullLattice.act (scalarGL c) M))).mp hn'
    have key : (1 : B) ⊗ₜ[𝒪] v = n + (actBaseChange B (scalarGL c) M).symm p' := by
      apply (actBaseChange B (scalarGL c) M).injective
      rw [map_add, LinearEquiv.apply_symm_apply, ← hsum]; rfl
    rw [key]
    exact (Submodule.mem_sup (R := B) (M := latticeBaseChange 𝒪 K B M)).mpr
      ⟨n, hn, _, map_mem_smul_top (actBaseChange B (scalarGL c) M).symm.toLinearMap 𝔭 hp', rfl⟩
  · intro h
    obtain ⟨n, hn, p, hp, hsum⟩ := (Submodule.mem_sup (R := B) (M := latticeBaseChange 𝒪 K B M)).mp h
    rw [← hsum, map_add]
    exact (Submodule.mem_sup (R := B) (M := latticeBaseChange 𝒪 K B (FullLattice.act (scalarGL c) M))).mpr
      ⟨_, Submodule.mem_map_of_mem hn, _, map_mem_smul_top (actBaseChange B (scalarGL c) M).toLinearMap 𝔭 hp, rfl⟩

theorem smul_mem_act_iff (c : Kˣ) (L : FullLattice 𝒪 K) (w : Fin 2 → K) :
    (c : K) • w ∈ (FullLattice.act (scalarGL c) L).1 ↔ w ∈ L.1 := by
  constructor
  · rintro ⟨v, hv, h⟩
    rw [mulVecLinR_apply, scalarGL_mulVec] at h
    rwa [← smul_right_injective (Fin 2 → K) c.ne_zero h]
  · intro h
    exact ⟨w, h, by rw [mulVecLinR_apply, scalarGL_mulVec]⟩

theorem exists_eq_smul_of_mem_act (c : Kˣ) (L : FullLattice 𝒪 K) (w : Fin 2 → K)
    (hw : w ∈ (FullLattice.act (scalarGL c) L).1) : ∃ v ∈ L.1, w = (c : K) • v := by
  obtain ⟨v, hv, h⟩ := hw
  exact ⟨v, hv, by rw [← h, mulVecLinR_apply, scalarGL_mulVec]⟩

theorem coe_latticeMapEquiv_scalarGL (c : Kˣ) (L : FullLattice 𝒪 K) (v : ↥L.1) :
    ((latticeMapEquiv (scalarGL c) L.1 v) : Fin 2 → K) = (c : K) • (v : Fin 2 → K) := by
  rw [coe_latticeMapEquiv_apply, scalarGL_mulVec]

theorem forall_act_iff (c : Kˣ) (L : FullLattice 𝒪 K) (P : ↥(FullLattice.act (scalarGL c) L).1 → Prop) :
    (∀ w, P w) ↔ ∀ v : ↥L.1, P (latticeMapEquiv (scalarGL c) L.1 v) := by
  constructor
  · intro h v; exact h _
  · intro h w
    obtain ⟨v, hv, hw⟩ := exists_eq_smul_of_mem_act c L w w.2
    have : w = latticeMapEquiv (scalarGL c) L.1 ⟨v, hv⟩ := by
      apply Subtype.ext; rw [coe_latticeMapEquiv_scalarGL]; exact hw
    rw [this]; exact h _

theorem inEdgeChart_act_scalarGL_iff' (d : DeligneDatum (K := K) π B) (M' M : FullLattice 𝒪 K) (c : Kˣ) :
    d.InEdgeChart π (FullLattice.act (scalarGL c) M') (FullLattice.act (scalarGL c) M) ↔ d.InEdgeChart π M' M := by
  have hc0 : (c : K) ≠ 0 := c.ne_zero
  unfold DeligneDatum.InEdgeChart DeligneDatum.EdgeNondegAt
  refine forall_congr' fun 𝔭 => imp_congr_right fun _ => ?_
  refine and_congr ?_ (and_congr ?_ (and_congr ?_ ?_))
  ·
    constructor
    · intro h v hv
      have := h ((smul_mem_act_iff c M' v).mpr hv)
      exact (smul_mem_act_iff c M v).mp this
    · intro h w hw
      obtain ⟨v, hv, rfl⟩ := exists_eq_smul_of_mem_act c M' w hw
      exact (smul_mem_act_iff c M v).mpr (h hv)
  ·
    rw [forall_act_iff c M]
    refine forall_congr' fun v => ?_
    rw [coe_latticeMapEquiv_scalarGL, smul_comm, smul_mem_act_iff]
  · rw [forall_act_iff c M]
    refine forall_congr' fun v => imp_congr (not_congr ?_) (not_congr (one_tmul_mem_sup_act_iff d M c 𝔭 v))
    rw [coe_latticeMapEquiv_scalarGL, smul_mem_act_iff]
  · rw [forall_act_iff c M']
    refine forall_congr' fun v' => imp_congr (not_congr ?_) (not_congr (one_tmul_mem_sup_act_iff d M' c 𝔭 v'))
    rw [coe_latticeMapEquiv_scalarGL]
    constructor
    · rintro ⟨w, hw⟩
      obtain ⟨w₀, hw₀, hw₀'⟩ := exists_eq_smul_of_mem_act c M w w.2
      refine ⟨⟨w₀, hw₀⟩, smul_right_injective (Fin 2 → K) hc0 ?_⟩
      show (c : K) • (v' : Fin 2 → K) = (c : K) • ((algebraMap 𝒪 K π) • w₀)
      rw [hw, hw₀', smul_comm]
    · rintro ⟨w₀, hw₀⟩
      refine ⟨⟨(c : K) • (w₀ : Fin 2 → K), (smul_mem_act_iff c M _).mpr w₀.2⟩, ?_⟩
      show (c : K) • (v' : Fin 2 → K) = (algebraMap 𝒪 K π) • ((c : K) • (w₀ : Fin 2 → K))
      rw [hw₀, smul_comm]

end HomothetyInv
p2m_reactivate "P2MW.S_CerednikDrinfeld_FormalOmega_DeligneDatum_inEdgeChart_act_scalarGL_iff.CerednikDrinfeld P2MW.S_CerednikDrinfeld_FormalOmega_DeligneDatum_inEdgeChart_act_scalarGL_iff.CerednikDrinfeld.FormalOmega P2MW.S_CerednikDrinfeld_FormalOmega_DeligneDatum_inEdgeChart_act_scalarGL_iff.CerednikDrinfeld.FormalOmega.T3Aux"

end CerednikDrinfeld.FormalOmega.T3Aux
p2m_reactivate "P2MW.S_CerednikDrinfeld_FormalOmega_DeligneDatum_inEdgeChart_act_scalarGL_iff.CerednikDrinfeld P2MW.S_CerednikDrinfeld_FormalOmega_DeligneDatum_inEdgeChart_act_scalarGL_iff.CerednikDrinfeld.FormalOmega P2MW.S_CerednikDrinfeld_FormalOmega_DeligneDatum_inEdgeChart_act_scalarGL_iff.CerednikDrinfeld.FormalOmega.T3Aux"
p2m_reactivate "P2MW.S_CerednikDrinfeld_FormalOmega_DeligneDatum_inEdgeChart_act_scalarGL_iff.CerednikDrinfeld P2MW.S_CerednikDrinfeld_FormalOmega_DeligneDatum_inEdgeChart_act_scalarGL_iff.CerednikDrinfeld.FormalOmega P2MW.S_CerednikDrinfeld_FormalOmega_DeligneDatum_inEdgeChart_act_scalarGL_iff.CerednikDrinfeld.FormalOmega.T3Aux"
p2m_reactivate "P2MW.S_CerednikDrinfeld_FormalOmega_DeligneDatum_inEdgeChart_act_scalarGL_iff.CerednikDrinfeld P2MW.S_CerednikDrinfeld_FormalOmega_DeligneDatum_inEdgeChart_act_scalarGL_iff.CerednikDrinfeld.FormalOmega P2MW.S_CerednikDrinfeld_FormalOmega_DeligneDatum_inEdgeChart_act_scalarGL_iff.CerednikDrinfeld.FormalOmega.T3Aux"

namespace CerednikDrinfeld
p2m_export "CerednikDrinfeld" "Omega.moebius Omega.pmoebius Omega.pmoebius_mk"
namespace FormalOmega
p2m_export "CerednikDrinfeld.FormalOmega" "IsAdicFrame DeligneDatum.VertexNondegAt DeligneDatum.EdgeNondegAt DeligneDatum.InEdgeChart modPow span_pow_succ_le modPowTransition AdicPoint stdFullLattice stdBasisVec coordToTensor AdicPoint.mem_stdLine_iff AdicPoint.act_pt AdicPoint.lineC AdicPoint.vecCons_toOmega_mem coe_ofEq_apply coe_latticeMapEquiv_apply actBaseChange_tmul rTensor_one_tmul rTensor_smul_left DeligneDatum.map Omega latticeBaseChange inclBaseChange latticeMapEquiv FullLattice.act actBaseChange DeligneDatum lineBaseChange"
namespace T3Aux
p2m_open "CerednikDrinfeld.FormalOmega CerednikDrinfeld"

open TensorProduct

section ResidueField

variable {𝒪 : Type} [CommRing 𝒪] [IsDomain 𝒪] [IsDiscreteValuationRing 𝒪] {K : Type} [Field K] [Algebra 𝒪 K]
  [IsFractionRing 𝒪 K] {π : 𝒪}

end ResidueField
p2m_reactivate "P2MW.S_CerednikDrinfeld_FormalOmega_DeligneDatum_inEdgeChart_act_scalarGL_iff.CerednikDrinfeld P2MW.S_CerednikDrinfeld_FormalOmega_DeligneDatum_inEdgeChart_act_scalarGL_iff.CerednikDrinfeld.FormalOmega P2MW.S_CerednikDrinfeld_FormalOmega_DeligneDatum_inEdgeChart_act_scalarGL_iff.CerednikDrinfeld.FormalOmega.T3Aux"

end CerednikDrinfeld.FormalOmega.T3Aux
p2m_reactivate "P2MW.S_CerednikDrinfeld_FormalOmega_DeligneDatum_inEdgeChart_act_scalarGL_iff.CerednikDrinfeld P2MW.S_CerednikDrinfeld_FormalOmega_DeligneDatum_inEdgeChart_act_scalarGL_iff.CerednikDrinfeld.FormalOmega P2MW.S_CerednikDrinfeld_FormalOmega_DeligneDatum_inEdgeChart_act_scalarGL_iff.CerednikDrinfeld.FormalOmega.T3Aux"
p2m_reactivate "P2MW.S_CerednikDrinfeld_FormalOmega_DeligneDatum_inEdgeChart_act_scalarGL_iff.CerednikDrinfeld P2MW.S_CerednikDrinfeld_FormalOmega_DeligneDatum_inEdgeChart_act_scalarGL_iff.CerednikDrinfeld.FormalOmega P2MW.S_CerednikDrinfeld_FormalOmega_DeligneDatum_inEdgeChart_act_scalarGL_iff.CerednikDrinfeld.FormalOmega.T3Aux"
p2m_reactivate "P2MW.S_CerednikDrinfeld_FormalOmega_DeligneDatum_inEdgeChart_act_scalarGL_iff.CerednikDrinfeld P2MW.S_CerednikDrinfeld_FormalOmega_DeligneDatum_inEdgeChart_act_scalarGL_iff.CerednikDrinfeld.FormalOmega P2MW.S_CerednikDrinfeld_FormalOmega_DeligneDatum_inEdgeChart_act_scalarGL_iff.CerednikDrinfeld.FormalOmega.T3Aux"

open CerednikDrinfeld.FormalOmega.T3Aux in
theorem solution
    {𝒪 : Type} [CommRing 𝒪] {K : Type} [Field K] [Algebra 𝒪 K] {π : 𝒪} {B : Type} [CommRing B] [Algebra 𝒪 B]
    (d : DeligneDatum (K := K) π B) (M' M : FullLattice 𝒪 K) (c : Kˣ) :
    d.InEdgeChart π (FullLattice.act (scalarGL c) M') (FullLattice.act (scalarGL c) M) ↔ d.InEdgeChart π M' M := by
  exact inEdgeChart_act_scalarGL_iff' d M' M c
