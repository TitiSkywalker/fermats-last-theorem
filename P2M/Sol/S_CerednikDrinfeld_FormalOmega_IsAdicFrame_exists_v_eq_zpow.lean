import Mathlib.Algebra.Azumaya.Basic
import Mathlib.Algebra.Module.StablyFree.Basic
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.Ideal.Quotient.HasFiniteQuotients
import Mathlib.RingTheory.SimpleModule.WedderburnArtin
import Mathlib.RingTheory.TotallySplit
import Mathlib
import Definitions.Def_CerednikDrinfeld_FormalUpperHalfPlaneFrame
import Definitions.Def_CerednikDrinfeld_FormalUpperHalfPlanePoints
import P2M.Util
namespace P2MW.S_CerednikDrinfeld_FormalOmega_IsAdicFrame_exists_v_eq_zpow

set_option autoImplicit false

open scoped TensorProduct MatrixGroups
p2m_open "LT.LatticeTree CerednikDrinfeld P2MW.S_CerednikDrinfeld_FormalOmega_IsAdicFrame_exists_v_eq_zpow.CerednikDrinfeld CerednikDrinfeld.FormalOmega P2MW.S_CerednikDrinfeld_FormalOmega_IsAdicFrame_exists_v_eq_zpow.CerednikDrinfeld.FormalOmega CerednikDrinfeld.Omega"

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

theorem span_pow_le_span_one (π : 𝒪) (n : ℕ) :
    Ideal.span {algebraMap 𝒪 R π ^ (n + 1)} ≤ Ideal.span {algebraMap 𝒪 R π ^ (0 + 1)} :=
  Ideal.span_singleton_le_span_singleton.mpr (pow_dvd_pow _ (Nat.succ_le_succ (Nat.zero_le n)))

def red (π : 𝒪) (n : ℕ) : modPow π R n →ₐ[𝒪] modPow π R 0 :=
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

theorem isUnit_iff_v_eq_one (hF : IsAdicFrame π ϖ R) (r : R) : IsUnit r ↔ Valued.v (algebraMap R C r) = 1 := by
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

theorem mem_nonunits_iff' (hF : IsAdicFrame π ϖ R) (r : R) : r ∈ nonunits R ↔ Valued.v (algebraMap R C r) < 1 := by
  rw [mem_nonunits_iff, isUnit_iff_v_eq_one hF]
  exact ⟨fun h => lt_of_le_of_ne (hF.v_algebraMap_le_one r) h, fun h => h.ne⟩

theorem nontrivial (hF : IsAdicFrame π ϖ R) : Nontrivial R :=
  ⟨⟨0, 1, fun h => by
    have := congrArg (algebraMap R C) h
    rw [map_zero, map_one] at this
    exact zero_ne_one this⟩⟩

theorem isLocalRing (hF : IsAdicFrame π ϖ R) : IsLocalRing R := by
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

theorem algebraMap_ne_zero' (hπ : Irreducible π) : algebraMap 𝒪 K π ≠ 0 :=
  fun h => hπ.ne_zero ((map_eq_zero_iff _ (IsFractionRing.injective 𝒪 K)).mp h)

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
p2m_reactivate "P2MW.S_CerednikDrinfeld_FormalOmega_IsAdicFrame_exists_v_eq_zpow.CerednikDrinfeld P2MW.S_CerednikDrinfeld_FormalOmega_IsAdicFrame_exists_v_eq_zpow.CerednikDrinfeld.FormalOmega P2MW.S_CerednikDrinfeld_FormalOmega_IsAdicFrame_exists_v_eq_zpow.CerednikDrinfeld.FormalOmega.T3Aux"
p2m_reactivate "P2MW.S_CerednikDrinfeld_FormalOmega_IsAdicFrame_exists_v_eq_zpow.CerednikDrinfeld P2MW.S_CerednikDrinfeld_FormalOmega_IsAdicFrame_exists_v_eq_zpow.CerednikDrinfeld.FormalOmega"
p2m_reactivate "P2MW.S_CerednikDrinfeld_FormalOmega_IsAdicFrame_exists_v_eq_zpow.CerednikDrinfeld"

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
p2m_reactivate "P2MW.S_CerednikDrinfeld_FormalOmega_IsAdicFrame_exists_v_eq_zpow.CerednikDrinfeld P2MW.S_CerednikDrinfeld_FormalOmega_IsAdicFrame_exists_v_eq_zpow.CerednikDrinfeld.FormalOmega P2MW.S_CerednikDrinfeld_FormalOmega_IsAdicFrame_exists_v_eq_zpow.CerednikDrinfeld.FormalOmega.T3Aux"

section KeyU

variable {𝒪 : Type} [CommRing 𝒪] [IsDomain 𝒪] [IsDiscreteValuationRing 𝒪] {K : Type} [Field K] [Algebra 𝒪 K]
  [IsFractionRing 𝒪 K] {π : 𝒪}
  {C : Type} [Field C] [Algebra K C] {Γ₀ : Type} [LinearOrderedCommGroupWithZero Γ₀] [Valued C Γ₀]
  {R : Type} [CommRing R] [Algebra 𝒪 R] [Algebra R C] [Algebra 𝒪 C] [IsScalarTower 𝒪 R C] [IsScalarTower 𝒪 K C]
  {ϖ : PseudoUniformizer K C}

end KeyU
p2m_reactivate "P2MW.S_CerednikDrinfeld_FormalOmega_IsAdicFrame_exists_v_eq_zpow.CerednikDrinfeld P2MW.S_CerednikDrinfeld_FormalOmega_IsAdicFrame_exists_v_eq_zpow.CerednikDrinfeld.FormalOmega P2MW.S_CerednikDrinfeld_FormalOmega_IsAdicFrame_exists_v_eq_zpow.CerednikDrinfeld.FormalOmega.T3Aux"

end CerednikDrinfeld.FormalOmega.T3Aux
p2m_reactivate "P2MW.S_CerednikDrinfeld_FormalOmega_IsAdicFrame_exists_v_eq_zpow.CerednikDrinfeld P2MW.S_CerednikDrinfeld_FormalOmega_IsAdicFrame_exists_v_eq_zpow.CerednikDrinfeld.FormalOmega P2MW.S_CerednikDrinfeld_FormalOmega_IsAdicFrame_exists_v_eq_zpow.CerednikDrinfeld.FormalOmega.T3Aux"
p2m_reactivate "P2MW.S_CerednikDrinfeld_FormalOmega_IsAdicFrame_exists_v_eq_zpow.CerednikDrinfeld P2MW.S_CerednikDrinfeld_FormalOmega_IsAdicFrame_exists_v_eq_zpow.CerednikDrinfeld.FormalOmega P2MW.S_CerednikDrinfeld_FormalOmega_IsAdicFrame_exists_v_eq_zpow.CerednikDrinfeld.FormalOmega.T3Aux"
p2m_reactivate "P2MW.S_CerednikDrinfeld_FormalOmega_IsAdicFrame_exists_v_eq_zpow.CerednikDrinfeld P2MW.S_CerednikDrinfeld_FormalOmega_IsAdicFrame_exists_v_eq_zpow.CerednikDrinfeld.FormalOmega P2MW.S_CerednikDrinfeld_FormalOmega_IsAdicFrame_exists_v_eq_zpow.CerednikDrinfeld.FormalOmega.T3Aux"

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
p2m_reactivate "P2MW.S_CerednikDrinfeld_FormalOmega_IsAdicFrame_exists_v_eq_zpow.CerednikDrinfeld P2MW.S_CerednikDrinfeld_FormalOmega_IsAdicFrame_exists_v_eq_zpow.CerednikDrinfeld.FormalOmega P2MW.S_CerednikDrinfeld_FormalOmega_IsAdicFrame_exists_v_eq_zpow.CerednikDrinfeld.FormalOmega.T3Aux"

end CerednikDrinfeld.FormalOmega.T3Aux
p2m_reactivate "P2MW.S_CerednikDrinfeld_FormalOmega_IsAdicFrame_exists_v_eq_zpow.CerednikDrinfeld P2MW.S_CerednikDrinfeld_FormalOmega_IsAdicFrame_exists_v_eq_zpow.CerednikDrinfeld.FormalOmega P2MW.S_CerednikDrinfeld_FormalOmega_IsAdicFrame_exists_v_eq_zpow.CerednikDrinfeld.FormalOmega.T3Aux"
p2m_reactivate "P2MW.S_CerednikDrinfeld_FormalOmega_IsAdicFrame_exists_v_eq_zpow.CerednikDrinfeld P2MW.S_CerednikDrinfeld_FormalOmega_IsAdicFrame_exists_v_eq_zpow.CerednikDrinfeld.FormalOmega P2MW.S_CerednikDrinfeld_FormalOmega_IsAdicFrame_exists_v_eq_zpow.CerednikDrinfeld.FormalOmega.T3Aux"
p2m_reactivate "P2MW.S_CerednikDrinfeld_FormalOmega_IsAdicFrame_exists_v_eq_zpow.CerednikDrinfeld P2MW.S_CerednikDrinfeld_FormalOmega_IsAdicFrame_exists_v_eq_zpow.CerednikDrinfeld.FormalOmega P2MW.S_CerednikDrinfeld_FormalOmega_IsAdicFrame_exists_v_eq_zpow.CerednikDrinfeld.FormalOmega.T3Aux"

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
p2m_reactivate "P2MW.S_CerednikDrinfeld_FormalOmega_IsAdicFrame_exists_v_eq_zpow.CerednikDrinfeld P2MW.S_CerednikDrinfeld_FormalOmega_IsAdicFrame_exists_v_eq_zpow.CerednikDrinfeld.FormalOmega P2MW.S_CerednikDrinfeld_FormalOmega_IsAdicFrame_exists_v_eq_zpow.CerednikDrinfeld.FormalOmega.T3Aux"

end CerednikDrinfeld.FormalOmega.T3Aux
p2m_reactivate "P2MW.S_CerednikDrinfeld_FormalOmega_IsAdicFrame_exists_v_eq_zpow.CerednikDrinfeld P2MW.S_CerednikDrinfeld_FormalOmega_IsAdicFrame_exists_v_eq_zpow.CerednikDrinfeld.FormalOmega P2MW.S_CerednikDrinfeld_FormalOmega_IsAdicFrame_exists_v_eq_zpow.CerednikDrinfeld.FormalOmega.T3Aux"
p2m_reactivate "P2MW.S_CerednikDrinfeld_FormalOmega_IsAdicFrame_exists_v_eq_zpow.CerednikDrinfeld P2MW.S_CerednikDrinfeld_FormalOmega_IsAdicFrame_exists_v_eq_zpow.CerednikDrinfeld.FormalOmega P2MW.S_CerednikDrinfeld_FormalOmega_IsAdicFrame_exists_v_eq_zpow.CerednikDrinfeld.FormalOmega.T3Aux"
p2m_reactivate "P2MW.S_CerednikDrinfeld_FormalOmega_IsAdicFrame_exists_v_eq_zpow.CerednikDrinfeld P2MW.S_CerednikDrinfeld_FormalOmega_IsAdicFrame_exists_v_eq_zpow.CerednikDrinfeld.FormalOmega P2MW.S_CerednikDrinfeld_FormalOmega_IsAdicFrame_exists_v_eq_zpow.CerednikDrinfeld.FormalOmega.T3Aux"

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
p2m_reactivate "P2MW.S_CerednikDrinfeld_FormalOmega_IsAdicFrame_exists_v_eq_zpow.CerednikDrinfeld P2MW.S_CerednikDrinfeld_FormalOmega_IsAdicFrame_exists_v_eq_zpow.CerednikDrinfeld.FormalOmega P2MW.S_CerednikDrinfeld_FormalOmega_IsAdicFrame_exists_v_eq_zpow.CerednikDrinfeld.FormalOmega.T3Aux"

end CerednikDrinfeld.FormalOmega.T3Aux
p2m_reactivate "P2MW.S_CerednikDrinfeld_FormalOmega_IsAdicFrame_exists_v_eq_zpow.CerednikDrinfeld P2MW.S_CerednikDrinfeld_FormalOmega_IsAdicFrame_exists_v_eq_zpow.CerednikDrinfeld.FormalOmega P2MW.S_CerednikDrinfeld_FormalOmega_IsAdicFrame_exists_v_eq_zpow.CerednikDrinfeld.FormalOmega.T3Aux"
p2m_reactivate "P2MW.S_CerednikDrinfeld_FormalOmega_IsAdicFrame_exists_v_eq_zpow.CerednikDrinfeld P2MW.S_CerednikDrinfeld_FormalOmega_IsAdicFrame_exists_v_eq_zpow.CerednikDrinfeld.FormalOmega P2MW.S_CerednikDrinfeld_FormalOmega_IsAdicFrame_exists_v_eq_zpow.CerednikDrinfeld.FormalOmega.T3Aux"
p2m_reactivate "P2MW.S_CerednikDrinfeld_FormalOmega_IsAdicFrame_exists_v_eq_zpow.CerednikDrinfeld P2MW.S_CerednikDrinfeld_FormalOmega_IsAdicFrame_exists_v_eq_zpow.CerednikDrinfeld.FormalOmega P2MW.S_CerednikDrinfeld_FormalOmega_IsAdicFrame_exists_v_eq_zpow.CerednikDrinfeld.FormalOmega.T3Aux"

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
p2m_reactivate "P2MW.S_CerednikDrinfeld_FormalOmega_IsAdicFrame_exists_v_eq_zpow.CerednikDrinfeld P2MW.S_CerednikDrinfeld_FormalOmega_IsAdicFrame_exists_v_eq_zpow.CerednikDrinfeld.FormalOmega P2MW.S_CerednikDrinfeld_FormalOmega_IsAdicFrame_exists_v_eq_zpow.CerednikDrinfeld.FormalOmega.T3Aux"

end CerednikDrinfeld.FormalOmega.T3Aux
p2m_reactivate "P2MW.S_CerednikDrinfeld_FormalOmega_IsAdicFrame_exists_v_eq_zpow.CerednikDrinfeld P2MW.S_CerednikDrinfeld_FormalOmega_IsAdicFrame_exists_v_eq_zpow.CerednikDrinfeld.FormalOmega P2MW.S_CerednikDrinfeld_FormalOmega_IsAdicFrame_exists_v_eq_zpow.CerednikDrinfeld.FormalOmega.T3Aux"
p2m_reactivate "P2MW.S_CerednikDrinfeld_FormalOmega_IsAdicFrame_exists_v_eq_zpow.CerednikDrinfeld P2MW.S_CerednikDrinfeld_FormalOmega_IsAdicFrame_exists_v_eq_zpow.CerednikDrinfeld.FormalOmega P2MW.S_CerednikDrinfeld_FormalOmega_IsAdicFrame_exists_v_eq_zpow.CerednikDrinfeld.FormalOmega.T3Aux"
p2m_reactivate "P2MW.S_CerednikDrinfeld_FormalOmega_IsAdicFrame_exists_v_eq_zpow.CerednikDrinfeld P2MW.S_CerednikDrinfeld_FormalOmega_IsAdicFrame_exists_v_eq_zpow.CerednikDrinfeld.FormalOmega P2MW.S_CerednikDrinfeld_FormalOmega_IsAdicFrame_exists_v_eq_zpow.CerednikDrinfeld.FormalOmega.T3Aux"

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
p2m_reactivate "P2MW.S_CerednikDrinfeld_FormalOmega_IsAdicFrame_exists_v_eq_zpow.CerednikDrinfeld P2MW.S_CerednikDrinfeld_FormalOmega_IsAdicFrame_exists_v_eq_zpow.CerednikDrinfeld.FormalOmega P2MW.S_CerednikDrinfeld_FormalOmega_IsAdicFrame_exists_v_eq_zpow.CerednikDrinfeld.FormalOmega.T3Aux"

section HomothetyInv

variable {𝒪 : Type} [CommRing 𝒪] {K : Type} [Field K] [Algebra 𝒪 K] {π : 𝒪} {B : Type} [CommRing B] [Algebra 𝒪 B]

end HomothetyInv
p2m_reactivate "P2MW.S_CerednikDrinfeld_FormalOmega_IsAdicFrame_exists_v_eq_zpow.CerednikDrinfeld P2MW.S_CerednikDrinfeld_FormalOmega_IsAdicFrame_exists_v_eq_zpow.CerednikDrinfeld.FormalOmega P2MW.S_CerednikDrinfeld_FormalOmega_IsAdicFrame_exists_v_eq_zpow.CerednikDrinfeld.FormalOmega.T3Aux"

end CerednikDrinfeld.FormalOmega.T3Aux
p2m_reactivate "P2MW.S_CerednikDrinfeld_FormalOmega_IsAdicFrame_exists_v_eq_zpow.CerednikDrinfeld P2MW.S_CerednikDrinfeld_FormalOmega_IsAdicFrame_exists_v_eq_zpow.CerednikDrinfeld.FormalOmega P2MW.S_CerednikDrinfeld_FormalOmega_IsAdicFrame_exists_v_eq_zpow.CerednikDrinfeld.FormalOmega.T3Aux"
p2m_reactivate "P2MW.S_CerednikDrinfeld_FormalOmega_IsAdicFrame_exists_v_eq_zpow.CerednikDrinfeld P2MW.S_CerednikDrinfeld_FormalOmega_IsAdicFrame_exists_v_eq_zpow.CerednikDrinfeld.FormalOmega P2MW.S_CerednikDrinfeld_FormalOmega_IsAdicFrame_exists_v_eq_zpow.CerednikDrinfeld.FormalOmega.T3Aux"
p2m_reactivate "P2MW.S_CerednikDrinfeld_FormalOmega_IsAdicFrame_exists_v_eq_zpow.CerednikDrinfeld P2MW.S_CerednikDrinfeld_FormalOmega_IsAdicFrame_exists_v_eq_zpow.CerednikDrinfeld.FormalOmega P2MW.S_CerednikDrinfeld_FormalOmega_IsAdicFrame_exists_v_eq_zpow.CerednikDrinfeld.FormalOmega.T3Aux"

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
p2m_reactivate "P2MW.S_CerednikDrinfeld_FormalOmega_IsAdicFrame_exists_v_eq_zpow.CerednikDrinfeld P2MW.S_CerednikDrinfeld_FormalOmega_IsAdicFrame_exists_v_eq_zpow.CerednikDrinfeld.FormalOmega P2MW.S_CerednikDrinfeld_FormalOmega_IsAdicFrame_exists_v_eq_zpow.CerednikDrinfeld.FormalOmega.T3Aux"

end CerednikDrinfeld.FormalOmega.T3Aux
p2m_reactivate "P2MW.S_CerednikDrinfeld_FormalOmega_IsAdicFrame_exists_v_eq_zpow.CerednikDrinfeld P2MW.S_CerednikDrinfeld_FormalOmega_IsAdicFrame_exists_v_eq_zpow.CerednikDrinfeld.FormalOmega P2MW.S_CerednikDrinfeld_FormalOmega_IsAdicFrame_exists_v_eq_zpow.CerednikDrinfeld.FormalOmega.T3Aux"
p2m_reactivate "P2MW.S_CerednikDrinfeld_FormalOmega_IsAdicFrame_exists_v_eq_zpow.CerednikDrinfeld P2MW.S_CerednikDrinfeld_FormalOmega_IsAdicFrame_exists_v_eq_zpow.CerednikDrinfeld.FormalOmega P2MW.S_CerednikDrinfeld_FormalOmega_IsAdicFrame_exists_v_eq_zpow.CerednikDrinfeld.FormalOmega.T3Aux"
p2m_reactivate "P2MW.S_CerednikDrinfeld_FormalOmega_IsAdicFrame_exists_v_eq_zpow.CerednikDrinfeld P2MW.S_CerednikDrinfeld_FormalOmega_IsAdicFrame_exists_v_eq_zpow.CerednikDrinfeld.FormalOmega P2MW.S_CerednikDrinfeld_FormalOmega_IsAdicFrame_exists_v_eq_zpow.CerednikDrinfeld.FormalOmega.T3Aux"

namespace CerednikDrinfeld
p2m_export "CerednikDrinfeld" "Omega.moebius Omega.pmoebius Omega.pmoebius_mk"
namespace FormalOmega
p2m_export "CerednikDrinfeld.FormalOmega" "IsAdicFrame DeligneDatum.VertexNondegAt DeligneDatum.EdgeNondegAt DeligneDatum.InEdgeChart modPow span_pow_succ_le modPowTransition AdicPoint stdFullLattice stdBasisVec coordToTensor AdicPoint.mem_stdLine_iff AdicPoint.act_pt AdicPoint.lineC AdicPoint.vecCons_toOmega_mem coe_ofEq_apply coe_latticeMapEquiv_apply actBaseChange_tmul rTensor_one_tmul rTensor_smul_left DeligneDatum.map Omega latticeBaseChange inclBaseChange latticeMapEquiv FullLattice.act actBaseChange DeligneDatum lineBaseChange"
namespace ChainAux
p2m_open "CerednikDrinfeld.FormalOmega CerednikDrinfeld"

open CerednikDrinfeld.FormalOmega.T3Aux

section

variable {𝒪 : Type} [CommRing 𝒪] [IsDomain 𝒪] [IsDiscreteValuationRing 𝒪] {K : Type} [Field K] [Algebra 𝒪 K]
  [IsFractionRing 𝒪 K] {π : 𝒪}

theorem unit_zpow_decomp (hπ : Irreducible π) (c : Kˣ) :
    ∃ (u : 𝒪ˣ) (j : ℤ), c = Units.map (algebraMap 𝒪 K : 𝒪 →* K) u * (unitOfNeZero (K := K) hπ.ne_zero) ^ j := by
  have hπK : algebraMap 𝒪 K π ≠ 0 := algebraMap_ne_zero' hπ
  obtain ⟨a, b, hb, hc⟩ := IsFractionRing.div_surjective (A := 𝒪) (c : K)
  have hbz : (b : 𝒪) ≠ 0 := nonZeroDivisors.ne_zero hb
  have hbK : algebraMap 𝒪 K b ≠ 0 := (map_ne_zero_iff _ (IsFractionRing.injective 𝒪 K)).2 hbz
  have haz : a ≠ 0 := by
    intro ha
    apply c.ne_zero
    rw [← hc, ha, map_zero, zero_div]
  obtain ⟨m, u₁, hu₁⟩ := IsDiscreteValuationRing.eq_unit_mul_pow_irreducible haz hπ
  obtain ⟨n, u₂, hu₂⟩ := IsDiscreteValuationRing.eq_unit_mul_pow_irreducible hbz hπ
  refine ⟨u₁ * u₂⁻¹, (m : ℤ) - (n : ℤ), Units.ext ?_⟩
  rw [Units.val_mul, Units.coe_map, MonoidHom.coe_coe, Units.val_zpow_eq_zpow_val, unitOfNeZero_coe, ← hc, hu₁, hu₂,
    zpow_sub₀ hπK, zpow_natCast, zpow_natCast, map_mul, map_mul, map_pow, map_pow, Units.val_mul, map_mul,
    map_units_inv]
  have hu₂K : algebraMap 𝒪 K (u₂ : 𝒪) ≠ 0 := (map_ne_zero_iff _ (IsFractionRing.injective 𝒪 K)).2 u₂.ne_zero
  field_simp

end
p2m_reactivate "P2MW.S_CerednikDrinfeld_FormalOmega_IsAdicFrame_exists_v_eq_zpow.CerednikDrinfeld P2MW.S_CerednikDrinfeld_FormalOmega_IsAdicFrame_exists_v_eq_zpow.CerednikDrinfeld.FormalOmega P2MW.S_CerednikDrinfeld_FormalOmega_IsAdicFrame_exists_v_eq_zpow.CerednikDrinfeld.FormalOmega.T3Aux"

end CerednikDrinfeld.FormalOmega.ChainAux
p2m_reactivate "P2MW.S_CerednikDrinfeld_FormalOmega_IsAdicFrame_exists_v_eq_zpow.CerednikDrinfeld P2MW.S_CerednikDrinfeld_FormalOmega_IsAdicFrame_exists_v_eq_zpow.CerednikDrinfeld.FormalOmega P2MW.S_CerednikDrinfeld_FormalOmega_IsAdicFrame_exists_v_eq_zpow.CerednikDrinfeld.FormalOmega.T3Aux"
p2m_reactivate "P2MW.S_CerednikDrinfeld_FormalOmega_IsAdicFrame_exists_v_eq_zpow.CerednikDrinfeld P2MW.S_CerednikDrinfeld_FormalOmega_IsAdicFrame_exists_v_eq_zpow.CerednikDrinfeld.FormalOmega P2MW.S_CerednikDrinfeld_FormalOmega_IsAdicFrame_exists_v_eq_zpow.CerednikDrinfeld.FormalOmega.T3Aux"
p2m_reactivate "P2MW.S_CerednikDrinfeld_FormalOmega_IsAdicFrame_exists_v_eq_zpow.CerednikDrinfeld P2MW.S_CerednikDrinfeld_FormalOmega_IsAdicFrame_exists_v_eq_zpow.CerednikDrinfeld.FormalOmega P2MW.S_CerednikDrinfeld_FormalOmega_IsAdicFrame_exists_v_eq_zpow.CerednikDrinfeld.FormalOmega.T3Aux"

theorem solution
    {𝒪 : Type} [CommRing 𝒪] [IsDomain 𝒪] [IsDiscreteValuationRing 𝒪]
    {K : Type} [Field K] [Algebra 𝒪 K] [IsFractionRing 𝒪 K] {π : 𝒪}
    {C : Type} [Field C] [Algebra K C] [DecidableEq C] {Γ₀ : Type} [LinearOrderedCommGroupWithZero Γ₀] [Valued C Γ₀]
    {R : Type} [CommRing R] [Algebra 𝒪 R] [Algebra R C] [Algebra 𝒪 C] [IsScalarTower 𝒪 R C] [IsScalarTower 𝒪 K C]
    (ϖ : PseudoUniformizer K C) (hF : IsAdicFrame π ϖ R) (a : K) (ha : a ≠ 0) :
    ∃ k : ℤ, Valued.v (algebraMap K C a) = Valued.v (algebraMap K C ϖ.ϖ) ^ k := by
  classical
  have hπ := hF.irreducible
  obtain ⟨u, j, hu⟩ := CerednikDrinfeld.FormalOmega.ChainAux.unit_zpow_decomp (K := K) hπ (Units.mk0 a ha)
  have ha' : a = algebraMap 𝒪 K (u : 𝒪) * (algebraMap 𝒪 K π) ^ j := by
    have := congrArg Units.val hu
    rw [Units.val_mk0, Units.val_mul, Units.coe_map, MonoidHom.coe_coe, Units.val_zpow_eq_zpow_val, unitOfNeZero_coe] at this
    exact this

  have hvu : Valued.v (algebraMap K C (algebraMap 𝒪 K (u : 𝒪))) = 1 := by
    have hle : ∀ b : 𝒪, Valued.v (algebraMap K C (algebraMap 𝒪 K b)) ≤ 1 := fun b => (hF.integers _).2 ⟨b, rfl⟩
    apply le_antisymm (hle _)
    by_contra hlt
    have h1 : Valued.v (algebraMap K C (algebraMap 𝒪 K (u : 𝒪))) * Valued.v (algebraMap K C (algebraMap 𝒪 K (↑u⁻¹ : 𝒪))) = 1 := by
      rw [← map_mul, ← map_mul, ← map_mul, Units.mul_inv, map_one, map_one, map_one]
    have : Valued.v (algebraMap K C (algebraMap 𝒪 K (u : 𝒪))) * Valued.v (algebraMap K C (algebraMap 𝒪 K (↑u⁻¹ : 𝒪))) < 1 :=
      mul_lt_one_of_lt_of_le (not_le.mp hlt) (hle _)
    rw [h1] at this
    exact lt_irrefl _ this
  have hπϖ : algebraMap K C (algebraMap 𝒪 K π) = algebraMap K C ϖ.ϖ := by
    rw [← IsScalarTower.algebraMap_apply 𝒪 K C]; exact hF.unif
  refine ⟨j, ?_⟩
  rw [ha', map_mul, map_zpow₀, map_mul, map_zpow₀, hvu, one_mul, hπϖ]
