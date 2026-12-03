import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.Order.Quantale
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Data.Int.Star
import Mathlib.NumberTheory.ModularForms.LevelOne.DimensionFormula
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib
import Definitions.Def_TwoChartCech_GluedLines
import Theorems.Thm_TwoChartCech_finrank_H0_sub_finrank_H1_gluedLinesSections
namespace P2MW.S_TwoChartCech_toNat_add_toNat_le_finrank_H0_gluedLinesSections_add
set_option autoImplicit false
p2m_open "LaurentPolynomial TwoChartCech P2MW.S_TwoChartCech_toNat_add_toNat_le_finrank_H0_gluedLinesSections_add.TwoChartCech Polynomial"

universe u

namespace GLH0Neg

variable {k : Type u} [Field k]

theorem support_mul_T (f : k[T;T⁻¹]) (e : ℤ) :
    (f * T e).coeff.support = f.coeff.support.map (addRightEmbedding e) := by
  have : (T e : k[T;T⁻¹]) = AddMonoidAlgebra.single e 1 := rfl
  rw [this]
  exact AddMonoidAlgebra.support_coeff_mul_single f 1 (fun y => by simp) e

theorem toLaurent_support_bound {p : k[X]} {N : ℕ} (hp : p ∈ degreeLT k N) :
    ∀ d ∈ (toLaurent p).coeff.support, 0 ≤ d ∧ d < N := by
  intro d hd
  rw [support_coeff_toLaurent, Finset.mem_map] at hd
  obtain ⟨e, he, rfl⟩ := hd
  refine ⟨by simp, ?_⟩
  have : e < N := by
    rw [mem_degreeLT] at hp
    by_contra hcon
    push Not at hcon
    have : (p.coeff e) = 0 := coeff_eq_zero_of_degree_lt (hp.trans_le (by exact_mod_cast hcon))
    exact (mem_support_iff.mp he) this
  show (e : ℤ) < N
  exact_mod_cast this

end GLH0Neg

namespace GLH0Neg

variable {k : Type u} [Field k] {s : ℕ} (a b lam : Fin s → kˣ) (n m : ℤ)

def fstL (x : ↥(gluedLinesSections k a b lam n m).H0) : k[T;T⁻¹] := ((x.1).1 : ↥(gluedLinesM0 k a b lam)).1.1

def sndL (x : ↥(gluedLinesSections k a b lam n m).H0) : k[T;T⁻¹] := ((x.1).1 : ↥(gluedLinesM0 k a b lam)).1.2

theorem fstL_add (x y : ↥(gluedLinesSections k a b lam n m).H0) : fstL a b lam n m (x + y) = fstL a b lam n m x + fstL a b lam n m y := rfl
theorem sndL_add (x y : ↥(gluedLinesSections k a b lam n m).H0) : sndL a b lam n m (x + y) = sndL a b lam n m x + sndL a b lam n m y := rfl
theorem fstL_smul (c : k) (x : ↥(gluedLinesSections k a b lam n m).H0) : fstL a b lam n m (c • x) = c • fstL a b lam n m x := rfl
theorem sndL_smul (c : k) (x : ↥(gluedLinesSections k a b lam n m).H0) : sndL a b lam n m (c • x) = c • sndL a b lam n m x := rfl

theorem val_M1_eq (x : ↥(gluedLinesSections k a b lam n m).H0) :
    ((x.1).2 : ↥(gluedLinesM1 k a b lam n m)).1 = ((x.1).1 : ↥(gluedLinesM0 k a b lam)).1 := by
  have hx := (Sections.mem_H0_iff _ x.1).mp x.2

  exact (congrArg Subtype.val hx).symm

theorem ext_of_fst_snd {x y : ↥(gluedLinesSections k a b lam n m).H0}
    (h1 : fstL a b lam n m x = fstL a b lam n m y) (h2 : sndL a b lam n m x = sndL a b lam n m y) : x = y := by
  have hp : ((x.1).1 : ↥(gluedLinesM0 k a b lam)).1 = ((y.1).1 : ↥(gluedLinesM0 k a b lam)).1 := Prod.ext h1 h2
  apply Subtype.ext
  apply Prod.ext
  · exact Subtype.ext hp
  · apply Subtype.ext
    rw [val_M1_eq, val_M1_eq]; exact hp

def mkH0 (f : k[T;T⁻¹] × k[T;T⁻¹]) (hc : GluedCond a b lam f) (hp : f ∈ (polyPart k).prod (polyPart k))
    (h1 : f.1 * T (-n) ∈ invPolyPart k) (h2 : f.2 * T (-m) ∈ invPolyPart k) :
    ↥(gluedLinesSections k a b lam n m).H0 :=
  ⟨(⟨f, hc, hp⟩, ⟨f, hc, h1, h2⟩), (Sections.mem_H0_iff _ _).mpr rfl⟩

@[scoped simp] theorem fstL_mkH0 (f : k[T;T⁻¹] × k[T;T⁻¹]) (hc hp h1 h2) : fstL a b lam n m (mkH0 a b lam n m f hc hp h1 h2) = f.1 := rfl
@[scoped simp] theorem sndL_mkH0 (f : k[T;T⁻¹] × k[T;T⁻¹]) (hc hp h1 h2) : sndL a b lam n m (mkH0 a b lam n m f hc hp h1 h2) = f.2 := rfl

theorem toLaurent_conds {p : k[X]} {N : ℕ} (hp : p ∈ degreeLT k N) (hN : ∀ d : ℕ, d < N → (d : ℤ) ≤ n) :
    toLaurent p ∈ polyPart k ∧ toLaurent p * T (-n) ∈ invPolyPart k := by
  have hb := toLaurent_support_bound hp
  refine ⟨(mem_polyPart_iff k).mpr fun d hd => (hb d hd).1, (mem_invPolyPart_iff k).mpr fun d hd => ?_⟩
  rw [support_mul_T, Finset.mem_map] at hd
  obtain ⟨e, he, rfl⟩ := hd
  have h0 := (hb e he).1
  have h1 := (hb e he).2
  have h2 := hN e.toNat (by omega)
  show e + -n ≤ 0
  omega

theorem levalUnit_toLaurent (u : kˣ) (p : k[X]) : levalUnit k u (toLaurent p) = p.eval (u : k) := by
  show LaurentPolynomial.eval₂ (RingHom.id k) u (toLaurent p) = _
  rw [eval₂_toLaurent, Polynomial.eval₂_id]

end GLH0Neg
p2m_reactivate "P2MW.S_TwoChartCech_toNat_add_toNat_le_finrank_H0_gluedLinesSections_add.GLH0Neg"

namespace TwoChartCech p2m_export "TwoChartCech" "levalUnit polyPart invPolyPart mem_polyPart_iff mem_invPolyPart_iff GluedCond gluedLinesM0 gluedLinesM1 gluedLinesSections Sections Sections.mem_H0_iff finrank_H0_sub_finrank_H1_gluedLinesSections" end TwoChartCech
namespace GLH0Neg

variable {k : Type u} [Field k] {s : ℕ} (a b lam : Fin s → kˣ) (n m : ℤ)

noncomputable def nodeDiff (N M : ℕ) : (↥(degreeLT k N) × ↥(degreeLT k M)) →ₗ[k] (Fin s → k) where
  toFun pq := fun i => (pq.1.1).eval (a i : k) - (lam i : k) * (pq.2.1).eval (b i : k)
  map_add' p q := by ext i; simp; ring
  map_smul' c p := by ext i; simp; ring

theorem finrank_H0_ge (ha : Function.Injective a) (N M : ℕ) (hN : ∀ d : ℕ, d < N → (d : ℤ) ≤ n) (hM : ∀ d : ℕ, d < M → (d : ℤ) ≤ m) :
    N + M ≤ Module.finrank k ↥(gluedLinesSections k a b lam n m).H0 + s := by
  classical
  let V := LinearMap.ker (nodeDiff a b lam N M)
  have cond : ∀ pq : V, GluedCond a b lam (toLaurent (pq.1.1.1), toLaurent (pq.1.2.1)) := by
    intro pq i
    have h0 : (pq.1.1.1).eval (a i : k) - (lam i : k) * (pq.1.2.1).eval (b i : k) = 0 :=
      congrFun (LinearMap.mem_ker.mp pq.2) i
    simp only [levalUnit_toLaurent]
    exact sub_eq_zero.mp h0
  let Ψ : V →ₗ[k] ↥(gluedLinesSections k a b lam n m).H0 :=
    { toFun := fun pq => mkH0 a b lam n m (toLaurent pq.1.1.1, toLaurent pq.1.2.1) (cond pq)
        (Subalgebra.mem_prod.mpr ⟨(toLaurent_conds n pq.1.1.2 hN).1, (toLaurent_conds m pq.1.2.2 hM).1⟩)
        (toLaurent_conds n pq.1.1.2 hN).2 (toLaurent_conds m pq.1.2.2 hM).2
      map_add' := fun p q => by
        apply ext_of_fst_snd
        · simp [fstL_add, map_add]
        · simp [sndL_add, map_add]
      map_smul' := fun c p => by
        apply ext_of_fst_snd
        · simp only [fstL_mkH0, RingHom.id_apply, fstL_smul]
          show toLaurent (c • p.1.1.1) = c • toLaurent p.1.1.1
          rw [Polynomial.smul_eq_C_mul, map_mul, Polynomial.toLaurent_C, LaurentPolynomial.smul_eq_C_mul]
        · simp only [sndL_mkH0, RingHom.id_apply, sndL_smul]
          show toLaurent (c • p.1.2.1) = c • toLaurent p.1.2.1
          rw [Polynomial.smul_eq_C_mul, map_mul, Polynomial.toLaurent_C, LaurentPolynomial.smul_eq_C_mul] }
  have hΨ : Function.Injective Ψ := by
    intro p q hpq
    have h1 := congrArg (fstL a b lam n m) hpq
    have h2 := congrArg (sndL a b lam n m) hpq
    simp only [Ψ, LinearMap.coe_mk, AddHom.coe_mk, fstL_mkH0, sndL_mkH0] at h1 h2
    exact Subtype.ext (Prod.ext (Subtype.ext (Polynomial.toLaurent_injective h1))
      (Subtype.ext (Polynomial.toLaurent_injective h2)))

  have hV : N + M ≤ Module.finrank k V + s := by
    have h1 := LinearMap.finrank_range_add_finrank_ker (nodeDiff a b lam N M)
    have h2 : Module.finrank k (↥(degreeLT k N) × ↥(degreeLT k M)) = N + M := by
      rw [Module.finrank_prod, LinearEquiv.finrank_eq (degreeLTEquiv k N), LinearEquiv.finrank_eq (degreeLTEquiv k M),
        Module.finrank_fin_fun, Module.finrank_fin_fun]
    have h3 : Module.finrank k (LinearMap.range (nodeDiff a b lam N M)) ≤ s := by
      calc Module.finrank k (LinearMap.range (nodeDiff a b lam N M)) ≤ Module.finrank k (Fin s → k) :=
            Submodule.finrank_le _
        _ = s := Module.finrank_fin_fun k
    show N + M ≤ Module.finrank k (LinearMap.ker (nodeDiff a b lam N M)) + s
    rw [h2] at h1
    omega
  have hfin : Module.Finite k ↥(gluedLinesSections k a b lam n m).H0 :=
    (TwoChartCech.finrank_H0_sub_finrank_H1_gluedLinesSections k a b lam ha n m).1
  have := LinearMap.finrank_le_finrank_of_injective hΨ
  omega

end GLH0Neg
p2m_reactivate "P2MW.S_TwoChartCech_toNat_add_toNat_le_finrank_H0_gluedLinesSections_add.GLH0Neg"

theorem solution
    (k : Type u) [Field k] {s : ℕ} (a b lam : Fin s → kˣ) (ha : Function.Injective a) (n m : ℤ) :
    (n + 1).toNat + (m + 1).toNat ≤ Module.finrank k ↥(gluedLinesSections k a b lam n m).H0 + s :=
  GLH0Neg.finrank_H0_ge a b lam n m ha (n + 1).toNat (m + 1).toNat (fun d hd => by omega) (fun d hd => by omega)
