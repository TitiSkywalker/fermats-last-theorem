import Definitions.Def_FLTPrelim_Modularity
import Definitions.Def_CuspForm_IntegralStructure
import P2M.Sol.S_CongruenceSubgroup_one_mem_strictPeriods_Gamma0
import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.GroupTheory.IsPerfect
import Mathlib.NumberTheory.ModularForms.LevelOne.GradedRing
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.Probability.Kernel.Defs
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleModule.WedderburnArtin
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.WittVector.IsPoly
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Category.LightProfinite.Basic
import P2M.Sol.S_ModularForm_sturm_bound_Gamma0
namespace P2MW.S_CuspForm_intLattice_fg

set_option autoImplicit false

noncomputable section

open Complex Function
open UpperHalfPlane hiding I
open scoped MatrixGroups ModularForm Manifold

open ModularForm ModularFormClass

namespace W3WsD

variable {N : ℕ} {k : ℤ}

local notation "Γ₀(" N ")" => CongruenceSubgroup.Gamma0 N

theorem hΓ (N : ℕ) : (1 : ℝ) ∈ (Subgroup.map (Matrix.SpecialLinearGroup.mapGL ℝ) Γ₀(N)).strictPeriods :=
  CongruenceSubgroup.one_mem_strictPeriods_Gamma0 N

theorem qCoeff_add (f g : CuspForm Γ₀(N) k) (n : ℕ) :
    qCoeff ⇑(f + g) n = qCoeff ⇑f n + qCoeff ⇑g n := by
  simp only [qCoeff, CuspForm.coe_add]
  rw [ModularForm.qExpansion_add one_pos (hΓ N) f g, map_add]

theorem qCoeff_zsmul (c : ℤ) (f : CuspForm Γ₀(N) k) (n : ℕ) :
    qCoeff ⇑(c • f) n = c * qCoeff ⇑f n := by
  have h1 : ⇑(c • f) = (c : ℂ) • ⇑f := by
    ext z
    simp
  simp only [qCoeff, h1]
  rw [ModularForm.qExpansion_smul one_pos (hΓ N) (c : ℂ) f]
  simp

def sturmB (N : ℕ) (k : ℤ) : ℕ := (k * (Γ₀(N)).index).toNat / 12

def trunc (N : ℕ) (k : ℤ) : CuspForm Γ₀(N) k →ₗ[ℤ] (Fin (sturmB N k + 1) → ℂ) where
  toFun f i := qCoeff ⇑f i
  map_add' f g := by
    funext i
    exact qCoeff_add f g i
  map_smul' c f := by
    funext i
    simp only [Pi.smul_apply, eq_intCast, Int.cast_id]
    rw [qCoeff_zsmul, zsmul_eq_mul]

theorem trunc_injective (N : ℕ) [NeZero N] (k : ℤ) : Function.Injective (trunc N k) := by
  refine (injective_iff_map_eq_zero _).mpr fun f hf ↦ ?_

  have hmf : (ModularFormClass.modularForm f : ModularForm Γ₀(N) k) = 0 := by
    refine ModularForm.sturm_bound_Gamma0 N _ fun n hn ↦ ?_
    have := congrFun hf ⟨n, Nat.lt_succ_of_le hn⟩
    simpa [trunc, qCoeff] using this
  have hcoe : (⇑f : ℍ → ℂ) = 0 := by
    have := congrArg (fun F : ModularForm Γ₀(N) k ↦ (⇑F : ℍ → ℂ)) hmf
    simpa using this
  exact DFunLike.coe_injective (hcoe.trans CuspForm.coe_zero.symm)

end W3WsD

open W3WsD in
theorem solution (N : ℕ) [NeZero N] (k : ℤ) : (CuspForm.intLattice N k).FG := by
  classical
  set B := sturmB N k

  set M : Submodule ℤ (Fin (B + 1) → ℂ) :=
    Submodule.span ℤ (Set.range fun i : Fin (B + 1) ↦ (Pi.single i (1 : ℂ) : Fin (B + 1) → ℂ))
    with hM
  have hMfg : M.FG := Submodule.fg_span (Set.finite_range _)

  have hle : (CuspForm.intLattice N k).map (trunc N k) ≤ M := by
    rw [CuspForm.intLattice, Submodule.map_span, Submodule.span_le]
    rintro _ ⟨f, hf, rfl⟩
    choose m hm using hf
    have hv : trunc N k f = ∑ i : Fin (B + 1), (m i) • (Pi.single i (1 : ℂ) : Fin (B + 1) → ℂ) := by
      funext j
      rw [Finset.sum_apply, Finset.sum_eq_single j, Pi.smul_apply, Pi.single_eq_same, zsmul_eq_mul,
        mul_one]
      · exact hm j
      · intro i _ hij
        rw [Pi.smul_apply, Pi.single_eq_of_ne' hij, smul_zero]
      · simp
    rw [hv]
    exact Submodule.sum_mem _ fun i _ ↦ Submodule.smul_mem _ _ (Submodule.subset_span ⟨i, rfl⟩)
  exact Submodule.fg_of_fg_map_injective (trunc N k) (trunc_injective N k) (hMfg.of_le hle)

end
