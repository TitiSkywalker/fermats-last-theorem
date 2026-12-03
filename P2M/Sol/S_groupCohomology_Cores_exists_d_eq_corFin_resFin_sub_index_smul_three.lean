import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.Order.Quantale
import Mathlib.AlgebraicGeometry.Scheme
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Homological.GroupCohomology.Functoriality
import Mathlib.Tactic.ENatToNat
import Mathlib
import Definitions.Def_GroupCohomology_CorestrictionFin
import P2M.Util
namespace P2MW.S_groupCohomology_Cores_exists_d_eq_corFin_resFin_sub_index_smul_three

set_option autoImplicit false
set_option synthInstance.maxHeartbeats 1600000
p2m_open "CategoryTheory groupCohomology P2MW.S_groupCohomology_Cores_exists_d_eq_corFin_resFin_sub_index_smul_three.groupCohomology groupCohomology.Cores P2MW.S_groupCohomology_Cores_exists_d_eq_corFin_resFin_sub_index_smul_three.groupCohomology.Cores"

namespace groupCohomology
p2m_export "groupCohomology" "congr cocycles inhomogeneousCochains.d_def inhomogeneousCochains"
p2m_open "groupCohomology"
namespace Cores
p2m_export "groupCohomology.Cores" "IsSlotInvariant resFin corFin Transversal Transversal.qinv fintypeQuot"
p2m_open "groupCohomology.Cores"

variable {k G : Type} [CommRing k] [Group G] {H : Subgroup G} [H.FiniteIndex] (A : Rep.{0} k G) (τ : Transversal H)

attribute [local instance] fintypeQuot

def hvec {n : ℕ} (q : G ⧸ H) (g : Fin n → G) : Fin n → H := fun i =>
  (τ.lam ((τ.σ q)⁻¹ * Fin.partialProd g (Fin.castSucc i)))⁻¹ * τ.lam ((τ.σ q)⁻¹ * Fin.partialProd g i.succ)

omit [H.FiniteIndex] in
lemma hvec_apply {n : ℕ} (q : G ⧸ H) (g : Fin n → G) (i : Fin n) :
    hvec τ q g i = (τ.lam ((τ.σ q)⁻¹ * Fin.partialProd g (Fin.castSucc i)))⁻¹
      * τ.lam ((τ.σ q)⁻¹ * Fin.partialProd g i.succ) := rfl

lemma corFin_eq_sum_hvec (n : ℕ) (u : (Fin n → H) → A) (g : Fin n → G) :
    corFin A τ n u g = ∑ q : G ⧸ H, A.ρ (τ.σ q) (u (hvec τ q g)) := rfl

section SlotInv

variable {U : Subgroup G} [U.Normal]

omit [H.FiniteIndex] in
lemma qinv_mul_of_mem (hUH : U ≤ H) (z : G) {ν : G} (hν : ν ∈ U) :
    Transversal.qinv (H := H) (z * ν) = Transversal.qinv (H := H) z := by
  rw [Transversal.qinv, Transversal.qinv, QuotientGroup.eq, mul_inv_rev, mul_inv_rev, inv_inv, inv_inv]

  exact hUH (Subgroup.Normal.conj_mem inferInstance ν hν z)

omit [H.FiniteIndex] in
lemma coe_lam_mul_of_mem (hUH : U ≤ H) (z : G) {ν : G} (hν : ν ∈ U) :
    (τ.lam (z * ν) : G) = τ.lam z * ((τ.σ (Transversal.qinv (H := H) z))⁻¹ * ν * τ.σ (Transversal.qinv (H := H) z)) := by
  rw [τ.coe_lam, τ.coe_lam, qinv_mul_of_mem hUH z hν]
  group

omit [H.FiniteIndex] in
lemma inv_mul_mul_mem {ν : G} (c : G) (hν : ν ∈ U) : c⁻¹ * ν * c ∈ U := by
  simpa using Subgroup.Normal.conj_mem inferInstance ν hν c⁻¹

end SlotInv

end Cores
end groupCohomology

namespace groupCohomology
p2m_export "groupCohomology" "congr cocycles inhomogeneousCochains.d_def inhomogeneousCochains"
p2m_open "groupCohomology"
namespace Cores
p2m_export "groupCohomology.Cores" "IsSlotInvariant resFin corFin Transversal Transversal.qinv fintypeQuot"
p2m_open "groupCohomology.Cores"

section DFormulas
variable {k G : Type} [CommRing k] [Group G] (A : Rep.{0} k G)

lemma d23_apply (b : (Fin 2 → G) → A) (a c e : G) :
    ((inhomogeneousCochains A).d 2 3).hom b ![a, c, e]
      = A.ρ a (b ![c, e]) - b ![a * c, e] + b ![a, c * e] - b ![a, c] := by
  rw [inhomogeneousCochains.d_def, inhomogeneousCochains.d_hom_apply]
  simp only [Fin.sum_univ_succ, Fin.sum_univ_zero, add_zero, Matrix.cons_val_zero, Fin.succ_zero_eq_one,
    Fin.succ_one_eq_two]
  have e0 : (fun i : Fin 2 => (![a, c, e] : Fin 3 → G) i.succ) = ![c, e] := by
    funext i; fin_cases i <;> rfl
  have e1 : Fin.contractNth (0 : Fin 3) (· * ·) (![a, c, e] : Fin 3 → G) = ![a * c, e] := by
    funext i; fin_cases i <;> simp [Fin.contractNth]
  have e2 : Fin.contractNth (1 : Fin 3) (· * ·) (![a, c, e] : Fin 3 → G) = ![a, c * e] := by
    funext i; fin_cases i <;> simp [Fin.contractNth]
  have e3 : Fin.contractNth (2 : Fin 3) (· * ·) (![a, c, e] : Fin 3 → G) = ![a, c] := by
    funext i; fin_cases i <;> simp [Fin.contractNth]
  rw [e0, e1, e2, e3]
  simp only [Fin.val_zero, Fin.val_one, Fin.val_two, pow_succ, pow_zero, one_mul, mul_neg, mul_one, neg_neg,
    neg_smul, one_smul]
  abel

lemma d34_apply (f : (Fin 3 → G) → A) (a c e r : G) :
    ((inhomogeneousCochains A).d 3 4).hom f ![a, c, e, r]
      = A.ρ a (f ![c, e, r]) - f ![a * c, e, r] + f ![a, c * e, r] - f ![a, c, e * r] + f ![a, c, e] := by
  rw [inhomogeneousCochains.d_def, inhomogeneousCochains.d_hom_apply]
  simp only [Fin.sum_univ_succ, Fin.sum_univ_zero, add_zero, Matrix.cons_val_zero, Fin.succ_zero_eq_one,
    Fin.succ_one_eq_two]
  have e0 : (fun i : Fin 3 => (![a, c, e, r] : Fin 4 → G) i.succ) = ![c, e, r] := by
    funext i; fin_cases i <;> rfl
  have e1 : Fin.contractNth (0 : Fin 4) (· * ·) (![a, c, e, r] : Fin 4 → G) = ![a * c, e, r] := by
    funext i; fin_cases i <;> simp [Fin.contractNth]
  have e2 : Fin.contractNth (1 : Fin 4) (· * ·) (![a, c, e, r] : Fin 4 → G) = ![a, c * e, r] := by
    funext i; fin_cases i <;> simp [Fin.contractNth]
  have e3 : Fin.contractNth (2 : Fin 4) (· * ·) (![a, c, e, r] : Fin 4 → G) = ![a, c, e * r] := by
    funext i; fin_cases i <;> simp [Fin.contractNth]
  have e4 : Fin.contractNth (3 : Fin 4) (· * ·) (![a, c, e, r] : Fin 4 → G) = ![a, c, e] := by
    funext i; fin_cases i <;> simp [Fin.contractNth]
  have e33 : ((2 : Fin 3).succ : Fin 4) = 3 := rfl
  simp only [e33]
  rw [e0, e1, e2, e3, e4]
  simp only [Fin.val_zero, Fin.val_one, Fin.val_two, show ((3 : Fin 4) : ℕ) = 3 from rfl, pow_succ, pow_zero,
    one_mul, mul_neg, mul_one, neg_neg, neg_smul, one_smul]
  abel

lemma core_identity (u : (Fin 3 → G) → A) (hu : ((inhomogeneousCochains A).d 3 4).hom u = 0)
    (x0 a c e x1 x2 x3 h0 h1 h2 : G) (r1 : x0 * a = h0 * x1) (r2 : x1 * c = h1 * x2) (r3 : x2 * e = h2 * x3) :
    A.ρ h0 (u ![x1, c, e] - u ![h1, x2, e] + u ![h1, h2, x3])
      - (u ![x0, a * c, e] - u ![h0 * h1, x2, e] + u ![h0 * h1, h2, x3])
      + (u ![x0, a, c * e] - u ![h0, x1, c * e] + u ![h0, h1 * h2, x3])
      - (u ![x0, a, c] - u ![h0, x1, c] + u ![h0, h1, x2])
    = -(u ![h0, h1, h2] - A.ρ x0 (u ![a, c, e])) := by
  have I1 : A.ρ x0 (u ![a, c, e]) - u ![x0 * a, c, e] + u ![x0, a * c, e] - u ![x0, a, c * e] + u ![x0, a, c] = 0 := by
    rw [← d34_apply, hu]; rfl
  have I2 : A.ρ h0 (u ![x1, c, e]) - u ![h0 * x1, c, e] + u ![h0, x1 * c, e] - u ![h0, x1, c * e] + u ![h0, x1, c] = 0 := by
    rw [← d34_apply, hu]; rfl
  have I3 : A.ρ h0 (u ![h1, x2, e]) - u ![h0 * h1, x2, e] + u ![h0, h1 * x2, e] - u ![h0, h1, x2 * e] + u ![h0, h1, x2] = 0 := by
    rw [← d34_apply, hu]; rfl
  have I4 : A.ρ h0 (u ![h1, h2, x3]) - u ![h0 * h1, h2, x3] + u ![h0, h1 * h2, x3] - u ![h0, h1, h2 * x3] + u ![h0, h1, h2] = 0 := by
    rw [← d34_apply, hu]; rfl
  rw [r1] at I1
  rw [r2] at I2
  rw [r3] at I3
  simp only [map_sub, map_add]
  linear_combination (norm := abel) I2 - I1 - I3 + I4

end DFormulas

section Frames

variable {k G : Type} [CommRing k] [Group G] {H : Subgroup G} (A : Rep.{0} k G) (τ : Transversal H)

lemma coe_hvec_eq {n : ℕ} (q : G ⧸ H) (g : Fin n → G) (i : Fin n) :
    (hvec τ q g i : G) = τ.lam ((τ.σ ((Fin.partialProd g (Fin.castSucc i))⁻¹ • q))⁻¹ * g i) := by
  rw [hvec_apply, Subgroup.coe_mul, InvMemClass.coe_inv, Fin.partialProd_succ, ← mul_assoc,
    τ.coe_lam_mul ((τ.σ q)⁻¹ * Fin.partialProd g (Fin.castSucc i)) (g i), τ.qinv_σ_inv_mul, inv_mul_cancel_left]

lemma frame_rel (q : G ⧸ H) (g : G) :
    (τ.σ q)⁻¹ * g = τ.lam ((τ.σ q)⁻¹ * g) * (τ.σ (g⁻¹ • q))⁻¹ := by
  conv_lhs => rw [← τ.lam_mul_σ_inv ((τ.σ q)⁻¹ * g), τ.qinv_σ_inv_mul]

lemma coe_lam_frame_mul (q : G ⧸ H) (g g' : G) :
    (τ.lam ((τ.σ q)⁻¹ * (g * g')) : G) = τ.lam ((τ.σ q)⁻¹ * g) * τ.lam ((τ.σ (g⁻¹ • q))⁻¹ * g') := by
  rw [← mul_assoc, τ.coe_lam_mul ((τ.σ q)⁻¹ * g) g', τ.qinv_σ_inv_mul]

lemma hvec3_zero (q : G ⧸ H) (a c e : G) : (hvec τ q ![a, c, e] 0 : G) = τ.lam ((τ.σ q)⁻¹ * a) := by
  rw [coe_hvec_eq]; simp [Fin.partialProd_zero]
lemma hvec3_one (q : G ⧸ H) (a c e : G) : (hvec τ q ![a, c, e] 1 : G) = τ.lam ((τ.σ (a⁻¹ • q))⁻¹ * c) := by
  rw [coe_hvec_eq]
  have : Fin.partialProd ![a, c, e] (Fin.castSucc 1) = a := by
    rw [show (Fin.castSucc (1 : Fin 3) : Fin 4) = (0 : Fin 3).succ from rfl, Fin.partialProd_succ, Fin.castSucc_zero,
      Fin.partialProd_zero, one_mul]; rfl
  rw [this]; rfl
lemma hvec3_two (q : G ⧸ H) (a c e : G) : (hvec τ q ![a, c, e] 2 : G) = τ.lam ((τ.σ (c⁻¹ • a⁻¹ • q))⁻¹ * e) := by
  rw [coe_hvec_eq]
  have : Fin.partialProd ![a, c, e] (Fin.castSucc 2) = a * c := by
    rw [show (Fin.castSucc (2 : Fin 3) : Fin 4) = (1 : Fin 3).succ from rfl, Fin.partialProd_succ,
      show (Fin.castSucc (1 : Fin 3) : Fin 4) = (0 : Fin 3).succ from rfl, Fin.partialProd_succ, Fin.castSucc_zero,
      Fin.partialProd_zero, one_mul]; rfl
  rw [this, mul_inv_rev, mul_smul]; rfl

end Frames

section CorRes3

variable {k G : Type} [CommRing k] [Group G] {H : Subgroup G} [H.FiniteIndex] (A : Rep.{0} k G) (τ : Transversal H)

attribute [local instance] fintypeQuot

noncomputable def beta (u : (Fin 3 → G) → A) (q : G ⧸ H) (v w : G) : A :=
  u ![(τ.σ q)⁻¹, v, w] - u ![τ.lam ((τ.σ q)⁻¹ * v), (τ.σ (v⁻¹ • q))⁻¹, w]
    + u ![τ.lam ((τ.σ q)⁻¹ * v), τ.lam ((τ.σ (v⁻¹ • q))⁻¹ * w), (τ.σ (w⁻¹ • v⁻¹ • q))⁻¹]

noncomputable def bFin3 (u : (Fin 3 → G) → A) : (Fin 2 → G) → A := fun g =>
  -∑ q : G ⧸ H, A.ρ (τ.σ q) (beta A τ u q (g 0) (g 1))

lemma bFin3_pair (u : (Fin 3 → G) → A) (v w : G) :
    bFin3 A τ u ![v, w] = -∑ q : G ⧸ H, A.ρ (τ.σ q) (beta A τ u q v w) := rfl

theorem d_bFin3 (u : (Fin 3 → G) → A) (hu : ((inhomogeneousCochains A).d 3 4).hom u = 0) (g : Fin 3 → G) :
    ((inhomogeneousCochains A).d 2 3).hom (bFin3 A τ u) g = corFin A τ 3 (resFin A 3 u) g - H.index • u g := by

  have hg : g = ![g 0, g 1, g 2] := by funext i; fin_cases i <;> rfl
  set a := g 0; set c := g 1; set e := g 2
  rw [hg, d23_apply, bFin3_pair, bFin3_pair, bFin3_pair, bFin3_pair, corFin_eq_sum_hvec]

  have hidx : H.index • u ![a, c, e] = ∑ q : G ⧸ H, A.ρ (τ.σ q) (A.ρ (τ.σ q)⁻¹ (u ![a, c, e])) := by
    rw [Finset.sum_congr rfl fun q _ => by rw [← Module.End.mul_apply, ← map_mul, mul_inv_cancel, map_one,
      Module.End.one_apply], Finset.sum_const, Finset.card_univ, ← Nat.card_eq_fintype_card]; rfl

  have hhead : A.ρ a (-∑ q : G ⧸ H, A.ρ (τ.σ q) (beta A τ u q c e)) =
      -∑ q : G ⧸ H, A.ρ (τ.σ q) (A.ρ (τ.lam ((τ.σ q)⁻¹ * a) : G) (beta A τ u (a⁻¹ • q) c e)) := by
    rw [map_neg, map_sum]
    congr 1
    symm
    refine (Fintype.sum_equiv (MulAction.toPerm a⁻¹) _ _ (fun q => ?_))
    show A.ρ (τ.σ q) (A.ρ (τ.lam ((τ.σ q)⁻¹ * a) : G) (beta A τ u (a⁻¹ • q) c e)) = A.ρ a (A.ρ (τ.σ (a⁻¹ • q)) (beta A τ u (a⁻¹ • q) c e))
    rw [← Module.End.mul_apply, ← map_mul, ← τ.mul_σ q a, map_mul, Module.End.mul_apply]
  rw [hhead, hidx, ← Finset.sum_sub_distrib]
  simp only [neg_sub_neg, sub_neg_eq_add, ← Finset.sum_add_distrib, ← Finset.sum_sub_distrib, ← Finset.sum_neg_distrib,
    ← map_add, ← map_sub, ← map_neg]
  refine Finset.sum_congr rfl fun q _ => ?_
  congr 1

  set x0 : G := (τ.σ q)⁻¹ with hx0
  set h0 : G := (τ.lam (x0 * a) : G) with hh0
  set x1 : G := (τ.σ (a⁻¹ • q))⁻¹ with hx1
  set h1 : G := (τ.lam (x1 * c) : G) with hh1
  set x2 : G := (τ.σ (c⁻¹ • a⁻¹ • q))⁻¹ with hx2
  set h2 : G := (τ.lam (x2 * e) : G) with hh2
  set x3 : G := (τ.σ (e⁻¹ • c⁻¹ • a⁻¹ • q))⁻¹ with hx3
  have r1 : x0 * a = h0 * x1 := frame_rel τ q a
  have r2 : x1 * c = h1 * x2 := frame_rel τ (a⁻¹ • q) c
  have r3 : x2 * e = h2 * x3 := frame_rel τ (c⁻¹ • a⁻¹ • q) e
  have hv : (fun i => (hvec τ q ![a, c, e] i : G)) = ![h0, h1, h2] := by
    funext i; fin_cases i
    · exact hvec3_zero τ q a c e
    · exact hvec3_one τ q a c e
    · exact hvec3_two τ q a c e
  have e1 : (τ.lam (x0 * (a * c)) : G) = h0 * h1 := coe_lam_frame_mul τ q a c
  have e2 : (τ.lam (x1 * (c * e)) : G) = h1 * h2 := coe_lam_frame_mul τ (a⁻¹ • q) c e
  have c1 : (a * c)⁻¹ • q = c⁻¹ • a⁻¹ • q := by rw [mul_inv_rev, mul_smul]
  have c2 : (c * e)⁻¹ • a⁻¹ • q = e⁻¹ • c⁻¹ • a⁻¹ • q := by rw [mul_inv_rev, mul_smul]
  have c3 : e⁻¹ • (a * c)⁻¹ • q = e⁻¹ • c⁻¹ • a⁻¹ • q := by rw [c1]
  simp only [resFin, hv, beta, ← hx0, ← hx1, c1, c2, c3, ← hx2, ← hx3, e1, e2, ← hh0, ← hh1, ← hh2]
  have key := core_identity A u hu x0 a c e x1 x2 x3 h0 h1 h2 r1 r2 r3
  simp only [map_sub, map_add, map_neg] at key ⊢

  linear_combination (norm := abel) -key

omit [H.FiniteIndex] in
lemma inv_smul_coset_eq {U : Subgroup G} [U.Normal] (hUH : U ≤ H) {ν : G} (hν : ν ∈ U) (r : G ⧸ H) :
    ν⁻¹ • r = r := by
  induction r using QuotientGroup.induction_on with
  | H z =>
    show (((ν⁻¹ * z : G)) : G ⧸ H) = (z : G ⧸ H)
    rw [QuotientGroup.eq, mul_inv_rev, inv_inv]
    exact hUH (by simpa using Subgroup.Normal.conj_mem inferInstance ν hν z⁻¹)

omit [H.FiniteIndex] in
lemma mul_inv_smul_eq {U : Subgroup G} [U.Normal] (hUH : U ≤ H) (g : G) {ν : G} (hν : ν ∈ U) (r : G ⧸ H) :
    (g * ν)⁻¹ • r = g⁻¹ • r := by
  rw [mul_inv_rev, mul_smul, inv_smul_coset_eq hUH hν]

omit [H.FiniteIndex] in
lemma vec3_mul (a b c a' b' c' : G) : (![a, b, c] : Fin 3 → G) * ![a', b', c'] = ![a * a', b * b', c * c'] := by
  funext i; fin_cases i <;> rfl

omit [H.FiniteIndex] in
lemma beta_mul {U : Subgroup G} [U.Normal] (hUH : U ≤ H) (u : (Fin 3 → G) → A) (hu : IsSlotInvariant U u)
    (q : G ⧸ H) (v w s0 s1 : G) (hs0 : s0 ∈ U) (hs1 : s1 ∈ U) :
    beta A τ u q (v * s0) (w * s1) = beta A τ u q v w := by

  have l0 := coe_lam_mul_of_mem τ hUH ((τ.σ q)⁻¹ * v) hs0
  have l1 := coe_lam_mul_of_mem τ hUH ((τ.σ (v⁻¹ • q))⁻¹ * w) hs1
  set t0 : G := (τ.σ (Transversal.qinv (H := H) ((τ.σ q)⁻¹ * v)))⁻¹ * s0 * τ.σ (Transversal.qinv (H := H) ((τ.σ q)⁻¹ * v))
  set t1 : G := (τ.σ (Transversal.qinv (H := H) ((τ.σ (v⁻¹ • q))⁻¹ * w)))⁻¹ * s1 *
    τ.σ (Transversal.qinv (H := H) ((τ.σ (v⁻¹ • q))⁻¹ * w))
  have ht0 : t0 ∈ U := inv_mul_mul_mem _ hs0
  have ht1 : t1 ∈ U := inv_mul_mul_mem _ hs1
  simp only [beta]
  rw [mul_inv_smul_eq hUH v hs0, mul_inv_smul_eq hUH w hs1, ← mul_assoc, l0, ← mul_assoc ((τ.σ (v⁻¹ • q))⁻¹), l1]
  have e1 : (![(τ.σ q)⁻¹, v * s0, w * s1] : Fin 3 → G) = ![(τ.σ q)⁻¹, v, w] * ![1, s0, s1] := by
    rw [vec3_mul, mul_one]
  have e2 : (![(τ.lam ((τ.σ q)⁻¹ * v) : G) * t0, (τ.σ (v⁻¹ • q))⁻¹, w * s1] : Fin 3 → G)
      = ![(τ.lam ((τ.σ q)⁻¹ * v) : G), (τ.σ (v⁻¹ • q))⁻¹, w] * ![t0, 1, s1] := by
    rw [vec3_mul, mul_one]
  have e3 : (![(τ.lam ((τ.σ q)⁻¹ * v) : G) * t0, (τ.lam ((τ.σ (v⁻¹ • q))⁻¹ * w) : G) * t1, (τ.σ (w⁻¹ • v⁻¹ • q))⁻¹] : Fin 3 → G)
      = ![(τ.lam ((τ.σ q)⁻¹ * v) : G), (τ.lam ((τ.σ (v⁻¹ • q))⁻¹ * w) : G), (τ.σ (w⁻¹ • v⁻¹ • q))⁻¹] * ![t0, t1, 1] := by
    rw [vec3_mul, mul_one]
  rw [e1, e2, e3, hu _ _ (by intro i; fin_cases i <;> simp [ht0, ht1, hs0, hs1, U.one_mem]),
    hu _ _ (by intro i; fin_cases i <;> simp [ht0, ht1, hs0, hs1, U.one_mem]),
    hu _ _ (by intro i; fin_cases i <;> simp [ht0, ht1, hs0, hs1, U.one_mem])]

lemma isSlotInvariant_bFin3 (U : Subgroup G) [U.Normal] (hUH : U ≤ H) (u : (Fin 3 → G) → A)
    (hu : IsSlotInvariant U u) : IsSlotInvariant U (bFin3 A τ u) := by
  intro g s hs
  show -(∑ q : G ⧸ H, A.ρ (τ.σ q) (beta A τ u q ((g * s) 0) ((g * s) 1))) = -(∑ q : G ⧸ H, A.ρ (τ.σ q) (beta A τ u q (g 0) (g 1)))
  simp only [Pi.mul_apply, beta_mul A τ hUH u hu _ _ _ _ _ (hs 0) (hs 1)]

theorem exists_d_eq_corFin_resFin_sub_index_smul_three_aux (u : (Fin 3 → G) → A)
    (hu : ((inhomogeneousCochains A).d 3 4).hom u = 0) :
    ∃ b : (Fin 2 → G) → A,
      ((inhomogeneousCochains A).d 2 3).hom b = corFin A τ 3 (resFin A 3 u) - H.index • u ∧
      ∀ U : Subgroup G, U.Normal → U ≤ H → IsSlotInvariant U u → IsSlotInvariant U b := by
  refine ⟨bFin3 A τ u, ?_, fun U hN hUH hinv => ?_⟩
  · funext g
    rw [d_bFin3 A τ u hu g, Pi.sub_apply, Pi.smul_apply]
  · haveI := hN
    exact isSlotInvariant_bFin3 A τ U hUH u hinv

end CorRes3

end Cores
end groupCohomology

theorem solution
    {k G : Type} [CommRing k] [Group G] (A : Rep.{0} k G) (H : Subgroup G) [H.FiniteIndex]
    (τ : Transversal H) (u : (Fin 3 → G) → A)
    (hu : ((inhomogeneousCochains A).d 3 4).hom u = 0) :
    ∃ b : (Fin 2 → G) → A,
      ((inhomogeneousCochains A).d 2 3).hom b = corFin A τ 3 (resFin A 3 u) - H.index • u ∧
      ∀ U : Subgroup G, U.Normal → U ≤ H → IsSlotInvariant U u → IsSlotInvariant U b :=
  groupCohomology.Cores.exists_d_eq_corFin_resFin_sub_index_smul_three_aux A τ u hu
