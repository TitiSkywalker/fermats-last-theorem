import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib
import Definitions.Def_HeckeEis_BinaryFormRep
import Definitions.Def_Gamma0CoeffCohomology
import P2M.Util
namespace P2MW.S_HeckeEis_linearIndependent_coeffH1par_map_rat_complex

set_option autoImplicit false

set_option autoImplicit false

namespace HeckeEis
p2m_export "HeckeEis" "BinaryForm binarySubst binarySubst_X binarySubst_C binaryFormRepSL coeffCocycles coeffCoboundaries mem_coeffCoboundaries_iff IsParabolicCocycle coeffParabolicCocycles coeffH1par coeffH1parMk coeffH1parMk_surjective coeffH1parMk_eq_zero_iff"
namespace GenAux
p2m_open "HeckeEis"

variable {G : Type*} [Group G] {K : Type*} [CommRing K] {V : Type*} [AddCommGroup V] [Module K V]

end HeckeEis.GenAux

set_option autoImplicit false

noncomputable section

namespace HeckeEis
p2m_export "HeckeEis" "BinaryForm binarySubst binarySubst_X binarySubst_C binaryFormRepSL coeffCocycles coeffCoboundaries mem_coeffCoboundaries_iff IsParabolicCocycle coeffParabolicCocycles coeffH1par coeffH1parMk coeffH1parMk_surjective coeffH1parMk_eq_zero_iff"
namespace CoeffMapAux
p2m_open "HeckeEis"

open MvPolynomial
open scoped MatrixGroups

variable {R R' : Type*} [CommRing R] [CommRing R']

theorem map_binarySubst_int (φ : ℤ →+* R) (M : Matrix (Fin 2) (Fin 2) ℤ) (P : MvPolynomial (Fin 2) ℤ) :
    MvPolynomial.map φ (binarySubst ℤ M P) = binarySubst R M (MvPolynomial.map φ P) := by
  have key : (MvPolynomial.map φ).comp (binarySubst ℤ M : MvPolynomial (Fin 2) ℤ →ₐ[ℤ] MvPolynomial (Fin 2) ℤ).toRingHom
      = (binarySubst R M : MvPolynomial (Fin 2) R →ₐ[R] MvPolynomial (Fin 2) R).toRingHom.comp (MvPolynomial.map φ) :=
    MvPolynomial.ringHom_ext (fun a => by simp [binarySubst_C]) (fun j => by simp [binarySubst_X, map_sum])
  exact RingHom.congr_fun key P

def substCoeff (M : Matrix (Fin 2) (Fin 2) ℤ) (d d' : Fin 2 →₀ ℕ) : ℤ :=
  coeff d (binarySubst ℤ M (monomial d' 1))

theorem binarySubst_monomial_one (M : Matrix (Fin 2) (Fin 2) ℤ) (d' : Fin 2 →₀ ℕ) :
    binarySubst R M (monomial d' 1) = MvPolynomial.map (Int.castRingHom R) (binarySubst ℤ M (monomial d' 1)) := by
  rw [map_binarySubst_int, map_monomial, (Int.castRingHom R).map_one]

theorem coeff_binarySubst (M : Matrix (Fin 2) (Fin 2) ℤ) (P : MvPolynomial (Fin 2) R) (d : Fin 2 →₀ ℕ) :
    coeff d (binarySubst R M P) = ∑ d' ∈ P.support, (substCoeff M d d' : R) * coeff d' P := by
  conv_lhs => rw [P.as_sum, map_sum, coeff_sum]
  refine Finset.sum_congr rfl fun d' _ => ?_
  rw [show monomial d' (coeff d' P) = C (coeff d' P) * monomial d' 1 by rw [C_mul_monomial, mul_one], map_mul, binarySubst_C,
    coeff_C_mul, binarySubst_monomial_one, coeff_map, substCoeff, mul_comm]
  rfl

variable (f : R →+ R')

def pushCoeff (P : MvPolynomial (Fin 2) R) : MvPolynomial (Fin 2) R' :=
  ∑ d ∈ P.support, monomial d (f (coeff d P))

@[scoped simp] theorem coeff_pushCoeff (P : MvPolynomial (Fin 2) R) (d : Fin 2 →₀ ℕ) : coeff d (pushCoeff f P) = f (coeff d P) := by
  classical
  rw [pushCoeff, coeff_sum]
  simp only [coeff_monomial]
  rw [Finset.sum_ite_eq']
  split_ifs with h
  · rfl
  · rw [notMem_support_iff.mp h, map_zero]

theorem support_pushCoeff (P : MvPolynomial (Fin 2) R) : (pushCoeff f P).support ⊆ P.support := by
  intro d hd
  rw [mem_support_iff, coeff_pushCoeff] at hd
  rw [mem_support_iff]
  intro h; exact hd (by rw [h, map_zero])

theorem pushCoeff_mem (n : ℕ) {P : MvPolynomial (Fin 2) R} (hP : P ∈ BinaryForm R n) : pushCoeff f P ∈ BinaryForm R' n := by
  rw [mem_homogeneousSubmodule] at hP ⊢
  intro d hd
  exact hP (mem_support_iff.mp (support_pushCoeff f P (mem_support_iff.mpr hd)))

theorem pushCoeff_add (P Q : MvPolynomial (Fin 2) R) : pushCoeff f (P + Q) = pushCoeff f P + pushCoeff f Q := by
  ext d; simp

theorem pushCoeff_sub (P Q : MvPolynomial (Fin 2) R) : pushCoeff f (P - Q) = pushCoeff f P - pushCoeff f Q := by
  ext d; simp

theorem pushCoeff_zero : pushCoeff f (0 : MvPolynomial (Fin 2) R) = 0 := by
  ext d; simp

theorem pushCoeff_binarySubst (M : Matrix (Fin 2) (Fin 2) ℤ) (P : MvPolynomial (Fin 2) R) :
    pushCoeff f (binarySubst R M P) = binarySubst R' M (pushCoeff f P) := by
  classical
  ext d
  rw [coeff_pushCoeff, coeff_binarySubst, coeff_binarySubst, map_sum]

  rw [Finset.sum_subset (support_pushCoeff f P)]
  · refine Finset.sum_congr rfl fun d' _ => ?_
    rw [coeff_pushCoeff, ← zsmul_eq_mul, ← zsmul_eq_mul, map_zsmul]
  · intro d' _ hd'
    rw [notMem_support_iff.mp hd', mul_zero]

def pushForm (n : ℕ) (P : ↥(BinaryForm R n)) : ↥(BinaryForm R' n) := ⟨pushCoeff f P, pushCoeff_mem f n P.2⟩

@[scoped simp] theorem coe_pushForm (n : ℕ) (P : ↥(BinaryForm R n)) :
    ((pushForm f n P : ↥(BinaryForm R' n)) : MvPolynomial (Fin 2) R') = pushCoeff f P := rfl

theorem pushForm_add (n : ℕ) (P Q : ↥(BinaryForm R n)) : pushForm f n (P + Q) = pushForm f n P + pushForm f n Q :=
  Subtype.ext (by simp [pushCoeff_add])

theorem pushForm_sub (n : ℕ) (P Q : ↥(BinaryForm R n)) : pushForm f n (P - Q) = pushForm f n P - pushForm f n Q :=
  Subtype.ext (by simp [pushCoeff_sub])

theorem pushForm_zero (n : ℕ) : pushForm f n (0 : ↥(BinaryForm R n)) = 0 := Subtype.ext (by simp [pushCoeff_zero])

theorem pushForm_binaryFormRepSL (n : ℕ) (g : SL(2, ℤ)) (P : ↥(BinaryForm R n)) :
    pushForm f n (binaryFormRepSL R n g P) = binaryFormRepSL R' n g (pushForm f n P) :=
  Subtype.ext (by simp [pushCoeff_binarySubst])

section Cocycles

variable {Γ : Subgroup SL(2, ℤ)} (n : ℕ)

theorem pushForm_comp_mem_coeffCocycles {z : Γ → ↥(BinaryForm R n)}
    (hz : z ∈ coeffCocycles ((binaryFormRepSL R n).comp Γ.subtype)) :
    (fun g => pushForm f n (z g)) ∈ coeffCocycles ((binaryFormRepSL R' n).comp Γ.subtype) := by
  intro g h
  show pushForm f n (z (g * h)) = pushForm f n (z g) + binaryFormRepSL R' n ((g : Γ) : SL(2, ℤ)) (pushForm f n (z h))
  rw [hz g h, pushForm_add, ← pushForm_binaryFormRepSL]
  rfl

theorem isParabolicCocycle_pushForm_comp {z : Γ → ↥(BinaryForm R n)}
    (hz : IsParabolicCocycle ((binaryFormRepSL R n).comp Γ.subtype) z) :
    IsParabolicCocycle ((binaryFormRepSL R' n).comp Γ.subtype) (fun g => pushForm f n (z g)) := by
  intro γ hγ
  obtain ⟨u, hu⟩ := hz γ hγ
  refine ⟨pushForm f n u, ?_⟩
  rw [LinearMap.sub_apply, Module.End.one_apply] at hu ⊢
  change binaryFormRepSL R n (γ : SL(2, ℤ)) u - u = z γ at hu
  show binaryFormRepSL R' n (γ : SL(2, ℤ)) (pushForm f n u) - pushForm f n u = pushForm f n (z γ)
  rw [← hu, pushForm_sub, pushForm_binaryFormRepSL]

theorem pushForm_comp_mem_coeffParabolicCocycles {z : Γ → ↥(BinaryForm R n)}
    (hz : z ∈ coeffParabolicCocycles ((binaryFormRepSL R n).comp Γ.subtype)) :
    (fun g => pushForm f n (z g)) ∈ coeffParabolicCocycles ((binaryFormRepSL R' n).comp Γ.subtype) :=
  ⟨pushForm_comp_mem_coeffCocycles f n hz.1, isParabolicCocycle_pushForm_comp f n hz.2⟩

def pushPar : ↥(coeffParabolicCocycles ((binaryFormRepSL R n).comp Γ.subtype))
    →+ ↥(coeffParabolicCocycles ((binaryFormRepSL R' n).comp Γ.subtype)) where
  toFun z := ⟨fun g => pushForm f n (z.1 g), pushForm_comp_mem_coeffParabolicCocycles f n z.2⟩
  map_zero' := by
    apply Subtype.ext; funext g
    show pushForm f n ((0 : Γ → ↥(BinaryForm R n)) g) = 0
    rw [Pi.zero_apply, pushForm_zero]
  map_add' z w := by
    apply Subtype.ext; funext g
    show pushForm f n (z.1 g + w.1 g) = pushForm f n (z.1 g) + pushForm f n (w.1 g)
    rw [pushForm_add]

@[scoped simp] theorem pushPar_apply_coe (z : ↥(coeffParabolicCocycles ((binaryFormRepSL R n).comp Γ.subtype))) (g : Γ) :
    (((pushPar f n z).1 g : ↥(BinaryForm R' n)) : MvPolynomial (Fin 2) R') = pushCoeff f (z.1 g) := rfl

theorem pushPar_apply_val (z : ↥(coeffParabolicCocycles ((binaryFormRepSL R n).comp Γ.subtype))) (g : Γ) :
    (pushPar f n z).1 g = pushForm f n (z.1 g) := rfl

end Cocycles

end HeckeEis.CoeffMapAux
p2m_reactivate "P2MW.S_HeckeEis_linearIndependent_coeffH1par_map_rat_complex.HeckeEis P2MW.S_HeckeEis_linearIndependent_coeffH1par_map_rat_complex.HeckeEis.CoeffMapAux"
p2m_reactivate "P2MW.S_HeckeEis_linearIndependent_coeffH1par_map_rat_complex.HeckeEis"

end
p2m_reactivate "P2MW.S_HeckeEis_linearIndependent_coeffH1par_map_rat_complex.HeckeEis P2MW.S_HeckeEis_linearIndependent_coeffH1par_map_rat_complex.HeckeEis.CoeffMapAux"

namespace HeckeEis
p2m_export "HeckeEis" "BinaryForm binarySubst binarySubst_X binarySubst_C binaryFormRepSL coeffCocycles coeffCoboundaries mem_coeffCoboundaries_iff IsParabolicCocycle coeffParabolicCocycles coeffH1par coeffH1parMk coeffH1parMk_surjective coeffH1parMk_eq_zero_iff"
namespace CoeffMapAux
p2m_open "HeckeEis"

open MvPolynomial
open scoped MatrixGroups

theorem pushCoeff_ringHom_eq_map {R R' : Type*} [CommRing R] [CommRing R'] (φ : R →+* R') (P : MvPolynomial (Fin 2) R) :
    pushCoeff φ.toAddMonoidHom P = MvPolynomial.map φ P := by
  ext d
  rw [coeff_pushCoeff, coeff_map]
  rfl

end HeckeEis.CoeffMapAux
p2m_reactivate "P2MW.S_HeckeEis_linearIndependent_coeffH1par_map_rat_complex.HeckeEis P2MW.S_HeckeEis_linearIndependent_coeffH1par_map_rat_complex.HeckeEis.CoeffMapAux"
p2m_reactivate "P2MW.S_HeckeEis_linearIndependent_coeffH1par_map_rat_complex.HeckeEis P2MW.S_HeckeEis_linearIndependent_coeffH1par_map_rat_complex.HeckeEis.CoeffMapAux"

noncomputable section

namespace HeckeEis
p2m_export "HeckeEis" "BinaryForm binarySubst binarySubst_X binarySubst_C binaryFormRepSL coeffCocycles coeffCoboundaries mem_coeffCoboundaries_iff IsParabolicCocycle coeffParabolicCocycles coeffH1par coeffH1parMk coeffH1parMk_surjective coeffH1parMk_eq_zero_iff"
namespace QCAux
p2m_open "HeckeEis"

open MvPolynomial HeckeEis.CoeffMapAux HeckeEis.GenAux
open scoped MatrixGroups

abbrev ιQC : ℚ →+ ℂ := (algebraMap ℚ ℂ).toAddMonoidHom

abbrev BQC := Module.Basis.ofVectorSpace ℚ ℂ

abbrev πQC (α : Module.Basis.ofVectorSpaceIndex ℚ ℂ) : ℂ →+ ℚ := ((BQC).coord α).toAddMonoidHom

variable (n : ℕ)

theorem coe_pushForm_ιQC (P : ↥(BinaryForm ℚ n)) :
    ((pushForm ιQC n P : ↥(BinaryForm ℂ n)) : MvPolynomial (Fin 2) ℂ) = MvPolynomial.map (algebraMap ℚ ℂ) P := by
  rw [coe_pushForm]; exact pushCoeff_ringHom_eq_map _ _

theorem pushForm_π_smul_ι (α : Module.Basis.ofVectorSpaceIndex ℚ ℂ) (c : ℂ) (Q : ↥(BinaryForm ℚ n)) :
    pushForm (πQC α) n (c • pushForm ιQC n Q) = (BQC.coord α c) • Q := by
  apply Subtype.ext
  ext d
  simp only [coe_pushForm, coeff_pushCoeff, Submodule.coe_smul, coeff_smul, smul_eq_mul]
  show (BQC.coord α) (c * (algebraMap ℚ ℂ) (coeff d (Q : MvPolynomial (Fin 2) ℚ))) = _
  rw [mul_comm, ← Algebra.smul_def, LinearMap.map_smul, smul_eq_mul, mul_comm]

variable {Γ : Subgroup SL(2, ℤ)}

variable (Ψ : coeffH1par ((binaryFormRepSL ℚ n).comp Γ.subtype) →+ coeffH1par ((binaryFormRepSL ℂ n).comp Γ.subtype))
  (hΨ : ∀ z : ↥(coeffParabolicCocycles ((binaryFormRepSL ℚ n).comp Γ.subtype)), ∃ w : ↥(coeffParabolicCocycles ((binaryFormRepSL ℂ n).comp Γ.subtype)),
    (∀ g : Γ, ((w : Γ → ↥(BinaryForm ℂ n)) g : MvPolynomial (Fin 2) ℂ)
        = MvPolynomial.map (algebraMap ℚ ℂ) (((z : Γ → ↥(BinaryForm ℚ n)) g : MvPolynomial (Fin 2) ℚ))) ∧
    Ψ (coeffH1parMk _ z) = coeffH1parMk _ w)

include hΨ in
theorem Ψ_mk (z : ↥(coeffParabolicCocycles ((binaryFormRepSL ℚ n).comp Γ.subtype))) : Ψ (coeffH1parMk _ z) = coeffH1parMk _ (pushPar ιQC n z) := by
  obtain ⟨w, hw, h⟩ := hΨ z
  rw [h]
  congr 1
  apply Subtype.ext; funext g; apply Subtype.ext
  rw [hw g]
  exact (coe_pushForm_ιQC n _).symm

include hΨ in

theorem linearIndependent_comp {ι : Type*} (y : ι → coeffH1par ((binaryFormRepSL ℚ n).comp Γ.subtype)) (hy : LinearIndependent ℚ y) :
    LinearIndependent ℂ (fun i => Ψ (y i)) := by
  classical
  rw [linearIndependent_iff'] at hy ⊢
  intro t c hc i hi

  choose Y hY using fun i => coeffH1parMk_surjective ((binaryFormRepSL ℚ n).comp Γ.subtype) (y i)
  have hΨy : ∀ i, Ψ (y i) = coeffH1parMk _ (pushPar ιQC n (Y i)) := fun i => by rw [← hY i, Ψ_mk n Ψ hΨ]
  simp only [hΨy] at hc
  simp only [← LinearMap.map_smul (coeffH1parMk ((binaryFormRepSL ℂ n).comp Γ.subtype)), ← map_sum] at hc
  rw [coeffH1parMk_eq_zero_iff] at hc
  obtain ⟨v, hv⟩ := (mem_coeffCoboundaries_iff _ _).mp hc

  suffices hcoord : ∀ α, BQC.coord α (c i) = 0 from (BQC.forall_coord_eq_zero_iff).mp hcoord
  intro α

  have hrel : (∑ j ∈ t, (BQC.coord α (c j)) • (Y j : Γ → ↥(BinaryForm ℚ n)))
      ∈ coeffCoboundaries ((binaryFormRepSL ℚ n).comp Γ.subtype) := by
    rw [mem_coeffCoboundaries_iff]
    refine ⟨pushForm (πQC α) n v, funext fun g => ?_⟩
    have h1 := congrFun hv g
    change binaryFormRepSL ℂ n (g : SL(2, ℤ)) v - v = _ at h1
    show binaryFormRepSL ℚ n (g : SL(2, ℤ)) (pushForm (πQC α) n v) - pushForm (πQC α) n v = _
    rw [← pushForm_binaryFormRepSL, ← pushForm_sub, h1, Submodule.coe_sum, Finset.sum_apply, Finset.sum_apply]

    have hadd : ∀ (F : Finset ι) (G : ι → ↥(BinaryForm ℂ n)),
        pushForm (πQC α) n (∑ j ∈ F, G j) = ∑ j ∈ F, pushForm (πQC α) n (G j) := by
      intro F G
      exact map_sum (⟨⟨pushForm (πQC α) n, pushForm_zero _ n⟩, pushForm_add _ n⟩ : ↥(BinaryForm ℂ n) →+ ↥(BinaryForm ℚ n)) G F
    rw [hadd]
    refine Finset.sum_congr rfl fun j _ => ?_
    rw [Submodule.coe_smul, Pi.smul_apply, pushPar_apply_val, pushForm_π_smul_ι]
    rfl
  have hzero : (∑ j ∈ t, (BQC.coord α (c j)) • y j) = 0 := by
    have : (∑ j ∈ t, (BQC.coord α (c j)) • y j) = coeffH1parMk ((binaryFormRepSL ℚ n).comp Γ.subtype) (∑ j ∈ t, (BQC.coord α (c j)) • Y j) := by
      rw [map_sum]; exact Finset.sum_congr rfl fun j _ => by rw [map_smul, hY]
    rw [this, coeffH1parMk_eq_zero_iff]
    simpa [Submodule.coe_sum, Submodule.coe_smul] using hrel
  exact hy t (fun j => BQC.coord α (c j)) hzero i hi

end HeckeEis.QCAux
p2m_reactivate "P2MW.S_HeckeEis_linearIndependent_coeffH1par_map_rat_complex.HeckeEis P2MW.S_HeckeEis_linearIndependent_coeffH1par_map_rat_complex.HeckeEis.CoeffMapAux"
p2m_reactivate "P2MW.S_HeckeEis_linearIndependent_coeffH1par_map_rat_complex.HeckeEis P2MW.S_HeckeEis_linearIndependent_coeffH1par_map_rat_complex.HeckeEis.CoeffMapAux"

end
p2m_reactivate "P2MW.S_HeckeEis_linearIndependent_coeffH1par_map_rat_complex.HeckeEis P2MW.S_HeckeEis_linearIndependent_coeffH1par_map_rat_complex.HeckeEis.CoeffMapAux"

open scoped MatrixGroups in

theorem solution (n : ℕ) (Γ : Subgroup SL(2, ℤ))
    (Ψ : HeckeEis.coeffH1par ((HeckeEis.binaryFormRepSL ℚ n).comp Γ.subtype) →+ HeckeEis.coeffH1par ((HeckeEis.binaryFormRepSL ℂ n).comp Γ.subtype))
    (hΨ : ∀ z : ↥(HeckeEis.coeffParabolicCocycles ((HeckeEis.binaryFormRepSL ℚ n).comp Γ.subtype)),
      ∃ w : ↥(HeckeEis.coeffParabolicCocycles ((HeckeEis.binaryFormRepSL ℂ n).comp Γ.subtype)),
        (∀ g : Γ, ((w : Γ → ↥(HeckeEis.BinaryForm ℂ n)) g : MvPolynomial (Fin 2) ℂ)
            = MvPolynomial.map (algebraMap ℚ ℂ)
                (((z : Γ → ↥(HeckeEis.BinaryForm ℚ n)) g : MvPolynomial (Fin 2) ℚ))) ∧
        Ψ (HeckeEis.coeffH1parMk _ z) = HeckeEis.coeffH1parMk _ w)
    {ι : Type*} (y : ι → HeckeEis.coeffH1par ((HeckeEis.binaryFormRepSL ℚ n).comp Γ.subtype)) (hy : LinearIndependent ℚ y) :
    LinearIndependent ℂ (fun i => Ψ (y i)) :=
  HeckeEis.QCAux.linearIndependent_comp n Ψ hΨ y hy

