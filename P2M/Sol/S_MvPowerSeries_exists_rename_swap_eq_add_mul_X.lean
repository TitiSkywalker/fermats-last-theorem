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
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.Tactic.Polynomial.Basic
import Definitions.Def_ModularCurve_UVCrossingChart
import Theorems.Thm_ModularCurve_UVCrossingModel_chartHom_C
import Theorems.Thm_ModularCurve_UVCrossingModel_range_chartHom_le_fixedSubring

namespace P2MW.S_MvPowerSeries_exists_rename_swap_eq_add_mul_X

universe u

noncomputable section

namespace ModularCurve
p2m_export "ModularCurve" "uvCrossingIdeal UVCrossingModel uvSwapEquiv uvSwapEquiv_apply uvSwapEquiv_X_zero uvSwapEquiv_crossing UVCrossingModel.range_chartHom_le_fixedSubring"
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
p2m_export "ModularCurve.UVCrossingModel" "sAmbient sAmbient_def chartHom chartHom_apply mk U const mk_surjective crossingSwap crossingSwap_mk fixedSubring mem_fixedSubring_iff chartHom_C range_chartHom_le_fixedSubring U_notMem_fixedSubring"
p2m_open "ModularCurve.UVCrossingModel"

end UVCrossingModel

end ModularCurve

namespace ModularCurve
p2m_export "ModularCurve" "uvCrossingIdeal UVCrossingModel uvSwapEquiv uvSwapEquiv_apply uvSwapEquiv_X_zero uvSwapEquiv_crossing UVCrossingModel.range_chartHom_le_fixedSubring"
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

def elemSym1 : MvPowerSeries (Fin 2) W := MvPowerSeries.X 0 + MvPowerSeries.X 1

def elemSym2 : MvPowerSeries (Fin 2) W := MvPowerSeries.X 0 * MvPowerSeries.X 1

def elemSymPair : Fin 2 → MvPowerSeries (Fin 2) W := ![elemSym1, elemSym2]

@[scoped simp] theorem elemSymPair_zero : elemSymPair (W := W) 0 = elemSym1 := rfl

@[scoped simp] theorem elemSymPair_one : elemSymPair (W := W) 1 = elemSym2 := rfl

def bottomSeries (f : MvPowerSeries (Fin 2) W) : PowerSeries W :=
  PowerSeries.mk fun n => coeff (pairIdx n 0) f

@[scoped simp] theorem coeff_bottomSeries (f : MvPowerSeries (Fin 2) W) (n : ℕ) :
    PowerSeries.coeff n (bottomSeries f) = coeff (pairIdx n 0) f :=
  PowerSeries.coeff_mk _ _

private def _root_.ModularCurve.SymmetricTwoVars.shiftDiag (f : MvPowerSeries (Fin 2) W) : MvPowerSeries (Fin 2) W :=
  fun d => coeff (d + pairIdx 1 1) f

p2m_export "ModularCurve.SymmetricTwoVars" "shiftDiag"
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
p2m_reactivate "P2MW.S_MvPowerSeries_exists_rename_swap_eq_add_mul_X.ModularCurve.SymmetricTwoVars"

end ModularCurve
p2m_reactivate "P2MW.S_MvPowerSeries_exists_rename_swap_eq_add_mul_X.ModularCurve.SymmetricTwoVars P2MW.S_MvPowerSeries_exists_rename_swap_eq_add_mul_X.ModularCurve"

namespace ModularCurve
p2m_export "ModularCurve" "uvCrossingIdeal UVCrossingModel uvSwapEquiv uvSwapEquiv_apply uvSwapEquiv_X_zero uvSwapEquiv_crossing UVCrossingModel.range_chartHom_le_fixedSubring"
p2m_open "ModularCurve"

noncomputable section

namespace UVCrossingModel
p2m_export "ModularCurve.UVCrossingModel" "sAmbient sAmbient_def chartHom chartHom_apply mk U const mk_surjective crossingSwap crossingSwap_mk fixedSubring mem_fixedSubring_iff chartHom_C range_chartHom_le_fixedSubring U_notMem_fixedSubring"
p2m_open "ModularCurve.UVCrossingModel"

open SymmetricTwoVars

section CrossingGenerator

variable {W : Type u} [CommRing W]

end CrossingGenerator
p2m_reactivate "P2MW.S_MvPowerSeries_exists_rename_swap_eq_add_mul_X.ModularCurve.SymmetricTwoVars P2MW.S_MvPowerSeries_exists_rename_swap_eq_add_mul_X.ModularCurve"

section LowerPart

variable {W : Type u} [CommRing W]

theorem coeff_uvSwapEquiv (f : MvPowerSeries (Fin 2) W) (i j : ℕ) :
    MvPowerSeries.coeff (pairIdx i j) (uvSwapEquiv f)
      = MvPowerSeries.coeff (pairIdx j i) f := by
  rw [uvSwapEquiv_apply, coeff_rename_swap, mapDomain_swap_pairIdx]

end LowerPart
p2m_reactivate "P2MW.S_MvPowerSeries_exists_rename_swap_eq_add_mul_X.ModularCurve.SymmetricTwoVars P2MW.S_MvPowerSeries_exists_rename_swap_eq_add_mul_X.ModularCurve"

section SymmetricLift

variable {W : Type u} [CommRing W]

end SymmetricLift
p2m_reactivate "P2MW.S_MvPowerSeries_exists_rename_swap_eq_add_mul_X.ModularCurve.SymmetricTwoVars P2MW.S_MvPowerSeries_exists_rename_swap_eq_add_mul_X.ModularCurve"

section ChartPartial

variable {W : Type u} [CommRing W]

end ChartPartial
p2m_reactivate "P2MW.S_MvPowerSeries_exists_rename_swap_eq_add_mul_X.ModularCurve.SymmetricTwoVars P2MW.S_MvPowerSeries_exists_rename_swap_eq_add_mul_X.ModularCurve"

section AdicLimit

variable {W : Type u} [CommRing W]

end AdicLimit
p2m_reactivate "P2MW.S_MvPowerSeries_exists_rename_swap_eq_add_mul_X.ModularCurve.SymmetricTwoVars P2MW.S_MvPowerSeries_exists_rename_swap_eq_add_mul_X.ModularCurve"

section Surjectivity

variable {W : Type u} [CommRing W]

end Surjectivity
p2m_reactivate "P2MW.S_MvPowerSeries_exists_rename_swap_eq_add_mul_X.ModularCurve.SymmetricTwoVars P2MW.S_MvPowerSeries_exists_rename_swap_eq_add_mul_X.ModularCurve"

section NoTwo

variable {W : Type u} [CommRing W]

open SymmetricTwoVars

end NoTwo
p2m_reactivate "P2MW.S_MvPowerSeries_exists_rename_swap_eq_add_mul_X.ModularCurve.SymmetricTwoVars P2MW.S_MvPowerSeries_exists_rename_swap_eq_add_mul_X.ModularCurve"

end UVCrossingModel
p2m_reactivate "P2MW.S_MvPowerSeries_exists_rename_swap_eq_add_mul_X.ModularCurve.SymmetricTwoVars P2MW.S_MvPowerSeries_exists_rename_swap_eq_add_mul_X.ModularCurve"

end
p2m_reactivate "P2MW.S_MvPowerSeries_exists_rename_swap_eq_add_mul_X.ModularCurve.SymmetricTwoVars P2MW.S_MvPowerSeries_exists_rename_swap_eq_add_mul_X.ModularCurve"

end ModularCurve
p2m_reactivate "P2MW.S_MvPowerSeries_exists_rename_swap_eq_add_mul_X.ModularCurve.SymmetricTwoVars P2MW.S_MvPowerSeries_exists_rename_swap_eq_add_mul_X.ModularCurve"

end
p2m_reactivate "P2MW.S_MvPowerSeries_exists_rename_swap_eq_add_mul_X.ModularCurve.SymmetricTwoVars P2MW.S_MvPowerSeries_exists_rename_swap_eq_add_mul_X.ModularCurve"

namespace ModularCurve
p2m_export "ModularCurve" "uvCrossingIdeal UVCrossingModel uvSwapEquiv uvSwapEquiv_apply uvSwapEquiv_X_zero uvSwapEquiv_crossing UVCrossingModel.range_chartHom_le_fixedSubring"
p2m_open "ModularCurve"

noncomputable section

namespace UVCrossingModel
p2m_export "ModularCurve.UVCrossingModel" "sAmbient sAmbient_def chartHom chartHom_apply mk U const mk_surjective crossingSwap crossingSwap_mk fixedSubring mem_fixedSubring_iff chartHom_C range_chartHom_le_fixedSubring U_notMem_fixedSubring"
p2m_open "ModularCurve.UVCrossingModel"

open SymmetricTwoVars

section CoeffMulX

variable {W : Type u} [CommRing W]

theorem pairIdx_one_zero : pairIdx 1 0 = Finsupp.single (0 : Fin 2) 1 := by
  rw [pairIdx_def, Finsupp.single_zero, add_zero]

theorem pairIdx_zero_one : pairIdx 0 1 = Finsupp.single (1 : Fin 2) 1 := by
  rw [pairIdx_def, Finsupp.single_zero, zero_add]

theorem X_zero_eq_monomial :
    (MvPowerSeries.X (0 : Fin 2) : MvPowerSeries (Fin 2) W)
      = MvPowerSeries.monomial (pairIdx 1 0) 1 := by
  rw [MvPowerSeries.X_def, pairIdx_one_zero]

theorem X_one_eq_monomial :
    (MvPowerSeries.X (1 : Fin 2) : MvPowerSeries (Fin 2) W)
      = MvPowerSeries.monomial (pairIdx 0 1) 1 := by
  rw [MvPowerSeries.X_def, pairIdx_zero_one]

theorem coeff_mul_X_zero (h : MvPowerSeries (Fin 2) W) (i j : ℕ) :
    MvPowerSeries.coeff (pairIdx i j) (h * MvPowerSeries.X 0)
      = if 1 ≤ i then MvPowerSeries.coeff (pairIdx (i - 1) j) h else 0 := by
  rw [X_zero_eq_monomial, MvPowerSeries.coeff_mul_monomial]
  by_cases hle : pairIdx 1 0 ≤ pairIdx i j
  · rw [if_pos hle, if_pos (pairIdx_le_iff.mp hle).1, pairIdx_tsub, Nat.sub_zero, mul_one]
  · rw [if_neg hle, if_neg fun hc => hle (pairIdx_le_iff.mpr ⟨hc, Nat.zero_le j⟩)]

theorem coeff_mul_X_one (h : MvPowerSeries (Fin 2) W) (i j : ℕ) :
    MvPowerSeries.coeff (pairIdx i j) (h * MvPowerSeries.X 1)
      = if 1 ≤ j then MvPowerSeries.coeff (pairIdx i (j - 1)) h else 0 := by
  rw [X_one_eq_monomial, MvPowerSeries.coeff_mul_monomial]
  by_cases hle : pairIdx 0 1 ≤ pairIdx i j
  · rw [if_pos hle, if_pos (pairIdx_le_iff.mp hle).2, pairIdx_tsub, Nat.sub_zero, mul_one]
  · rw [if_neg hle, if_neg fun hc => hle (pairIdx_le_iff.mpr ⟨Nat.zero_le i, hc⟩)]

theorem coeff_mul_X_zero_sub_X_one (h : MvPowerSeries (Fin 2) W) (i j : ℕ) :
    MvPowerSeries.coeff (pairIdx i j)
        (h * (MvPowerSeries.X 0 - MvPowerSeries.X 1))
      = (if 1 ≤ i then MvPowerSeries.coeff (pairIdx (i - 1) j) h else 0)
        - (if 1 ≤ j then MvPowerSeries.coeff (pairIdx i (j - 1)) h else 0) := by
  rw [mul_sub, map_sub, coeff_mul_X_zero, coeff_mul_X_one]

end CoeffMulX
p2m_reactivate "P2MW.S_MvPowerSeries_exists_rename_swap_eq_add_mul_X.ModularCurve.SymmetricTwoVars P2MW.S_MvPowerSeries_exists_rename_swap_eq_add_mul_X.ModularCurve"

section AntiDiagSolve

variable {W : Type u} [CommRing W]

def antiDiagSolve (g : MvPowerSeries (Fin 2) W) : MvPowerSeries (Fin 2) W :=
  fun d => ∑ t ∈ Finset.range (d 1 + 1),
    MvPowerSeries.coeff (pairIdx (d 0 + 1 + t) (d 1 - t)) g

theorem coeff_antiDiagSolve (g : MvPowerSeries (Fin 2) W) (i j : ℕ) :
    MvPowerSeries.coeff (pairIdx i j) (antiDiagSolve g)
      = ∑ t ∈ Finset.range (j + 1),
          MvPowerSeries.coeff (pairIdx (i + 1 + t) (j - t)) g := by
  have h : MvPowerSeries.coeff (pairIdx i j) (antiDiagSolve g)
      = ∑ t ∈ Finset.range ((pairIdx i j) 1 + 1),
          MvPowerSeries.coeff
            (pairIdx ((pairIdx i j) 0 + 1 + t) ((pairIdx i j) 1 - t)) g := rfl
  rw [h]
  simp only [pairIdx_apply_zero, pairIdx_apply_one]

end AntiDiagSolve
p2m_reactivate "P2MW.S_MvPowerSeries_exists_rename_swap_eq_add_mul_X.ModularCurve.SymmetricTwoVars P2MW.S_MvPowerSeries_exists_rename_swap_eq_add_mul_X.ModularCurve"

section AntiInvariant

variable {W : Type u} [CommRing W]

theorem coeff_swap_eq_neg_of_anti {g : MvPowerSeries (Fin 2) W}
    (hanti : uvSwapEquiv g = -g) (i j : ℕ) :
    MvPowerSeries.coeff (pairIdx j i) g = -MvPowerSeries.coeff (pairIdx i j) g := by
  have h := coeff_uvSwapEquiv g i j
  rw [hanti, map_neg] at h
  exact h.symm

theorem sum_antidiagonal_coeff_eq_zero {g : MvPowerSeries (Fin 2) W}
    (hanti : uvSwapEquiv g = -g)
    (hdiag : ∀ i : ℕ, MvPowerSeries.coeff (pairIdx i i) g = 0) (n : ℕ) :
    ∑ a ∈ Finset.range (n + 1), MvPowerSeries.coeff (pairIdx a (n - a)) g = 0 := by
  refine Finset.sum_involution (fun a _ => n - a) ?_ ?_ ?_ ?_
  · intro a ha
    have haa : a ≤ n := Nat.lt_succ_iff.mp (Finset.mem_range.mp ha)
    rw [Nat.sub_sub_self haa, coeff_swap_eq_neg_of_anti hanti a (n - a)]
    exact add_neg_cancel _
  · intro a _ hne heq
    have heq' : n - a = a := heq
    exact hne (by rw [heq']; exact hdiag a)
  · intro a _
    exact Finset.mem_range.mpr (Nat.lt_succ_of_le (Nat.sub_le n a))
  · intro a ha
    exact Nat.sub_sub_self (Nat.lt_succ_iff.mp (Finset.mem_range.mp ha))

end AntiInvariant
p2m_reactivate "P2MW.S_MvPowerSeries_exists_rename_swap_eq_add_mul_X.ModularCurve.SymmetricTwoVars P2MW.S_MvPowerSeries_exists_rename_swap_eq_add_mul_X.ModularCurve"

section Division

variable {W : Type u} [CommRing W]

theorem antiDiagSolve_mul_X_zero_sub_X_one {g : MvPowerSeries (Fin 2) W}
    (hanti : uvSwapEquiv g = -g)
    (hdiag : ∀ i : ℕ, MvPowerSeries.coeff (pairIdx i i) g = 0) :
    antiDiagSolve g * (MvPowerSeries.X 0 - MvPowerSeries.X 1) = g := by
  apply MvPowerSeries.ext
  intro d
  obtain ⟨i, j, rfl⟩ : ∃ i j, d = pairIdx i j := ⟨d 0, d 1, eq_pairIdx d⟩
  rw [coeff_mul_X_zero_sub_X_one]
  by_cases hi : 1 ≤ i
  · by_cases hj : 1 ≤ j
    · rw [if_pos hi, if_pos hj, coeff_antiDiagSolve, coeff_antiDiagSolve]
      have h1 : ∑ t ∈ Finset.range (j + 1),
            MvPowerSeries.coeff (pairIdx (i - 1 + 1 + t) (j - t)) g
          = (∑ t ∈ Finset.range j,
              MvPowerSeries.coeff (pairIdx (i + 1 + t) (j - 1 - t)) g)
            + MvPowerSeries.coeff (pairIdx i j) g := by
        calc ∑ t ∈ Finset.range (j + 1),
              MvPowerSeries.coeff (pairIdx (i - 1 + 1 + t) (j - t)) g
            = ∑ t ∈ Finset.range (j + 1),
                MvPowerSeries.coeff (pairIdx (i + t) (j - t)) g :=
              Finset.sum_congr rfl fun t _ => by rw [show i - 1 + 1 + t = i + t by omega]
          _ = (∑ t ∈ Finset.range j,
                MvPowerSeries.coeff (pairIdx (i + (t + 1)) (j - (t + 1))) g)
              + MvPowerSeries.coeff (pairIdx (i + 0) (j - 0)) g :=
              Finset.sum_range_succ' _ j
          _ = (∑ t ∈ Finset.range j,
                MvPowerSeries.coeff (pairIdx (i + 1 + t) (j - 1 - t)) g)
              + MvPowerSeries.coeff (pairIdx i j) g := by
              rw [Nat.add_zero, Nat.sub_zero]
              congr 1
              refine Finset.sum_congr rfl fun t _ => ?_
              rw [show i + (t + 1) = i + 1 + t by omega,
                show j - (t + 1) = j - 1 - t by omega]
      have h2 : ∑ t ∈ Finset.range (j - 1 + 1),
            MvPowerSeries.coeff (pairIdx (i + 1 + t) (j - 1 - t)) g
          = ∑ t ∈ Finset.range j,
              MvPowerSeries.coeff (pairIdx (i + 1 + t) (j - 1 - t)) g := by
        rw [show j - 1 + 1 = j by omega]
      rw [h1, h2, add_sub_cancel_left]
    ·
      rw [if_pos hi, if_neg hj, sub_zero, coeff_antiDiagSolve]
      obtain rfl : j = 0 := by omega
      rw [Finset.sum_range_one, show i - 1 + 1 + 0 = i by omega, Nat.sub_zero]
  · by_cases hj : 1 ≤ j
    ·
      rw [if_neg hi, if_pos hj, zero_sub, coeff_antiDiagSolve]
      obtain rfl : i = 0 := by omega
      have hA := sum_antidiagonal_coeff_eq_zero hanti hdiag j
      rw [Finset.sum_range_succ'] at hA
      rw [Nat.sub_zero] at hA
      have hsum : ∑ t ∈ Finset.range (j - 1 + 1),
            MvPowerSeries.coeff (pairIdx (0 + 1 + t) (j - 1 - t)) g
          = ∑ t ∈ Finset.range j,
              MvPowerSeries.coeff (pairIdx (t + 1) (j - (t + 1))) g := by
        rw [show j - 1 + 1 = j by omega]
        refine Finset.sum_congr rfl fun t _ => ?_
        rw [show 0 + 1 + t = t + 1 by omega, show j - 1 - t = j - (t + 1) by omega]
      rw [hsum]
      exact neg_eq_of_add_eq_zero_right hA
    ·
      rw [if_neg hi, if_neg hj, sub_zero]
      obtain rfl : i = 0 := by omega
      obtain rfl : j = 0 := by omega
      exact (hdiag 0).symm

end Division
p2m_reactivate "P2MW.S_MvPowerSeries_exists_rename_swap_eq_add_mul_X.ModularCurve.SymmetricTwoVars P2MW.S_MvPowerSeries_exists_rename_swap_eq_add_mul_X.ModularCurve"

section SolverInvariance

variable {W : Type u} [CommRing W]

theorem uvSwapEquiv_antiDiagSolve {g : MvPowerSeries (Fin 2) W}
    (hanti : uvSwapEquiv g = -g)
    (hdiag : ∀ i : ℕ, MvPowerSeries.coeff (pairIdx i i) g = 0) :
    uvSwapEquiv (antiDiagSolve g) = antiDiagSolve g := by
  apply MvPowerSeries.ext
  intro d
  obtain ⟨i, j, rfl⟩ : ∃ i j, d = pairIdx i j := ⟨d 0, d 1, eq_pairIdx d⟩
  rw [coeff_uvSwapEquiv, coeff_antiDiagSolve, coeff_antiDiagSolve]

  have hA := sum_antidiagonal_coeff_eq_zero hanti hdiag (i + j + 1)

  have hsplit : ∑ a ∈ Finset.range (i + j + 1 + 1),
        MvPowerSeries.coeff (pairIdx a (i + j + 1 - a)) g
      = (∑ a ∈ Finset.range (i + 1),
          MvPowerSeries.coeff (pairIdx a (i + j + 1 - a)) g)
        + ∑ t ∈ Finset.range (j + 1),
            MvPowerSeries.coeff (pairIdx (i + 1 + t) (i + j + 1 - (i + 1 + t))) g := by
    rw [show i + j + 1 + 1 = (i + 1) + (j + 1) by omega]
    exact Finset.sum_range_add _ (i + 1) (j + 1)

  have htail : ∑ t ∈ Finset.range (j + 1),
        MvPowerSeries.coeff (pairIdx (i + 1 + t) (i + j + 1 - (i + 1 + t))) g
      = ∑ t ∈ Finset.range (j + 1),
          MvPowerSeries.coeff (pairIdx (i + 1 + t) (j - t)) g :=
    Finset.sum_congr rfl fun t _ => by rw [show i + j + 1 - (i + 1 + t) = j - t by omega]

  have hhead : ∑ a ∈ Finset.range (i + 1),
        MvPowerSeries.coeff (pairIdx a (i + j + 1 - a)) g
      = -∑ t ∈ Finset.range (i + 1),
          MvPowerSeries.coeff (pairIdx (j + 1 + t) (i - t)) g := by
    have hterm : ∀ a, MvPowerSeries.coeff (pairIdx a (i + j + 1 - a)) g
        = -MvPowerSeries.coeff (pairIdx (i + j + 1 - a) a) g := fun a =>
      coeff_swap_eq_neg_of_anti hanti (i + j + 1 - a) a
    calc ∑ a ∈ Finset.range (i + 1),
          MvPowerSeries.coeff (pairIdx a (i + j + 1 - a)) g
        = ∑ a ∈ Finset.range (i + 1),
            -MvPowerSeries.coeff (pairIdx (i + j + 1 - a) a) g :=
          Finset.sum_congr rfl fun a _ => hterm a
      _ = -∑ a ∈ Finset.range (i + 1),
            MvPowerSeries.coeff (pairIdx (i + j + 1 - a) a) g := by
          rw [Finset.sum_neg_distrib]
      _ = -∑ t ∈ Finset.range (i + 1),
            MvPowerSeries.coeff (pairIdx (j + 1 + t) (i - t)) g := by
          congr 1
          rw [← Finset.sum_range_reflect
            (fun t => MvPowerSeries.coeff (pairIdx (i + j + 1 - t) t) g) (i + 1)]
          refine Finset.sum_congr rfl fun t ht => ?_
          have ht' : t ≤ i := Nat.lt_succ_iff.mp (Finset.mem_range.mp ht)
          rw [show i + 1 - 1 - t = i - t by omega,
            show i + j + 1 - (i - t) = j + 1 + t by omega]

  rw [hsplit, htail, hhead] at hA
  exact neg_add_eq_zero.mp hA

end SolverInvariance
p2m_reactivate "P2MW.S_MvPowerSeries_exists_rename_swap_eq_add_mul_X.ModularCurve.SymmetricTwoVars P2MW.S_MvPowerSeries_exists_rename_swap_eq_add_mul_X.ModularCurve"

section Decomposition

variable {W : Type u} [CommRing W]

theorem uvSwapEquiv_sub_uvSwapEquiv (f : MvPowerSeries (Fin 2) W) :
    uvSwapEquiv (f - uvSwapEquiv f) = -(f - uvSwapEquiv f) := by
  rw [map_sub, uvSwapEquiv_uvSwapEquiv, neg_sub]

theorem coeff_diag_sub_uvSwapEquiv (f : MvPowerSeries (Fin 2) W) (i : ℕ) :
    MvPowerSeries.coeff (pairIdx i i) (f - uvSwapEquiv f) = 0 := by
  rw [map_sub, coeff_uvSwapEquiv, sub_self]

def oddPart (f : MvPowerSeries (Fin 2) W) : MvPowerSeries (Fin 2) W :=
  antiDiagSolve (f - uvSwapEquiv f)

def symPart (f : MvPowerSeries (Fin 2) W) : MvPowerSeries (Fin 2) W :=
  f - oddPart f * MvPowerSeries.X 0

theorem oddPart_mul_X_zero_sub_X_one (f : MvPowerSeries (Fin 2) W) :
    oddPart f * (MvPowerSeries.X 0 - MvPowerSeries.X 1) = f - uvSwapEquiv f :=
  antiDiagSolve_mul_X_zero_sub_X_one (uvSwapEquiv_sub_uvSwapEquiv f)
    (coeff_diag_sub_uvSwapEquiv f)

theorem uvSwapEquiv_oddPart (f : MvPowerSeries (Fin 2) W) :
    uvSwapEquiv (oddPart f) = oddPart f :=
  uvSwapEquiv_antiDiagSolve (uvSwapEquiv_sub_uvSwapEquiv f)
    (coeff_diag_sub_uvSwapEquiv f)

theorem uvSwapEquiv_symPart (f : MvPowerSeries (Fin 2) W) :
    uvSwapEquiv (symPart f) = symPart f := by
  have h1 : uvSwapEquiv (symPart f)
      = uvSwapEquiv f - oddPart f * MvPowerSeries.X 1 := by
    rw [symPart, map_sub, map_mul, uvSwapEquiv_oddPart, uvSwapEquiv_X_zero]
  rw [h1, eq_comm, ← sub_eq_zero]
  calc symPart f - (uvSwapEquiv f - oddPart f * MvPowerSeries.X 1)
      = (f - uvSwapEquiv f)
        - oddPart f * (MvPowerSeries.X 0 - MvPowerSeries.X 1) := by
        rw [symPart]; ring
    _ = 0 := by rw [oddPart_mul_X_zero_sub_X_one]; ring

theorem symPart_add_oddPart_mul_X_zero (f : MvPowerSeries (Fin 2) W) :
    symPart f + oddPart f * MvPowerSeries.X 0 = f := by
  rw [symPart]; ring

theorem exists_swapInvariant_rank_two_decomposition (f : MvPowerSeries (Fin 2) W) :
    ∃ A B : MvPowerSeries (Fin 2) W, SwapInvariant A ∧ SwapInvariant B ∧
      f = A + B * MvPowerSeries.X 0 :=
  ⟨symPart f, oddPart f,
    (swapInvariant_iff_uvSwapEquiv_eq _).mpr (uvSwapEquiv_symPart f),
    (swapInvariant_iff_uvSwapEquiv_eq _).mpr (uvSwapEquiv_oddPart f),
    (symPart_add_oddPart_mul_X_zero f).symm⟩

end Decomposition
p2m_reactivate "P2MW.S_MvPowerSeries_exists_rename_swap_eq_add_mul_X.ModularCurve.SymmetricTwoVars P2MW.S_MvPowerSeries_exists_rename_swap_eq_add_mul_X.ModularCurve"

section QuotientSpan

variable {W : Type u} [CommRing W]

end QuotientSpan
p2m_reactivate "P2MW.S_MvPowerSeries_exists_rename_swap_eq_add_mul_X.ModularCurve.SymmetricTwoVars P2MW.S_MvPowerSeries_exists_rename_swap_eq_add_mul_X.ModularCurve"

end UVCrossingModel
p2m_reactivate "P2MW.S_MvPowerSeries_exists_rename_swap_eq_add_mul_X.ModularCurve.SymmetricTwoVars P2MW.S_MvPowerSeries_exists_rename_swap_eq_add_mul_X.ModularCurve"

end
p2m_reactivate "P2MW.S_MvPowerSeries_exists_rename_swap_eq_add_mul_X.ModularCurve.SymmetricTwoVars P2MW.S_MvPowerSeries_exists_rename_swap_eq_add_mul_X.ModularCurve"

end ModularCurve
p2m_reactivate "P2MW.S_MvPowerSeries_exists_rename_swap_eq_add_mul_X.ModularCurve.SymmetricTwoVars P2MW.S_MvPowerSeries_exists_rename_swap_eq_add_mul_X.ModularCurve"

open _root_.ModularCurve _root_.P2MW.S_MvPowerSeries_exists_rename_swap_eq_add_mul_X.ModularCurve _root_.ModularCurve.UVCrossingModel _root_.P2MW.S_MvPowerSeries_exists_rename_swap_eq_add_mul_X.ModularCurve.UVCrossingModel in
theorem solution {W : Type*} [CommRing W] (f : MvPowerSeries (Fin 2) W) :
    ∃ A B : MvPowerSeries (Fin 2) W, MvPowerSeries.rename (⇑(Equiv.swap (0 : Fin 2) 1)) A = A ∧ MvPowerSeries.rename (⇑(Equiv.swap (0 : Fin 2) 1)) B = B ∧ f = A + B * MvPowerSeries.X 0 :=
  ModularCurve.UVCrossingModel.exists_swapInvariant_rank_two_decomposition f

end S_MvPowerSeries_exists_rename_swap_eq_add_mul_X
end P2MW

-- merged from Theorems/Thm_MvPowerSeries_exists_rename_swap_eq_add_mul_X.lean
section
theorem MvPowerSeries.exists_rename_swap_eq_add_mul_X {W : Type*} [CommRing W] (f : MvPowerSeries (Fin 2) W) : ∃ A B : MvPowerSeries (Fin 2) W, MvPowerSeries.rename (⇑(Equiv.swap (0 : Fin 2) 1)) A = A ∧ MvPowerSeries.rename (⇑(Equiv.swap (0 : Fin 2) 1)) B = B ∧ f = A + B * MvPowerSeries.X 0 := by p2m_exact_reverting @_root_.P2MW.S_MvPowerSeries_exists_rename_swap_eq_add_mul_X.solution

end
