module
public import Definitions.Def_ModularCurve_X0
public import Definitions.Def_ModularCurve_LaurentCoeff
public import Definitions.Def_ModularCurve_PhiGen
public import Theorems.Thm_ModularCurve_coeffMap_qExpand
public import Theorems.Thm_ModularCurve_PhiGen_splits_prime_at_slot
public import Theorems.Thm_ModularCurve_finrank_adjoin_jqN_eq_dedekindPsi
public import Theorems.Thm_ModularCurve_aeval_jqN_toAdjoin
public import Theorems.Thm_ModularCurve_phiIrreducible_of_prime
public import Mathlib.FieldTheory.Separable
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_ModularCurve_phiIrreducible_all
attribute [-simp] ModularForm.val_heckeDiagMatrix ModularForm.heckeU_zero ModularForm.heckeU_zero_left ModularForm.heckeT_zero ModularForm.val_heckeMatrix ModularForm.heckeMatrix_zero ModularForm.heckeT_zero_left ModularForm.heckeDiagMatrix_zero ModularForm.val_upperTriangularGL

set_option autoImplicit false

noncomputable section

p2m_open "ModularCurve~coeffEmb_qExpand P2MW.S_ModularCurve_phiIrreducible_all.ModularCurve ModularCurve.PhiGen"
open scoped IntermediateField

namespace ModularCurve
p2m_export "ModularCurve" "qExpand qExpand_coeff_mul qExpand_coeff_of_not_dvd qExpand_one_apply qExpand_qExpand jq coeff_jq_neg_one coeff_jq_of_lt jqN dedekindPsi evalAtJ_X ModularPolynomialData ModularPolynomialData.toAdjoin coeffEmb coeffEmb_coeff qTwist qTwist_coeff qTwist_one_apply qTwist_qTwist qTwist_qExpand PhiIrreducible coeffMap_qExpand PhiGen.splits_prime_at_slot finrank_adjoin_jqN_eq_dedekindPsi aeval_jqN_toAdjoin phiIrreducible_of_prime"
namespace W1
p2m_open "ModularCurve~coeffEmb_qExpand"

variable {K : Type*} [Field K] [Algebra ℚ K]

end ModularCurve.W1

namespace ModularCurve
p2m_export "ModularCurve" "qExpand qExpand_coeff_mul qExpand_coeff_of_not_dvd qExpand_one_apply qExpand_qExpand jq coeff_jq_neg_one coeff_jq_of_lt jqN dedekindPsi evalAtJ_X ModularPolynomialData ModularPolynomialData.toAdjoin coeffEmb coeffEmb_coeff qTwist qTwist_coeff qTwist_one_apply qTwist_qTwist qTwist_qExpand PhiIrreducible coeffMap_qExpand PhiGen.splits_prime_at_slot finrank_adjoin_jqN_eq_dedekindPsi aeval_jqN_toAdjoin phiIrreducible_of_prime"
namespace W1
p2m_open "ModularCurve~coeffEmb_qExpand"

variable {K : Type*} [Field K] [Algebra ℚ K]

def qTwistEquiv (u : Kˣ) : LaurentSeries K ≃+* LaurentSeries K where
  toFun := qTwist u
  invFun := qTwist u⁻¹
  left_inv := fun f => by
    show qTwist u⁻¹ (qTwist u f) = f
    rw [qTwist_qTwist, inv_mul_cancel, qTwist_one_apply]
  right_inv := fun f => by
    show qTwist u (qTwist u⁻¹ f) = f
    rw [qTwist_qTwist, mul_inv_cancel, qTwist_one_apply]
  map_mul' := map_mul _
  map_add' := map_add _

omit [Algebra ℚ K] in
@[scoped simp] theorem qTwistEquiv_apply (u : Kˣ) (f : LaurentSeries K) : qTwistEquiv u f = qTwist u f := rfl

end ModularCurve.W1
p2m_reactivate "P2MW.S_ModularCurve_phiIrreducible_all.ModularCurve P2MW.S_ModularCurve_phiIrreducible_all.ModularCurve.W1"
p2m_reactivate "P2MW.S_ModularCurve_phiIrreducible_all.ModularCurve"

namespace ModularCurve
p2m_export "ModularCurve" "qExpand qExpand_coeff_mul qExpand_coeff_of_not_dvd qExpand_one_apply qExpand_qExpand jq coeff_jq_neg_one coeff_jq_of_lt jqN dedekindPsi evalAtJ_X ModularPolynomialData ModularPolynomialData.toAdjoin coeffEmb coeffEmb_coeff qTwist qTwist_coeff qTwist_one_apply qTwist_qTwist qTwist_qExpand PhiIrreducible coeffMap_qExpand PhiGen.splits_prime_at_slot finrank_adjoin_jqN_eq_dedekindPsi aeval_jqN_toAdjoin phiIrreducible_of_prime"
namespace W1
p2m_open "ModularCurve~coeffEmb_qExpand"

variable {K : Type*} [Field K] [Algebra ℚ K]

end ModularCurve.W1
p2m_reactivate "P2MW.S_ModularCurve_phiIrreducible_all.ModularCurve P2MW.S_ModularCurve_phiIrreducible_all.ModularCurve.W1"
p2m_reactivate "P2MW.S_ModularCurve_phiIrreducible_all.ModularCurve P2MW.S_ModularCurve_phiIrreducible_all.ModularCurve.W1"

namespace ModularCurve
p2m_export "ModularCurve" "qExpand qExpand_coeff_mul qExpand_coeff_of_not_dvd qExpand_one_apply qExpand_qExpand jq coeff_jq_neg_one coeff_jq_of_lt jqN dedekindPsi evalAtJ_X ModularPolynomialData ModularPolynomialData.toAdjoin coeffEmb coeffEmb_coeff qTwist qTwist_coeff qTwist_one_apply qTwist_qTwist qTwist_qExpand PhiIrreducible coeffMap_qExpand PhiGen.splits_prime_at_slot finrank_adjoin_jqN_eq_dedekindPsi aeval_jqN_toAdjoin phiIrreducible_of_prime"
namespace W1
p2m_open "ModularCurve~coeffEmb_qExpand"

variable {K : Type*} [Field K] [Algebra ℚ K]

private theorem prod_form_ne_zero (N : ℕ) (ζ : Kˣ) (p : ℕ) [NeZero p] (e : ℕ) [NeZero e]
    (u : Kˣ) :
    (Polynomial.X - Polynomial.C (qExpand K (p * (p * e)) (qTwist (u ^ (p * p)) (coeffEmb K jq)))) *
        ∏ b ∈ Finset.range p,
          (Polynomial.X - Polynomial.C (qExpand K e (qTwist (u * ζ ^ (b * (N / p))) (coeffEmb K jq)))) ≠ 0 :=
  mul_ne_zero (Polynomial.X_sub_C_ne_zero _)
    (Polynomial.monic_prod_of_monic _ _ fun _ _ => Polynomial.monic_X_sub_C _).ne_zero

end ModularCurve.W1
p2m_reactivate "P2MW.S_ModularCurve_phiIrreducible_all.ModularCurve P2MW.S_ModularCurve_phiIrreducible_all.ModularCurve.W1"
p2m_reactivate "P2MW.S_ModularCurve_phiIrreducible_all.ModularCurve P2MW.S_ModularCurve_phiIrreducible_all.ModularCurve.W1"

namespace ModularCurve
p2m_export "ModularCurve" "qExpand qExpand_coeff_mul qExpand_coeff_of_not_dvd qExpand_one_apply qExpand_qExpand jq coeff_jq_neg_one coeff_jq_of_lt jqN dedekindPsi evalAtJ_X ModularPolynomialData ModularPolynomialData.toAdjoin coeffEmb coeffEmb_coeff qTwist qTwist_coeff qTwist_one_apply qTwist_qTwist qTwist_qExpand PhiIrreducible coeffMap_qExpand PhiGen.splits_prime_at_slot finrank_adjoin_jqN_eq_dedekindPsi aeval_jqN_toAdjoin phiIrreducible_of_prime"
namespace W1
p2m_open "ModularCurve~coeffEmb_qExpand"

end ModularCurve.W1
p2m_reactivate "P2MW.S_ModularCurve_phiIrreducible_all.ModularCurve P2MW.S_ModularCurve_phiIrreducible_all.ModularCurve.W1"
p2m_reactivate "P2MW.S_ModularCurve_phiIrreducible_all.ModularCurve P2MW.S_ModularCurve_phiIrreducible_all.ModularCurve.W1"

namespace ModularCurve p2m_export "ModularCurve" "qExpand qExpand_coeff_mul qExpand_coeff_of_not_dvd qExpand_one_apply qExpand_qExpand jq coeff_jq_neg_one coeff_jq_of_lt jqN dedekindPsi evalAtJ_X ModularPolynomialData ModularPolynomialData.toAdjoin coeffEmb coeffEmb_coeff qTwist qTwist_coeff qTwist_one_apply qTwist_qTwist qTwist_qExpand PhiIrreducible coeffMap_qExpand PhiGen.splits_prime_at_slot finrank_adjoin_jqN_eq_dedekindPsi aeval_jqN_toAdjoin phiIrreducible_of_prime" end ModularCurve
p2m_open_scoped "ModularCurve" in
private theorem ModularCurve.phiIrreducible_all (N : ℕ) [NeZero N] (data : ModularPolynomialData N) :
    PhiIrreducible data := by
  have haev : Polynomial.aeval (jqN N) data.toAdjoin = 0 := aeval_jqN_toAdjoin data
  have hα : IsIntegral ℚ⟮jq⟯ (jqN N) :=
    ⟨data.toAdjoin, data.toAdjoin_monic, by rw [← Polynomial.aeval_def]; exact haev⟩
  have hdvd : minpoly ℚ⟮jq⟯ (jqN N) ∣ data.toAdjoin := minpoly.dvd _ _ haev
  have hdegm : (minpoly ℚ⟮jq⟯ (jqN N)).natDegree = dedekindPsi N := by
    rw [← IntermediateField.adjoin.finrank hα]
    exact finrank_adjoin_jqN_eq_dedekindPsi N
  have hdegt : data.toAdjoin.natDegree = dedekindPsi N := by
    rw [ModularPolynomialData.toAdjoin, Polynomial.Monic.natDegree_map data.monic]
    exact data.natDegree_eq
  have heq : data.toAdjoin = minpoly ℚ⟮jq⟯ (jqN N) :=
    Polynomial.eq_of_monic_of_dvd_of_natDegree_le (minpoly.monic hα) data.toAdjoin_monic
      hdvd (le_of_eq (hdegt.trans hdegm.symm))
  show Irreducible data.toAdjoin
  rw [heq]
  exact minpoly.irreducible hα

p2m_open_scoped "ModularCurve" in
private theorem ModularCurve.separable_toAdjoin (N : ℕ) [NeZero N] (data : ModularPolynomialData N) :
    data.toAdjoin.Separable :=
  Irreducible.separable (phiIrreducible_all N data)

p2m_open_scoped "ModularCurve" in
private theorem ModularCurve.separable_toAdjoin_of_prime (p : ℕ) [hp : Fact (Nat.Prime p)]
    (data : ModularPolynomialData p) : data.toAdjoin.Separable :=
  Irreducible.separable (phiIrreducible_of_prime p data)

end
p2m_reactivate "P2MW.S_ModularCurve_phiIrreducible_all.ModularCurve P2MW.S_ModularCurve_phiIrreducible_all.ModularCurve.W1"

p2m_open "ModularCurve~coeffEmb_qExpand" in open _root_.P2MW.S_ModularCurve_phiIrreducible_all.ModularCurve ModularCurve.PhiGen in

theorem solution (N : ℕ) [NeZero N] (data : ModularPolynomialData N) : PhiIrreducible data :=
  ModularCurve.phiIrreducible_all N data

