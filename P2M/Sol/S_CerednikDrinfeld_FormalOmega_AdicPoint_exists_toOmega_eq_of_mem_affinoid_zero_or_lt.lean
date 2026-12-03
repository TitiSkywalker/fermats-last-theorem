import Mathlib.Algebra.Azumaya.Basic
import Mathlib.Algebra.Module.StablyFree.Basic
import Mathlib.Order.Extension.Well
import Mathlib.Order.Grade
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.HahnSeries.Multiplication
import Mathlib.RingTheory.Ideal.Quotient.HasFiniteQuotients
import Mathlib.RingTheory.SimpleModule.WedderburnArtin
import Mathlib.RingTheory.TotallySplit
import Mathlib.Topology.Category.LightProfinite.Basic
import Mathlib
import Definitions.Def_CerednikDrinfeld_FormalUpperHalfPlaneFrame
import Definitions.Def_CerednikDrinfeld_FormalUpperHalfPlanePoints
import P2M.Util
namespace P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt

set_option autoImplicit false

open scoped TensorProduct MatrixGroups
p2m_open "LT.LatticeTree CerednikDrinfeld P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld CerednikDrinfeld.FormalOmega P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld.FormalOmega CerednikDrinfeld.Omega"

namespace CerednikDrinfeld
p2m_export "CerednikDrinfeld" "Omega.moebius Omega.pmoebius Omega.pmoebius_mk Omega.upperHalfPlane Omega.mem_upperHalfPlane_iff"
namespace FormalOmega
p2m_export "CerednikDrinfeld.FormalOmega" "IsAdicFrame DeligneDatum.VertexNondegAt DeligneDatum.EdgeNondegAt DeligneDatum.InEdgeChart modPow span_pow_succ_le modPowTransition AdicPoint stdFullLattice stdBasisVec coordToTensor AdicPoint.mem_stdLine_iff AdicPoint.act_pt AdicPoint.lineC AdicPoint.vecCons_toOmega_mem edgeFlip edgeFlip_mulVec coe_ofEq_apply coe_latticeMapEquiv_apply actBaseChange_tmul rTensor_one_tmul rTensor_smul_left DeligneDatum.map Omega latticeBaseChange inclBaseChange latticeMapEquiv FullLattice.act actBaseChange DeligneDatum lineBaseChange"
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
p2m_export "CerednikDrinfeld" "Omega.moebius Omega.pmoebius Omega.pmoebius_mk Omega.upperHalfPlane Omega.mem_upperHalfPlane_iff"
namespace FormalOmega
p2m_export "CerednikDrinfeld.FormalOmega" "IsAdicFrame DeligneDatum.VertexNondegAt DeligneDatum.EdgeNondegAt DeligneDatum.InEdgeChart modPow span_pow_succ_le modPowTransition AdicPoint stdFullLattice stdBasisVec coordToTensor AdicPoint.mem_stdLine_iff AdicPoint.act_pt AdicPoint.lineC AdicPoint.vecCons_toOmega_mem edgeFlip edgeFlip_mulVec coe_ofEq_apply coe_latticeMapEquiv_apply actBaseChange_tmul rTensor_one_tmul rTensor_smul_left DeligneDatum.map Omega latticeBaseChange inclBaseChange latticeMapEquiv FullLattice.act actBaseChange DeligneDatum lineBaseChange"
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

theorem linearIndependent_single : LinearIndependent 𝒪 (fun j : Fin 2 => (Pi.single j 1 : Fin 2 → K)) := by
  haveI : FaithfulSMul 𝒪 K := (faithfulSMul_iff_algebraMap_injective 𝒪 K).mpr (IsFractionRing.injective 𝒪 K)
  exact LinearIndependent.restrict_scalars' 𝒪 (Pi.linearIndependent_single_one (Fin 2) K)

noncomputable def stdBasis : Module.Basis (Fin 2) 𝒪 ↥(stdFullLattice (𝒪 := 𝒪) K).1 :=
  (Module.Basis.span (linearIndependent_single K)).map
    (LinearEquiv.ofEq _ _ (stdLattice_eq_span 𝒪 K).symm)

theorem stdBasis_apply (i : Fin 2) : stdBasis K i = stdBasisVec (𝒪 := 𝒪) K i := by
  apply Subtype.ext
  rw [stdBasis, Module.Basis.map_apply, LinearEquiv.coe_ofEq_apply, Module.Basis.span_apply]
  rfl

variable (B : Type) [CommRing B] [Algebra 𝒪 B]

noncomputable def coordEquiv : latticeBaseChange 𝒪 K B (stdFullLattice K) ≃ₗ[B] (Fin 2 → B) :=
  ((stdBasis K).baseChange B).equivFun

theorem coordEquiv_symm_apply (w : Fin 2 → B) :
    (coordEquiv K B).symm w = ∑ i : Fin 2, w i ⊗ₜ[𝒪] stdBasisVec K i := by
  rw [coordEquiv, Module.Basis.equivFun_symm_apply]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [Module.Basis.baseChange_apply, stdBasis_apply, smul_tmul', smul_eq_mul, mul_one]

end StdBasis

section Coord

variable {𝒪 : Type} [CommRing 𝒪] [IsDomain 𝒪] (K : Type) [Field K] [Algebra 𝒪 K] [IsFractionRing 𝒪 K] (π : 𝒪)
  (R : Type) [CommRing R] [Algebra 𝒪 R]

theorem coordEquiv_coordToTensor (n : ℕ) (w : Fin 2 → R) :
    coordEquiv (𝒪 := 𝒪) K (modPow π R n) (coordToTensor K π R n w) =
      fun i => Ideal.Quotient.mk (Ideal.span {algebraMap 𝒪 R π ^ (n + 1)}) (w i) := by
  apply (coordEquiv (𝒪 := 𝒪) K (modPow π R n)).symm.injective
  rw [LinearEquiv.symm_apply_apply, coordEquiv_symm_apply]
  rfl

end Coord

section LocalLine

variable {B : Type} [CommRing B]

def vec (a b : B) : Fin 2 → B := a • Pi.single 0 1 + b • Pi.single 1 1

@[scoped simp] theorem vec_apply_zero (a b : B) : vec a b 0 = a := by simp [vec]
@[scoped simp] theorem vec_apply_one (a b : B) : vec a b 1 = b := by simp [vec]

theorem eq_vec (w : Fin 2 → B) : w = vec (w 0) (w 1) := by
  funext j
  fin_cases j
  · exact (vec_apply_zero _ _).symm
  · exact (vec_apply_one _ _).symm

theorem vec_eq_vec_iff (a b a' b' : B) : vec a b = vec a' b' ↔ a = a' ∧ b = b' := by
  constructor
  · intro h
    exact ⟨by simpa using congrFun h 0, by simpa using congrFun h 1⟩
  · rintro ⟨rfl, rfl⟩; rfl

theorem smul_vec (r a b : B) : r • vec a b = vec (r * a) (r * b) := by
  rw [eq_vec (r • vec a b)]
  simp

variable [IsLocalRing B]

end LocalLine

section SpanVec

variable {B : Type} [CommRing B] {B' : Type} [CommRing B']

theorem mem_span_vec_one_iff' (c : B) (w : Fin 2 → B) : w ∈ Submodule.span B {vec c 1} ↔ w 0 = c * w 1 := by
  rw [Submodule.mem_span_singleton]
  constructor
  · rintro ⟨r, rfl⟩; simp [smul_vec, mul_comm]
  · intro h; refine ⟨w 1, ?_⟩; rw [smul_vec, mul_one]; conv_rhs => rw [eq_vec w]; rw [h, mul_comm]

end SpanVec

section Levels

variable {𝒪 : Type} [CommRing 𝒪] [IsDomain 𝒪] {K : Type} [Field K] [Algebra 𝒪 K] [IsFractionRing 𝒪 K] {π : 𝒪}
variable {B : Type} [CommRing B] [Algebra 𝒪 B] {B' : Type} [CommRing B'] [Algebra 𝒪 B']

theorem coordEquiv_rTensor (f : B →ₐ[𝒪] B') (y : latticeBaseChange 𝒪 K B (stdFullLattice K)) :
    coordEquiv K B' (LinearMap.rTensor _ f.toLinearMap y) = fun i => f (coordEquiv (𝒪 := 𝒪) K B y i) := by
  induction y using TensorProduct.induction_on with
  | zero => funext i; simp
  | add a b ha hb =>
    rw [map_add, map_add, ha, hb]
    funext i
    simp only [Pi.add_apply, map_add]
  | tmul b v =>
    funext i
    rw [LinearMap.rTensor_tmul, AlgHom.toLinearMap_apply, coordEquiv, coordEquiv, Module.Basis.equivFun_apply,
      Module.Basis.baseChange_repr_tmul, Module.Basis.equivFun_apply, Module.Basis.baseChange_repr_tmul, map_smul]

theorem coe_map_coordEquiv_lineBaseChange (f : B →ₐ[𝒪] B') (N : Submodule B (latticeBaseChange 𝒪 K B (stdFullLattice K))) :
    ((lineBaseChange f (stdFullLattice K) N).map (coordEquiv (𝒪 := 𝒪) K B').toLinearMap : Set (Fin 2 → B')) =
      Submodule.span B' ((fun w : Fin 2 → B => fun i => f (w i)) '' (N.map (coordEquiv (𝒪 := 𝒪) K B).toLinearMap)) := by
  rw [lineBaseChange, Submodule.map_span, Submodule.map_coe, Set.image_image, Set.image_image]
  have himg : (fun n => (coordEquiv (𝒪 := 𝒪) K B').toLinearMap (LinearMap.rTensor _ f.toLinearMap n)) '' (N : Set _) =
      (fun n => fun i => f ((coordEquiv (𝒪 := 𝒪) K B).toLinearMap n i)) '' (N : Set _) :=
    Set.image_congr fun n _ => by simp only [LinearEquiv.coe_coe]; exact coordEquiv_rTensor f n
  rw [himg]

variable {R : Type} [CommRing R] [Algebra 𝒪 R]

noncomputable def lineCoord (x : AdicPoint K π R) (n : ℕ) : Submodule (modPow π R n) (Fin 2 → modPow π R n) :=
  ((x.pt n).line (stdFullLattice K)).map (coordEquiv (𝒪 := 𝒪) K (modPow π R n)).toLinearMap

theorem mem_stdLine_iff_lineCoord (x : AdicPoint K π R) (u : Fin 2 → R) :
    u ∈ x.stdLine ↔ ∀ n, (fun i => Ideal.Quotient.mk (Ideal.span {algebraMap 𝒪 R π ^ (n + 1)}) (u i)) ∈ lineCoord x n := by
  rw [AdicPoint.mem_stdLine_iff]
  refine forall_congr' fun n => ?_
  rw [lineCoord, ← coordEquiv_coordToTensor K π R n u, Submodule.mem_map]
  constructor
  · intro h; exact ⟨_, h, rfl⟩
  · rintro ⟨y, hy, hyu⟩
    rw [LinearEquiv.coe_coe] at hyu
    rwa [← (coordEquiv (𝒪 := 𝒪) K (modPow π R n)).injective hyu]

end Levels

section Sequence

variable {𝒪 : Type} [CommRing 𝒪] [IsDomain 𝒪] {K : Type} [Field K] [Algebra 𝒪 K] [IsFractionRing 𝒪 K] {π : 𝒪}
variable {R : Type} [CommRing R] [Algebra 𝒪 R]

theorem modPowTransition_mk (n : ℕ) (r : R) :
    modPowTransition π R n (Ideal.Quotient.mk _ r) = Ideal.Quotient.mk (Ideal.span {algebraMap 𝒪 R π ^ (n + 1)}) r := rfl

end Sequence

section Limit

variable {𝒪 : Type} [CommRing 𝒪] [IsDomain 𝒪] {K : Type} [Field K] [Algebra 𝒪 K] [IsFractionRing 𝒪 K] {π : 𝒪}
  {C : Type} [Field C] [Algebra K C] {Γ₀ : Type} [LinearOrderedCommGroupWithZero Γ₀] [Valued C Γ₀]
  {R : Type} [CommRing R] [Algebra 𝒪 R] [Algebra R C] [Algebra 𝒪 C] [IsScalarTower 𝒪 R C] [IsScalarTower 𝒪 K C]
  {ϖ : PseudoUniformizer K C}

theorem eq_zero_of_forall_mem (hF : IsAdicFrame π ϖ R) (d : R)
    (hd : ∀ n, d ∈ Ideal.span {algebraMap 𝒪 R π ^ (n + 1)}) : d = 0 := by
  haveI := hF.complete
  refine IsHausdorff.haus' (I := Ideal.span {algebraMap 𝒪 R π}) d fun n => ?_
  rw [SModEq.sub_mem, sub_zero, Ideal.smul_eq_mul, Ideal.mul_top, Ideal.span_singleton_pow]
  exact Ideal.span_singleton_le_span_singleton.mpr (pow_dvd_pow _ (Nat.le_succ n)) (hd n)

end Limit

section Bounds

variable {𝒪 : Type} [CommRing 𝒪] [IsDomain 𝒪] [IsDiscreteValuationRing 𝒪] {K : Type} [Field K] [Algebra 𝒪 K]
  [IsFractionRing 𝒪 K] {π : 𝒪}

theorem algebraMap_ne_zero' (hπ : Irreducible π) : algebraMap 𝒪 K π ≠ 0 :=
  fun h => hπ.ne_zero ((map_eq_zero_iff _ (IsFractionRing.injective 𝒪 K)).mp h)

theorem exists_pow_isInteger (hπ : Irreducible π) (s : Finset K) :
    ∃ k : ℕ, ∀ c ∈ s, IsLocalization.IsInteger 𝒪 (algebraMap 𝒪 K (π ^ k) * c) := by
  obtain ⟨b, hb⟩ := IsLocalization.exist_integer_multiples (nonZeroDivisors 𝒪) s id
  obtain ⟨k, u, hu⟩ := IsDiscreteValuationRing.eq_unit_mul_pow_irreducible (nonZeroDivisors.ne_zero b.2) hπ
  refine ⟨k, fun c hc => ?_⟩
  have := hb c hc
  rw [id, Algebra.smul_def, hu, map_mul, mul_assoc] at this
  obtain ⟨r, hr⟩ := this
  refine ⟨↑u⁻¹ * r, ?_⟩
  rw [map_mul, hr, ← mul_assoc, ← map_mul, Units.inv_mul, map_one, one_mul]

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

theorem vecLit_eq_vec (a b : C) : (![a, b] : Fin 2 → C) = vec a b := by
  funext j; fin_cases j <;> simp

theorem algebraMap_vec (a b : R) : (fun i => algebraMap R C (vec a b i)) = vec (algebraMap R C a) (algebraMap R C b) := by
  funext j; fin_cases j <;> simp

theorem lineC_eq_of_stdLine_eq (x : AdicPoint K π R) (v : Fin 2 → R) (hv : x.stdLine = Submodule.span R {v}) :
    x.lineC C = Submodule.span C {fun i => algebraMap R C (v i)} := by
  rw [AdicPoint.lineC, hv]
  apply le_antisymm
  · rw [Submodule.span_le]
    rintro _ ⟨w, hw, rfl⟩
    obtain ⟨r, rfl⟩ := Submodule.mem_span_singleton.mp hw
    show (fun i => algebraMap R C ((r • v) i)) ∈ _
    have : (fun i => algebraMap R C ((r • v) i)) = algebraMap R C r • fun i => algebraMap R C (v i) := by
      funext i; simp [Algebra.smul_def]
    rw [this]
    exact Submodule.smul_mem _ _ (Submodule.mem_span_singleton_self _)
  · rw [Submodule.span_le, Set.singleton_subset_iff]
    exact Submodule.subset_span ⟨v, Submodule.mem_span_singleton_self v, rfl⟩

end Assembly

end CerednikDrinfeld.FormalOmega.T3Aux
p2m_reactivate "P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld.FormalOmega P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld.FormalOmega.T3Aux"
p2m_reactivate "P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld.FormalOmega"
p2m_reactivate "P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld"

namespace CerednikDrinfeld
p2m_export "CerednikDrinfeld" "Omega.moebius Omega.pmoebius Omega.pmoebius_mk Omega.upperHalfPlane Omega.mem_upperHalfPlane_iff"
namespace FormalOmega
p2m_export "CerednikDrinfeld.FormalOmega" "IsAdicFrame DeligneDatum.VertexNondegAt DeligneDatum.EdgeNondegAt DeligneDatum.InEdgeChart modPow span_pow_succ_le modPowTransition AdicPoint stdFullLattice stdBasisVec coordToTensor AdicPoint.mem_stdLine_iff AdicPoint.act_pt AdicPoint.lineC AdicPoint.vecCons_toOmega_mem edgeFlip edgeFlip_mulVec coe_ofEq_apply coe_latticeMapEquiv_apply actBaseChange_tmul rTensor_one_tmul rTensor_smul_left DeligneDatum.map Omega latticeBaseChange inclBaseChange latticeMapEquiv FullLattice.act actBaseChange DeligneDatum lineBaseChange"
namespace T3Aux
p2m_open "CerednikDrinfeld.FormalOmega CerednikDrinfeld"

open TensorProduct CerednikDrinfeld.FormalOmega.LevelAux

section PrimitiveU

variable {𝒪 : Type} [CommRing 𝒪] [IsDomain 𝒪] [IsDiscreteValuationRing 𝒪] {K : Type} [Field K] [Algebra 𝒪 K]
  [IsFractionRing 𝒪 K] {π : 𝒪}

end PrimitiveU
p2m_reactivate "P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld.FormalOmega P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld.FormalOmega.T3Aux"

section KeyU

variable {𝒪 : Type} [CommRing 𝒪] [IsDomain 𝒪] [IsDiscreteValuationRing 𝒪] {K : Type} [Field K] [Algebra 𝒪 K]
  [IsFractionRing 𝒪 K] {π : 𝒪}
  {C : Type} [Field C] [Algebra K C] {Γ₀ : Type} [LinearOrderedCommGroupWithZero Γ₀] [Valued C Γ₀]
  {R : Type} [CommRing R] [Algebra 𝒪 R] [Algebra R C] [Algebra 𝒪 C] [IsScalarTower 𝒪 R C] [IsScalarTower 𝒪 K C]
  {ϖ : PseudoUniformizer K C}

theorem vec_mem_stdLattice (a b : 𝒪) : (vec (algebraMap 𝒪 K a) (algebraMap 𝒪 K b) : Fin 2 → K) ∈ stdLattice 𝒪 K := by
  rw [mem_stdLattice]
  intro i
  fin_cases i
  · exact ⟨a, by simp⟩
  · exact ⟨b, by simp⟩

end KeyU
p2m_reactivate "P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld.FormalOmega P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld.FormalOmega.T3Aux"

end CerednikDrinfeld.FormalOmega.T3Aux
p2m_reactivate "P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld.FormalOmega P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld.FormalOmega.T3Aux"
p2m_reactivate "P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld.FormalOmega P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld.FormalOmega.T3Aux"
p2m_reactivate "P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld.FormalOmega P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld.FormalOmega.T3Aux"

namespace CerednikDrinfeld
p2m_export "CerednikDrinfeld" "Omega.moebius Omega.pmoebius Omega.pmoebius_mk Omega.upperHalfPlane Omega.mem_upperHalfPlane_iff"
namespace FormalOmega
p2m_export "CerednikDrinfeld.FormalOmega" "IsAdicFrame DeligneDatum.VertexNondegAt DeligneDatum.EdgeNondegAt DeligneDatum.InEdgeChart modPow span_pow_succ_le modPowTransition AdicPoint stdFullLattice stdBasisVec coordToTensor AdicPoint.mem_stdLine_iff AdicPoint.act_pt AdicPoint.lineC AdicPoint.vecCons_toOmega_mem edgeFlip edgeFlip_mulVec coe_ofEq_apply coe_latticeMapEquiv_apply actBaseChange_tmul rTensor_one_tmul rTensor_smul_left DeligneDatum.map Omega latticeBaseChange inclBaseChange latticeMapEquiv FullLattice.act actBaseChange DeligneDatum lineBaseChange"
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
p2m_reactivate "P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld.FormalOmega P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld.FormalOmega.T3Aux"

end CerednikDrinfeld.FormalOmega.T3Aux
p2m_reactivate "P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld.FormalOmega P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld.FormalOmega.T3Aux"
p2m_reactivate "P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld.FormalOmega P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld.FormalOmega.T3Aux"
p2m_reactivate "P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld.FormalOmega P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld.FormalOmega.T3Aux"

namespace CerednikDrinfeld
p2m_export "CerednikDrinfeld" "Omega.moebius Omega.pmoebius Omega.pmoebius_mk Omega.upperHalfPlane Omega.mem_upperHalfPlane_iff"
namespace FormalOmega
p2m_export "CerednikDrinfeld.FormalOmega" "IsAdicFrame DeligneDatum.VertexNondegAt DeligneDatum.EdgeNondegAt DeligneDatum.InEdgeChart modPow span_pow_succ_le modPowTransition AdicPoint stdFullLattice stdBasisVec coordToTensor AdicPoint.mem_stdLine_iff AdicPoint.act_pt AdicPoint.lineC AdicPoint.vecCons_toOmega_mem edgeFlip edgeFlip_mulVec coe_ofEq_apply coe_latticeMapEquiv_apply actBaseChange_tmul rTensor_one_tmul rTensor_smul_left DeligneDatum.map Omega latticeBaseChange inclBaseChange latticeMapEquiv FullLattice.act actBaseChange DeligneDatum lineBaseChange"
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
p2m_reactivate "P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld.FormalOmega P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld.FormalOmega.T3Aux"

end CerednikDrinfeld.FormalOmega.T3Aux
p2m_reactivate "P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld.FormalOmega P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld.FormalOmega.T3Aux"
p2m_reactivate "P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld.FormalOmega P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld.FormalOmega.T3Aux"
p2m_reactivate "P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld.FormalOmega P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld.FormalOmega.T3Aux"

namespace CerednikDrinfeld p2m_export "CerednikDrinfeld" "Omega.moebius Omega.pmoebius Omega.pmoebius_mk Omega.upperHalfPlane Omega.mem_upperHalfPlane_iff" namespace FormalOmega p2m_export "CerednikDrinfeld.FormalOmega" "IsAdicFrame DeligneDatum.VertexNondegAt DeligneDatum.EdgeNondegAt DeligneDatum.InEdgeChart modPow span_pow_succ_le modPowTransition AdicPoint stdFullLattice stdBasisVec coordToTensor AdicPoint.mem_stdLine_iff AdicPoint.act_pt AdicPoint.lineC AdicPoint.vecCons_toOmega_mem edgeFlip edgeFlip_mulVec coe_ofEq_apply coe_latticeMapEquiv_apply actBaseChange_tmul rTensor_one_tmul rTensor_smul_left DeligneDatum.map Omega latticeBaseChange inclBaseChange latticeMapEquiv FullLattice.act actBaseChange DeligneDatum lineBaseChange" namespace T3Aux end CerednikDrinfeld.FormalOmega.T3Aux
namespace CerednikDrinfeld
p2m_export "CerednikDrinfeld" "Omega.moebius Omega.pmoebius Omega.pmoebius_mk Omega.upperHalfPlane Omega.mem_upperHalfPlane_iff"
namespace FormalOmega
p2m_export "CerednikDrinfeld.FormalOmega" "IsAdicFrame DeligneDatum.VertexNondegAt DeligneDatum.EdgeNondegAt DeligneDatum.InEdgeChart modPow span_pow_succ_le modPowTransition AdicPoint stdFullLattice stdBasisVec coordToTensor AdicPoint.mem_stdLine_iff AdicPoint.act_pt AdicPoint.lineC AdicPoint.vecCons_toOmega_mem edgeFlip edgeFlip_mulVec coe_ofEq_apply coe_latticeMapEquiv_apply actBaseChange_tmul rTensor_one_tmul rTensor_smul_left DeligneDatum.map Omega latticeBaseChange inclBaseChange latticeMapEquiv FullLattice.act actBaseChange DeligneDatum lineBaseChange"
namespace T3Aux
p2m_open "CerednikDrinfeld.FormalOmega CerednikDrinfeld"

section LatticeBasis

variable {𝒪 : Type} [CommRing 𝒪] [IsDomain 𝒪] [IsDiscreteValuationRing 𝒪] {K : Type} [Field K] [Algebra 𝒪 K]
  [IsFractionRing 𝒪 K] {π : 𝒪}

theorem isTorsionFree_lattice (M : FullLattice 𝒪 K) : Module.IsTorsionFree 𝒪 ↥M.1 := by
  haveI : FaithfulSMul 𝒪 K := (faithfulSMul_iff_algebraMap_injective 𝒪 K).mpr (IsFractionRing.injective 𝒪 K)
  refine Module.IsTorsionFree.of_smul_eq_zero fun r m h => ?_
  by_cases hr : r = 0
  · exact Or.inl hr
  · right
    apply Subtype.ext
    have : r • (m : Fin 2 → K) = 0 := by rw [← Submodule.coe_smul, h, Submodule.coe_zero]
    rw [← algebraMap_smul K r, smul_eq_zero] at this
    exact this.resolve_left ((map_ne_zero_iff _ (IsFractionRing.injective 𝒪 K)).mpr hr)

theorem finite_lattice (M : FullLattice 𝒪 K) : Module.Finite 𝒪 ↥M.1 :=
  Module.Finite.iff_fg.mpr M.2.1

theorem linearIndependent_coe (hπ : Irreducible π) (M : FullLattice 𝒪 K) {n : ℕ} (b : Module.Basis (Fin n) 𝒪 ↥M.1) :
    LinearIndependent K (fun j => ((b j : ↥M.1) : Fin 2 → K)) := by
  classical
  rw [Fintype.linearIndependent_iff]
  intro c hc j
  obtain ⟨k, hk⟩ := exists_pow_isInteger (K := K) hπ (Finset.univ.image c)
  choose r hr using fun i => hk (c i) (Finset.mem_image_of_mem c (Finset.mem_univ i))
  have hsum : ∑ i, r i • b i = 0 := by
    apply Subtype.ext
    rw [Submodule.coe_sum, Submodule.coe_zero]
    have : ∑ i, ((r i • b i : ↥M.1) : Fin 2 → K) = algebraMap 𝒪 K (π ^ k) • ∑ i, c i • ((b i : ↥M.1) : Fin 2 → K) := by
      rw [Finset.smul_sum]
      refine Finset.sum_congr rfl fun i _ => ?_
      rw [Submodule.coe_smul, smul_smul, ← hr i, algebraMap_smul]
    rw [this, hc, smul_zero]
  have hri : r j = 0 := Fintype.linearIndependent_iff.mp b.linearIndependent r hsum j
  have : algebraMap 𝒪 K (π ^ k) * c j = 0 := by rw [← hr j, hri, map_zero]
  rcases mul_eq_zero.mp this with h | h
  · rw [map_pow] at h; exact absurd h (pow_ne_zero _ (algebraMap_ne_zero' hπ))
  · exact h

theorem span_range_coe (M : FullLattice 𝒪 K) {n : ℕ} (b : Module.Basis (Fin n) 𝒪 ↥M.1) :
    Submodule.span K (Set.range fun j => ((b j : ↥M.1) : Fin 2 → K)) = ⊤ := by
  apply le_antisymm le_top
  rw [← M.2.2, Submodule.span_le]
  intro m hm
  have : (⟨m, hm⟩ : ↥M.1) = ∑ j, b.repr ⟨m, hm⟩ j • b j := (b.sum_repr ⟨m, hm⟩).symm
  have hm' : m = ∑ j, algebraMap 𝒪 K (b.repr ⟨m, hm⟩ j) • ((b j : ↥M.1) : Fin 2 → K) := by
    have := congrArg Subtype.val this
    rw [Submodule.coe_sum] at this
    exact this.trans (Finset.sum_congr rfl fun j _ => by rw [Submodule.coe_smul, algebraMap_smul])
  rw [hm']
  exact Submodule.sum_mem _ fun j _ => Submodule.smul_mem _ _ (Submodule.subset_span ⟨j, rfl⟩)

theorem exists_basis (hπ : Irreducible π) (M : FullLattice 𝒪 K) : Nonempty (Module.Basis (Fin 2) 𝒪 ↥M.1) := by
  haveI := isTorsionFree_lattice M
  haveI := finite_lattice M
  obtain ⟨n, b⟩ := (Module.basisOfFiniteTypeTorsionFree' : Σ n : ℕ, Module.Basis (Fin n) 𝒪 ↥M.1)
  have bK : Module.Basis (Fin n) K (Fin 2 → K) :=
    Module.Basis.mk (linearIndependent_coe hπ M b) (span_range_coe M b).ge
  have hn : n = 2 := by
    have := Module.finrank_eq_card_basis bK
    rw [Module.finrank_fin_fun, Fintype.card_fin] at this
    exact this.symm
  subst hn
  exact ⟨b⟩

end LatticeBasis
p2m_reactivate "P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld.FormalOmega P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld.FormalOmega.T3Aux"

end CerednikDrinfeld.FormalOmega.T3Aux
p2m_reactivate "P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld.FormalOmega P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld.FormalOmega.T3Aux"
p2m_reactivate "P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld.FormalOmega P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld.FormalOmega.T3Aux"
p2m_reactivate "P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld.FormalOmega P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld.FormalOmega.T3Aux"

namespace CerednikDrinfeld
p2m_export "CerednikDrinfeld" "Omega.moebius Omega.pmoebius Omega.pmoebius_mk Omega.upperHalfPlane Omega.mem_upperHalfPlane_iff"
namespace FormalOmega
p2m_export "CerednikDrinfeld.FormalOmega" "IsAdicFrame DeligneDatum.VertexNondegAt DeligneDatum.EdgeNondegAt DeligneDatum.InEdgeChart modPow span_pow_succ_le modPowTransition AdicPoint stdFullLattice stdBasisVec coordToTensor AdicPoint.mem_stdLine_iff AdicPoint.act_pt AdicPoint.lineC AdicPoint.vecCons_toOmega_mem edgeFlip edgeFlip_mulVec coe_ofEq_apply coe_latticeMapEquiv_apply actBaseChange_tmul rTensor_one_tmul rTensor_smul_left DeligneDatum.map Omega latticeBaseChange inclBaseChange latticeMapEquiv FullLattice.act actBaseChange DeligneDatum lineBaseChange"
namespace T3Aux
p2m_open "CerednikDrinfeld.FormalOmega CerednikDrinfeld"

section Injective

variable {𝒪 : Type} [CommRing 𝒪] [IsDomain 𝒪] [IsDiscreteValuationRing 𝒪] {K : Type} [Field K] [Algebra 𝒪 K]
  [IsFractionRing 𝒪 K] {π : 𝒪}
  {C : Type} [Field C] [Algebra K C] [DecidableEq C] {Γ₀ : Type} [LinearOrderedCommGroupWithZero Γ₀] [Valued C Γ₀]
  {R : Type} [CommRing R] [Algebra 𝒪 R] [Algebra R C] [Algebra 𝒪 C] [IsScalarTower 𝒪 R C] [IsScalarTower 𝒪 K C]
  {ϖ : PseudoUniformizer K C}

end Injective
p2m_reactivate "P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld.FormalOmega P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld.FormalOmega.T3Aux"

end CerednikDrinfeld.FormalOmega.T3Aux
p2m_reactivate "P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld.FormalOmega P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld.FormalOmega.T3Aux"
p2m_reactivate "P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld.FormalOmega P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld.FormalOmega.T3Aux"
p2m_reactivate "P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld.FormalOmega P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld.FormalOmega.T3Aux"

namespace CerednikDrinfeld
p2m_export "CerednikDrinfeld" "Omega.moebius Omega.pmoebius Omega.pmoebius_mk Omega.upperHalfPlane Omega.mem_upperHalfPlane_iff"
namespace FormalOmega
p2m_export "CerednikDrinfeld.FormalOmega" "IsAdicFrame DeligneDatum.VertexNondegAt DeligneDatum.EdgeNondegAt DeligneDatum.InEdgeChart modPow span_pow_succ_le modPowTransition AdicPoint stdFullLattice stdBasisVec coordToTensor AdicPoint.mem_stdLine_iff AdicPoint.act_pt AdicPoint.lineC AdicPoint.vecCons_toOmega_mem edgeFlip edgeFlip_mulVec coe_ofEq_apply coe_latticeMapEquiv_apply actBaseChange_tmul rTensor_one_tmul rTensor_smul_left DeligneDatum.map Omega latticeBaseChange inclBaseChange latticeMapEquiv FullLattice.act actBaseChange DeligneDatum lineBaseChange"
namespace T3Aux
p2m_open "CerednikDrinfeld.FormalOmega CerednikDrinfeld"

open TensorProduct

section Residue

variable {𝒪 : Type} [CommRing 𝒪] [IsDomain 𝒪] [IsDiscreteValuationRing 𝒪] {K : Type} [Field K] [Algebra 𝒪 K]
  [IsFractionRing 𝒪 K] {π : 𝒪}

end Residue
p2m_reactivate "P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld.FormalOmega P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld.FormalOmega.T3Aux"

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

end HomothetyInv
p2m_reactivate "P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld.FormalOmega P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld.FormalOmega.T3Aux"

end CerednikDrinfeld.FormalOmega.T3Aux
p2m_reactivate "P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld.FormalOmega P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld.FormalOmega.T3Aux"
p2m_reactivate "P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld.FormalOmega P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld.FormalOmega.T3Aux"
p2m_reactivate "P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld.FormalOmega P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld.FormalOmega.T3Aux"

namespace CerednikDrinfeld
p2m_export "CerednikDrinfeld" "Omega.moebius Omega.pmoebius Omega.pmoebius_mk Omega.upperHalfPlane Omega.mem_upperHalfPlane_iff"
namespace FormalOmega
p2m_export "CerednikDrinfeld.FormalOmega" "IsAdicFrame DeligneDatum.VertexNondegAt DeligneDatum.EdgeNondegAt DeligneDatum.InEdgeChart modPow span_pow_succ_le modPowTransition AdicPoint stdFullLattice stdBasisVec coordToTensor AdicPoint.mem_stdLine_iff AdicPoint.act_pt AdicPoint.lineC AdicPoint.vecCons_toOmega_mem edgeFlip edgeFlip_mulVec coe_ofEq_apply coe_latticeMapEquiv_apply actBaseChange_tmul rTensor_one_tmul rTensor_smul_left DeligneDatum.map Omega latticeBaseChange inclBaseChange latticeMapEquiv FullLattice.act actBaseChange DeligneDatum lineBaseChange"
namespace T3Aux
p2m_open "CerednikDrinfeld.FormalOmega CerednikDrinfeld"

open TensorProduct

section ResidueField

variable {𝒪 : Type} [CommRing 𝒪] [IsDomain 𝒪] [IsDiscreteValuationRing 𝒪] {K : Type} [Field K] [Algebra 𝒪 K]
  [IsFractionRing 𝒪 K] {π : 𝒪}

end ResidueField
p2m_reactivate "P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld.FormalOmega P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld.FormalOmega.T3Aux"

end CerednikDrinfeld.FormalOmega.T3Aux
p2m_reactivate "P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld.FormalOmega P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld.FormalOmega.T3Aux"
p2m_reactivate "P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld.FormalOmega P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld.FormalOmega.T3Aux"
p2m_reactivate "P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld.FormalOmega P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld.FormalOmega.T3Aux"

namespace CerednikDrinfeld
p2m_export "CerednikDrinfeld" "Omega.moebius Omega.pmoebius Omega.pmoebius_mk Omega.upperHalfPlane Omega.mem_upperHalfPlane_iff"
namespace FormalOmega
p2m_export "CerednikDrinfeld.FormalOmega" "IsAdicFrame DeligneDatum.VertexNondegAt DeligneDatum.EdgeNondegAt DeligneDatum.InEdgeChart modPow span_pow_succ_le modPowTransition AdicPoint stdFullLattice stdBasisVec coordToTensor AdicPoint.mem_stdLine_iff AdicPoint.act_pt AdicPoint.lineC AdicPoint.vecCons_toOmega_mem edgeFlip edgeFlip_mulVec coe_ofEq_apply coe_latticeMapEquiv_apply actBaseChange_tmul rTensor_one_tmul rTensor_smul_left DeligneDatum.map Omega latticeBaseChange inclBaseChange latticeMapEquiv FullLattice.act actBaseChange DeligneDatum lineBaseChange"
namespace ChainAux
p2m_open "CerednikDrinfeld.FormalOmega CerednikDrinfeld"

open CerednikDrinfeld.FormalOmega.T3Aux

section

variable {𝒪 : Type} [CommRing 𝒪] [IsDomain 𝒪] [IsDiscreteValuationRing 𝒪] {K : Type} [Field K] [Algebra 𝒪 K]
  [IsFractionRing 𝒪 K] {π : 𝒪}

end
p2m_reactivate "P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld.FormalOmega P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld.FormalOmega.T3Aux"

end CerednikDrinfeld.FormalOmega.ChainAux
p2m_reactivate "P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld.FormalOmega P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld.FormalOmega.T3Aux"
p2m_reactivate "P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld.FormalOmega P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld.FormalOmega.T3Aux"
p2m_reactivate "P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld.FormalOmega P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld.FormalOmega.T3Aux"

namespace CerednikDrinfeld
p2m_export "CerednikDrinfeld" "Omega.moebius Omega.pmoebius Omega.pmoebius_mk Omega.upperHalfPlane Omega.mem_upperHalfPlane_iff"
namespace FormalOmega
p2m_export "CerednikDrinfeld.FormalOmega" "IsAdicFrame DeligneDatum.VertexNondegAt DeligneDatum.EdgeNondegAt DeligneDatum.InEdgeChart modPow span_pow_succ_le modPowTransition AdicPoint stdFullLattice stdBasisVec coordToTensor AdicPoint.mem_stdLine_iff AdicPoint.act_pt AdicPoint.lineC AdicPoint.vecCons_toOmega_mem edgeFlip edgeFlip_mulVec coe_ofEq_apply coe_latticeMapEquiv_apply actBaseChange_tmul rTensor_one_tmul rTensor_smul_left DeligneDatum.map Omega latticeBaseChange inclBaseChange latticeMapEquiv FullLattice.act actBaseChange DeligneDatum lineBaseChange"
namespace ChainAux
p2m_open "CerednikDrinfeld.FormalOmega CerednikDrinfeld"

open CerednikDrinfeld.FormalOmega.T3Aux

section Position

variable {𝒪 : Type} [CommRing 𝒪] [IsDomain 𝒪] [IsDiscreteValuationRing 𝒪] {K : Type} [Field K] [Algebra 𝒪 K]
  [IsFractionRing 𝒪 K] {π : 𝒪}

end Position
p2m_reactivate "P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld.FormalOmega P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld.FormalOmega.T3Aux"

section Step

variable {𝒪 : Type} [CommRing 𝒪] [IsDomain 𝒪] [IsDiscreteValuationRing 𝒪] {K : Type} [Field K] [Algebra 𝒪 K]
  [IsFractionRing 𝒪 K] {π : 𝒪}

theorem dvd_of_not_isUnit (hπ : Irreducible π) {a : 𝒪} (ha : ¬ IsUnit a) : π ∣ a := by
  have hmax := (IsDiscreteValuationRing.irreducible_iff_uniformizer π).1 hπ
  have : a ∈ IsLocalRing.maximalIdeal 𝒪 := (IsLocalRing.mem_maximalIdeal a).2 ha
  rw [hmax, Ideal.mem_span_singleton] at this
  exact this

theorem coe_repr_sum (X : FullLattice 𝒪 K) (b : Module.Basis (Fin 2) 𝒪 ↥X.1) (x : ↥X.1) :
    (x : Fin 2 → K) = b.repr x 0 • ((b 0 : ↥X.1) : Fin 2 → K) + b.repr x 1 • ((b 1 : ↥X.1) : Fin 2 → K) := by
  have := b.sum_repr x
  rw [Fin.sum_univ_two] at this
  rw [← this, Submodule.coe_add, Submodule.coe_smul, Submodule.coe_smul, this]

end Step
p2m_reactivate "P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld.FormalOmega P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld.FormalOmega.T3Aux"

end CerednikDrinfeld.FormalOmega.ChainAux
p2m_reactivate "P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld.FormalOmega P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld.FormalOmega.T3Aux"
p2m_reactivate "P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld.FormalOmega P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld.FormalOmega.T3Aux"
p2m_reactivate "P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld.FormalOmega P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld.FormalOmega.T3Aux"

namespace CerednikDrinfeld
p2m_export "CerednikDrinfeld" "Omega.moebius Omega.pmoebius Omega.pmoebius_mk Omega.upperHalfPlane Omega.mem_upperHalfPlane_iff"
namespace FormalOmega
p2m_export "CerednikDrinfeld.FormalOmega" "IsAdicFrame DeligneDatum.VertexNondegAt DeligneDatum.EdgeNondegAt DeligneDatum.InEdgeChart modPow span_pow_succ_le modPowTransition AdicPoint stdFullLattice stdBasisVec coordToTensor AdicPoint.mem_stdLine_iff AdicPoint.act_pt AdicPoint.lineC AdicPoint.vecCons_toOmega_mem edgeFlip edgeFlip_mulVec coe_ofEq_apply coe_latticeMapEquiv_apply actBaseChange_tmul rTensor_one_tmul rTensor_smul_left DeligneDatum.map Omega latticeBaseChange inclBaseChange latticeMapEquiv FullLattice.act actBaseChange DeligneDatum lineBaseChange"
namespace SurjAux
p2m_open "CerednikDrinfeld.FormalOmega CerednikDrinfeld"

open TensorProduct CerednikDrinfeld.FormalOmega.T3Aux

section Frame

variable {𝒪 : Type} [CommRing 𝒪] [IsDomain 𝒪] [IsDiscreteValuationRing 𝒪] {K : Type} [Field K] [Algebra 𝒪 K]
  [IsFractionRing 𝒪 K] {π : 𝒪}
  {C : Type} [Field C] [Algebra K C] {Γ₀ : Type} [LinearOrderedCommGroupWithZero Γ₀] [Valued C Γ₀]
  {R : Type} [CommRing R] [Algebra 𝒪 R] [Algebra R C] [Algebra 𝒪 C] [IsScalarTower 𝒪 R C] [IsScalarTower 𝒪 K C]
  {ϖ : PseudoUniformizer K C}

noncomputable def toR (hF : IsAdicFrame π ϖ R) (c : C) (hc : Valued.v c ≤ 1) : R :=
  ((hF.range_eq c).1 hc).choose

theorem algebraMap_toR (hF : IsAdicFrame π ϖ R) (c : C) (hc : Valued.v c ≤ 1) :
    algebraMap R C (toR hF c hc) = c :=
  ((hF.range_eq c).1 hc).choose_spec

theorem v_algebraMap_int_le_one (hF : IsAdicFrame π ϖ R) (b : 𝒪) : Valued.v (algebraMap K C (algebraMap 𝒪 K b)) ≤ 1 :=
  (hF.integers _).mpr ⟨b, rfl⟩

def phi (w : C) (v : Fin 2 → K) : C := algebraMap K C (v 0) - w * algebraMap K C (v 1)

theorem phi_add (w : C) (u v : Fin 2 → K) : phi w (u + v) = phi w u + phi w v := by
  simp only [phi, Pi.add_apply, map_add]; ring

theorem phi_smulK (w : C) (a : K) (v : Fin 2 → K) : phi w (a • v) = algebraMap K C a * phi w v := by
  simp only [phi, Pi.smul_apply, smul_eq_mul, map_mul]; ring

theorem phi_eq_zero_iff {w : C} (hw : w ∈ Omega.upperHalfPlane K C) (v : Fin 2 → K) : phi w v = 0 ↔ v = 0 := by
  constructor
  · intro h
    rw [phi, sub_eq_zero] at h
    by_cases h1 : v 1 = 0
    · have h0 : v 0 = 0 := by
        have : algebraMap K C (v 0) = 0 := by rw [h, h1, map_zero, mul_zero]
        exact (map_eq_zero_iff _ (algebraMap K C).injective).1 this
      funext i; fin_cases i <;> simp [h0, h1]
    · exfalso
      rw [Omega.mem_upperHalfPlane_iff] at hw
      apply hw (v 0 / v 1)
      rw [map_div₀, h, mul_div_assoc, div_self ((map_ne_zero _).2 h1), mul_one]
  · rintro rfl
    simp [phi]

noncomputable def basisOf (hπ : Irreducible π) (L : FullLattice 𝒪 K) : Module.Basis (Fin 2) 𝒪 ↥L.1 :=
  (exists_basis hπ L).some

noncomputable def cL (hπ : Irreducible π) (w : C) (L : FullLattice 𝒪 K) : C :=
  if Valued.v (phi w ((basisOf hπ L 1 : ↥L.1) : Fin 2 → K)) ≤ Valued.v (phi w ((basisOf hπ L 0 : ↥L.1) : Fin 2 → K))
  then phi w ((basisOf hπ L 0 : ↥L.1) : Fin 2 → K) else phi w ((basisOf hπ L 1 : ↥L.1) : Fin 2 → K)

theorem exists_cL_eq (hπ : Irreducible π) (w : C) (L : FullLattice 𝒪 K) :
    ∃ i : Fin 2, cL hπ w L = phi w ((basisOf hπ L i : ↥L.1) : Fin 2 → K) := by
  unfold cL; split_ifs
  · exact ⟨0, rfl⟩
  · exact ⟨1, rfl⟩

theorem v_phi_basis_le (hπ : Irreducible π) (w : C) (L : FullLattice 𝒪 K) (i : Fin 2) :
    Valued.v (phi w ((basisOf hπ L i : ↥L.1) : Fin 2 → K)) ≤ Valued.v (cL hπ w L) := by
  unfold cL; split_ifs with h
  · fin_cases i
    · exact le_rfl
    · exact h
  · fin_cases i
    · exact (not_le.1 h).le
    · exact le_rfl

theorem v_phi_le (hF : IsAdicFrame π ϖ R) (w : C) (L : FullLattice 𝒪 K) (v : ↥L.1) :
    Valued.v (phi w (v : Fin 2 → K)) ≤ Valued.v (cL hF.irreducible w L) := by
  have hrepr := ChainAux.coe_repr_sum L (basisOf hF.irreducible L) v
  rw [hrepr, phi_add, ← algebraMap_smul K ((basisOf hF.irreducible L).repr v 0),
    ← algebraMap_smul K ((basisOf hF.irreducible L).repr v 1), phi_smulK, phi_smulK]
  refine (Valuation.map_add Valued.v _ _).trans (max_le ?_ ?_)
  · rw [map_mul, ← one_mul (Valued.v (cL hF.irreducible w L))]
    exact mul_le_mul' (v_algebraMap_int_le_one hF _) (v_phi_basis_le _ w L 0)
  · rw [map_mul, ← one_mul (Valued.v (cL hF.irreducible w L))]
    exact mul_le_mul' (v_algebraMap_int_le_one hF _) (v_phi_basis_le _ w L 1)

theorem cL_ne_zero (hF : IsAdicFrame π ϖ R) {w : C} (hw : w ∈ Omega.upperHalfPlane K C) (L : FullLattice 𝒪 K) :
    cL hF.irreducible w L ≠ 0 := by
  obtain ⟨i, hi⟩ := exists_cL_eq hF.irreducible w L
  rw [hi, Ne, phi_eq_zero_iff hw]
  intro h0
  have : (basisOf hF.irreducible L i : ↥L.1) = 0 := Subtype.ext h0
  exact (basisOf hF.irreducible L).ne_zero i this

theorem v_cL_pos (hF : IsAdicFrame π ϖ R) {w : C} (hw : w ∈ Omega.upperHalfPlane K C) (L : FullLattice 𝒪 K) :
    0 < Valued.v (cL hF.irreducible w L) :=
  (Valued.v).pos_iff.2 (cL_ne_zero hF hw L)

theorem v_rescaled_le_one (hF : IsAdicFrame π ϖ R) {w : C} (hw : w ∈ Omega.upperHalfPlane K C) (L : FullLattice 𝒪 K)
    (v : ↥L.1) : Valued.v ((cL hF.irreducible w L)⁻¹ * phi w (v : Fin 2 → K)) ≤ 1 := by
  rw [map_mul, map_inv₀]
  exact inv_mul_le_one_of_le₀ (v_phi_le hF w L v) (v_cL_pos hF hw L).le

noncomputable def psi (hF : IsAdicFrame π ϖ R) {w : C} (hw : w ∈ Omega.upperHalfPlane K C) (L : FullLattice 𝒪 K) :
    ↥L.1 →ₗ[𝒪] R where
  toFun v := toR hF ((cL hF.irreducible w L)⁻¹ * phi w (v : Fin 2 → K)) (v_rescaled_le_one hF hw L v)
  map_add' u v := by
    apply hF.injective
    rw [map_add, algebraMap_toR, algebraMap_toR, algebraMap_toR, Submodule.coe_add, phi_add, mul_add]
  map_smul' a v := by
    apply hF.injective
    rw [RingHom.id_apply, Algebra.smul_def, map_mul, algebraMap_toR, algebraMap_toR, Submodule.coe_smul,
      ← algebraMap_smul K a, phi_smulK, ← IsScalarTower.algebraMap_apply 𝒪 R C, IsScalarTower.algebraMap_apply 𝒪 K C]
    ring

theorem algebraMap_psi (hF : IsAdicFrame π ϖ R) {w : C} (hw : w ∈ Omega.upperHalfPlane K C) (L : FullLattice 𝒪 K)
    (v : ↥L.1) : algebraMap R C (psi hF hw L v) = (cL hF.irreducible w L)⁻¹ * phi w (v : Fin 2 → K) := by
  show algebraMap R C (toR hF ((cL hF.irreducible w L)⁻¹ * phi w (v : Fin 2 → K)) (v_rescaled_le_one hF hw L v)) = _
  exact algebraMap_toR hF _ _

noncomputable def Psi (hF : IsAdicFrame π ϖ R) {w : C} (hw : w ∈ Omega.upperHalfPlane K C) (L : FullLattice 𝒪 K) :
    latticeBaseChange 𝒪 K R L →ₗ[R] R :=
  TensorProduct.AlgebraTensorModule.lift (LinearMap.toSpanSingleton R (↥L.1 →ₗ[𝒪] R) (psi hF hw L))

theorem Psi_tmul (hF : IsAdicFrame π ϖ R) {w : C} (hw : w ∈ Omega.upperHalfPlane K C) (L : FullLattice 𝒪 K)
    (r : R) (v : ↥L.1) : Psi hF hw L (r ⊗ₜ[𝒪] v) = r * psi hF hw L v := by
  rw [Psi, TensorProduct.AlgebraTensorModule.lift_tmul, LinearMap.toSpanSingleton_apply, LinearMap.smul_apply, smul_eq_mul]

theorem algebraMap_Psi_tmul (hF : IsAdicFrame π ϖ R) {w : C} (hw : w ∈ Omega.upperHalfPlane K C) (L : FullLattice 𝒪 K)
    (r : R) (v : ↥L.1) :
    algebraMap R C (Psi hF hw L (r ⊗ₜ[𝒪] v)) = algebraMap R C r * ((cL hF.irreducible w L)⁻¹ * phi w (v : Fin 2 → K)) := by
  rw [Psi_tmul, map_mul, algebraMap_psi]

theorem exists_psi_eq_one (hF : IsAdicFrame π ϖ R) {w : C} (hw : w ∈ Omega.upperHalfPlane K C) (L : FullLattice 𝒪 K) :
    ∃ v : ↥L.1, psi hF hw L v = 1 := by
  obtain ⟨i, hi⟩ := exists_cL_eq hF.irreducible w L
  refine ⟨basisOf hF.irreducible L i, hF.injective ?_⟩
  rw [algebraMap_psi, ← hi, inv_mul_cancel₀ (cL_ne_zero hF hw L), map_one]

theorem Psi_surjective (hF : IsAdicFrame π ϖ R) {w : C} (hw : w ∈ Omega.upperHalfPlane K C) (L : FullLattice 𝒪 K) :
    Function.Surjective (Psi hF hw L) := by
  obtain ⟨v, hv⟩ := exists_psi_eq_one hF hw L
  intro r
  exact ⟨r ⊗ₜ[𝒪] v, by rw [Psi_tmul, hv, mul_one]⟩

end Frame
p2m_reactivate "P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld.FormalOmega P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld.FormalOmega.T3Aux"

end CerednikDrinfeld.FormalOmega.SurjAux
p2m_reactivate "P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld.FormalOmega P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld.FormalOmega.T3Aux"
p2m_reactivate "P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld.FormalOmega P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld.FormalOmega.T3Aux"
p2m_reactivate "P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld.FormalOmega P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld.FormalOmega.T3Aux"

namespace CerednikDrinfeld
p2m_export "CerednikDrinfeld" "Omega.moebius Omega.pmoebius Omega.pmoebius_mk Omega.upperHalfPlane Omega.mem_upperHalfPlane_iff"
namespace FormalOmega
p2m_export "CerednikDrinfeld.FormalOmega" "IsAdicFrame DeligneDatum.VertexNondegAt DeligneDatum.EdgeNondegAt DeligneDatum.InEdgeChart modPow span_pow_succ_le modPowTransition AdicPoint stdFullLattice stdBasisVec coordToTensor AdicPoint.mem_stdLine_iff AdicPoint.act_pt AdicPoint.lineC AdicPoint.vecCons_toOmega_mem edgeFlip edgeFlip_mulVec coe_ofEq_apply coe_latticeMapEquiv_apply actBaseChange_tmul rTensor_one_tmul rTensor_smul_left DeligneDatum.map Omega latticeBaseChange inclBaseChange latticeMapEquiv FullLattice.act actBaseChange DeligneDatum lineBaseChange"
namespace SurjAux
p2m_open "CerednikDrinfeld.FormalOmega CerednikDrinfeld"

open TensorProduct CerednikDrinfeld.FormalOmega.T3Aux

section Datum

variable {𝒪 : Type} [CommRing 𝒪] [IsDomain 𝒪] [IsDiscreteValuationRing 𝒪] {K : Type} [Field K] [Algebra 𝒪 K]
  [IsFractionRing 𝒪 K] {π : 𝒪}
  {C : Type} [Field C] [Algebra K C] {Γ₀ : Type} [LinearOrderedCommGroupWithZero Γ₀] [Valued C Γ₀]
  {R : Type} [CommRing R] [Algebra 𝒪 R] [Algebra R C] [Algebra 𝒪 C] [IsScalarTower 𝒪 R C] [IsScalarTower 𝒪 K C]
  {ϖ : PseudoUniformizer K C}

theorem algebraMap_Psi_incl (hF : IsAdicFrame π ϖ R) {w : C} (hw : w ∈ Omega.upperHalfPlane K C)
    {M' M : FullLattice 𝒪 K} (h : M'.1 ≤ M.1) (y : latticeBaseChange 𝒪 K R M') :
    algebraMap R C (Psi hF hw M (inclBaseChange R h y)) =
      ((cL hF.irreducible w M)⁻¹ * cL hF.irreducible w M') * algebraMap R C (Psi hF hw M' y) := by
  have hne := cL_ne_zero hF hw M'
  induction y using TensorProduct.induction_on with
  | zero => simp only [LinearMap.map_zero, RingHom.map_zero, mul_zero]
  | tmul r v =>
    rw [show inclBaseChange R h (r ⊗ₜ[𝒪] v) = r ⊗ₜ[𝒪] (⟨(v : Fin 2 → K), h v.2⟩ : ↥M.1) from rfl,
      algebraMap_Psi_tmul, algebraMap_Psi_tmul]
    field_simp
  | add x y hx hy =>
    simp only [LinearMap.map_add, RingHom.map_add]
    rw [hx, hy, mul_add]

theorem algebraMap_Psi_act (hF : IsAdicFrame π ϖ R) {w : C} (hw : w ∈ Omega.upperHalfPlane K C) (c : Kˣ)
    (M : FullLattice 𝒪 K) (x : latticeBaseChange 𝒪 K R M) :
    algebraMap R C (Psi hF hw (FullLattice.act (scalarGL c) M) (actBaseChange R (scalarGL c) M x)) =
      ((cL hF.irreducible w (FullLattice.act (scalarGL c) M))⁻¹ * algebraMap K C c * cL hF.irreducible w M) *
        algebraMap R C (Psi hF hw M x) := by
  have hne := cL_ne_zero hF hw M
  induction x using TensorProduct.induction_on with
  | zero => simp only [LinearMap.map_zero, LinearEquiv.map_zero, RingHom.map_zero, mul_zero]
  | tmul r v =>
    have h1 := algebraMap_Psi_tmul hF hw (FullLattice.act (scalarGL c) M) r (latticeMapEquiv (scalarGL c) M.1 v)
    rw [actBaseChange_tmul]
    erw [h1]
    rw [algebraMap_Psi_tmul, coe_latticeMapEquiv_apply, scalarGL_mulVec, phi_smulK]
    field_simp
  | add x y hx hy =>
    simp only [LinearMap.map_add, LinearEquiv.map_add, RingHom.map_add]
    rw [hx, hy, mul_add]

theorem invertible_quot (hF : IsAdicFrame π ϖ R) {w : C} (hw : w ∈ Omega.upperHalfPlane K C) (L : FullLattice 𝒪 K) :
    Module.Invertible R (latticeBaseChange 𝒪 K R L ⧸ LinearMap.ker (Psi hF hw L)) :=
  Module.Invertible.congr (LinearMap.quotKerEquivOfSurjective (Psi hF hw L) (Psi_surjective hF hw L)).symm

theorem ker_mono (hF : IsAdicFrame π ϖ R) {w : C} (hw : w ∈ Omega.upperHalfPlane K C) {M' M : FullLattice 𝒪 K}
    (h : M'.1 ≤ M.1) :
    (LinearMap.ker (Psi hF hw M')).map (inclBaseChange R h) ≤ LinearMap.ker (Psi hF hw M) := by
  rintro _ ⟨y, hy, rfl⟩
  have hy' : Psi hF hw M' y = 0 := hy
  show Psi hF hw M (inclBaseChange R h y) = 0
  apply hF.injective
  rw [algebraMap_Psi_incl, hy', map_zero, mul_zero]

theorem ker_homothety (hF : IsAdicFrame π ϖ R) {w : C} (hw : w ∈ Omega.upperHalfPlane K C) (c : Kˣ)
    (M : FullLattice 𝒪 K) :
    LinearMap.ker (Psi hF hw (FullLattice.act (scalarGL c) M)) =
      (LinearMap.ker (Psi hF hw M)).map (actBaseChange R (scalarGL c) M).toLinearMap := by
  have hs : (cL hF.irreducible w (FullLattice.act (scalarGL c) M))⁻¹ * algebraMap K C c * cL hF.irreducible w M ≠ 0 :=
    mul_ne_zero (mul_ne_zero (inv_ne_zero (cL_ne_zero hF hw _)) ((map_ne_zero _).2 c.ne_zero)) (cL_ne_zero hF hw M)
  apply le_antisymm
  · intro y hy
    rw [LinearMap.mem_ker] at hy
    obtain ⟨x, rfl⟩ := (actBaseChange R (scalarGL c) M).surjective y
    refine ⟨x, ?_, rfl⟩
    show Psi hF hw M x = 0
    apply hF.injective
    have := congrArg (algebraMap R C) hy
    rw [algebraMap_Psi_act, map_zero, mul_eq_zero] at this
    rw [map_zero]
    exact this.resolve_left hs
  · rintro _ ⟨x, hx, rfl⟩
    rw [LinearMap.mem_ker]
    show Psi hF hw (FullLattice.act (scalarGL c) M) (actBaseChange R (scalarGL c) M x) = 0
    have hx' : Psi hF hw M x = 0 := hx
    apply hF.injective
    rw [algebraMap_Psi_act, hx', map_zero, mul_zero]

theorem not_mem_ker_sup (hF : IsAdicFrame π ϖ R) {w : C} (hw : w ∈ Omega.upperHalfPlane K C) (L : FullLattice 𝒪 K)
    (𝔭 : Ideal R) (h𝔭 : 𝔭 ≠ ⊤) (x : latticeBaseChange 𝒪 K R L) (hx : IsUnit (Psi hF hw L x)) :
    x ∉ LinearMap.ker (Psi hF hw L) ⊔ (𝔭 • ⊤ : Submodule R (latticeBaseChange 𝒪 K R L)) := by
  intro hmem
  obtain ⟨y, hy, z, hz, rfl⟩ := Submodule.mem_sup.1 hmem
  rw [LinearMap.mem_ker] at hy
  have hz' : Psi hF hw L z ∈ 𝔭 := by
    have := map_mem_smul_top (Psi hF hw L) 𝔭 hz
    rwa [Ideal.smul_eq_mul, Ideal.mul_top] at this
  have : Psi hF hw L (y + z) ∈ 𝔭 := by rw [map_add, hy, zero_add]; exact hz'
  exact h𝔭 (Ideal.eq_top_of_isUnit_mem _ this hx)

theorem isUnit_psi_iff (hF : IsAdicFrame π ϖ R) {w : C} (hw : w ∈ Omega.upperHalfPlane K C) (L : FullLattice 𝒪 K)
    (v : ↥L.1) : IsUnit (Psi hF hw L ((1 : R) ⊗ₜ[𝒪] v)) ↔ Valued.v (phi w (v : Fin 2 → K)) = Valued.v (cL hF.irreducible w L) := by
  rw [isUnit_iff_v_eq_one hF, algebraMap_Psi_tmul, map_one, one_mul, map_mul, map_inv₀,
    inv_mul_eq_one₀ (v_cL_pos hF hw L).ne']
  exact eq_comm

end Datum
p2m_reactivate "P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld.FormalOmega P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld.FormalOmega.T3Aux"

end CerednikDrinfeld.FormalOmega.SurjAux
p2m_reactivate "P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld.FormalOmega P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld.FormalOmega.T3Aux"
p2m_reactivate "P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld.FormalOmega P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld.FormalOmega.T3Aux"
p2m_reactivate "P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld.FormalOmega P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld.FormalOmega.T3Aux"

namespace CerednikDrinfeld
p2m_export "CerednikDrinfeld" "Omega.moebius Omega.pmoebius Omega.pmoebius_mk Omega.upperHalfPlane Omega.mem_upperHalfPlane_iff"
namespace FormalOmega
p2m_export "CerednikDrinfeld.FormalOmega" "IsAdicFrame DeligneDatum.VertexNondegAt DeligneDatum.EdgeNondegAt DeligneDatum.InEdgeChart modPow span_pow_succ_le modPowTransition AdicPoint stdFullLattice stdBasisVec coordToTensor AdicPoint.mem_stdLine_iff AdicPoint.act_pt AdicPoint.lineC AdicPoint.vecCons_toOmega_mem edgeFlip edgeFlip_mulVec coe_ofEq_apply coe_latticeMapEquiv_apply actBaseChange_tmul rTensor_one_tmul rTensor_smul_left DeligneDatum.map Omega latticeBaseChange inclBaseChange latticeMapEquiv FullLattice.act actBaseChange DeligneDatum lineBaseChange"
namespace SurjAux
p2m_open "CerednikDrinfeld.FormalOmega CerednikDrinfeld"

open TensorProduct CerednikDrinfeld.FormalOmega.T3Aux
open scoped Matrix

section SigmaLattice

variable {𝒪 : Type} [CommRing 𝒪] [IsDomain 𝒪] [IsDiscreteValuationRing 𝒪] {K : Type} [Field K] [Algebra 𝒪 K]
  [IsFractionRing 𝒪 K] {π : 𝒪}
  {C : Type} [Field C] [Algebra K C] {Γ₀ : Type} [LinearOrderedCommGroupWithZero Γ₀] [Valued C Γ₀]
  {R : Type} [CommRing R] [Algebra 𝒪 R] [Algebra R C] [Algebra 𝒪 C] [IsScalarTower 𝒪 R C] [IsScalarTower 𝒪 K C]
  {ϖ : PseudoUniformizer K C}

theorem algebraMap_pi_eq (hF : IsAdicFrame π ϖ R) : algebraMap 𝒪 K π = ϖ.ϖ := by
  apply (algebraMap K C).injective
  rw [← IsScalarTower.algebraMap_apply 𝒪 K C, hF.unif]

theorem edgeFlip_mulVec_vec (hF : IsAdicFrame π ϖ R) (a b : K) :
    ((edgeFlip K ϖ : GL (Fin 2) K) : Matrix (Fin 2) (Fin 2) K) *ᵥ vec a b = vec (algebraMap 𝒪 K π * a) b := by
  rw [edgeFlip_mulVec, algebraMap_pi_eq hF, vecLit_eq_vec, vec_apply_zero, vec_apply_one]

theorem vec_mem_latticeMap_edgeFlip_iff (hF : IsAdicFrame π ϖ R) (a b : 𝒪) :
    (vec (algebraMap 𝒪 K a) (algebraMap 𝒪 K b) : Fin 2 → K) ∈ latticeMap (edgeFlip K ϖ) (stdLattice 𝒪 K) ↔ π ∣ a := by
  have hπ := hF.irreducible
  rw [mem_latticeMap]
  constructor
  · rintro ⟨w, hw, hwv⟩
    obtain ⟨w₀, hw₀⟩ := (mem_stdLattice 𝒪 K).1 hw 0
    rw [eq_vec w, edgeFlip_mulVec_vec hF, vec_eq_vec_iff, ← hw₀, ← map_mul] at hwv
    exact ⟨w₀, (IsFractionRing.injective 𝒪 K hwv.1).symm⟩
  · rintro ⟨a₁, rfl⟩
    refine ⟨vec (algebraMap 𝒪 K a₁) (algebraMap 𝒪 K b), vec_mem_stdLattice a₁ b, ?_⟩
    rw [edgeFlip_mulVec_vec hF, ← map_mul]

theorem exists_edgeFlip_mulVec_eq_smul_iff (hF : IsAdicFrame π ϖ R) (a b : 𝒪) :
    (∃ w : ↥(stdFullLattice (𝒪 := 𝒪) K).1,
        ((edgeFlip K ϖ : GL (Fin 2) K) : Matrix (Fin 2) (Fin 2) K) *ᵥ (vec (algebraMap 𝒪 K a) (algebraMap 𝒪 K b)) =
          (algebraMap 𝒪 K π) • (w : Fin 2 → K)) ↔ π ∣ b := by
  rw [edgeFlip_mulVec_vec hF]
  constructor
  · rintro ⟨w, hw⟩
    obtain ⟨w₁, hw₁⟩ := (mem_stdLattice 𝒪 K).1 w.2 1
    have h1 := congrFun hw 1
    rw [vec_apply_one, Pi.smul_apply, smul_eq_mul, ← hw₁, ← map_mul] at h1
    exact ⟨w₁, IsFractionRing.injective 𝒪 K h1⟩
  · rintro ⟨b₁, rfl⟩
    refine ⟨⟨vec (algebraMap 𝒪 K a) (algebraMap 𝒪 K b₁), vec_mem_stdLattice a b₁⟩, ?_⟩
    show vec (algebraMap 𝒪 K π * algebraMap 𝒪 K a) (algebraMap 𝒪 K (π * b₁)) =
      algebraMap 𝒪 K π • vec (algebraMap 𝒪 K a) (algebraMap 𝒪 K b₁)
    rw [smul_vec, map_mul]

theorem latticeMap_edgeFlip_le (hF : IsAdicFrame π ϖ R) :
    latticeMap (edgeFlip K ϖ) (stdLattice 𝒪 K) ≤ stdLattice 𝒪 K := by
  intro v hv
  rw [mem_latticeMap] at hv
  obtain ⟨w, hw, rfl⟩ := hv
  obtain ⟨w₀, hw₀⟩ := (mem_stdLattice 𝒪 K).1 hw 0
  obtain ⟨w₁, hw₁⟩ := (mem_stdLattice 𝒪 K).1 hw 1
  rw [eq_vec w, edgeFlip_mulVec_vec hF, ← hw₀, ← hw₁, ← map_mul]
  exact vec_mem_stdLattice _ _

theorem smul_mem_latticeMap_edgeFlip (hF : IsAdicFrame π ϖ R) {u : Fin 2 → K} (hu : u ∈ stdLattice 𝒪 K) :
    (algebraMap 𝒪 K π) • u ∈ latticeMap (edgeFlip K ϖ) (stdLattice 𝒪 K) := by
  obtain ⟨u₀, hu₀⟩ := (mem_stdLattice 𝒪 K).1 hu 0
  obtain ⟨u₁, hu₁⟩ := (mem_stdLattice 𝒪 K).1 hu 1
  rw [eq_vec u, ← hu₀, ← hu₁, smul_vec, ← map_mul, ← map_mul, vec_mem_latticeMap_edgeFlip_iff hF]
  exact dvd_mul_right π u₀

end SigmaLattice
p2m_reactivate "P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld.FormalOmega P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld.FormalOmega.T3Aux"

section Nondeg

variable {𝒪 : Type} [CommRing 𝒪] [IsDomain 𝒪] [IsDiscreteValuationRing 𝒪] {K : Type} [Field K] [Algebra 𝒪 K]
  [IsFractionRing 𝒪 K] {π : 𝒪}
  {C : Type} [Field C] [Algebra K C] {Γ₀ : Type} [LinearOrderedCommGroupWithZero Γ₀] [Valued C Γ₀]
  {R : Type} [CommRing R] [Algebra 𝒪 R] [Algebra R C] [Algebra 𝒪 C] [IsScalarTower 𝒪 R C] [IsScalarTower 𝒪 K C]
  {ϖ : PseudoUniformizer K C}

def sigmaLattice (ϖ : PseudoUniformizer K C) : FullLattice 𝒪 K := FullLattice.act (edgeFlip K ϖ) (stdFullLattice K)

theorem mem_upper_of_hw (hF : IsAdicFrame π ϖ R) {w : C}
    (hw : w ∈ affinoid ϖ 0 ∨ (Valued.v (algebraMap K C ϖ.ϖ) < Valued.v w ∧ Valued.v w < 1)) :
    w ∈ Omega.upperHalfPlane K C := by
  rcases hw with h | ⟨h1, h2⟩
  · exact affinoid_subset_upperHalfPlane ϖ 0 h
  · rw [Omega.mem_upperHalfPlane_iff]
    rintro a rfl
    obtain ⟨b, hb⟩ := (hF.integers a).1 h2.le
    have hbu : ¬ IsUnit b := by
      intro hu
      obtain ⟨u, rfl⟩ := hu
      apply ne_of_lt h2
      apply le_antisymm h2.le
      have h1' : Valued.v (algebraMap K C (algebraMap 𝒪 K (u : 𝒪))) * Valued.v (algebraMap K C (algebraMap 𝒪 K (↑u⁻¹ : 𝒪))) = 1 := by
        rw [← map_mul, ← map_mul, ← map_mul, Units.mul_inv, map_one, map_one, map_one]
      rw [← hb]
      by_contra hlt
      have := mul_lt_one_of_lt_of_le (not_le.1 hlt) (v_algebraMap_int_le_one hF (↑u⁻¹ : 𝒪))
      rw [h1'] at this
      exact lt_irrefl _ this
    obtain ⟨b₁, rfl⟩ := ChainAux.dvd_of_not_isUnit hF.irreducible hbu
    apply not_le_of_gt h1
    rw [← hb, map_mul, map_mul, map_mul, algebraMap_pi_eq hF]
    calc Valued.v (algebraMap K C ϖ.ϖ) * Valued.v (algebraMap K C (algebraMap 𝒪 K b₁))
        ≤ Valued.v (algebraMap K C ϖ.ϖ) * 1 := mul_le_mul' le_rfl (v_algebraMap_int_le_one hF b₁)
      _ = _ := mul_one _

theorem v_le_one_of_hw {w : C}
    (hw : w ∈ affinoid ϖ 0 ∨ (Valued.v (algebraMap K C ϖ.ϖ) < Valued.v w ∧ Valued.v w < 1)) : Valued.v w ≤ 1 := by
  rcases hw with h | ⟨_, h2⟩
  · have := h.1; rwa [pow_zero] at this
  · exact h2.le

theorem v_eq_one_of_mem_affinoid_zero {w : C} (h : w ∈ affinoid ϖ 0) : Valued.v w = 1 := by
  have h1 : Valued.v w ≤ 1 := by have := h.1; rwa [pow_zero] at this
  refine le_antisymm h1 ?_
  have := h.2 0 (by rw [map_zero, map_zero]; exact zero_le')
  rwa [pow_zero, map_zero, sub_zero] at this

theorem v_varpi_lt_of_hw {w : C}
    (hw : w ∈ affinoid ϖ 0 ∨ (Valued.v (algebraMap K C ϖ.ϖ) < Valued.v w ∧ Valued.v w < 1)) :
    Valued.v (algebraMap K C ϖ.ϖ) < Valued.v w := by
  rcases hw with h | ⟨h1, _⟩
  · rw [v_eq_one_of_mem_affinoid_zero h]; exact ϖ.lt_one
  · exact h1

theorem v_sub_eq_of_lt {x y : C} (h : Valued.v y < Valued.v x) : Valued.v (x - y) = Valued.v x := by
  apply le_antisymm ((Valuation.map_sub Valued.v x y).trans (max_le le_rfl h.le))
  by_contra hlt
  push_neg at hlt
  have := Valuation.map_add Valued.v (x - y) y
  rw [sub_add_cancel] at this
  exact absurd this (not_le.2 (max_lt hlt h))

theorem v_unit_eq_one (hF : IsAdicFrame π ϖ R) {a : 𝒪} (ha : IsUnit a) :
    Valued.v (algebraMap K C (algebraMap 𝒪 K a)) = 1 := by
  obtain ⟨u, rfl⟩ := ha
  apply le_antisymm (v_algebraMap_int_le_one hF _)
  by_contra hlt
  have h1 : Valued.v (algebraMap K C (algebraMap 𝒪 K (u : 𝒪))) * Valued.v (algebraMap K C (algebraMap 𝒪 K (↑u⁻¹ : 𝒪))) = 1 := by
    rw [← map_mul, ← map_mul, ← map_mul, Units.mul_inv, map_one, map_one, map_one]
  have := mul_lt_one_of_lt_of_le (not_le.1 hlt) (v_algebraMap_int_le_one hF (↑u⁻¹ : 𝒪))
  rw [h1] at this
  exact lt_irrefl _ this

theorem isUnit_of_not_dvd' (hπ : Irreducible π) {a : 𝒪} (h : ¬ π ∣ a) : IsUnit a := by
  by_contra hu; exact h (ChainAux.dvd_of_not_isUnit hπ hu)

theorem phi_vec (w : C) (a b : K) : phi w (vec a b) = algebraMap K C a - w * algebraMap K C b := by
  simp [phi, vec_apply_zero, vec_apply_one]

theorem v_phi_le_one_of_mem_std (hF : IsAdicFrame π ϖ R) {w : C} (hw1 : Valued.v w ≤ 1) {u : Fin 2 → K}
    (hu : u ∈ stdLattice 𝒪 K) : Valued.v (phi w u) ≤ 1 := by
  obtain ⟨a, ha⟩ := (mem_stdLattice 𝒪 K).1 hu 0
  obtain ⟨b, hb⟩ := (mem_stdLattice 𝒪 K).1 hu 1
  rw [eq_vec u, phi_vec, ← ha, ← hb]
  refine (Valuation.map_sub Valued.v _ _).trans (max_le (v_algebraMap_int_le_one hF a) ?_)
  rw [map_mul, ← one_mul (1 : Γ₀)]
  exact mul_le_mul' hw1 (v_algebraMap_int_le_one hF b)

theorem v_phi_le_of_mem_sigma (hF : IsAdicFrame π ϖ R) {w : C} (hϖw : Valued.v (algebraMap K C ϖ.ϖ) ≤ Valued.v w)
    {u : Fin 2 → K} (hu : u ∈ latticeMap (edgeFlip K ϖ) (stdLattice 𝒪 K)) : Valued.v (phi w u) ≤ Valued.v w := by
  rw [mem_latticeMap] at hu
  obtain ⟨u', hu', rfl⟩ := hu
  obtain ⟨a, ha⟩ := (mem_stdLattice 𝒪 K).1 hu' 0
  obtain ⟨b, hb⟩ := (mem_stdLattice 𝒪 K).1 hu' 1
  rw [eq_vec u', edgeFlip_mulVec_vec hF, phi_vec, ← ha, ← hb, algebraMap_pi_eq hF, map_mul]
  refine (Valuation.map_sub Valued.v _ _).trans (max_le ?_ ?_)
  · rw [map_mul]
    exact (mul_le_mul' hϖw (v_algebraMap_int_le_one hF a)).trans_eq (mul_one _)
  · rw [map_mul]
    exact (mul_le_mul' le_rfl (v_algebraMap_int_le_one hF b)).trans_eq (mul_one _)

theorem v_cL_std (hF : IsAdicFrame π ϖ R) {w : C} (hΩ : w ∈ Omega.upperHalfPlane K C) (hw1 : Valued.v w ≤ 1) :
    Valued.v (cL hF.irreducible w (stdFullLattice K)) = 1 := by
  apply le_antisymm
  · obtain ⟨i, hi⟩ := exists_cL_eq hF.irreducible w (stdFullLattice (𝒪 := 𝒪) K)
    rw [hi]
    exact v_phi_le_one_of_mem_std hF hw1 (basisOf hF.irreducible (stdFullLattice K) i).2
  · have := v_phi_le hF w (stdFullLattice K) (stdBasisVec (𝒪 := 𝒪) K 0)
    have h1 : phi w ((stdBasisVec (𝒪 := 𝒪) K 0 : ↥(stdFullLattice (𝒪 := 𝒪) K).1) : Fin 2 → K) = 1 := by
      show phi w (Pi.single 0 1) = 1
      simp [phi]
    rwa [h1, map_one] at this

theorem vec_zero_one_mem_sigma (hF : IsAdicFrame π ϖ R) :
    (vec (algebraMap 𝒪 K 0) (algebraMap 𝒪 K 1) : Fin 2 → K) ∈ (sigmaLattice (𝒪 := 𝒪) ϖ).1 := by
  show _ ∈ latticeMap (edgeFlip K ϖ) (stdLattice 𝒪 K)
  rw [vec_mem_latticeMap_edgeFlip_iff hF]
  exact dvd_zero π

theorem v_cL_sigma (hF : IsAdicFrame π ϖ R) {w : C} (hΩ : w ∈ Omega.upperHalfPlane K C)
    (hϖw : Valued.v (algebraMap K C ϖ.ϖ) ≤ Valued.v w) :
    Valued.v (cL hF.irreducible w (sigmaLattice ϖ)) = Valued.v w := by
  apply le_antisymm
  · obtain ⟨i, hi⟩ := exists_cL_eq hF.irreducible w (sigmaLattice (𝒪 := 𝒪) ϖ)
    rw [hi]
    exact v_phi_le_of_mem_sigma hF hϖw (basisOf hF.irreducible (sigmaLattice ϖ) i).2
  · have := v_phi_le hF w (sigmaLattice ϖ) ⟨_, vec_zero_one_mem_sigma hF⟩
    have h1 : phi w (vec (algebraMap 𝒪 K 0) (algebraMap 𝒪 K 1) : Fin 2 → K) = -w := by
      rw [phi_vec, map_zero, map_one, map_zero, map_one]; ring
    rwa [Subtype.coe_mk, h1, Valuation.map_neg] at this

theorem clause_one (hF : IsAdicFrame π ϖ R) {w : C}
    (hw : w ∈ affinoid ϖ 0 ∨ (Valued.v (algebraMap K C ϖ.ϖ) < Valued.v w ∧ Valued.v w < 1))
    (hΩ : w ∈ Omega.upperHalfPlane K C) (𝔭 : Ideal R) (h𝔭 : 𝔭 ≠ ⊤)
    (v : ↥(stdFullLattice (𝒪 := 𝒪) K).1) (hv : (v : Fin 2 → K) ∉ (sigmaLattice (𝒪 := 𝒪) ϖ).1) :
    (1 : R) ⊗ₜ[𝒪] v ∉ LinearMap.ker (Psi hF hΩ (stdFullLattice K)) ⊔
      (𝔭 • ⊤ : Submodule R (latticeBaseChange 𝒪 K R (stdFullLattice K))) := by
  have hw1 := v_le_one_of_hw hw
  apply not_mem_ker_sup hF hΩ _ 𝔭 h𝔭
  rw [isUnit_psi_iff, v_cL_std hF hΩ hw1]

  obtain ⟨a, ha⟩ := (mem_stdLattice 𝒪 K).1 v.2 0
  obtain ⟨b, hb⟩ := (mem_stdLattice 𝒪 K).1 v.2 1
  have hv' : (v : Fin 2 → K) = vec (algebraMap 𝒪 K a) (algebraMap 𝒪 K b) := by rw [eq_vec (v : Fin 2 → K), ha, hb]
  have ha_unit : IsUnit a := by
    apply isUnit_of_not_dvd' hF.irreducible
    intro hdvd
    apply hv
    show (v : Fin 2 → K) ∈ latticeMap (edgeFlip K ϖ) (stdLattice 𝒪 K)
    rw [hv', vec_mem_latticeMap_edgeFlip_iff hF]
    exact hdvd
  have hvA : Valued.v (algebraMap K C (algebraMap 𝒪 K a)) = 1 := v_unit_eq_one hF ha_unit
  rw [hv', phi_vec]
  by_cases hlt : Valued.v (w * algebraMap K C (algebraMap 𝒪 K b)) < 1
  · rw [v_sub_eq_of_lt (by rw [hvA]; exact hlt), hvA]
  ·
    push_neg at hlt
    have hwb : Valued.v (w * algebraMap K C (algebraMap 𝒪 K b)) = 1 :=
      le_antisymm (by rw [map_mul, ← one_mul (1 : Γ₀)]; exact mul_le_mul' hw1 (v_algebraMap_int_le_one hF b)) hlt
    have hvw : Valued.v w = 1 := by
      apply le_antisymm hw1
      by_contra h; push_neg at h
      have := mul_lt_one_of_lt_of_le h (v_algebraMap_int_le_one hF b)
      rw [← map_mul, hwb] at this; exact lt_irrefl _ this
    have hvB : Valued.v (algebraMap K C (algebraMap 𝒪 K b)) = 1 := by
      rw [map_mul, hvw, one_mul] at hwb; exact hwb
    have hΩ₀ : w ∈ affinoid ϖ 0 := by
      rcases hw with h | ⟨_, h2⟩
      · exact h
      · exact absurd hvw (ne_of_lt h2)
    have hbK : algebraMap 𝒪 K b ≠ 0 := by
      intro h0; rw [h0, map_zero, map_zero] at hvB; exact zero_ne_one hvB
    have hbC : algebraMap K C (algebraMap 𝒪 K b) ≠ 0 := (map_ne_zero _).2 hbK

    have hid : algebraMap K C (algebraMap 𝒪 K a) - w * algebraMap K C (algebraMap 𝒪 K b) =
        -(algebraMap K C (algebraMap 𝒪 K b)) * (w - algebraMap K C (algebraMap 𝒪 K a / algebraMap 𝒪 K b)) := by
      rw [map_div₀, neg_mul, mul_sub, ← mul_div_assoc, mul_div_cancel_left₀ _ hbC]; ring
    have hint : Valued.v (algebraMap K C (algebraMap 𝒪 K a / algebraMap 𝒪 K b)) ≤
        (Valued.v (algebraMap K C ϖ.ϖ))⁻¹ ^ 0 := by
      rw [pow_zero, map_div₀ (algebraMap K C), Valuation.map_div Valued.v, hvA, hvB, div_one]
    have h1 := hΩ₀.2 _ hint
    rw [pow_zero] at h1
    rw [hid, map_mul, Valuation.map_neg, hvB, one_mul]
    exact le_antisymm (by
      refine (Valuation.map_sub Valued.v _ _).trans (max_le hw1 ?_)
      rw [map_div₀ (algebraMap K C), Valuation.map_div Valued.v, hvA, hvB, div_one]) h1

theorem clause_two (hF : IsAdicFrame π ϖ R) {w : C}
    (hw : w ∈ affinoid ϖ 0 ∨ (Valued.v (algebraMap K C ϖ.ϖ) < Valued.v w ∧ Valued.v w < 1))
    (hΩ : w ∈ Omega.upperHalfPlane K C) (𝔭 : Ideal R) (h𝔭 : 𝔭 ≠ ⊤)
    (v' : ↥(sigmaLattice (𝒪 := 𝒪) ϖ).1)
    (hv' : ¬ ∃ u : ↥(stdFullLattice (𝒪 := 𝒪) K).1, (v' : Fin 2 → K) = (algebraMap 𝒪 K π) • (u : Fin 2 → K)) :
    (1 : R) ⊗ₜ[𝒪] v' ∉ LinearMap.ker (Psi hF hΩ (sigmaLattice ϖ)) ⊔
      (𝔭 • ⊤ : Submodule R (latticeBaseChange 𝒪 K R (sigmaLattice ϖ))) := by
  have hw1 := v_le_one_of_hw hw
  have hϖw := v_varpi_lt_of_hw hw
  apply not_mem_ker_sup hF hΩ _ 𝔭 h𝔭
  rw [isUnit_psi_iff, v_cL_sigma hF hΩ hϖw.le]

  have hmem : (v' : Fin 2 → K) ∈ latticeMap (edgeFlip K ϖ) (stdLattice 𝒪 K) := v'.2
  rw [mem_latticeMap] at hmem
  obtain ⟨u, hu, huv⟩ := hmem
  obtain ⟨a, ha⟩ := (mem_stdLattice 𝒪 K).1 hu 0
  obtain ⟨b, hb⟩ := (mem_stdLattice 𝒪 K).1 hu 1
  have hu' : u = vec (algebraMap 𝒪 K a) (algebraMap 𝒪 K b) := by rw [eq_vec u, ha, hb]
  have hb_unit : IsUnit b := by
    apply isUnit_of_not_dvd' hF.irreducible
    intro hdvd
    apply hv'
    obtain ⟨w₀, hw₀⟩ := (exists_edgeFlip_mulVec_eq_smul_iff hF a b).2 hdvd
    exact ⟨w₀, by rw [← huv, hu', hw₀]⟩
  have hvB : Valued.v (algebraMap K C (algebraMap 𝒪 K b)) = 1 := v_unit_eq_one hF hb_unit
  rw [← huv, hu', edgeFlip_mulVec_vec hF, phi_vec, map_mul, algebraMap_pi_eq hF]

  have hlt : Valued.v (algebraMap K C ϖ.ϖ * algebraMap K C (algebraMap 𝒪 K a)) <
      Valued.v (w * algebraMap K C (algebraMap 𝒪 K b)) := by
    rw [map_mul, map_mul, hvB, mul_one]
    calc Valued.v (algebraMap K C ϖ.ϖ) * Valued.v (algebraMap K C (algebraMap 𝒪 K a))
        ≤ Valued.v (algebraMap K C ϖ.ϖ) * 1 := mul_le_mul' le_rfl (v_algebraMap_int_le_one hF a)
      _ = Valued.v (algebraMap K C ϖ.ϖ) := mul_one _
      _ < Valued.v w := hϖw
  rw [Valuation.map_sub_swap, v_sub_eq_of_lt hlt, map_mul, hvB, mul_one]

end Nondeg
p2m_reactivate "P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld.FormalOmega P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld.FormalOmega.T3Aux"

section Point

variable {𝒪 : Type} [CommRing 𝒪] [IsDomain 𝒪] [IsDiscreteValuationRing 𝒪] {K : Type} [Field K] [Algebra 𝒪 K]
  [IsFractionRing 𝒪 K] {π : 𝒪}
  {C : Type} [Field C] [Algebra K C] {Γ₀ : Type} [LinearOrderedCommGroupWithZero Γ₀] [Valued C Γ₀]
  {R : Type} [CommRing R] [Algebra 𝒪 R] [Algebra R C] [Algebra 𝒪 C] [IsScalarTower 𝒪 R C] [IsScalarTower 𝒪 K C]
  {ϖ : PseudoUniformizer K C}

noncomputable def kernelDatum (hF : IsAdicFrame π ϖ R) {w : C}
    (hw : w ∈ affinoid ϖ 0 ∨ (Valued.v (algebraMap K C ϖ.ϖ) < Valued.v w ∧ Valued.v w < 1)) :
    DeligneDatum (K := K) π R where
  line L := LinearMap.ker (Psi hF (mem_upper_of_hw hF hw) L)
  invertible L := invertible_quot hF (mem_upper_of_hw hF hw) L
  mono h := ker_mono hF (mem_upper_of_hw hF hw) h
  homothety c M := ker_homothety hF (mem_upper_of_hw hF hw) c M
  nondeg 𝔭 h𝔭 := ⟨sigmaLattice ϖ, stdFullLattice K, latticeMap_edgeFlip_le hF,
    fun v => smul_mem_latticeMap_edgeFlip hF v.2,
    fun v hv => clause_one hF hw (mem_upper_of_hw hF hw) 𝔭 h𝔭.ne_top v hv,
    fun v' hv' => clause_two hF hw (mem_upper_of_hw hF hw) 𝔭 h𝔭.ne_top v' hv'⟩

noncomputable def kernelPoint (hF : IsAdicFrame π ϖ R) {w : C}
    (hw : w ∈ affinoid ϖ 0 ∨ (Valued.v (algebraMap K C ϖ.ϖ) < Valued.v w ∧ Valued.v w < 1)) : AdicPoint K π R where
  pt n := DeligneDatum.map π (Ideal.Quotient.mkₐ 𝒪 (Ideal.span {algebraMap 𝒪 R π ^ (n + 1)})) (kernelDatum hF hw)
  compat n := by
    have hc : (modPowTransition π R n).comp (Ideal.Quotient.mkₐ 𝒪 (Ideal.span {algebraMap 𝒪 R π ^ (n + 1 + 1)})) =
        Ideal.Quotient.mkₐ 𝒪 (Ideal.span {algebraMap 𝒪 R π ^ (n + 1)}) := by
      apply AlgHom.ext
      intro r
      exact modPowTransition_mk n r
    have := (Omega K π).map_comp (Ideal.Quotient.mkₐ 𝒪 (Ideal.span {algebraMap 𝒪 R π ^ (n + 1 + 1)}))
      (modPowTransition π R n) (kernelDatum hF hw)
    rw [hc] at this
    exact this.symm

end Point
p2m_reactivate "P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld.FormalOmega P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld.FormalOmega.T3Aux"

end CerednikDrinfeld.FormalOmega.SurjAux
p2m_reactivate "P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld.FormalOmega P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld.FormalOmega.T3Aux"
p2m_reactivate "P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld.FormalOmega P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld.FormalOmega.T3Aux"
p2m_reactivate "P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld.FormalOmega P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld.FormalOmega.T3Aux"

namespace CerednikDrinfeld
p2m_export "CerednikDrinfeld" "Omega.moebius Omega.pmoebius Omega.pmoebius_mk Omega.upperHalfPlane Omega.mem_upperHalfPlane_iff"
namespace FormalOmega
p2m_export "CerednikDrinfeld.FormalOmega" "IsAdicFrame DeligneDatum.VertexNondegAt DeligneDatum.EdgeNondegAt DeligneDatum.InEdgeChart modPow span_pow_succ_le modPowTransition AdicPoint stdFullLattice stdBasisVec coordToTensor AdicPoint.mem_stdLine_iff AdicPoint.act_pt AdicPoint.lineC AdicPoint.vecCons_toOmega_mem edgeFlip edgeFlip_mulVec coe_ofEq_apply coe_latticeMapEquiv_apply actBaseChange_tmul rTensor_one_tmul rTensor_smul_left DeligneDatum.map Omega latticeBaseChange inclBaseChange latticeMapEquiv FullLattice.act actBaseChange DeligneDatum lineBaseChange"
namespace T2bsAux
p2m_open "CerednikDrinfeld.FormalOmega CerednikDrinfeld"

open TensorProduct CerednikDrinfeld.FormalOmega.T3Aux CerednikDrinfeld.Omega

variable {𝒪 : Type} [CommRing 𝒪] [IsDomain 𝒪] [IsDiscreteValuationRing 𝒪] {K : Type} [Field K] [Algebra 𝒪 K]
  [IsFractionRing 𝒪 K] {π : 𝒪}
  {C : Type} [Field C] [Algebra K C] [DecidableEq C] {Γ₀ : Type} [LinearOrderedCommGroupWithZero Γ₀] [Valued C Γ₀]
  {R : Type} [CommRing R] [Algebra 𝒪 R] [Algebra R C] [Algebra 𝒪 C] [IsScalarTower 𝒪 R C] [IsScalarTower 𝒪 K C]

theorem functional_coordEquiv_symm (Ψ : latticeBaseChange 𝒪 K R (stdFullLattice K) →ₗ[R] R) (u : Fin 2 → R) :
    Ψ ((coordEquiv (𝒪 := 𝒪) K R).symm u) =
      Ψ ((1 : R) ⊗ₜ[𝒪] stdBasisVec (𝒪 := 𝒪) K 0) * u 0 + Ψ ((1 : R) ⊗ₜ[𝒪] stdBasisVec (𝒪 := 𝒪) K 1) * u 1 := by
  rw [coordEquiv_symm_apply, Fin.sum_univ_two, map_add]
  have h : ∀ i, Ψ (u i ⊗ₜ[𝒪] stdBasisVec (𝒪 := 𝒪) K i) = Ψ ((1 : R) ⊗ₜ[𝒪] stdBasisVec (𝒪 := 𝒪) K i) * u i := by
    intro i
    have : u i ⊗ₜ[𝒪] stdBasisVec (𝒪 := 𝒪) K i = u i • ((1 : R) ⊗ₜ[𝒪] stdBasisVec (𝒪 := 𝒪) K i) := by
      rw [smul_tmul', smul_eq_mul, mul_one]
    rw [this, map_smul, smul_eq_mul, mul_comm]
  rw [h 0, h 1]

theorem toOmega_of_kernel_datum
    (ϖ : PseudoUniformizer K C) (hF : IsAdicFrame π ϖ R)
    (d : DeligneDatum (K := K) π R)
    (Ψ : latticeBaseChange 𝒪 K R (stdFullLattice K) →ₗ[R] R)
    (hline : d.line (stdFullLattice K) = LinearMap.ker Ψ)
    (hone : ∃ k₀, Ψ k₀ = 1)
    (t : C) (ht : t ≠ 0) (w : C) (wR : R) (hwR : algebraMap R C wR = w)
    (hΨ0 : algebraMap R C (Ψ ((1 : R) ⊗ₜ[𝒪] stdBasisVec (𝒪 := 𝒪) K 0)) = t)
    (hΨ1 : algebraMap R C (Ψ ((1 : R) ⊗ₜ[𝒪] stdBasisVec (𝒪 := 𝒪) K 1)) = -(t * w))
    (x : AdicPoint K π R)
    (hx : ∀ n, x.pt n = DeligneDatum.map π (Ideal.Quotient.mkₐ 𝒪 (Ideal.span {algebraMap 𝒪 R π ^ (n + 1)})) d) :
    x.toOmega C = w := by
  classical
  set a₀ := Ψ ((1 : R) ⊗ₜ[𝒪] stdBasisVec (𝒪 := 𝒪) K 0) with ha₀
  set a₁ := Ψ ((1 : R) ⊗ₜ[𝒪] stdBasisVec (𝒪 := 𝒪) K 1) with ha₁

  have ha : a₁ = -(a₀ * wR) := hF.injective (by rw [map_neg, map_mul, hΨ0, hwR, hΨ1])

  have hcoord : ∀ (n : ℕ) (u : Fin 2 → R),
      (fun i => Ideal.Quotient.mk (Ideal.span {algebraMap 𝒪 R π ^ (n + 1)}) (u i)) ∈ lineCoord x n ↔
        a₀ * u 0 + a₁ * u 1 ∈ Ideal.span {algebraMap 𝒪 R π ^ (n + 1)} := by
    intro n u
    set I := Ideal.span {algebraMap 𝒪 R π ^ (n + 1)} with hI
    have hlc : (lineCoord x n : Set (Fin 2 → R ⧸ I)) = Submodule.span (R ⧸ I)
        ((fun y : Fin 2 → R => fun i => Ideal.Quotient.mkₐ 𝒪 I (y i)) ''
          ((LinearMap.ker Ψ).map (coordEquiv (𝒪 := 𝒪) K R).toLinearMap)) := by
      rw [lineCoord, hx n, ← hline]
      exact coe_map_coordEquiv_lineBaseChange (Ideal.Quotient.mkₐ 𝒪 I) (d.line (stdFullLattice K))
    have hmemker : ∀ y : Fin 2 → R, y ∈ (LinearMap.ker Ψ).map (coordEquiv (𝒪 := 𝒪) K R).toLinearMap ↔
        a₀ * y 0 + a₁ * y 1 = 0 := by
      intro y
      rw [Submodule.mem_map_equiv, LinearMap.mem_ker, functional_coordEquiv_symm]
    constructor
    · intro hu
      have hu' : (fun i => Ideal.Quotient.mk I (u i)) ∈ (lineCoord x n : Set (Fin 2 → R ⧸ I)) := hu
      rw [hlc] at hu'

      have key : ∀ z ∈ Submodule.span (R ⧸ I) ((fun y : Fin 2 → R => fun i => Ideal.Quotient.mkₐ 𝒪 I (y i)) ''
          ((LinearMap.ker Ψ).map (coordEquiv (𝒪 := 𝒪) K R).toLinearMap)),
          Ideal.Quotient.mk I a₀ * z 0 + Ideal.Quotient.mk I a₁ * z 1 = 0 := by
        intro z hz
        induction hz using Submodule.span_induction with
        | mem z hz =>
          obtain ⟨y, hy, rfl⟩ := hz
          have := (hmemker y).mp hy
          show Ideal.Quotient.mk I a₀ * Ideal.Quotient.mk I (y 0) + Ideal.Quotient.mk I a₁ * Ideal.Quotient.mk I (y 1) = 0
          rw [← map_mul, ← map_mul, ← map_add, this, map_zero]
        | zero => simp
        | add z z' _ _ hz hz' => simp only [Pi.add_apply, mul_add]; rw [add_add_add_comm, hz, hz', add_zero]
        | smul r z _ hz =>
          simp only [Pi.smul_apply, smul_eq_mul]
          have : Ideal.Quotient.mk I a₀ * (r * z 0) + Ideal.Quotient.mk I a₁ * (r * z 1) =
              r * (Ideal.Quotient.mk I a₀ * z 0 + Ideal.Quotient.mk I a₁ * z 1) := by ring
          rw [this, hz, mul_zero]
      have := key _ hu'
      rw [← Ideal.Quotient.eq_zero_iff_mem, map_add, map_mul, map_mul]
      exact this
    · intro hu
      obtain ⟨k₀, hk₀⟩ := hone
      set k : Fin 2 → R := coordEquiv (𝒪 := 𝒪) K R k₀ with hk
      have hk1 : a₀ * k 0 + a₁ * k 1 = 1 := by
        rw [← hk₀, hk, ← functional_coordEquiv_symm, LinearEquiv.symm_apply_apply]
      set r := a₀ * u 0 + a₁ * u 1 with hr

      have hy : (u - r • k) ∈ (LinearMap.ker Ψ).map (coordEquiv (𝒪 := 𝒪) K R).toLinearMap := by
        rw [hmemker]
        simp only [Pi.sub_apply, Pi.smul_apply, smul_eq_mul]
        calc a₀ * (u 0 - r * k 0) + a₁ * (u 1 - r * k 1) = (a₀ * u 0 + a₁ * u 1) - r * (a₀ * k 0 + a₁ * k 1) := by ring
          _ = 0 := by rw [hk1, ← hr, mul_one, sub_self]
      have : (fun i => Ideal.Quotient.mk I (u i)) = fun i => Ideal.Quotient.mkₐ 𝒪 I ((u - r • k) i) := by
        funext i
        rw [Ideal.Quotient.mkₐ_eq_mk, Pi.sub_apply, Pi.smul_apply, smul_eq_mul, map_sub, map_mul,
          Ideal.Quotient.eq_zero_iff_mem.mpr hu, zero_mul, sub_zero]
      show (fun i => Ideal.Quotient.mk I (u i)) ∈ (lineCoord x n : Set (Fin 2 → R ⧸ I))
      rw [hlc, this]
      exact Submodule.subset_span ⟨_, hy, rfl⟩

  have hstd : x.stdLine = Submodule.span R {vec wR 1} := by
    ext u
    rw [mem_stdLine_iff_lineCoord, mem_span_vec_one_iff']
    constructor
    · intro h
      have h0 : a₀ * u 0 + a₁ * u 1 = 0 := eq_zero_of_forall_mem hF _ (fun n => (hcoord n u).mp (h n))
      rw [ha] at h0
      have : a₀ * (u 0 - wR * u 1) = 0 := by rw [← h0]; ring
      have ha0 : a₀ ≠ 0 := fun h' => ht (by rw [← hΨ0, h', map_zero])
      have hC : algebraMap R C a₀ * algebraMap R C (u 0 - wR * u 1) = 0 := by rw [← map_mul, this, map_zero]
      rw [hΨ0] at hC
      have h' : u 0 - wR * u 1 = 0 := hF.injective (by rw [map_zero]; exact (mul_eq_zero.mp hC).resolve_left ht)
      exact sub_eq_zero.mp h'
    · intro h n
      rw [hcoord, h, ha]
      have : a₀ * (wR * u 1) + -(a₀ * wR) * u 1 = 0 := by ring
      rw [this]; exact zero_mem _

  have hlineC : x.lineC C = Submodule.span C {vec w 1} := by
    rw [lineC_eq_of_stdLine_eq x _ hstd, algebraMap_vec, map_one, hwR]
  have hmem : (![w, 1] : Fin 2 → C) ∈ x.lineC C := by
    rw [hlineC, vecLit_eq_vec, mem_span_vec_one_iff']; simp
  have huniq : ∃! z : C, (![z, 1] : Fin 2 → C) ∈ x.lineC C := by
    refine ⟨w, hmem, fun z hz => ?_⟩
    rw [hlineC, vecLit_eq_vec, mem_span_vec_one_iff'] at hz
    simpa using hz
  exact huniq.unique (AdicPoint.vecCons_toOmega_mem C x huniq) hmem

end CerednikDrinfeld.FormalOmega.T2bsAux
p2m_reactivate "P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld.FormalOmega P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld.FormalOmega.T3Aux"
p2m_reactivate "P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld.FormalOmega P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld.FormalOmega.T3Aux"
p2m_reactivate "P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld.FormalOmega P2MW.S_CerednikDrinfeld_FormalOmega_AdicPoint_exists_toOmega_eq_of_mem_affinoid_zero_or_lt.CerednikDrinfeld.FormalOmega.T3Aux"

theorem solution
    {𝒪 : Type} [CommRing 𝒪] [IsDomain 𝒪] [IsDiscreteValuationRing 𝒪]
    {K : Type} [Field K] [Algebra 𝒪 K] [IsFractionRing 𝒪 K] {π : 𝒪}
    {C : Type} [Field C] [Algebra K C] [DecidableEq C] {Γ₀ : Type} [LinearOrderedCommGroupWithZero Γ₀] [Valued C Γ₀]
    {R : Type} [CommRing R] [Algebra 𝒪 R] [Algebra R C] [Algebra 𝒪 C] [IsScalarTower 𝒪 R C] [IsScalarTower 𝒪 K C]
    (ϖ : PseudoUniformizer K C) (hF : IsAdicFrame π ϖ R) (w : C)
    (hw : w ∈ affinoid ϖ 0 ∨ (Valued.v (algebraMap K C ϖ.ϖ) < Valued.v w ∧ Valued.v w < 1)) :
    ∃ x : AdicPoint K π R, x.toOmega C = w := by
  classical
  have hΩ := CerednikDrinfeld.FormalOmega.SurjAux.mem_upper_of_hw hF hw
  have hw1 := CerednikDrinfeld.FormalOmega.SurjAux.v_le_one_of_hw hw
  refine ⟨CerednikDrinfeld.FormalOmega.SurjAux.kernelPoint hF hw, ?_⟩
  obtain ⟨v₁, hv₁⟩ := CerednikDrinfeld.FormalOmega.SurjAux.exists_psi_eq_one hF hΩ (stdFullLattice K)
  refine CerednikDrinfeld.FormalOmega.T2bsAux.toOmega_of_kernel_datum ϖ hF
    (CerednikDrinfeld.FormalOmega.SurjAux.kernelDatum hF hw)
    (CerednikDrinfeld.FormalOmega.SurjAux.Psi hF hΩ (stdFullLattice K)) rfl
    ⟨(1 : R) ⊗ₜ[𝒪] v₁, by rw [CerednikDrinfeld.FormalOmega.SurjAux.Psi_tmul, one_mul, hv₁]⟩
    ((CerednikDrinfeld.FormalOmega.SurjAux.cL hF.irreducible w (stdFullLattice K))⁻¹)
    (inv_ne_zero (CerednikDrinfeld.FormalOmega.SurjAux.cL_ne_zero hF hΩ _)) w
    (CerednikDrinfeld.FormalOmega.SurjAux.toR hF w hw1) (CerednikDrinfeld.FormalOmega.SurjAux.algebraMap_toR hF w hw1)
    ?_ ?_ _ (fun n => rfl)
  · rw [CerednikDrinfeld.FormalOmega.SurjAux.algebraMap_Psi_tmul, map_one, one_mul]
    have : CerednikDrinfeld.FormalOmega.SurjAux.phi w
        ((stdBasisVec (𝒪 := 𝒪) K 0 : ↥(stdFullLattice (𝒪 := 𝒪) K).1) : Fin 2 → K) = 1 := by
      show CerednikDrinfeld.FormalOmega.SurjAux.phi w (Pi.single 0 1) = 1
      simp [CerednikDrinfeld.FormalOmega.SurjAux.phi]
    rw [this, mul_one]
  · rw [CerednikDrinfeld.FormalOmega.SurjAux.algebraMap_Psi_tmul, map_one, one_mul]
    have : CerednikDrinfeld.FormalOmega.SurjAux.phi w
        ((stdBasisVec (𝒪 := 𝒪) K 1 : ↥(stdFullLattice (𝒪 := 𝒪) K).1) : Fin 2 → K) = -w := by
      show CerednikDrinfeld.FormalOmega.SurjAux.phi w (Pi.single 1 1) = -w
      simp [CerednikDrinfeld.FormalOmega.SurjAux.phi]
    rw [this]
    ring
