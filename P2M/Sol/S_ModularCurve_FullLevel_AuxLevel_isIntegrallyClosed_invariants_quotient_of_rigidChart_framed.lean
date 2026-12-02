import Definitions.Def_ModularCurve_FullLevelSemistableCovering
import Definitions.Def_ModularCurve_SupersingularNodePlaces
import Definitions.Def_AlgebraicCurve_ConstantReduction
import Definitions.Def_FLTPrelim_Ramification
import Definitions.Def_AlgebraicCurve_RegularProlongation
import Definitions.Def_AlgebraicCurve_ResidueDiscs
import Definitions.Def_ModularCurve_PlaceWidthChar
import Definitions.Def_ModularCurve_FullLevelSemistableCoveringW2
import Definitions.Def_ModularCurve_UVCrossingModel
import Definitions.Def_AlgebraicCurve_TwoChartIntegralModel
import Definitions.Def_ModularCurve_X1
import Definitions.Def_ModularCurve_SupersingularModuli
import Definitions.Def_ModularCurve_FullLevelJacobian
import Definitions.Def_DrinfeldCurve_CoordRing
import Definitions.Def_ModularCurve_FullLevelLevelAutAt
import Definitions.Def_ModularCurve_RigidDescentHyps
import Mathlib
import Theorems.Thm_IsGaloisGroup_isIntegrallyClosed_of_isIntegrallyClosed
import Theorems.Thm_DrinfeldCurve_isDedekindDomain_coordRing
import Definitions.Def_DrinfeldCurve_FunctionField
import Theorems.Thm_DrinfeldCurve_algebraMap_mem_quotField_iff_forall_muAction_eq_and_exists_of_mem_quotField
import Theorems.Thm_MulSemiringAction_mem_of_forall_smul_sub_mem_and_exists_forall_smul_sub_mem_of_forall_sup_smul_eq_top
import Theorems.Thm_Algebra_FormallySmooth_sup_eq_top_of_mem_minimalPrimes_span_of_isDiscreteValuationRing
import Theorems.Thm_ModularCurve_FullLevel_AuxLevel_isLevelAutAt_unique_mul_one_of_exists_ringHom
import Theorems.Thm_ModularCurve_FullLevel_AuxLevel_exists_finite_subgroup_forall_mem_iff_exists_isLevelAutAt_of_exists_ringHom
import Theorems.Thm_ModularCurve_FullLevel_AuxLevel_exists_isLevelAutAt_of_mem_gamma0_of_exists_ringHom
import Theorems.Thm_ModularCurve_qExpand_coeffEmb_mem_laurentBaseChange_xHFunctionField_of_mem_modularFunctionFieldFull
import Theorems.Thm_ModularCurve_FullLevel_AuxLevel_finite_and_natCard_dvd_of_eq_closure_isLevelAutAt_gamma
import Theorems.Thm_IsGaloisGroup_finitePresentation_and_smooth_invariants_typeZero_of_isUnit_natCard_of_smooth_fibers
import Theorems.Thm_ModularCurve_FullLevel_AuxLevel_exists_quotField_ringHom_invariants_of_rigidChart_framed
import P2M.Util
namespace P2MW.S_ModularCurve_FullLevel_AuxLevel_isIntegrallyClosed_invariants_quotient_of_rigidChart_framed
attribute [-instance] ModularCurve.instFiniteProjectiveLine ModularCurve.unimodularRowSetoid ModularCurve.PhiGen.instNeZeroPhiGenCosetA ModularCurve.instIsDomainTensorProduct AlgebraicClosure.Rat.isGalois AlgebraicCurve.Place.instIsPrimeCenter AlgebraicCurve.Place.instIsFractionRingIntegralClosureAt AlgebraicCurve.Place.instIsTorsionFreeSubtypeMemValuationSubringToValuationSubringIntegralClosureAt AlgebraicCurve.Place.instIsDedekindDomainIntegralClosureAt AlgebraicCurve.Place.instFiniteSubtypeMemValuationSubringToValuationSubringIntegralClosureAt
attribute [-simp] ModularForm.val_heckeDiagMatrix ModularForm.heckeU_zero ModularForm.heckeU_zero_left ModularForm.heckeT_zero ModularForm.val_heckeMatrix ModularForm.heckeMatrix_zero ModularForm.heckeT_zero_left ModularForm.heckeDiagMatrix_zero ModularForm.val_upperTriangularGL ModularCurve.qExpandAlgHomC_apply ModularCurve.ProjectiveLine.map_mk ModularCurve.evalAtJqN_X ModularCurve.qTwistFun_coeff ModularCurve.swapBivar_C_X ModularCurve.PhiGen.cosetA_succ ModularCurve.qTwist_coeff ModularCurve.PhiGen.cosetB_zero ModularCurve.PhiGen.cosetA_zero ModularCurve.qTwist_single ModularCurve.swapBivar_X ModularCurve.aeval_toRingHom_X ModularCurve.PhiGen.cosetB_succ ModularCurve.coe_baseChangeEquiv_apply ModularCurve.baseChangeHom_tmul ModularCurve.coe_cuspidalDivisor₀ AlgebraicCurve.Place.placeOfPrime_toValuationSubring AlgebraicCurve.Place.mem_fiberOver AlgebraicCurve.Place.fiberEquiv_symm_apply AlgebraicCurve.Place.fiberEquiv_apply AlgebraicCurve.Place.centerHeightOneSpectrum_asIdeal ModularCurve.eisensteinNumerator_nineteen ModularCurve.eisensteinNumerator_seventeen ModularCurve.eisensteinNumerator_eleven ModularCurve.eisensteinNumerator_five ModularCurve.eisensteinNumerator_seven ModularCurve.eisensteinNumerator_twentythree ModularCurve.eisensteinNumerator_thirteen ModularCurve.constantCoeff_dedekindEtaUnitQ

set_option autoImplicit false
set_option synthInstance.maxHeartbeats 3200000
set_option maxHeartbeats 51200000

namespace C3GlueKit
namespace BC
open DrinfeldCurve MvPolynomial

variable (q : ℕ) [Fact q.Prime] {κ₀ κ : Type} [Field κ₀] [Field κ]
  [Algebra (GaloisField q 2) κ₀] [Algebra (GaloisField q 2) κ]

theorem map_drinfeldPoly (e : κ₀ →+* κ) : MvPolynomial.map e (drinfeldPoly q κ₀) = drinfeldPoly q κ := by
  simp [drinfeldPoly, MvPolynomial.map_X]

theorem map_drinfeldPoly_sub_one (e : κ₀ →+* κ) :
    MvPolynomial.map e (drinfeldPoly q κ₀ - 1) = drinfeldPoly q κ - 1 := by
  rw [map_sub, map_one, map_drinfeldPoly]

noncomputable def bc (e : κ₀ →+* κ) : CoordRing q κ₀ →+* CoordRing q κ :=
  Ideal.Quotient.lift (drinfeldIdeal q κ₀) ((mk q κ).toRingHom.comp (MvPolynomial.map e)) (by
    intro a ha
    rw [drinfeldIdeal, Ideal.mem_span_singleton'] at ha
    obtain ⟨b, rfl⟩ := ha
    rw [RingHom.comp_apply, map_mul, map_drinfeldPoly_sub_one]
    show mk q κ (MvPolynomial.map e b * (drinfeldPoly q κ - 1)) = 0
    rw [map_mul]
    have : mk q κ (drinfeldPoly q κ - 1) = 0 := by rw [map_sub, map_one, mk_drinfeldPoly, sub_self]
    rw [this, mul_zero])

theorem bc_mk (e : κ₀ →+* κ) (f : MvPolynomial (Fin 2) κ₀) : bc q e (mk q κ₀ f) = mk q κ (MvPolynomial.map e f) := rfl

theorem bc_comp (e : κ₀ →+* κ) {κ₁ : Type} [Field κ₁] [Algebra (GaloisField q 2) κ₁] (e' : κ →+* κ₁) (a : CoordRing q κ₀) :
    bc q e' (bc q e a) = bc q (e'.comp e) a := by
  obtain ⟨f, rfl⟩ := mk_surjective q κ₀ a
  rw [bc_mk, bc_mk, bc_mk, MvPolynomial.map_map]

theorem bc_id (a : CoordRing q κ₀) : bc q (RingHom.id κ₀) a = a := by
  obtain ⟨f, rfl⟩ := mk_surjective q κ₀ a
  rw [bc_mk, MvPolynomial.map_id]

noncomputable def bcEquiv (e : κ₀ ≃+* κ) : CoordRing q κ₀ ≃+* CoordRing q κ :=
  RingEquiv.ofRingHom (bc q (e : κ₀ →+* κ)) (bc q (e.symm : κ →+* κ₀))
    (by ext a; rw [RingHom.comp_apply, bc_comp, RingHom.id_apply]; convert bc_id q a; ext c; simp)
    (by ext a; rw [RingHom.comp_apply, bc_comp, RingHom.id_apply]; convert bc_id q a; ext c; simp)

end BC
end C3GlueKit

namespace C3GlueKit
open IsLocalRing

section residueIso
variable {K L : Type*} [Field K] [Field L] [Algebra K L]

def comapIncl (A : ValuationSubring L) : ↥(A.comap (algebraMap K L)) →+* ↥A where
  toFun a := ⟨algebraMap K L a, a.2⟩
  map_one' := Subtype.ext (by simp)
  map_mul' a b := Subtype.ext (by simp)
  map_zero' := Subtype.ext (by simp)
  map_add' a b := Subtype.ext (by simp)

@[scoped simp] theorem coe_comapIncl (A : ValuationSubring L) (a : ↥(A.comap (algebraMap K L))) :
    ((comapIncl A a : ↥A) : L) = algebraMap K L a := rfl

scoped instance isLocalHom_comapIncl (A : ValuationSubring L) : IsLocalHom (comapIncl (K := K) A) := by
  constructor
  intro a ha
  have ha0 : (a : K) ≠ 0 := by
    intro h
    apply ha.ne_zero
    apply Subtype.ext
    show algebraMap K L a = 0
    rw [h, map_zero]
  obtain ⟨u, hu⟩ := ha
  have hinvA : (algebraMap K L a)⁻¹ ∈ A := by
    have h1 : ((u⁻¹ : (↥A)ˣ) : ↥A) * (comapIncl A a) = 1 := by rw [← hu, Units.inv_mul]
    have h2 : (((u⁻¹ : (↥A)ˣ) : ↥A) : L) * algebraMap K L a = 1 := by
      have := congrArg (fun z : ↥A => (z : L)) h1; simpa using this
    have h3 : (((u⁻¹ : (↥A)ˣ) : ↥A) : L) = (algebraMap K L a)⁻¹ :=
      eq_inv_of_mul_eq_one_left h2
    rw [← h3]; exact ((u⁻¹ : (↥A)ˣ) : ↥A).2
  have hinv : (a : K)⁻¹ ∈ A.comap (algebraMap K L) := by
    show algebraMap K L (a : K)⁻¹ ∈ A
    rw [map_inv₀]; exact hinvA
  refine isUnit_iff_exists_inv.mpr ⟨⟨(a : K)⁻¹, hinv⟩, Subtype.ext ?_⟩
  show (a : K) * (a : K)⁻¹ = 1
  exact mul_inv_cancel₀ ha0

theorem exists_residueField_equiv (A : ValuationSubring L)
    (hκ : ∀ a : L, a ∈ A → ∃ c : K, algebraMap K L c ∈ A ∧ ∃ h : a - algebraMap K L c ∈ A, (⟨_, h⟩ : ↥A) ∈ maximalIdeal ↥A) :
    ∃ e : ResidueField ↥(A.comap (algebraMap K L)) ≃+* ResidueField ↥A,
      ∀ a : ↥(A.comap (algebraMap K L)), e (residue _ a) = residue ↥A ⟨algebraMap K L a, a.2⟩ := by
  let f := ResidueField.map (comapIncl (K := K) A)
  have hf : ∀ a : ↥(A.comap (algebraMap K L)), f (residue _ a) = residue ↥A ⟨algebraMap K L a, a.2⟩ := fun a => rfl
  have hsurj : Function.Surjective f := by
    intro z
    obtain ⟨x, rfl⟩ := residue_surjective z
    obtain ⟨c, hc, hm, hmax⟩ := hκ (x : L) x.2
    refine ⟨residue _ ⟨c, hc⟩, ?_⟩
    rw [hf, eq_comm, ← sub_eq_zero, ← map_sub, residue_eq_zero_iff]
    have : x - (⟨algebraMap K L c, hc⟩ : ↥A) = ⟨_, hm⟩ := Subtype.ext rfl
    show x - ⟨algebraMap K L c, hc⟩ ∈ maximalIdeal ↥A
    rw [this]; exact hmax
  exact ⟨RingEquiv.ofBijective f ⟨f.injective, hsurj⟩, hf⟩

end residueIso
end C3GlueKit
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_AuxLevel_isIntegrallyClosed_invariants_quotient_of_rigidChart_framed.C3GlueKit"

namespace C3Kit3

open MvPolynomial DrinfeldCurve

theorem x_ne_zero (q : ℕ) [Fact q.Prime] (k : Type) [Field k] [IsAlgClosed k] : DrinfeldCurve.x q k ≠ 0 := by
  classical
  have hq2 : 2 ≤ q := (Fact.out : q.Prime).two_le
  have hP1 : (Polynomial.X ^ q - Polynomial.X : Polynomial k).natDegree = q := by
    rw [Polynomial.natDegree_sub_eq_left_of_natDegree_lt] <;>
      simp only [Polynomial.natDegree_X_pow, Polynomial.natDegree_X] ; omega
  have hP : (Polynomial.X ^ q - Polynomial.X + 1 : Polynomial k).natDegree = q := by
    rw [Polynomial.natDegree_add_eq_left_of_natDegree_lt] <;> rw [hP1]
    rw [Polynomial.natDegree_one]; omega
  have hP0 : (Polynomial.X ^ q - Polynomial.X + 1 : Polynomial k) ≠ 0 := by
    intro h; rw [h, Polynomial.natDegree_zero] at hP; omega
  obtain ⟨a, ha⟩ := IsAlgClosed.exists_root (Polynomial.X ^ q - Polynomial.X + 1 : Polynomial k)
    (by rw [Polynomial.degree_eq_natDegree hP0, hP]; exact_mod_cast (show q ≠ 0 by omega))
  have ha' : a ^ q - a + 1 = 0 := by
    have := ha.eq_zero
    simpa [Polynomial.eval_add, Polynomial.eval_sub, Polynomial.eval_pow, Polynomial.eval_X, Polynomial.eval_one] using this
  have ha0 : a ≠ 0 := by rintro rfl; simp [zero_pow (show q ≠ 0 by omega)] at ha'

  let φ : MvPolynomial (Fin 2) k →ₐ[k] k := MvPolynomial.aeval ![a, 1]
  have hφ : ∀ f ∈ drinfeldIdeal q k, φ f = 0 := by
    intro f hf
    rw [drinfeldIdeal, Ideal.mem_span_singleton] at hf
    obtain ⟨g, rfl⟩ := hf
    rw [map_mul]
    have : φ (drinfeldPoly q k - 1) = 0 := by
      simp only [drinfeldPoly, φ, map_sub, map_mul, map_pow, map_one, MvPolynomial.aeval_X,
        Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.head_cons, one_pow, mul_one]
      linear_combination (-1 : k) * ha'
    rw [this, zero_mul]
  let ψ : CoordRing q k →ₐ[k] k := Ideal.Quotient.liftₐ (drinfeldIdeal q k) φ hφ
  have hψx : ψ (DrinfeldCurve.x q k) = a := by
    show Ideal.Quotient.liftₐ (drinfeldIdeal q k) φ hφ (Ideal.Quotient.mkₐ k (drinfeldIdeal q k) (X 0)) = a
    rw [Ideal.Quotient.mkₐ_eq_mk, Ideal.Quotient.liftₐ_apply, Ideal.Quotient.lift_mk]
    simp [φ]
  intro hx
  apply ha0
  rw [← hψx, hx, map_zero]

theorem hAction_x_ne (q : ℕ) [Fact q.Prime] (k : Type) [Field k] [IsAlgClosed k] [Algebra (GaloisField q 2) k]
    (p : ↥(hSubgroup q))
    (hp1 : (p : Matrix.GeneralLinearGroup (Fin 2) (ZMod q) × (GaloisField q 2)ˣ).1 = 1)
    (hp2 : scalarOf q k (p : Matrix.GeneralLinearGroup (Fin 2) (ZMod q) × (GaloisField q 2)ˣ).2 ≠ 1) :
    hAction q k p (DrinfeldCurve.x q k) ≠ DrinfeldCurve.x q k := by
  set s := scalarOf q k (p : Matrix.GeneralLinearGroup (Fin 2) (ZMod q) × (GaloisField q 2)ˣ).2 with hs
  have hact : hAction q k p (DrinfeldCurve.x q k) = s • DrinfeldCurve.x q k := by
    show hAction q k p (mk q k (X 0)) = s • mk q k (X 0)
    rw [hAction_mk, hp1]
    have : ((1 : Matrix.GeneralLinearGroup (Fin 2) (ZMod q)) : Matrix (Fin 2) (Fin 2) (ZMod q)) = 1 := rfl
    rw [this, substPoly_one, AlgHom.id_apply, scalePoly_X, map_mul, ← hs]
    rw [show mk q k (C s) = algebraMap k (CoordRing q k) s from (mk q k).commutes s, Algebra.smul_def]
  intro h
  rw [hact] at h
  have h2 : (s - 1) • DrinfeldCurve.x q k = 0 := by rw [sub_smul, one_smul, h, sub_self]
  have hs1 : s - 1 ≠ 0 := sub_ne_zero.mpr hp2
  exact x_ne_zero q k ((inv_smul_smul₀ hs1 (DrinfeldCurve.x q k)).symm.trans (by rw [h2, smul_zero]))

end C3Kit3
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_AuxLevel_isIntegrallyClosed_invariants_quotient_of_rigidChart_framed.C3GlueKit"

namespace C3GlueKit
namespace Scal
open DrinfeldCurve MvPolynomial

variable (q : ℕ) [Fact q.Prime] (κ : Type) [Field κ] [Algebra (GaloisField q 2) κ]

def sc (c : ↥(rootsOfUnity (q + 1) (GaloisField q 2))) : ↥(hSubgroup q) :=
  ⟨((1 : Matrix.GeneralLinearGroup (Fin 2) (ZMod q)), ((c : ↥(rootsOfUnity (q + 1) (GaloisField q 2))) : (GaloisField q 2)ˣ)),
    one_mem_hSubgroup_of_mem q c⟩

theorem sc_one : sc q 1 = 1 := Subtype.ext rfl

theorem sc_mul (c d : ↥(rootsOfUnity (q + 1) (GaloisField q 2))) : sc q (c * d) = sc q c * sc q d :=
  Subtype.ext (Prod.ext (by simp [sc]) rfl)

variable [IsAlgClosed κ]

theorem sc_eq_one_of_hAction_eq (c : ↥(rootsOfUnity (q + 1) (GaloisField q 2)))
    (h : ∀ a : CoordRing q κ, hAction q κ (sc q c) a = a) : c = 1 := by
  by_contra hc
  have hne : scalarOf q κ ((sc q c : ↥(hSubgroup q)) : Matrix.GeneralLinearGroup (Fin 2) (ZMod q) × (GaloisField q 2)ˣ).2 ≠ 1 := by
    intro h1
    apply hc
    apply Subtype.ext; apply Units.ext
    have : algebraMap (GaloisField q 2) κ ((c : ↥(rootsOfUnity (q + 1) (GaloisField q 2))) : (GaloisField q 2)ˣ) = algebraMap (GaloisField q 2) κ 1 := by
      rw [map_one]; exact h1
    exact (algebraMap (GaloisField q 2) κ).injective this
  exact C3Kit3.hAction_x_ne q κ (sc q c) rfl hne (h _)

theorem sc_injective_on_hAction (c d : ↥(rootsOfUnity (q + 1) (GaloisField q 2)))
    (h : ∀ a : CoordRing q κ, hAction q κ (sc q c) a = hAction q κ (sc q d) a) : c = d := by
  have : c * d⁻¹ = 1 := by
    apply sc_eq_one_of_hAction_eq q κ
    intro a
    rw [sc_mul, map_mul, AlgEquiv.mul_apply, h, ← AlgEquiv.mul_apply, ← map_mul, ← sc_mul, mul_inv_cancel, sc_one, map_one,
      AlgEquiv.one_apply]
  exact mul_inv_eq_one.mp this

end Scal
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_AuxLevel_isIntegrallyClosed_invariants_quotient_of_rigidChart_framed.C3GlueKit"
end C3GlueKit
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_AuxLevel_isIntegrallyClosed_invariants_quotient_of_rigidChart_framed.C3GlueKit"

namespace C3GlueKit
namespace Ord
open DrinfeldCurve Scal

variable (q : ℕ) [Fact q.Prime] (κ : Type) [Field κ] [Algebra (GaloisField q 2) κ] [IsAlgClosed κ]

end Ord
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_AuxLevel_isIntegrallyClosed_invariants_quotient_of_rigidChart_framed.C3GlueKit"
end C3GlueKit
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_AuxLevel_isIntegrallyClosed_invariants_quotient_of_rigidChart_framed.C3GlueKit"

namespace C3GlueKit
namespace Conj
open DrinfeldCurve Scal Ord

variable (q : ℕ) [Fact q.Prime] (κ : Type) [Field κ] [Algebra (GaloisField q 2) κ] [IsAlgClosed κ]

end Conj
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_AuxLevel_isIntegrallyClosed_invariants_quotient_of_rigidChart_framed.C3GlueKit"
end C3GlueKit
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_AuxLevel_isIntegrallyClosed_invariants_quotient_of_rigidChart_framed.C3GlueKit"

namespace C3GlueKit

end C3GlueKit
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_AuxLevel_isIntegrallyClosed_invariants_quotient_of_rigidChart_framed.C3GlueKit"

open scoped Pointwise

namespace C3GlueKit
namespace Range

end Range
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_AuxLevel_isIntegrallyClosed_invariants_quotient_of_rigidChart_framed.C3GlueKit"
end C3GlueKit
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_AuxLevel_isIntegrallyClosed_invariants_quotient_of_rigidChart_framed.C3GlueKit"

section
open scoped Pointwise

namespace C3GlueKit
namespace PKit
open IsLocalRing

variable {k K O : Type*} [Field k] [Field K] [Algebra k K] [CommRing O] [Algebra O K]

end PKit
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_AuxLevel_isIntegrallyClosed_invariants_quotient_of_rigidChart_framed.C3GlueKit"
end C3GlueKit
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_AuxLevel_isIntegrallyClosed_invariants_quotient_of_rigidChart_framed.C3GlueKit"

end
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_AuxLevel_isIntegrallyClosed_invariants_quotient_of_rigidChart_framed.C3GlueKit"

namespace C3Kit2
open IsLocalRing

end C3Kit2
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_AuxLevel_isIntegrallyClosed_invariants_quotient_of_rigidChart_framed.C3GlueKit"

namespace C3GlueKit
namespace Rho
open DrinfeldCurve Scal

variable (q : ℕ) [Fact q.Prime] (κ : Type) [Field κ] [Algebra (GaloisField q 2) κ] [IsDomain (CoordRing q κ)]

end Rho
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_AuxLevel_isIntegrallyClosed_invariants_quotient_of_rigidChart_framed.C3GlueKit"
end C3GlueKit
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_AuxLevel_isIntegrallyClosed_invariants_quotient_of_rigidChart_framed.C3GlueKit"

namespace C3GlueKit
namespace FR
open DrinfeldCurve

variable (q : ℕ) [Fact q.Prime] (κ : Type) [Field κ] [Algebra (GaloisField q 2) κ] [IsDomain (CoordRing q κ)]

end FR
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_AuxLevel_isIntegrallyClosed_invariants_quotient_of_rigidChart_framed.C3GlueKit"
end C3GlueKit
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_AuxLevel_isIntegrallyClosed_invariants_quotient_of_rigidChart_framed.C3GlueKit"

namespace S3GlueKit

open IsLocalRing

variable {K L : Type*} [Field K] [Field L]

def comapEquiv (e : K ≃+* L) (V : ValuationSubring L) : (V.comap (e : K →+* L)) ≃+* V where
  toFun x := ⟨e x, x.2⟩
  invFun y := ⟨e.symm y, by show e (e.symm y) ∈ V; rw [e.apply_symm_apply]; exact y.2⟩
  left_inv x := by ext; simp
  right_inv y := by ext; simp
  map_mul' x y := by ext; simp
  map_add' x y := by ext; simp

@[scoped simp] theorem coe_comapEquiv (e : K ≃+* L) (V : ValuationSubring L) (x : V.comap (e : K →+* L)) :
    ((comapEquiv e V x : V) : L) = e x := rfl

section algEquiv
variable {R A B : Type*} [CommSemiring R] [Semiring A] [Semiring B] [Algebra R A] [Algebra R B]

end algEquiv
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_AuxLevel_isIntegrallyClosed_invariants_quotient_of_rigidChart_framed.C3GlueKit"

end S3GlueKit
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_AuxLevel_isIntegrallyClosed_invariants_quotient_of_rigidChart_framed.C3GlueKit P2MW.S_ModularCurve_FullLevel_AuxLevel_isIntegrallyClosed_invariants_quotient_of_rigidChart_framed.S3GlueKit"

namespace C3Kit

section Action

variable {k K : Type*} [Field k] [Field K] [Algebra k K]
variable {R : Type*} [CommRing R] [Algebra R K]

def subalgAction (G : Subgroup (K ≃ₐ[k] K)) (B : Subalgebra R K)
    (h : ∀ τ : K ≃ₐ[k] K, τ ∈ G → ∀ f : K, f ∈ B → τ f ∈ B) : MulSemiringAction ↥G ↥B where
  smul τ b := ⟨(τ : K ≃ₐ[k] K) (b : K), h τ τ.2 b b.2⟩
  one_smul b := Subtype.ext rfl
  mul_smul σ τ b := Subtype.ext rfl
  smul_zero τ := Subtype.ext (map_zero _)
  smul_add τ a b := Subtype.ext (map_add _ _ _)
  smul_one τ := Subtype.ext (map_one _)
  smul_mul τ a b := Subtype.ext (map_mul _ _ _)

def inclAlgebra (B₀ B : Subalgebra R K) (hle : B₀ ≤ B) : Algebra ↥B₀ ↥B :=
  (Subalgebra.inclusion hle).toRingHom.toAlgebra

theorem inclAlgebra_isScalarTower (B₀ B : Subalgebra R K) (hle : B₀ ≤ B) :
    letI := inclAlgebra B₀ B hle
    IsScalarTower R ↥B₀ ↥B :=
  letI := inclAlgebra B₀ B hle
  IsScalarTower.of_algebraMap_eq (fun r => Subtype.ext rfl)

theorem inclAlgebra_faithfulSMul (B₀ B : Subalgebra R K) (hle : B₀ ≤ B) :
    letI := inclAlgebra B₀ B hle
    FaithfulSMul ↥B₀ ↥B :=
  letI := inclAlgebra B₀ B hle
  (faithfulSMul_iff_algebraMap_injective ↥B₀ ↥B).mpr (Subalgebra.inclusion_injective hle)

theorem isGaloisGroup (G : Subgroup (K ≃ₐ[k] K)) (B B₀ : Subalgebra R K)
    (h : ∀ τ : K ≃ₐ[k] K, τ ∈ G → ∀ f : K, f ∈ B → τ f ∈ B)
    (hB₀ : ∀ f : K, f ∈ B₀ ↔ f ∈ B ∧ ∀ τ : K ≃ₐ[k] K, τ ∈ G → τ f = f)
    (hfrac : ∀ f : K, ∃ g h' : ↥B, (h' : K) ≠ 0 ∧ f * (h' : K) = (g : K)) :
    letI := subalgAction G B h
    letI := inclAlgebra B₀ B (fun f hf => ((hB₀ f).mp hf).1)
    IsGaloisGroup ↥G ↥B₀ ↥B := by
  letI := subalgAction G B h
  letI := inclAlgebra B₀ B (fun f hf => ((hB₀ f).mp hf).1)
  refine ⟨⟨fun {σ τ} hστ => ?_⟩, ⟨fun τ b₀ b => ?_⟩, ⟨fun b hb => ?_⟩⟩
  ·
    apply Subtype.ext
    apply AlgEquiv.ext
    intro f
    obtain ⟨g, h', hh0, hfg⟩ := hfrac f
    have eg : (σ : K ≃ₐ[k] K) (g : K) = (τ : K ≃ₐ[k] K) (g : K) := congrArg Subtype.val (hστ g)
    have eh : (σ : K ≃ₐ[k] K) (h' : K) = (τ : K ≃ₐ[k] K) (h' : K) := congrArg Subtype.val (hστ h')
    have hσh : (σ : K ≃ₐ[k] K) (h' : K) ≠ 0 := (map_ne_zero_iff _ (σ : K ≃ₐ[k] K).injective).mpr hh0
    have e1 : (σ : K ≃ₐ[k] K) f * (σ : K ≃ₐ[k] K) (h' : K) = (σ : K ≃ₐ[k] K) (g : K) := by rw [← map_mul, hfg]
    have e2 : (τ : K ≃ₐ[k] K) f * (τ : K ≃ₐ[k] K) (h' : K) = (τ : K ≃ₐ[k] K) (g : K) := by rw [← map_mul, hfg]
    rw [← mul_left_inj' hσh, e1, eg, eh, ← e2]
  ·
    apply Subtype.ext
    change (τ : K ≃ₐ[k] K) ((b₀ : K) * (b : K)) = (b₀ : K) * (τ : K ≃ₐ[k] K) (b : K)
    rw [map_mul, ((hB₀ b₀).mp b₀.2).2 τ τ.2]
  ·
    refine ⟨⟨(b : K), (hB₀ b).mpr ⟨b.2, fun τ hτ => ?_⟩⟩, Subtype.ext rfl⟩
    exact congrArg Subtype.val (hb ⟨τ, hτ⟩)

theorem smulCommClass (G : Subgroup (K ≃ₐ[k] K)) (B : Subalgebra R K)
    (h : ∀ τ : K ≃ₐ[k] K, τ ∈ G → ∀ f : K, f ∈ B → τ f ∈ B)
    [Algebra R k] [IsScalarTower R k K] :
    letI := subalgAction G B h
    SMulCommClass ↥G R ↥B := by
  letI := subalgAction G B h
  refine ⟨fun τ r b => Subtype.ext ?_⟩
  change (τ : K ≃ₐ[k] K) ((r • b : ↥B) : K) = ((r • (τ • b) : ↥B) : K)
  rw [Subalgebra.coe_smul, Subalgebra.coe_smul, Algebra.smul_def, Algebra.smul_def, map_mul,
    IsScalarTower.algebraMap_apply R k K, AlgEquiv.commutes]
  rfl

end Action
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_AuxLevel_isIntegrallyClosed_invariants_quotient_of_rigidChart_framed.C3GlueKit P2MW.S_ModularCurve_FullLevel_AuxLevel_isIntegrallyClosed_invariants_quotient_of_rigidChart_framed.S3GlueKit"

end C3Kit
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_AuxLevel_isIntegrallyClosed_invariants_quotient_of_rigidChart_framed.C3GlueKit P2MW.S_ModularCurve_FullLevel_AuxLevel_isIntegrallyClosed_invariants_quotient_of_rigidChart_framed.S3GlueKit"

theorem C3aux_exists_emb (k₀ : IntermediateField ℚ (AlgebraicClosure ℚ)) (m : ℕ) [NeZero m]
    (ξ : ↥k₀) (hξ : IsPrimitiveRoot ξ m) :
    ∃ ι : ↥k₀ →+* ℂ, ι ξ = Complex.exp (2 * Real.pi * Complex.I / m) := by
  haveI hQbar : Algebra.IsAlgebraic ℚ (AlgebraicClosure ℚ) := by
    have h := AlgebraicClosure.isAlgebraic ℚ
    convert h
    rfl
    rfl
  haveI : Algebra.IsAlgebraic ℚ ↥k₀ :=
    Algebra.IsAlgebraic.of_injective (k₀.val) (k₀.val).toRingHom.injective
  have hmin : minpoly ℚ ξ = Polynomial.cyclotomic m ℚ :=
    (Polynomial.cyclotomic_eq_minpoly_rat hξ (Nat.pos_of_ne_zero (NeZero.ne m))).symm
  have hroot : Complex.exp (2 * Real.pi * Complex.I / m) ∈ (minpoly ℚ ξ).rootSet ℂ := by
    rw [hmin, Polynomial.mem_rootSet]
    refine ⟨Polynomial.cyclotomic_ne_zero m ℚ, ?_⟩
    rw [Polynomial.aeval_def, Polynomial.eval₂_eq_eval_map, Polynomial.map_cyclotomic]
    exact (Polynomial.isRoot_cyclotomic_iff.mpr (Complex.isPrimitiveRoot_exp m (NeZero.ne m))).eq_zero
  rw [← Algebra.IsAlgebraic.range_eval_eq_rootSet_minpoly ℂ ξ] at hroot
  obtain ⟨ψ, hψ⟩ := hroot
  exact ⟨ψ.toRingHom, hψ⟩

namespace C3Kit4

end C3Kit4
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_AuxLevel_isIntegrallyClosed_invariants_quotient_of_rigidChart_framed.C3GlueKit P2MW.S_ModularCurve_FullLevel_AuxLevel_isIntegrallyClosed_invariants_quotient_of_rigidChart_framed.S3GlueKit"

namespace C3GlueKit
open IsLocalRing

variable {k K : Type*} [Field k] [Field K] [Algebra k K] {O : Type*} [CommRing O] [Algebra O K]

end C3GlueKit
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_AuxLevel_isIntegrallyClosed_invariants_quotient_of_rigidChart_framed.C3GlueKit P2MW.S_ModularCurve_FullLevel_AuxLevel_isIntegrallyClosed_invariants_quotient_of_rigidChart_framed.S3GlueKit"

namespace C3GlueKit
section kitW
open IsLocalRing

theorem exists_prime_pullback {k K : Type*} [Field k] [Field K] [Algebra k K] {O : Type*} [CommRing O] [Algebra O K]
    (Bt : Subalgebra O K) (W : ValuationSubring K) (hBW : ∀ f : K, f ∈ Bt → f ∈ W)
    (τ : K ≃ₐ[k] K) (hτB : ∀ f : K, f ∈ Bt → τ f ∈ Bt) :
    ∃ Q : Ideal ↥Bt, Q.IsPrime ∧
      ∀ b : ↥Bt, b ∈ Q ↔ (⟨τ (b : K), hBW _ (hτB _ b.2)⟩ : ↥W) ∈ maximalIdeal ↥W := by
  let φ : ↥Bt →+* ↥W :=
    { toFun := fun b => ⟨τ (b : K), hBW _ (hτB _ b.2)⟩
      map_one' := Subtype.ext (by simp)
      map_mul' := fun a b => Subtype.ext (by simp)
      map_zero' := Subtype.ext (by simp)
      map_add' := fun a b => Subtype.ext (by simp) }
  refine ⟨(maximalIdeal ↥W).comap φ, Ideal.comap_isPrime φ (maximalIdeal ↥W), fun b => ?_⟩
  rw [Ideal.mem_comap]; exact Iff.rfl

end kitW
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_AuxLevel_isIntegrallyClosed_invariants_quotient_of_rigidChart_framed.C3GlueKit P2MW.S_ModularCurve_FullLevel_AuxLevel_isIntegrallyClosed_invariants_quotient_of_rigidChart_framed.S3GlueKit"
end C3GlueKit
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_AuxLevel_isIntegrallyClosed_invariants_quotient_of_rigidChart_framed.C3GlueKit P2MW.S_ModularCurve_FullLevel_AuxLevel_isIntegrallyClosed_invariants_quotient_of_rigidChart_framed.S3GlueKit"

namespace C3GlueKit
section kitK4
open IsLocalRing

end kitK4
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_AuxLevel_isIntegrallyClosed_invariants_quotient_of_rigidChart_framed.C3GlueKit P2MW.S_ModularCurve_FullLevel_AuxLevel_isIntegrallyClosed_invariants_quotient_of_rigidChart_framed.S3GlueKit"
end C3GlueKit
p2m_reactivate "P2MW.S_ModularCurve_FullLevel_AuxLevel_isIntegrallyClosed_invariants_quotient_of_rigidChart_framed.C3GlueKit P2MW.S_ModularCurve_FullLevel_AuxLevel_isIntegrallyClosed_invariants_quotient_of_rigidChart_framed.S3GlueKit"

open AlgebraicCurve ModularCurve ModularCurve.FullLevel IsLocalRing CongruenceSubgroup AlgebraicCurve.TwoChartIntegralModel
open scoped MatrixGroups Pointwise

attribute [local instance] ModularCurve.instDecidableEqResidueFieldSemistable
  ModularCurve.instAlgebraResidueFieldModularFunctionFieldCSemistable

set_option maxHeartbeats 0 in

theorem solution
    (q : ℕ)
    [Fact q.Prime]
    (M' : ℕ)
    [NeZero M']
    (A : ValuationSubring (AlgebraicClosure ℚ))
    (W : Finset (Place (ResidueField A) (modularFunctionFieldC (ResidueField A) M')))
    (hle : modularFunctionFieldBar M' ≤ fieldBar q M')
    (R₀ : ConstantReduction A ↥(modularFunctionFieldBar M') (modularFunctionFieldC (ResidueField A) M'))
    (s : ↥W)
    (k₀ : IntermediateField ℚ (AlgebraicClosure ℚ))
    (π₀ : ↥k₀)
    (hπ : (π₀ : (AlgebraicClosure ℚ)) ∈ A)
    (ℓ : ℕ)
    (ζ₀ : ↥k₀)
    (ϖt : ↥k₀)
    (Kb : IntermediateField ↥k₀ (AlgebraicClosure ℚ))
    (Ab : ValuationSubring ↥Kb)
    (hAb : ∀ x : ↥Kb, x ∈ Ab ↔ (x : (AlgebraicClosure ℚ)) ∈ A)
    (ϖb : ↥Ab)
    (ℓ' : ℕ)
    [Fact ℓ'.Prime]
    (ξ : ↥k₀)
    (Kℓ : IntermediateField ↥k₀ (LaurentSeries ↥k₀))
    [Algebra ↥(A.comap (algebraMap ↥k₀ (AlgebraicClosure ℚ))) ↥Kℓ]
    [IsScalarTower ↥(A.comap (algebraMap ↥k₀ (AlgebraicClosure ℚ))) ↥k₀ ↥Kℓ]
    (jℓ : ↥Kℓ)
    [Fact (jℓ ≠ 0)]
    (ϖt' : ↥(A.comap (algebraMap ↥k₀ (AlgebraicClosure ℚ))))
    (y : Ideal ↥(chartAlgFin ↥(A.comap (algebraMap ↥k₀ (AlgebraicClosure ℚ))) (↥Kℓ) jℓ))
    (Bt : Subalgebra ↥(A.comap (algebraMap ↥k₀ (AlgebraicClosure ℚ))) ↥Kℓ)
    (Wt : ValuationSubring ↥Kℓ)
    (hBW : ∀ f : ↥Kℓ, f ∈ Bt → f ∈ Wt)
    (n : ℕ)
    (γ₀ : SL(2, ℤ))
    (τ₀ : ↥Kℓ ≃ₐ[↥k₀] ↥Kℓ)
    (m : ℕ)
    (ζc : (AdicCompletion (maximalIdeal ↥(A.comap (algebraMap ↥k₀ (AlgebraicClosure ℚ)))) ↥(A.comap (algebraMap ↥k₀ (AlgebraicClosure ℚ)))))
    (hjK : ModularCurve.jqNModC ↥k₀ (q * ℓ') ∈ Kℓ)
    (a₀ : ↥(A.comap (algebraMap ↥k₀ (AlgebraicClosure ℚ))))
    (ends : Finset (Subring ↥Kℓ))
    (ℱ : ModularCurve.FullLevel.RigidDescentHyps q M' A W hle R₀ s k₀ π₀ hπ ℓ ζ₀ ϖt Kb Ab hAb ϖb ℓ' ξ Kℓ jℓ ϖt' y Bt Wt hBW n γ₀ τ₀ m ζc hjK a₀ ends)
    (G : Subgroup (↥Kℓ ≃ₐ[↥k₀] ↥Kℓ))
    (hG : G = Subgroup.closure {τ : ↥Kℓ ≃ₐ[↥k₀] ↥Kℓ | ∃ γ : SL(2, ℤ), γ ∈ CongruenceSubgroup.Gamma q ∧ γ ∈ CongruenceSubgroup.Gamma0 M' ∧
      ModularCurve.FullLevel.IsLevelAutAt ↥k₀ (q * ℓ') ξ (q * ℓ') ((q * ℓ') ^ 2 * M') (ModularCurve.FullLevel.levelH (q * ℓ') M') γ⁻¹ Kℓ τ})
    (K₀ : IntermediateField ↥k₀ ↥Kℓ)
    (hK₀ : K₀ = IntermediateField.fixedField G)
    (B₀ : Subalgebra ↥(A.comap (algebraMap ↥k₀ (AlgebraicClosure ℚ))) ↥Kℓ)
    (hB₀ : ∀ f : ↥Kℓ, f ∈ B₀ ↔ f ∈ Bt ∧ ∀ τ : ↥Kℓ ≃ₐ[↥k₀] ↥Kℓ, τ ∈ G → τ f = f)
    (W₀' : ValuationSubring ↥K₀)
    (hW₀' : ∀ f : ↥K₀, f ∈ W₀' ↔ ((f : ↥Kℓ)) ∈ Wt)
    :
        IsIntegrallyClosed (↥B₀ ⧸ Ideal.span {algebraMap ↥(A.comap (algebraMap ↥k₀ (AlgebraicClosure ℚ))) ↥B₀ ⟨π₀, hπ⟩}) := by
  have hℱ := ℱ
  obtain ⟨hq, hqM', hA, hW, hR₀, hdvr, hunif, hhens, hres, hκ, hℓ, hℓ3, hℓq, hℓM', hζ₀, hϖtA, hϖt, hKb, hϖb, hϖb0, hℓ'3, hℓ'q, hℓ'M, htame, hξ, hKℓ, hjℓ, hϖt', hy, hϖy, hss, hover, hOrbit, hS1, hn1, hnq, hγ₀Γ, hγ₀Γ0, hτ₀, hτ₀W, hm1, hm, hζc, hζcprim, hjC, ha₀y, hR7, hR9, hR10, hn⟩ := hℱ
  classical
  haveI hmne : NeZero (q * ℓ') := ⟨Nat.mul_ne_zero (Fact.out : q.Prime).ne_zero (Fact.out : ℓ'.Prime).ne_zero⟩

  have hObt1 := C3aux_exists_emb k₀ (q * ℓ') ξ hξ
  obtain ⟨ι, hι'⟩ := hObt1
  have hι : ∃ ι : ↥k₀ →+* ℂ, ι ξ = Complex.exp (2 * Real.pi * Complex.I / (q * ℓ')) :=
    ⟨ι, by rw [hι']; simp only [Nat.cast_mul]⟩
  have hObt2 := ModularCurve.FullLevel.AuxLevel.isLevelAutAt_unique_mul_one_of_exists_ringHom q hq M' hqM' ℓ' hℓ'3 hℓ'q hℓ'M ↥k₀ ξ hξ hι Kℓ hKℓ
  obtain ⟨huniq, hmul, hone⟩ := hObt2
  obtain ⟨Gfull, hGfin, hGmem⟩ :=
    ModularCurve.FullLevel.AuxLevel.exists_finite_subgroup_forall_mem_iff_exists_isLevelAutAt_of_exists_ringHom
      q hq M' hqM' ℓ' hℓ'3 hℓ'q hℓ'M ↥k₀ ξ hξ hι Kℓ hKℓ
  have hex := ModularCurve.FullLevel.AuxLevel.exists_isLevelAutAt_of_mem_gamma0_of_exists_ringHom
      q hq M' hqM' ℓ' hℓ'3 hℓ'q hℓ'M ↥k₀ ξ hξ hι Kℓ hKℓ

  have hGle : G ≤ Gfull := by
    rw [hG, Subgroup.closure_le]
    rintro τ ⟨γ, -, hγ0, hτ⟩
    exact (hGmem τ).mpr ⟨γ, hγ0, hτ⟩
  haveI hGfinite : Finite ↥G := by
    haveI := hGfin
    exact Finite.of_injective (Subgroup.inclusion hGle) (Subgroup.inclusion_injective hGle)
  have hGatt : ∀ τ : ↥Kℓ ≃ₐ[↥k₀] ↥Kℓ, τ ∈ G →
      ∃ γ : SL(2, ℤ), γ ∈ CongruenceSubgroup.Gamma q ∧ γ ∈ CongruenceSubgroup.Gamma0 M' ∧ ModularCurve.FullLevel.IsLevelAutAt ↥k₀ (q * ℓ') ξ (q * ℓ') ((q * ℓ') ^ 2 * M') (ModularCurve.FullLevel.levelH (q * ℓ') M') γ⁻¹ Kℓ τ := by
    intro τ hτ
    rw [hG] at hτ
    refine Subgroup.closure_induction (p := fun τ _ => ∃ γ : SL(2, ℤ), γ ∈ CongruenceSubgroup.Gamma q ∧
        γ ∈ CongruenceSubgroup.Gamma0 M' ∧ ModularCurve.FullLevel.IsLevelAutAt ↥k₀ (q * ℓ') ξ (q * ℓ') ((q * ℓ') ^ 2 * M') (ModularCurve.FullLevel.levelH (q * ℓ') M') γ⁻¹ Kℓ τ) ?_ ?_ ?_ ?_ hτ
    · intro τ h; exact h
    · exact ⟨1, Subgroup.one_mem _, Subgroup.one_mem _, by rw [inv_one]; exact hone 1 (Subgroup.one_mem _) (Subgroup.one_mem _)⟩
    · rintro τ σ - - ⟨γ, hγq, hγ0, hτ⟩ ⟨δ, hδq, hδ0, hσ⟩
      refine ⟨γ * δ, Subgroup.mul_mem _ hγq hδq, Subgroup.mul_mem _ hγ0 hδ0, ?_⟩
      rw [mul_inv_rev]
      exact hmul γ⁻¹ δ⁻¹ (Subgroup.inv_mem _ hγ0) (Subgroup.inv_mem _ hδ0) τ σ hτ hσ
    · rintro τ - ⟨γ, hγq, hγ0, hτ⟩
      have hObt3 := hex γ⁻¹ (Subgroup.inv_mem _ hγ0)
      obtain ⟨σ, hσ⟩ := hObt3
      rw [inv_inv] at hσ

      have h1 : ModularCurve.FullLevel.IsLevelAutAt ↥k₀ (q * ℓ') ξ (q * ℓ') ((q * ℓ') ^ 2 * M') (ModularCurve.FullLevel.levelH (q * ℓ') M') (γ * γ⁻¹) Kℓ (τ * σ) := hmul γ⁻¹ γ (Subgroup.inv_mem _ hγ0) hγ0 τ σ hτ hσ
      rw [mul_inv_cancel] at h1
      have h2 : τ * σ = 1 := huniq 1 (Subgroup.one_mem _) _ _ h1 (hone 1 (Subgroup.one_mem _) (Subgroup.one_mem _))
      have h3 : τ⁻¹ = σ := inv_eq_of_mul_eq_one_right h2
      refine ⟨γ⁻¹, Subgroup.inv_mem _ hγq, Subgroup.inv_mem _ hγ0, ?_⟩
      rw [inv_inv, h3]; exact hσ

  obtain ⟨hR1a, hR1b, hR2a, hR2b, hR2c, hR3a, hR3b, hR3c, hR3d, hR3e, hR46, hR5a, hR5b, hR5c⟩ := hS1
  have hGBt : ∀ τ : ↥Kℓ ≃ₐ[↥k₀] ↥Kℓ, τ ∈ G → ∀ f : ↥Kℓ, f ∈ Bt → τ f ∈ Bt := by
    intro τ hτ f hf
    have hObt4 := hGatt τ hτ
    obtain ⟨γ, -, hγ0, hτ'⟩ := hObt4
    exact hR5a γ hγ0 τ hτ' f hf

  have hB₀le : B₀ ≤ Bt := fun f hf => ((hB₀ f).mp hf).1
  letI instAct : MulSemiringAction ↥G ↥Bt := C3Kit.subalgAction G Bt hGBt
  letI instAlg : Algebra ↥B₀ ↥Bt := C3Kit.inclAlgebra B₀ Bt hB₀le
  haveI instIST : IsScalarTower ↥(A.comap (algebraMap ↥k₀ (AlgebraicClosure ℚ))) ↥B₀ ↥Bt := C3Kit.inclAlgebra_isScalarTower B₀ Bt hB₀le
  haveI instFS : FaithfulSMul ↥B₀ ↥Bt := C3Kit.inclAlgebra_faithfulSMul B₀ Bt hB₀le
  haveI instGal : IsGaloisGroup ↥G ↥B₀ ↥Bt := C3Kit.isGaloisGroup G Bt B₀ hGBt hB₀ hR1b
  haveI instSCC : SMulCommClass ↥G ↥(A.comap (algebraMap ↥k₀ (AlgebraicClosure ℚ))) ↥Bt := C3Kit.smulCommClass G Bt hGBt
  haveI : Algebra.FinitePresentation ↥(A.comap (algebraMap ↥k₀ (AlgebraicClosure ℚ))) ↥Bt := hR2b
  haveI hdvr0 : IsDiscreteValuationRing ↥(A.comap (algebraMap ↥k₀ (AlgebraicClosure ℚ))) := hdvr

  have hGunit : IsUnit ((Nat.card ↥G : ℕ) : ↥(A.comap (algebraMap ↥k₀ (AlgebraicClosure ℚ)))) := by
    have hObt5 := ModularCurve.FullLevel.AuxLevel.finite_and_natCard_dvd_of_eq_closure_isLevelAutAt_gamma q hq M' hqM' ℓ' hℓ'3 hℓ'q hℓ'M ↥k₀ ξ hξ hι Kℓ hKℓ G hG
    obtain ⟨-, hGdvd⟩ := hObt5
    exact isUnit_of_dvd_unit (Nat.cast_dvd_cast hGdvd) htame

  have hC1 := IsGaloisGroup.finitePresentation_and_smooth_invariants_typeZero_of_isUnit_natCard_of_smooth_fibers
    ↥(A.comap (algebraMap ↥k₀ (AlgebraicClosure ℚ))) ↥B₀ ↥Bt ↥G hGunit
  obtain ⟨hB₀ft, hB₀fp, hBtfin, hB₀normal, hB₀flat, hB₀fib, hB₀smooth⟩ := hC1

  have hObtE := C3GlueKit.exists_residueField_equiv (K := ↥k₀) (L := AlgebraicClosure ℚ) A (fun a ha => hκ a ha)
  obtain ⟨e, he⟩ := hObtE
  haveI hresI : IsAlgClosed (ResidueField ↥(A.comap (algebraMap ↥k₀ (AlgebraicClosure ℚ)))) := hres
  haveI hκalg : IsAlgClosed (ResidueField ↥A) := IsAlgClosed.of_ringEquiv _ _ e
  have hqp : q.Prime := Fact.out
  have hqA : ((q : ℕ) : ↥A) ∈ maximalIdeal ↥A := by
    have hq' : (((q : ℕ) : ↥A) : AlgebraicClosure ℚ) = (q : AlgebraicClosure ℚ) := by norm_cast
    rw [← ValuationSubring.coe_mem_nonunits_iff, hq']; exact hA
  haveI hchar : CharP (ResidueField ↥A) q := by
    have h0 : ((q : ℕ) : ResidueField ↥A) = 0 := by
      rw [← map_natCast (IsLocalRing.residue ↥A), IsLocalRing.residue_eq_zero_iff]; exact hqA
    exact (CharP.charP_iff_prime_eq_zero hqp).mpr h0
  letI instZ : Algebra (ZMod q) (ResidueField ↥A) := ZMod.algebra (ResidueField ↥A) q
  letI inst : Algebra (GaloisField q 2) (ResidueField ↥A) :=
    (IsAlgClosed.lift : GaloisField q 2 →ₐ[ZMod q] ResidueField ↥A).toRingHom.toAlgebra
  letI inst₀ : Algebra (GaloisField q 2) (ResidueField ↥(A.comap (algebraMap ↥k₀ (AlgebraicClosure ℚ)))) :=
    ((e.symm : ResidueField ↥A →+* ResidueField ↥(A.comap (algebraMap ↥k₀ (AlgebraicClosure ℚ)))).comp (algebraMap (GaloisField q 2) (ResidueField ↥A))).toAlgebra

  have hObtR := hR46 inst₀
  obtain ⟨ρ0, hρ0surj, hρ0ker, -, -⟩ := hObtR
  have hkerprime : (RingHom.ker ρ0).IsPrime := by
    have hObtQ := C3GlueKit.exists_prime_pullback (k := ↥k₀) Bt Wt hBW 1 (fun f hf => by simpa using hf)
    obtain ⟨Q, hQ, hQmem⟩ := hObtQ
    have : RingHom.ker ρ0 = Q := by
      ext b; rw [RingHom.mem_ker, hρ0ker, hQmem]; exact Iff.rfl
    rw [this]; exact hQ
  haveI : (RingHom.ker ρ0).IsPrime := hkerprime
  haveI hdom₀ : IsDomain (DrinfeldCurve.CoordRing q (ResidueField ↥(A.comap (algebraMap ↥k₀ (AlgebraicClosure ℚ))))) :=
    MulEquiv.isDomain (↥Bt ⧸ RingHom.ker ρ0) (RingHom.quotientKerEquivOfSurjective hρ0surj).symm.toMulEquiv
  haveI hdomκ : IsDomain (DrinfeldCurve.CoordRing q (ResidueField ↥A)) :=
    MulEquiv.isDomain (DrinfeldCurve.CoordRing q (ResidueField ↥(A.comap (algebraMap ↥k₀ (AlgebraicClosure ℚ))))) (C3GlueKit.BC.bcEquiv q e).symm.toMulEquiv

  have hObtM := ModularCurve.FullLevel.AuxLevel.exists_quotField_ringHom_invariants_of_rigidChart_framed q M' A W hle R₀ s k₀ π₀ hπ ℓ ζ₀ ϖt Kb Ab hAb ϖb ℓ' ξ Kℓ jℓ ϖt' y Bt Wt hBW n γ₀ τ₀ m ζc hjK a₀ ends ℱ G hG K₀ hK₀ B₀ hB₀ W₀' hW₀' inst hdomκ
  obtain ⟨Cs, ρ, -, hker, -, -, hrange, -⟩ := hObtM

  letI actR : MulSemiringAction ↥Cs (DrinfeldCurve.CoordRing q (ResidueField ↥A)) :=
    MulSemiringAction.compHom _ ((DrinfeldCurve.muAction q (ResidueField ↥A)).comp Cs.subtype)
  have hact : ∀ (ζ : ↥Cs) (a : DrinfeldCurve.CoordRing q (ResidueField ↥A)),
      ζ • a = DrinfeldCurve.muAction q (ResidueField ↥A) (ζ : ↥(rootsOfUnity (q + 1) (GaloisField q 2))) a := fun _ _ => rfl
  let T : Subring (DrinfeldCurve.CoordRing q (ResidueField ↥A)) :=
    { carrier := {a | ∀ ζ : ↥Cs, ζ • a = a}
      mul_mem' := fun {a b} ha hb ζ => by rw [smul_mul', ha ζ, hb ζ]
      one_mem' := fun ζ => smul_one ζ
      add_mem' := fun {a b} ha hb ζ => by rw [smul_add, ha ζ, hb ζ]
      zero_mem' := fun ζ => smul_zero ζ
      neg_mem' := fun {a} ha ζ => by rw [smul_neg, ha ζ] }
  have hTmem : ∀ a, a ∈ T ↔ ∀ ζ : ↥Cs, ζ • a = a := fun a => Iff.rfl
  letI algT : Algebra ↥T (DrinfeldCurve.CoordRing q (ResidueField ↥A)) := T.subtype.toAlgebra
  haveI : FaithfulSMul ↥T (DrinfeldCurve.CoordRing q (ResidueField ↥A)) :=
    (faithfulSMul_iff_algebraMap_injective _ _).mpr Subtype.val_injective
  haveI : IsGaloisGroup ↥Cs ↥T (DrinfeldCurve.CoordRing q (ResidueField ↥A)) := by
    refine ⟨⟨fun {σ τ} hστ => ?_⟩, ⟨fun ζ t a => ?_⟩, ⟨fun a ha => ⟨⟨a, ha⟩, rfl⟩⟩⟩
    · apply Subtype.ext
      apply C3GlueKit.Scal.sc_injective_on_hAction q (ResidueField ↥A)
      intro a
      have h1 := hστ a
      rw [hact, hact, DrinfeldCurve.muAction_eq_hAction, DrinfeldCurve.muAction_eq_hAction] at h1
      exact h1
    · show ζ • ((t : DrinfeldCurve.CoordRing q (ResidueField ↥A)) * a) = (t : DrinfeldCurve.CoordRing q (ResidueField ↥A)) * ζ • a
      rw [smul_mul', t.2 ζ]
  haveI := DrinfeldCurve.isDedekindDomain_coordRing q (ResidueField ↥A)
  have hTic : IsIntegrallyClosed ↥T :=
    IsGaloisGroup.isIntegrallyClosed_of_isIntegrallyClosed ↥Cs (A := ↥T) (B := DrinfeldCurve.CoordRing q (ResidueField ↥A))

  have hF := DrinfeldCurve.algebraMap_mem_quotField_iff_forall_muAction_eq_and_exists_of_mem_quotField q (ResidueField ↥A) Cs
  have hTq : ∀ t : ↥T, algebraMap (DrinfeldCurve.CoordRing q (ResidueField ↥A)) (DrinfeldCurve.drinfeldFunctionField q (ResidueField ↥A)) (t : DrinfeldCurve.CoordRing q (ResidueField ↥A)) ∈
      DrinfeldCurve.quotField q (ResidueField ↥A) Cs := fun t => (hF.1 _).mpr (fun ζ => t.2 ζ)
  let g0 : ↥T →+* ↥(DrinfeldCurve.quotField q (ResidueField ↥A) Cs) :=
    ((algebraMap (DrinfeldCurve.CoordRing q (ResidueField ↥A)) (DrinfeldCurve.drinfeldFunctionField q (ResidueField ↥A))).comp T.subtype).codRestrict
      (DrinfeldCurve.quotField q (ResidueField ↥A) Cs).toSubring (fun t => hTq t)
  have hg0 : ∀ t : ↥T, ((g0 t : ↥(DrinfeldCurve.quotField q (ResidueField ↥A) Cs)) : DrinfeldCurve.drinfeldFunctionField q (ResidueField ↥A)) =
      algebraMap _ _ (t : DrinfeldCurve.CoordRing q (ResidueField ↥A)) := fun t => rfl
  have hg0range : ∀ t : ↥T, g0 t ∈ ρ.range := fun t => (hrange _).mpr ⟨(t : DrinfeldCurve.CoordRing q (ResidueField ↥A)), (hg0 t).symm⟩
  let g : ↥T →+* ↥ρ.range := g0.codRestrict ρ.range hg0range
  have hginj : Function.Injective g := by
    intro s t hst
    have h1 : ((g0 s : ↥(DrinfeldCurve.quotField q (ResidueField ↥A) Cs)) : DrinfeldCurve.drinfeldFunctionField q (ResidueField ↥A)) = ((g0 t : ↥(DrinfeldCurve.quotField q (ResidueField ↥A) Cs)) : _) :=
      congrArg (fun z : ↥ρ.range => ((z : ↥(DrinfeldCurve.quotField q (ResidueField ↥A) Cs)) : DrinfeldCurve.drinfeldFunctionField q (ResidueField ↥A))) hst
    rw [hg0, hg0] at h1
    exact Subtype.ext (IsFractionRing.injective _ _ h1)
  have hgsurj : Function.Surjective g := by
    intro z
    obtain ⟨a, ha⟩ := (hrange (z : ↥(DrinfeldCurve.quotField q (ResidueField ↥A) Cs))).mp z.2
    have haq : algebraMap _ (DrinfeldCurve.drinfeldFunctionField q (ResidueField ↥A)) a ∈ DrinfeldCurve.quotField q (ResidueField ↥A) Cs := by
      rw [ha]; exact (z : ↥(DrinfeldCurve.quotField q (ResidueField ↥A) Cs)).2
    have haT : a ∈ T := fun ζ => (hF.1 a).mp haq ζ
    refine ⟨⟨a, haT⟩, Subtype.ext (Subtype.ext ?_)⟩
    show ((g0 ⟨a, haT⟩ : ↥(DrinfeldCurve.quotField q (ResidueField ↥A) Cs)) : DrinfeldCurve.drinfeldFunctionField q (ResidueField ↥A)) = _
    rw [hg0]; exact ha
  let eT : ↥T ≃+* (↥B₀ ⧸ Ideal.span {algebraMap ↥(A.comap (algebraMap ↥k₀ (AlgebraicClosure ℚ))) ↥B₀ ⟨π₀, hπ⟩}) :=
    (RingEquiv.ofBijective g ⟨hginj, hgsurj⟩).trans ((RingHom.quotientKerEquivRange ρ).symm.trans (Ideal.quotEquivOfEq hker))
  exact IsIntegrallyClosed.of_equiv eT
