module
public import Definitions.Def_AlgebraicCurve_DivisorClassGroup
public import Definitions.Def_AlgebraicCurve_IsCurveOver
public import Definitions.Def_CerednikDrinfeld_MumfordPeriod
public import Definitions.Def_AlgebraicCurve_TotallyDegenerateCovering_Hom
public import P2M.Util
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_AlgebraicCurve_Divisor_degZero_le_closure_single_sub_single_of_surjective

set_option autoImplicit false

p2m_open "AlgebraicCurve P2MW.S_AlgebraicCurve_Divisor_degZero_le_closure_single_sub_single_of_surjective.AlgebraicCurve CerednikDrinfeld P2MW.S_AlgebraicCurve_Divisor_degZero_le_closure_single_sub_single_of_surjective.CerednikDrinfeld CerednikDrinfeld.Mumford P2MW.S_AlgebraicCurve_Divisor_degZero_le_closure_single_sub_single_of_surjective.CerednikDrinfeld.Mumford ModularCurve"

namespace AlgebraicCurve
p2m_export "AlgebraicCurve" "Place Place.deg Divisor Divisor.degZero IsCurveOver IsCurveOver.finiteResidue"
namespace Divisor
p2m_export "AlgebraicCurve.Divisor" "degree degree_single degZero mem_degZero smul_single"
p2m_open "AlgebraicCurve.Divisor AlgebraicCurve"

theorem degree_eq_sum_of_deg_eq_one {K F : Type} [Field K] [Field F] [Algebra K F]
    (hdeg : ∀ v : Place K F, v.deg = 1) (D : Divisor K F) :
    degree D = ∑ v ∈ D.support, D v := by
  conv_lhs => rw [← Finsupp.sum_single D]
  rw [Finsupp.sum, map_sum]
  refine Finset.sum_congr rfl fun v _ => ?_
  rw [degree_single, hdeg, Nat.cast_one, mul_one]

theorem eq_sum_smul_single_sub_single {K F : Type} [Field K] [Field F] [Algebra K F]
    (D : Divisor K F) (w₀ : Place K F) :
    D = ∑ v ∈ D.support, D v • (Finsupp.single v (1 : ℤ) - Finsupp.single w₀ 1) +
      (∑ v ∈ D.support, D v) • Finsupp.single w₀ (1 : ℤ) := by
  have h : ∀ v : Place K F, D v • (Finsupp.single v (1 : ℤ) - Finsupp.single w₀ 1) =
      Finsupp.single v (D v) - D v • Finsupp.single w₀ (1 : ℤ) := fun v => by
    rw [smul_sub, Finsupp.smul_single, smul_eq_mul, mul_one]
  simp_rw [h]
  rw [Finset.sum_sub_distrib, ← Finset.sum_smul, sub_add_cancel]
  exact (Finsupp.sum_single D).symm

theorem degZero_le_closure_single_sub_single {K F : Type} [Field K] [Field F] [Algebra K F]
    (hdeg : ∀ v : Place K F, v.deg = 1) :
    Divisor.degZero (K := K) (F := F) ≤
      AddSubgroup.closure {D : Divisor K F | ∃ v w : Place K F, D = Finsupp.single v 1 - Finsupp.single w 1} := by
  intro D hD
  rw [mem_degZero, degree_eq_sum_of_deg_eq_one hdeg] at hD
  by_cases hsupp : D.support = ∅
  · rw [Finsupp.support_eq_empty.1 hsupp]; exact AddSubgroup.zero_mem _
  obtain ⟨w₀, -⟩ := Finset.nonempty_of_ne_empty hsupp
  rw [eq_sum_smul_single_sub_single D w₀, hD, zero_smul, add_zero]
  refine AddSubgroup.sum_mem _ fun v _ => AddSubgroup.zsmul_mem _ ?_ _
  exact AddSubgroup.subset_closure (show Finsupp.single v (1 : ℤ) - Finsupp.single w₀ 1 ∈
    {D : Divisor K F | ∃ v w : Place K F, D = Finsupp.single v 1 - Finsupp.single w 1} from ⟨v, w₀, rfl⟩)

end AlgebraicCurve.Divisor

namespace AlgebraicCurve
p2m_export "AlgebraicCurve" "Place Place.deg Divisor Divisor.degZero IsCurveOver IsCurveOver.finiteResidue"
namespace Place
p2m_export "AlgebraicCurve.Place" "ext ResidueField deg"
p2m_open "AlgebraicCurve.Place AlgebraicCurve"

theorem deg_eq_one_of_isAlgClosed {K F : Type} [Field K] [Field F] [Algebra K F] [IsAlgClosed K] [IsCurveOver K F]
    (v : Place K F) : v.deg = 1 := by
  haveI : Module.Finite K v.ResidueField := IsCurveOver.finiteResidue v
  have e : K ≃ₐ[K] v.ResidueField :=
    AlgEquiv.ofBijective (Algebra.ofId K v.ResidueField) IsAlgClosed.algebraMap_bijective_of_isIntegral
  unfold Place.deg
  rw [← e.toLinearEquiv.finrank_eq, Module.finrank_self]

end AlgebraicCurve.Place

namespace CerednikDrinfeld
p2m_export "CerednikDrinfeld" "Mumford.PeriodDatum DegeneracyData ribbonKernel"
namespace Mumford
p2m_export "CerednikDrinfeld.Mumford" "PeriodDatum"
namespace PeriodDatum
p2m_export "CerednikDrinfeld.Mumford.PeriodDatum" "TorusPoints QL_apply periodLattice Q_symm Q"
p2m_open "CerednikDrinfeld.Mumford.PeriodDatum CerednikDrinfeld.Mumford CerednikDrinfeld"

end CerednikDrinfeld.Mumford.PeriodDatum

theorem solution
    (K F : Type) [Field K] [Field F] [Algebra K F] [IsAlgClosed K] [IsCurveOver K F]
    (X : Type) (pt : X → Place K F) (hpt : Function.Surjective pt) :
    Divisor.degZero (K := K) (F := F) ≤
      AddSubgroup.closure {D : Divisor K F | ∃ a b : X, D = Finsupp.single (pt a) 1 - Finsupp.single (pt b) 1} := by
  refine (AlgebraicCurve.Divisor.degZero_le_closure_single_sub_single
    (fun v => AlgebraicCurve.Place.deg_eq_one_of_isAlgClosed v)).trans (AddSubgroup.closure_mono ?_)
  rintro D ⟨v, w, rfl⟩
  obtain ⟨a, rfl⟩ := hpt v
  obtain ⟨b, rfl⟩ := hpt w
  exact ⟨a, b, rfl⟩
