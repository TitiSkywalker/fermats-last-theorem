import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Limits.Shapes.ConcreteCategory
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.GroupTheory.IsPerfect
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.PiTensorProduct
import Mathlib.Tactic.Polynomial.Basic
import Definitions.Def_ModularCurve_UVCrossingChart
import Theorems.Thm_ModularCurve_UVCrossingModel_chartHom_C
import Theorems.Thm_ModularCurve_UVCrossingModel_range_chartHom_le_fixedSubring
namespace P2MW.S_ModularCurve_UVCrossingModel_exists_uvSwapEquiv_eq_and_mk_eq_of_mem_fixedSubring

universe u

noncomputable section

namespace ModularCurve
p2m_export "ModularCurve" "uvCrossingIdeal UVCrossingModel UVCrossingModel.mk uvSwapEquiv uvSwapEquiv_apply uvSwapEquiv_crossing UVCrossingModel.range_chartHom_le_fixedSubring"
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

end UVCrossingModel

end ModularCurve

namespace ModularCurve
p2m_export "ModularCurve" "uvCrossingIdeal UVCrossingModel UVCrossingModel.mk uvSwapEquiv uvSwapEquiv_apply uvSwapEquiv_crossing UVCrossingModel.range_chartHom_le_fixedSubring"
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

def elemSym1 : MvPowerSeries (Fin 2) W := MvPowerSeries.X 0 + MvPowerSeries.X 1

def elemSym2 : MvPowerSeries (Fin 2) W := MvPowerSeries.X 0 * MvPowerSeries.X 1

theorem elemSym2_def :
    elemSym2 (W := W) = MvPowerSeries.X 0 * MvPowerSeries.X 1 := rfl

def elemSymPair : Fin 2 → MvPowerSeries (Fin 2) W := ![elemSym1, elemSym2]

@[scoped simp] theorem elemSymPair_zero : elemSymPair (W := W) 0 = elemSym1 := rfl

@[scoped simp] theorem elemSymPair_one : elemSymPair (W := W) 1 = elemSym2 := rfl

theorem elemSym2_eq_monomial :
    elemSym2 (W := W) = MvPowerSeries.monomial (pairIdx 1 1) 1 := by
  rw [elemSym2_def, MvPowerSeries.X_def, MvPowerSeries.X_def,
    MvPowerSeries.monomial_mul_monomial, one_mul]
  rfl

def bottomSeries (f : MvPowerSeries (Fin 2) W) : PowerSeries W :=
  PowerSeries.mk fun n => coeff (pairIdx n 0) f

@[scoped simp] theorem coeff_bottomSeries (f : MvPowerSeries (Fin 2) W) (n : ℕ) :
    PowerSeries.coeff n (bottomSeries f) = coeff (pairIdx n 0) f :=
  PowerSeries.coeff_mk _ _

private def _root_.ModularCurve.SymmetricTwoVars.shiftDiag (f : MvPowerSeries (Fin 2) W) : MvPowerSeries (Fin 2) W :=
  fun d => coeff (d + pairIdx 1 1) f

p2m_export "ModularCurve.SymmetricTwoVars" "shiftDiag"
end

end SymmetricTwoVars
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_exists_uvSwapEquiv_eq_and_mk_eq_of_mem_fixedSubring.ModularCurve.SymmetricTwoVars"

end ModularCurve
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_exists_uvSwapEquiv_eq_and_mk_eq_of_mem_fixedSubring.ModularCurve.SymmetricTwoVars P2MW.S_ModularCurve_UVCrossingModel_exists_uvSwapEquiv_eq_and_mk_eq_of_mem_fixedSubring.ModularCurve"

namespace ModularCurve
p2m_export "ModularCurve" "uvCrossingIdeal UVCrossingModel UVCrossingModel.mk uvSwapEquiv uvSwapEquiv_apply uvSwapEquiv_crossing UVCrossingModel.range_chartHom_le_fixedSubring"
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

end CrossingGenerator
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_exists_uvSwapEquiv_eq_and_mk_eq_of_mem_fixedSubring.ModularCurve.SymmetricTwoVars P2MW.S_ModularCurve_UVCrossingModel_exists_uvSwapEquiv_eq_and_mk_eq_of_mem_fixedSubring.ModularCurve"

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
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_exists_uvSwapEquiv_eq_and_mk_eq_of_mem_fixedSubring.ModularCurve.SymmetricTwoVars P2MW.S_ModularCurve_UVCrossingModel_exists_uvSwapEquiv_eq_and_mk_eq_of_mem_fixedSubring.ModularCurve"

section SymmetricLift

variable {W : Type u} [CommRing W]

end SymmetricLift
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_exists_uvSwapEquiv_eq_and_mk_eq_of_mem_fixedSubring.ModularCurve.SymmetricTwoVars P2MW.S_ModularCurve_UVCrossingModel_exists_uvSwapEquiv_eq_and_mk_eq_of_mem_fixedSubring.ModularCurve"

section ChartPartial

variable {W : Type u} [CommRing W]

end ChartPartial
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_exists_uvSwapEquiv_eq_and_mk_eq_of_mem_fixedSubring.ModularCurve.SymmetricTwoVars P2MW.S_ModularCurve_UVCrossingModel_exists_uvSwapEquiv_eq_and_mk_eq_of_mem_fixedSubring.ModularCurve"

section AdicLimit

variable {W : Type u} [CommRing W]

end AdicLimit
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_exists_uvSwapEquiv_eq_and_mk_eq_of_mem_fixedSubring.ModularCurve.SymmetricTwoVars P2MW.S_ModularCurve_UVCrossingModel_exists_uvSwapEquiv_eq_and_mk_eq_of_mem_fixedSubring.ModularCurve"

section Surjectivity

variable {W : Type u} [CommRing W]

end Surjectivity
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_exists_uvSwapEquiv_eq_and_mk_eq_of_mem_fixedSubring.ModularCurve.SymmetricTwoVars P2MW.S_ModularCurve_UVCrossingModel_exists_uvSwapEquiv_eq_and_mk_eq_of_mem_fixedSubring.ModularCurve"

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

end NoTwo
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_exists_uvSwapEquiv_eq_and_mk_eq_of_mem_fixedSubring.ModularCurve.SymmetricTwoVars P2MW.S_ModularCurve_UVCrossingModel_exists_uvSwapEquiv_eq_and_mk_eq_of_mem_fixedSubring.ModularCurve"

end UVCrossingModel
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_exists_uvSwapEquiv_eq_and_mk_eq_of_mem_fixedSubring.ModularCurve.SymmetricTwoVars P2MW.S_ModularCurve_UVCrossingModel_exists_uvSwapEquiv_eq_and_mk_eq_of_mem_fixedSubring.ModularCurve"

end
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_exists_uvSwapEquiv_eq_and_mk_eq_of_mem_fixedSubring.ModularCurve.SymmetricTwoVars P2MW.S_ModularCurve_UVCrossingModel_exists_uvSwapEquiv_eq_and_mk_eq_of_mem_fixedSubring.ModularCurve"

end ModularCurve
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_exists_uvSwapEquiv_eq_and_mk_eq_of_mem_fixedSubring.ModularCurve.SymmetricTwoVars P2MW.S_ModularCurve_UVCrossingModel_exists_uvSwapEquiv_eq_and_mk_eq_of_mem_fixedSubring.ModularCurve"

end
p2m_reactivate "P2MW.S_ModularCurve_UVCrossingModel_exists_uvSwapEquiv_eq_and_mk_eq_of_mem_fixedSubring.ModularCurve.SymmetricTwoVars P2MW.S_ModularCurve_UVCrossingModel_exists_uvSwapEquiv_eq_and_mk_eq_of_mem_fixedSubring.ModularCurve"

open _root_.ModularCurve _root_.P2MW.S_ModularCurve_UVCrossingModel_exists_uvSwapEquiv_eq_and_mk_eq_of_mem_fixedSubring.ModularCurve _root_.ModularCurve.UVCrossingModel _root_.P2MW.S_ModularCurve_UVCrossingModel_exists_uvSwapEquiv_eq_and_mk_eq_of_mem_fixedSubring.ModularCurve.UVCrossingModel in
theorem solution {W : Type*} [CommRing W] {π : W} (hreg : ((MvPowerSeries.X 0 : MvPowerSeries (Fin 2) W) * MvPowerSeries.X 1 - MvPowerSeries.C π) ∈ nonZeroDivisors (MvPowerSeries (Fin 2) W)) {x : UVCrossingModel W π} (hx : x ∈ fixedSubring π) :
    ∃ F : MvPowerSeries (Fin 2) W, uvSwapEquiv F = F ∧ UVCrossingModel.mk π F = x :=
  ModularCurve.UVCrossingModel.exists_uvSwapEquiv_fixed_lift_noTwo (fun h hh => (mem_nonZeroDivisors_iff.mp hreg).2 h hh) hx
