import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.AlgebraicGeometry.Scheme
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.MarkovCategory.Positive
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Data.Pi.Interval
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.GroupTheory.IsPerfect
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.PiTensorProduct
import Mathlib.Tactic.Polynomial.Basic
import Definitions.Def_ModularCurve_UVCrossingChart
import Theorems.Thm_ModularCurve_UVCrossingModel_chartHom_C
import Theorems.Thm_ModularCurve_UVCrossingModel_range_chartHom_le_fixedSubring
namespace P2MW.S_ModularCurve_UVCrossingModel_range_chartHom_eq_fixedSubring

universe u

noncomputable section

namespace ModularCurve
p2m_export "ModularCurve" "uvCrossingIdeal UVCrossingModel uvSwapEquiv uvSwapEquiv_apply uvSwapEquiv_crossing UVCrossingModel.range_chartHom_le_fixedSubring"
p2m_open "ModularCurve"

theorem uvSwapEquiv_uvSwapEquiv {W : Type*} [CommRing W] (f : MvPowerSeries (Fin 2) W) :
    uvSwapEquiv (uvSwapEquiv f) = f := by
  have h := MvPowerSeries.renameEquiv_trans (R := W)
    (Equiv.swap (0 : Fin 2) 1) (Equiv.swap (0 : Fin 2) 1)
  rw [Equiv.swap_swap, MvPowerSeries.renameEquiv_refl] at h
  calc uvSwapEquiv (uvSwapEquiv f)
      = ((MvPowerSeries.renameEquiv W (Equiv.swap (0 : Fin 2) 1)).trans
          (MvPowerSeries.renameEquiv W (Equiv.swap (0 : Fin 2) 1))) f := rfl
    _ = (AlgEquiv.refl (R := W) (A₁ := MvPowerSeries (Fin 2) W)) f := by rw [h]
    _ = f := rfl

namespace UVCrossingModel
p2m_export "ModularCurve.UVCrossingModel" "sAmbient sAmbient_def chartHom chartHom_apply mk const mk_surjective crossingSwap crossingSwap_mk fixedSubring mem_fixedSubring_iff chartHom_C range_chartHom_le_fixedSubring"
p2m_open "ModularCurve.UVCrossingModel"

theorem const_pow {W : Type*} [CommRing W] (π : W) (w : W) (n : ℕ) : const π (w ^ n) = const π w ^ n := by
  show mk π (MvPowerSeries.C (w ^ n)) = mk π (MvPowerSeries.C w) ^ n
  rw [map_pow, map_pow]

end UVCrossingModel

end ModularCurve

namespace ModularCurve
p2m_export "ModularCurve" "uvCrossingIdeal UVCrossingModel uvSwapEquiv uvSwapEquiv_apply uvSwapEquiv_crossing UVCrossingModel.range_chartHom_le_fixedSubring"
p2m_open "ModularCurve"

namespace SymmetricTwoVars

noncomputable section

open MvPowerSeries

variable {W : Type u} [CommRing W]

def pairIdx (i j : ℕ) : Fin 2 →₀ ℕ :=
  Finsupp.single (0 : Fin 2) i + Finsupp.single (1 : Fin 2) j

theorem pairIdx_def (i j : ℕ) :
    pairIdx i j = Finsupp.single (0 : Fin 2) i + Finsupp.single (1 : Fin 2) j := rfl

@[scoped simp] theorem pairIdx_apply_zero (i j : ℕ) : pairIdx i j 0 = i := by
  rw [pairIdx_def, Finsupp.add_apply, Finsupp.single_eq_same,
    Finsupp.single_eq_of_ne (by decide), add_zero]

@[scoped simp] theorem pairIdx_apply_one (i j : ℕ) : pairIdx i j 1 = j := by
  rw [pairIdx_def, Finsupp.add_apply, Finsupp.single_eq_of_ne (by decide),
    Finsupp.single_eq_same, zero_add]

theorem eq_pairIdx (d : Fin 2 →₀ ℕ) : d = pairIdx (d 0) (d 1) := by
  ext t
  revert t
  rw [Fin.forall_fin_two]
  exact ⟨(pairIdx_apply_zero _ _).symm, (pairIdx_apply_one _ _).symm⟩

theorem pairIdx_injEq {i j k l : ℕ} : pairIdx i j = pairIdx k l ↔ i = k ∧ j = l := by
  constructor
  · intro h
    constructor
    · simpa using DFunLike.congr_fun h 0
    · simpa using DFunLike.congr_fun h 1
  · rintro ⟨rfl, rfl⟩
    rfl

theorem pairIdx_add (i j k l : ℕ) :
    pairIdx i j + pairIdx k l = pairIdx (i + k) (j + l) := by
  ext t
  revert t
  rw [Fin.forall_fin_two]
  constructor <;> simp

theorem pairIdx_le_iff {i j k l : ℕ} : pairIdx k l ≤ pairIdx i j ↔ k ≤ i ∧ l ≤ j := by
  rw [Finsupp.le_def]
  rw [Fin.forall_fin_two]
  simp

theorem pairIdx_tsub (i j k l : ℕ) :
    pairIdx i j - pairIdx k l = pairIdx (i - k) (j - l) := by
  ext t
  revert t
  rw [Fin.forall_fin_two]
  constructor <;> simp [Finsupp.tsub_apply]

theorem mapDomain_swap_pairIdx (i j : ℕ) :
    Finsupp.mapDomain (⇑(Equiv.swap (0 : Fin 2) 1)) (pairIdx i j) = pairIdx j i := by
  rw [pairIdx_def, Finsupp.mapDomain_add, Finsupp.mapDomain_single, Finsupp.mapDomain_single,
    Equiv.swap_apply_left, Equiv.swap_apply_right, pairIdx_def]
  exact add_comm _ _

def SwapInvariant (f : MvPowerSeries (Fin 2) W) : Prop :=
  MvPowerSeries.rename (⇑(Equiv.swap (0 : Fin 2) 1)) f = f

theorem swapInvariant_of {f : MvPowerSeries (Fin 2) W}
    (h : MvPowerSeries.rename (⇑(Equiv.swap (0 : Fin 2) 1)) f = f) : SwapInvariant f := h

theorem SwapInvariant.rename_eq {f : MvPowerSeries (Fin 2) W} (hf : SwapInvariant f) :
    MvPowerSeries.rename (⇑(Equiv.swap (0 : Fin 2) 1)) f = f := hf

theorem coeff_rename_swap (f : MvPowerSeries (Fin 2) W) (d : Fin 2 →₀ ℕ) :
    coeff d (MvPowerSeries.rename (⇑(Equiv.swap (0 : Fin 2) 1)) f)
      = coeff (Finsupp.mapDomain (⇑(Equiv.swap (0 : Fin 2) 1)) d) f := by
  have hcomp : (⇑(Equiv.swap (0 : Fin 2) 1)) ∘ (⇑(Equiv.swap (0 : Fin 2) 1)) = id := by
    funext x
    exact Equiv.swap_apply_self _ _ x
  have h := MvPowerSeries.coeff_embDomain_rename (Equiv.swap (0 : Fin 2) 1).toEmbedding f
    (Finsupp.mapDomain (⇑(Equiv.swap (0 : Fin 2) 1)) d)
  rw [Finsupp.embDomain_eq_mapDomain] at h
  simp only [Equiv.coe_toEmbedding] at h
  rw [← Finsupp.mapDomain_comp, hcomp, Finsupp.mapDomain_id] at h
  exact h

theorem swapInvariant_iff_coeff (f : MvPowerSeries (Fin 2) W) :
    SwapInvariant f ↔ ∀ i j : ℕ, coeff (pairIdx j i) f = coeff (pairIdx i j) f := by
  constructor
  · intro hf i j
    conv_rhs => rw [← hf.rename_eq]
    rw [coeff_rename_swap, mapDomain_swap_pairIdx]
  · intro h
    apply MvPowerSeries.ext
    intro d
    obtain ⟨i, j, rfl⟩ : ∃ i j, d = pairIdx i j := ⟨d 0, d 1, eq_pairIdx d⟩
    rw [coeff_rename_swap, mapDomain_swap_pairIdx]
    exact h i j

protected theorem SwapInvariant.sub {f g : MvPowerSeries (Fin 2) W}
    (hf : SwapInvariant f) (hg : SwapInvariant g) : SwapInvariant (f - g) := by
  apply swapInvariant_of
  rw [map_sub, hf.rename_eq, hg.rename_eq]

def elemSym1 : MvPowerSeries (Fin 2) W := MvPowerSeries.X 0 + MvPowerSeries.X 1

theorem elemSym1_def :
    elemSym1 (W := W) = MvPowerSeries.X 0 + MvPowerSeries.X 1 := rfl

def elemSym2 : MvPowerSeries (Fin 2) W := MvPowerSeries.X 0 * MvPowerSeries.X 1

theorem elemSym2_def :
    elemSym2 (W := W) = MvPowerSeries.X 0 * MvPowerSeries.X 1 := rfl

def elemSymPair : Fin 2 → MvPowerSeries (Fin 2) W := ![elemSym1, elemSym2]

@[scoped simp] theorem elemSymPair_zero : elemSymPair (W := W) 0 = elemSym1 := rfl

@[scoped simp] theorem elemSymPair_one : elemSymPair (W := W) 1 = elemSym2 := rfl

theorem constantCoeff_elemSym1 :
    MvPowerSeries.constantCoeff (elemSym1 (W := W)) = 0 := by
  rw [elemSym1_def, map_add, MvPowerSeries.constantCoeff_X, MvPowerSeries.constantCoeff_X,
    add_zero]

theorem elemSym2_eq_monomial :
    elemSym2 (W := W) = MvPowerSeries.monomial (pairIdx 1 1) 1 := by
  rw [elemSym2_def, MvPowerSeries.X_def, MvPowerSeries.X_def,
    MvPowerSeries.monomial_mul_monomial, one_mul]
  rfl

theorem coeff_monomial_pairIdx (i j k l : ℕ) (a : W) :
    coeff (pairIdx i j) (MvPowerSeries.monomial (pairIdx k l) a)
      = if i = k ∧ j = l then a else 0 := by
  classical
  rw [MvPowerSeries.coeff_monomial]
  simp only [pairIdx_injEq]

theorem coeff_elemSym1_pow (p i j : ℕ) :
    coeff (pairIdx i j) (elemSym1 (W := W) ^ p)
      = if i + j = p then (p.choose i : W) else 0 := by
  classical
  rw [elemSym1_def, add_pow, map_sum]
  have h1 : ∀ k ∈ Finset.range (p + 1),
      coeff (pairIdx i j)
          ((MvPowerSeries.X (0 : Fin 2) : MvPowerSeries (Fin 2) W) ^ k
            * MvPowerSeries.X 1 ^ (p - k) * ((p.choose k : ℕ) : MvPowerSeries (Fin 2) W))
        = if i = k ∧ j = p - k then (p.choose k : W) else 0 := by
    intro k _
    rw [MvPowerSeries.X_pow_eq, MvPowerSeries.X_pow_eq, MvPowerSeries.monomial_mul_monomial,
      one_mul,
      ← map_natCast (MvPowerSeries.C : W →+* MvPowerSeries (Fin 2) W) (p.choose k),
      MvPowerSeries.coeff_mul_C]
    rw [show (Finsupp.single (0 : Fin 2) k + Finsupp.single (1 : Fin 2) (p - k))
        = pairIdx k (p - k) from rfl]
    rw [coeff_monomial_pairIdx, ite_mul, one_mul, zero_mul]
  rw [Finset.sum_congr rfl h1]
  by_cases hij : i + j = p
  · rw [if_pos hij,
      Finset.sum_eq_single_of_mem i (Finset.mem_range.mpr (by omega))
        (fun k _ hk => if_neg fun hc => hk hc.1.symm),
      if_pos ⟨rfl, by omega⟩]
  · rw [if_neg hij]
    apply Finset.sum_eq_zero
    intro k hk
    apply if_neg
    rintro ⟨rfl, rfl⟩
    exact hij (by have := Finset.mem_range.mp hk; omega)

theorem hasSubst_elemSym1 : PowerSeries.HasSubst (elemSym1 (W := W)) :=
  PowerSeries.HasSubst.of_constantCoeff_zero constantCoeff_elemSym1

def substS (φ : PowerSeries W) : MvPowerSeries (Fin 2) W :=
  PowerSeries.subst (elemSym1 (W := W)) φ

theorem substS_def (φ : PowerSeries W) :
    substS φ = PowerSeries.subst (elemSym1 (W := W)) φ := rfl

theorem coeff_substS (φ : PowerSeries W) (i j : ℕ) :
    coeff (pairIdx i j) (substS φ)
      = ((i + j).choose i : W) * PowerSeries.coeff (i + j) φ := by
  rw [substS_def, PowerSeries.coeff_subst hasSubst_elemSym1]
  rw [finsum_eq_single _ (i + j)
    (fun d hd => by rw [coeff_elemSym1_pow, if_neg fun hc => hd hc.symm, smul_zero])]
  rw [coeff_elemSym1_pow, if_pos rfl, smul_eq_mul, mul_comm]

theorem swapInvariant_substS (φ : PowerSeries W) : SwapInvariant (substS φ) := by
  rw [swapInvariant_iff_coeff]
  intro i j
  rw [coeff_substS, coeff_substS, Nat.add_comm j i]
  have h := Nat.choose_symm (Nat.le_add_right i j)
  rw [show i + j - i = j by omega] at h
  rw [h]

def bottomSeries (f : MvPowerSeries (Fin 2) W) : PowerSeries W :=
  PowerSeries.mk fun n => coeff (pairIdx n 0) f

@[scoped simp] theorem coeff_bottomSeries (f : MvPowerSeries (Fin 2) W) (n : ℕ) :
    PowerSeries.coeff n (bottomSeries f) = coeff (pairIdx n 0) f :=
  PowerSeries.coeff_mk _ _

private def _root_.ModularCurve.SymmetricTwoVars.shiftDiag (f : MvPowerSeries (Fin 2) W) : MvPowerSeries (Fin 2) W :=
  fun d => coeff (d + pairIdx 1 1) f

p2m_export "ModularCurve.SymmetricTwoVars" "shiftDiag"
theorem coeff_shiftDiag (f : MvPowerSeries (Fin 2) W) (d : Fin 2 →₀ ℕ) :
    coeff d (shiftDiag f) = coeff (d + pairIdx 1 1) f := rfl

protected theorem SwapInvariant.shiftDiag {f : MvPowerSeries (Fin 2) W}
    (hf : SwapInvariant f) : SwapInvariant (shiftDiag f) := by
  rw [swapInvariant_iff_coeff]
  intro i j
  rw [coeff_shiftDiag, coeff_shiftDiag, pairIdx_add, pairIdx_add]
  exact (swapInvariant_iff_coeff f).mp hf (i + 1) (j + 1)

theorem elemSym2_mul_shiftDiag {f : MvPowerSeries (Fin 2) W} (hf : SwapInvariant f)
    (h0 : ∀ n, coeff (pairIdx n 0) f = 0) :
    elemSym2 * shiftDiag f = f := by
  classical
  apply MvPowerSeries.ext
  intro d
  obtain ⟨i, j, rfl⟩ : ∃ i j, d = pairIdx i j := ⟨d 0, d 1, eq_pairIdx d⟩
  rw [elemSym2_eq_monomial, MvPowerSeries.coeff_monomial_mul]
  by_cases h : pairIdx 1 1 ≤ pairIdx i j
  · rw [if_pos h, one_mul, pairIdx_tsub, coeff_shiftDiag, pairIdx_add]
    obtain ⟨h1, h2⟩ := pairIdx_le_iff.mp h
    rw [show i - 1 + 1 = i by omega, show j - 1 + 1 = j by omega]
  · rw [if_neg h]
    have hij : i = 0 ∨ j = 0 := by
      rcases Nat.eq_zero_or_pos i with hi | hi
      · exact Or.inl hi
      rcases Nat.eq_zero_or_pos j with hj | hj
      · exact Or.inr hj
      exact absurd (pairIdx_le_iff.mpr ⟨hi, hj⟩) h
    rcases hij with rfl | rfl
    · rw [(swapInvariant_iff_coeff f).mp hf j 0]
      exact (h0 j).symm
    · exact (h0 i).symm

def newton (f : MvPowerSeries (Fin 2) W) : ℕ → MvPowerSeries (Fin 2) W
  | 0 => f
  | n + 1 => shiftDiag (newton f n - substS (bottomSeries (newton f n)))

theorem newton_zero (f : MvPowerSeries (Fin 2) W) : newton f 0 = f := rfl

theorem newton_succ (f : MvPowerSeries (Fin 2) W) (n : ℕ) :
    newton f (n + 1) = shiftDiag (newton f n - substS (bottomSeries (newton f n))) := rfl

theorem swapInvariant_newton {f : MvPowerSeries (Fin 2) W} (hf : SwapInvariant f) (n : ℕ) :
    SwapInvariant (newton f n) := by
  induction n with
  | zero => exact hf
  | succ n ih => exact (ih.sub (swapInvariant_substS _)).shiftDiag

theorem newton_step {f : MvPowerSeries (Fin 2) W} (hf : SwapInvariant f) (n : ℕ) :
    newton f n
      = substS (bottomSeries (newton f n)) + elemSym2 * newton f (n + 1) := by
  have hsym : SwapInvariant (newton f n - substS (bottomSeries (newton f n))) :=
    (swapInvariant_newton hf n).sub (swapInvariant_substS _)
  have h0 : ∀ m, coeff (pairIdx m 0)
      (newton f n - substS (bottomSeries (newton f n))) = 0 := by
    intro m
    rw [map_sub, coeff_substS, coeff_bottomSeries, Nat.add_zero, Nat.choose_self,
      Nat.cast_one, one_mul, sub_self]
  have hdiv := elemSym2_mul_shiftDiag hsym h0
  rw [newton_succ, hdiv]
  ring

theorem newton_telescope {f : MvPowerSeries (Fin 2) W} (hf : SwapInvariant f) (K : ℕ) :
    f = (∑ q ∈ Finset.range K, substS (bottomSeries (newton f q)) * elemSym2 ^ q)
        + elemSym2 ^ K * newton f K := by
  induction K with
  | zero => simp [newton_zero]
  | succ K ih =>
    conv_lhs => rw [ih, newton_step hf K]
    rw [Finset.sum_range_succ]
    ring

theorem swapInvariant_iff_uvSwapEquiv_eq (f : MvPowerSeries (Fin 2) W) :
    SwapInvariant f ↔ uvSwapEquiv f = f := by
  constructor
  · intro hf
    rw [uvSwapEquiv_apply]
    exact hf.rename_eq
  · intro h
    apply swapInvariant_of
    rw [← uvSwapEquiv_apply]
    exact h

end

end SymmetricTwoVars
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_range_chartHom_eq_fixedSubring.ModularCurve.SymmetricTwoVars"

end ModularCurve
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_range_chartHom_eq_fixedSubring.ModularCurve.SymmetricTwoVars P2MW.S_ModularCurve_UVCrossingModel_range_chartHom_eq_fixedSubring.ModularCurve"

namespace ModularCurve
p2m_export "ModularCurve" "uvCrossingIdeal UVCrossingModel uvSwapEquiv uvSwapEquiv_apply uvSwapEquiv_crossing UVCrossingModel.range_chartHom_le_fixedSubring"
p2m_open "ModularCurve"

noncomputable section

namespace UVCrossingModel
p2m_export "ModularCurve.UVCrossingModel" "sAmbient sAmbient_def chartHom chartHom_apply mk const mk_surjective crossingSwap crossingSwap_mk fixedSubring mem_fixedSubring_iff chartHom_C range_chartHom_le_fixedSubring"
p2m_open "ModularCurve.UVCrossingModel"

open SymmetricTwoVars

section CrossingGenerator

variable {W : Type u} [CommRing W]

theorem coeff_mul_crossing (π : W) (h : MvPowerSeries (Fin 2) W) (i j : ℕ) :
    MvPowerSeries.coeff (pairIdx i j)
        (h * ((MvPowerSeries.X 0 : MvPowerSeries (Fin 2) W) * MvPowerSeries.X 1
          - MvPowerSeries.C π))
      = (if 1 ≤ i ∧ 1 ≤ j then MvPowerSeries.coeff (pairIdx (i - 1) (j - 1)) h else 0)
        - MvPowerSeries.coeff (pairIdx i j) h * π := by
  classical
  have he : (MvPowerSeries.X 0 : MvPowerSeries (Fin 2) W) * MvPowerSeries.X 1
      = MvPowerSeries.monomial (pairIdx 1 1) 1 := by
    rw [← elemSym2_def]
    exact elemSym2_eq_monomial
  rw [mul_sub, map_sub, MvPowerSeries.coeff_mul_C, he, MvPowerSeries.coeff_mul_monomial]
  congr 1
  by_cases hij : pairIdx 1 1 ≤ pairIdx i j
  · rw [if_pos hij, if_pos (pairIdx_le_iff.mp hij), pairIdx_tsub, mul_one]
  · rw [if_neg hij, if_neg fun hc => hij (pairIdx_le_iff.mpr hc)]

theorem mk_crossing_eq_zero (π : W) :
    mk π ((MvPowerSeries.X 0 : MvPowerSeries (Fin 2) W) * MvPowerSeries.X 1
      - MvPowerSeries.C π) = 0 :=
  Ideal.Quotient.eq_zero_iff_mem.mpr (Ideal.subset_span rfl)

theorem mk_elemSym2 (π : W) :
    mk π (elemSym2 : MvPowerSeries (Fin 2) W) = const π π := by
  show Ideal.Quotient.mk (uvCrossingIdeal W π) _ = Ideal.Quotient.mk (uvCrossingIdeal W π) _
  rw [Ideal.Quotient.mk_eq_mk_iff_sub_mem, elemSym2_def]
  exact Ideal.subset_span rfl

theorem mk_substS (π : W) (φ : PowerSeries W) :
    mk π (substS φ) = chartHom π φ := by
  rw [chartHom_apply, substS_def,
    show (elemSym1 : MvPowerSeries (Fin 2) W) = sAmbient W by
      rw [elemSym1_def, sAmbient_def]]

end CrossingGenerator
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_range_chartHom_eq_fixedSubring.ModularCurve.SymmetricTwoVars P2MW.S_ModularCurve_UVCrossingModel_range_chartHom_eq_fixedSubring.ModularCurve"

section LowerPart

variable {W : Type u} [CommRing W]

theorem coeff_uvSwapEquiv (f : MvPowerSeries (Fin 2) W) (i j : ℕ) :
    MvPowerSeries.coeff (pairIdx i j) (uvSwapEquiv f)
      = MvPowerSeries.coeff (pairIdx j i) f := by
  rw [uvSwapEquiv_apply, coeff_rename_swap, mapDomain_swap_pairIdx]

def lowerPart (g : MvPowerSeries (Fin 2) W) : MvPowerSeries (Fin 2) W :=
  fun d => if d 1 < d 0 then MvPowerSeries.coeff d g else 0

theorem coeff_lowerPart' (g : MvPowerSeries (Fin 2) W) (d : Fin 2 →₀ ℕ) :
    MvPowerSeries.coeff d (lowerPart g)
      = if d 1 < d 0 then MvPowerSeries.coeff d g else 0 := rfl

theorem coeff_lowerPart (g : MvPowerSeries (Fin 2) W) (i j : ℕ) :
    MvPowerSeries.coeff (pairIdx i j) (lowerPart g)
      = if j < i then MvPowerSeries.coeff (pairIdx i j) g else 0 := by
  rw [coeff_lowerPart', pairIdx_apply_zero, pairIdx_apply_one]

theorem lowerPart_sub_uvSwapEquiv {g : MvPowerSeries (Fin 2) W}
    (hanti : uvSwapEquiv g = -g)
    (hdiag : ∀ i : ℕ, MvPowerSeries.coeff (pairIdx i i) g = 0) :
    lowerPart g - uvSwapEquiv (lowerPart g) = g := by
  apply MvPowerSeries.ext
  intro d
  obtain ⟨i, j, rfl⟩ : ∃ i j, d = pairIdx i j := ⟨d 0, d 1, eq_pairIdx d⟩
  rw [map_sub, coeff_uvSwapEquiv, coeff_lowerPart, coeff_lowerPart]
  have hg : MvPowerSeries.coeff (pairIdx j i) g
      = -MvPowerSeries.coeff (pairIdx i j) g := by
    have h8 := coeff_uvSwapEquiv g i j
    rw [hanti, map_neg] at h8
    exact h8.symm
  rcases lt_trichotomy j i with hlt | heq | hgt
  · rw [if_pos hlt, if_neg (by omega), sub_zero]
  · rw [if_neg (by omega), if_neg (by omega), sub_zero]
    have h9 : MvPowerSeries.coeff (pairIdx i j) g = 0 := by
      rw [heq]
      exact hdiag i
    exact h9.symm
  · rw [if_neg (by omega), if_pos hgt, zero_sub, hg, neg_neg]

end LowerPart
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_range_chartHom_eq_fixedSubring.ModularCurve.SymmetricTwoVars P2MW.S_ModularCurve_UVCrossingModel_range_chartHom_eq_fixedSubring.ModularCurve"

section SymmetricLift

variable {W : Type u} [CommRing W]

end SymmetricLift
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_range_chartHom_eq_fixedSubring.ModularCurve.SymmetricTwoVars P2MW.S_ModularCurve_UVCrossingModel_range_chartHom_eq_fixedSubring.ModularCurve"

section ChartPartial

variable {W : Type u} [CommRing W]

def chartPartial (π : W) (F : MvPowerSeries (Fin 2) W) (B : ℕ) : PowerSeries W :=
  ∑ q ∈ Finset.range B, PowerSeries.C (π ^ q) * bottomSeries (newton F q)

theorem chartPartial_def (π : W) (F : MvPowerSeries (Fin 2) W) (B : ℕ) :
    chartPartial π F B
      = ∑ q ∈ Finset.range B, PowerSeries.C (π ^ q) * bottomSeries (newton F q) := rfl

theorem coeff_chartPartial (π : W) (F : MvPowerSeries (Fin 2) W) (B n : ℕ) :
    PowerSeries.coeff n (chartPartial π F B)
      = ∑ q ∈ Finset.range B, π ^ q * MvPowerSeries.coeff (pairIdx n 0) (newton F q) := by
  rw [chartPartial_def, map_sum]
  refine Finset.sum_congr rfl fun q _ => ?_
  rw [PowerSeries.coeff_C_mul, coeff_bottomSeries]

theorem chartHom_chartPartial (π : W) (F : MvPowerSeries (Fin 2) W) (B : ℕ) :
    chartHom π (chartPartial π F B)
      = ∑ q ∈ Finset.range B, const π π ^ q * chartHom π (bottomSeries (newton F q)) := by
  rw [chartPartial_def, map_sum]
  refine Finset.sum_congr rfl fun q _ => ?_
  rw [map_mul, chartHom_C, const_pow]

theorem mk_eq_chartHom_chartPartial_add (π : W) {F : MvPowerSeries (Fin 2) W}
    (hF : SwapInvariant F) (B : ℕ) :
    mk π F = chartHom π (chartPartial π F B) + const π π ^ B * mk π (newton F B) := by
  conv_lhs => rw [newton_telescope hF B]
  rw [map_add, map_sum, map_mul, map_pow, mk_elemSym2, chartHom_chartPartial]
  congr 1
  refine Finset.sum_congr rfl fun q _ => ?_
  rw [map_mul, map_pow, mk_elemSym2, mk_substS, mul_comm]

end ChartPartial
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_range_chartHom_eq_fixedSubring.ModularCurve.SymmetricTwoVars P2MW.S_ModularCurve_UVCrossingModel_range_chartHom_eq_fixedSubring.ModularCurve"

section AdicLimit

variable {W : Type u} [CommRing W]

theorem exists_eq_C_mul_of_forall_dvd (c : W) (φ : PowerSeries W)
    (h : ∀ n : ℕ, c ∣ PowerSeries.coeff n φ) :
    ∃ ψ : PowerSeries W, φ = PowerSeries.C c * ψ := by
  choose ψc hψc using h
  refine ⟨PowerSeries.mk ψc, PowerSeries.ext fun n => ?_⟩
  rw [PowerSeries.coeff_C_mul, PowerSeries.coeff_mk]
  exact hψc n

theorem exists_chartLimit (π : W) [IsPrecomplete (Ideal.span {π}) W]
    (F : MvPowerSeries (Fin 2) W) :
    ∃ f : PowerSeries W, ∀ B n : ℕ,
      π ^ B ∣ PowerSeries.coeff n (f - chartPartial π F B) := by
  have hcauchy : ∀ n : ℕ, ∀ {B B' : ℕ}, B ≤ B' →
      PowerSeries.coeff n (chartPartial π F B) ≡ PowerSeries.coeff n (chartPartial π F B')
        [SMOD (Ideal.span {π} ^ B • ⊤ : Submodule W W)] := by
    intro n B B' hBB'
    rw [smul_eq_mul, Ideal.mul_top, SModEq.sub_mem, Ideal.span_singleton_pow,
      Ideal.mem_span_singleton]
    have hsplit : PowerSeries.coeff n (chartPartial π F B')
        = PowerSeries.coeff n (chartPartial π F B)
          + ∑ q ∈ Finset.Ico B B',
              π ^ q * MvPowerSeries.coeff (pairIdx n 0) (newton F q) := by
      rw [coeff_chartPartial π F B' n, coeff_chartPartial π F B n]
      exact (Finset.sum_range_add_sum_Ico _ hBB').symm
    rw [hsplit, sub_add_cancel_left]
    exact dvd_neg.mpr (Finset.dvd_sum fun q hq =>
      dvd_mul_of_dvd_left (pow_dvd_pow π (Finset.mem_Ico.mp hq).1) _)
  have hex : ∀ n : ℕ, ∃ L : W, ∀ B : ℕ,
      PowerSeries.coeff n (chartPartial π F B) ≡ L
        [SMOD (Ideal.span {π} ^ B • ⊤ : Submodule W W)] :=
    fun n => IsPrecomplete.prec inferInstance (hcauchy n)
  choose L hL using hex
  refine ⟨PowerSeries.mk L, fun B n => ?_⟩
  have h1 := hL n B
  rw [smul_eq_mul, Ideal.mul_top, SModEq.sub_mem, Ideal.span_singleton_pow,
    Ideal.mem_span_singleton] at h1
  rw [map_sub, PowerSeries.coeff_mk, ← neg_sub]
  exact dvd_neg.mpr h1

end AdicLimit
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_range_chartHom_eq_fixedSubring.ModularCurve.SymmetricTwoVars P2MW.S_ModularCurve_UVCrossingModel_range_chartHom_eq_fixedSubring.ModularCurve"

section Surjectivity

variable {W : Type u} [CommRing W]

theorem mk_mem_range_chartHom_of_uvSwapEquiv_fixed {π : W}
    [IsPrecomplete (Ideal.span {π}) W]
    (hsep : ∀ x : UVCrossingModel W π,
      (∀ B : ℕ, x ∈ Ideal.span {const π π} ^ B) → x = 0)
    {F : MvPowerSeries (Fin 2) W} (hF : uvSwapEquiv F = F) :
    mk π F ∈ Set.range (chartHom π) := by
  have hF' : SwapInvariant F := (swapInvariant_iff_uvSwapEquiv_eq F).mpr hF
  obtain ⟨f, hf⟩ := exists_chartLimit π F
  refine ⟨f, ?_⟩
  have hzero : chartHom π f - mk π F = 0 := by
    apply hsep
    intro B
    obtain ⟨ψ, hψ⟩ := exists_eq_C_mul_of_forall_dvd (π ^ B) (f - chartPartial π F B) (hf B)
    have h2 : chartHom π (f - chartPartial π F B) = const π π ^ B * chartHom π ψ := by
      rw [hψ, map_mul, chartHom_C, const_pow]
    have h3 := mk_eq_chartHom_chartPartial_add π hF' B
    have hkey : chartHom π f - mk π F
        = const π π ^ B * (chartHom π ψ - mk π (newton F B)) := by
      calc chartHom π f - mk π F
          = chartHom π (f - chartPartial π F B)
              - (mk π F - chartHom π (chartPartial π F B)) := by
            rw [map_sub]
            ring
        _ = const π π ^ B * chartHom π ψ
              - (chartHom π (chartPartial π F B) + const π π ^ B * mk π (newton F B)
                  - chartHom π (chartPartial π F B)) := by rw [h2, h3]
        _ = const π π ^ B * (chartHom π ψ - mk π (newton F B)) := by ring
    rw [hkey, Ideal.span_singleton_pow]
    exact Ideal.mem_span_singleton'.mpr ⟨_, mul_comm _ _⟩
  exact sub_eq_zero.mp hzero

end Surjectivity
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_range_chartHom_eq_fixedSubring.ModularCurve.SymmetricTwoVars P2MW.S_ModularCurve_UVCrossingModel_range_chartHom_eq_fixedSubring.ModularCurve"

section NoTwo

variable {W : Type u} [CommRing W]

open SymmetricTwoVars

def diagPart (g : MvPowerSeries (Fin 2) W) : MvPowerSeries (Fin 2) W :=
  fun d => if d 0 = d 1 then MvPowerSeries.coeff d g else 0

theorem coeff_diagPart' (g : MvPowerSeries (Fin 2) W) (d : Fin 2 →₀ ℕ) :
    MvPowerSeries.coeff d (diagPart g) = if d 0 = d 1 then MvPowerSeries.coeff d g else 0 := rfl

theorem coeff_diagPart (g : MvPowerSeries (Fin 2) W) (i j : ℕ) :
    MvPowerSeries.coeff (pairIdx i j) (diagPart g)
      = if i = j then MvPowerSeries.coeff (pairIdx i j) g else 0 := by
  rw [coeff_diagPart', pairIdx_apply_zero, pairIdx_apply_one]

theorem coeff_diag_eq_zero_of_hreg {π : W}
    (hreg : ∀ h : MvPowerSeries (Fin 2) W,
      h * ((MvPowerSeries.X 0 : MvPowerSeries (Fin 2) W) * MvPowerSeries.X 1
        - MvPowerSeries.C π) = 0 → h = 0)
    {g F₀ : MvPowerSeries (Fin 2) W}
    (hg : g * ((MvPowerSeries.X 0 : MvPowerSeries (Fin 2) W) * MvPowerSeries.X 1
        - MvPowerSeries.C π) = uvSwapEquiv F₀ - F₀) (i : ℕ) :
    MvPowerSeries.coeff (pairIdx i i) g = 0 := by
  have hA : ∀ n : ℕ, MvPowerSeries.coeff (pairIdx n n)
      (g * ((MvPowerSeries.X 0 : MvPowerSeries (Fin 2) W) * MvPowerSeries.X 1
        - MvPowerSeries.C π)) = 0 := by
    intro n
    rw [hg, map_sub, coeff_uvSwapEquiv, sub_self]
  have hD : diagPart g * ((MvPowerSeries.X 0 : MvPowerSeries (Fin 2) W) * MvPowerSeries.X 1
      - MvPowerSeries.C π) = 0 := by
    apply MvPowerSeries.ext
    intro d
    obtain ⟨a, b, rfl⟩ : ∃ a b, d = pairIdx a b := ⟨d 0, d 1, eq_pairIdx d⟩
    rw [map_zero, coeff_mul_crossing]
    by_cases hab : a = b
    · subst hab
      have hAa := hA a
      rw [coeff_mul_crossing] at hAa
      rw [coeff_diagPart g a a, if_pos rfl]
      by_cases h1 : 1 ≤ a ∧ 1 ≤ a
      · rw [if_pos h1, coeff_diagPart, if_pos rfl]
        rw [if_pos h1] at hAa
        exact hAa
      · rw [if_neg h1]
        rw [if_neg h1] at hAa
        exact hAa
    · rw [coeff_diagPart g a b, if_neg hab, zero_mul, sub_zero]
      by_cases h1 : 1 ≤ a ∧ 1 ≤ b
      · rw [if_pos h1, coeff_diagPart, if_neg (by omega)]
      · rw [if_neg h1]
  have hz := congrArg (MvPowerSeries.coeff (pairIdx i i)) (hreg _ hD)
  rw [coeff_diagPart, if_pos rfl, map_zero] at hz
  exact hz

theorem exists_uvSwapEquiv_fixed_lift_noTwo {π : W}
    (hreg : ∀ h : MvPowerSeries (Fin 2) W,
      h * ((MvPowerSeries.X 0 : MvPowerSeries (Fin 2) W) * MvPowerSeries.X 1
        - MvPowerSeries.C π) = 0 → h = 0)
    {x : UVCrossingModel W π} (hx : x ∈ fixedSubring π) :
    ∃ F : MvPowerSeries (Fin 2) W, uvSwapEquiv F = F ∧ mk π F = x := by
  obtain ⟨F₀, hF₀⟩ := mk_surjective π x
  have h1 : mk π (uvSwapEquiv F₀) = mk π F₀ := by
    have hswap := mem_fixedSubring_iff.mp hx
    calc mk π (uvSwapEquiv F₀) = crossingSwap π (mk π F₀) := (crossingSwap_mk π F₀).symm
      _ = crossingSwap π x := by rw [hF₀]
      _ = x := hswap
      _ = mk π F₀ := hF₀.symm
  have h2 : uvSwapEquiv F₀ - F₀ ∈ uvCrossingIdeal W π := by
    rw [← Ideal.Quotient.mk_eq_mk_iff_sub_mem]
    exact h1
  obtain ⟨g, hg⟩ := Ideal.mem_span_singleton'.mp h2

  have hanti : uvSwapEquiv g = -g := by
    have h3 : uvSwapEquiv (W := W)
        (g * ((MvPowerSeries.X 0 : MvPowerSeries (Fin 2) W) * MvPowerSeries.X 1
          - MvPowerSeries.C π))
        = uvSwapEquiv (uvSwapEquiv F₀ - F₀) := by rw [hg]
    rw [map_mul, uvSwapEquiv_crossing, map_sub, uvSwapEquiv_uvSwapEquiv] at h3
    have h4 : (uvSwapEquiv g + g)
        * ((MvPowerSeries.X 0 : MvPowerSeries (Fin 2) W) * MvPowerSeries.X 1
          - MvPowerSeries.C π) = 0 := by
      rw [add_mul, h3, hg]
      ring
    exact eq_neg_of_add_eq_zero_left (hreg _ h4)
  have hdiag : ∀ i : ℕ, MvPowerSeries.coeff (pairIdx i i) g = 0 :=
    fun i => coeff_diag_eq_zero_of_hreg hreg hg i
  have hsplit := lowerPart_sub_uvSwapEquiv hanti hdiag
  refine ⟨F₀ + lowerPart g
    * ((MvPowerSeries.X 0 : MvPowerSeries (Fin 2) W) * MvPowerSeries.X 1
      - MvPowerSeries.C π), ?_, ?_⟩
  · have h8 : uvSwapEquiv F₀ = F₀ + g
        * ((MvPowerSeries.X 0 : MvPowerSeries (Fin 2) W) * MvPowerSeries.X 1
          - MvPowerSeries.C π) := by
      rw [hg]
      ring
    set lp := lowerPart g with hlp
    rw [map_add, map_mul, uvSwapEquiv_crossing, h8, ← hsplit]
    ring
  · rw [map_add, map_mul, mk_crossing_eq_zero, mul_zero, add_zero, hF₀]

theorem chartHom_surjOn_fixedSubring_noTwo {π : W} [IsPrecomplete (Ideal.span {π}) W]
    (hreg : ∀ h : MvPowerSeries (Fin 2) W,
      h * ((MvPowerSeries.X 0 : MvPowerSeries (Fin 2) W) * MvPowerSeries.X 1
        - MvPowerSeries.C π) = 0 → h = 0)
    (hsep : ∀ x : UVCrossingModel W π,
      (∀ B : ℕ, x ∈ Ideal.span {const π π} ^ B) → x = 0) :
    ∀ x ∈ fixedSubring π, x ∈ Set.range (chartHom π) := by
  intro x hx
  obtain ⟨F, hFsym, hFmk⟩ := exists_uvSwapEquiv_fixed_lift_noTwo hreg hx
  rw [← hFmk]
  exact mk_mem_range_chartHom_of_uvSwapEquiv_fixed hsep hFsym

theorem range_chartHom_eq_fixedSubring_noTwo {π : W} [IsPrecomplete (Ideal.span {π}) W]
    (hreg : ∀ h : MvPowerSeries (Fin 2) W,
      h * ((MvPowerSeries.X 0 : MvPowerSeries (Fin 2) W) * MvPowerSeries.X 1
        - MvPowerSeries.C π) = 0 → h = 0)
    (hsep : ∀ x : UVCrossingModel W π,
      (∀ B : ℕ, x ∈ Ideal.span {const π π} ^ B) → x = 0) :
    (chartHom π).range = fixedSubring π :=
  le_antisymm (ModularCurve.UVCrossingModel.range_chartHom_le_fixedSubring π) (by
    intro x hx
    obtain ⟨f, hf⟩ := chartHom_surjOn_fixedSubring_noTwo hreg hsep x hx
    exact ⟨f, hf⟩)

end NoTwo
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_range_chartHom_eq_fixedSubring.ModularCurve.SymmetricTwoVars P2MW.S_ModularCurve_UVCrossingModel_range_chartHom_eq_fixedSubring.ModularCurve"

end UVCrossingModel
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_range_chartHom_eq_fixedSubring.ModularCurve.SymmetricTwoVars P2MW.S_ModularCurve_UVCrossingModel_range_chartHom_eq_fixedSubring.ModularCurve"

end
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_range_chartHom_eq_fixedSubring.ModularCurve.SymmetricTwoVars P2MW.S_ModularCurve_UVCrossingModel_range_chartHom_eq_fixedSubring.ModularCurve"

end ModularCurve
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_range_chartHom_eq_fixedSubring.ModularCurve.SymmetricTwoVars P2MW.S_ModularCurve_UVCrossingModel_range_chartHom_eq_fixedSubring.ModularCurve"

end
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_range_chartHom_eq_fixedSubring.ModularCurve.SymmetricTwoVars P2MW.S_ModularCurve_UVCrossingModel_range_chartHom_eq_fixedSubring.ModularCurve"

open _root_.ModularCurve _root_.P2MW.S_ModularCurve_UVCrossingModel_range_chartHom_eq_fixedSubring.ModularCurve _root_.ModularCurve.UVCrossingModel _root_.P2MW.S_ModularCurve_UVCrossingModel_range_chartHom_eq_fixedSubring.ModularCurve.UVCrossingModel in
theorem solution {W : Type*} [CommRing W] {π : W} [IsPrecomplete (Ideal.span {π}) W] (hreg : ((MvPowerSeries.X 0 : MvPowerSeries (Fin 2) W) * MvPowerSeries.X 1 - MvPowerSeries.C π) ∈ nonZeroDivisors (MvPowerSeries (Fin 2) W)) (hsep : ∀ x : UVCrossingModel W π, (∀ B : ℕ, x ∈ Ideal.span {const π π} ^ B) → x = 0) :
    (chartHom π).range = fixedSubring π :=
  ModularCurve.UVCrossingModel.range_chartHom_eq_fixedSubring_noTwo (fun h hh => (mem_nonZeroDivisors_iff.mp hreg).2 h hh) hsep
