import Mathlib.Algebra.AffineMonoid.Basic
import Mathlib.Algebra.Azumaya.Defs
import Mathlib.Algebra.Module.Lattice
import Mathlib.Algebra.Module.StablyFree.Basic
import Mathlib.Algebra.Module.ZLattice.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Algebra.Ring.Subring.Order
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.AlgebraicGeometry.Noetherian
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Data.FinEnum
import Mathlib.GroupTheory.IsPerfect
import Mathlib.ModelTheory.Order
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.Probability.Kernel.Defs
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.HahnSeries.Multiplication
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.Ideal.Quotient.HasFiniteQuotients
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleModule.WedderburnArtin
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.TotallySplit
import Mathlib.RingTheory.WittVector.Isocrystal
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Category.LightProfinite.Basic
import Mathlib
import Definitions.Def_CuspForm_ModPForms
import Theorems.Thm_ModularFormClass_eq_of_forall_qCoeff_eq
import P2M.Sol.S_CongruenceSubgroup_one_mem_strictPeriods_Gamma0
import P2M.Sol.S_ModularForm_finiteDimensional_and_finrank_le_of_isArithmetic
namespace P2MW.S_ModPForms_finiteDimensional_modPMod

set_option autoImplicit false

open UpperHalfPlane
open scoped MatrixGroups

namespace RedRank

section QCoeff

variable {N : ℕ} {k : ℤ}

local notation "Γ₀(" N ")" => Subgroup.map (Matrix.SpecialLinearGroup.mapGL ℝ) (CongruenceSubgroup.Gamma0 N)

theorem hΓ (N : ℕ) : (1 : ℝ) ∈ (Γ₀(N)).strictPeriods := CongruenceSubgroup.one_mem_strictPeriods_Gamma0 N

theorem qCoeff_add (f g : ModularForm Γ₀(N) k) (n : ℕ) :
    ModularFormClass.qCoeff (⇑(f + g)) n = ModularFormClass.qCoeff (⇑f) n + ModularFormClass.qCoeff (⇑g) n := by
  unfold ModularFormClass.qCoeff
  rw [ModularForm.coe_add, ModularForm.qExpansion_add one_pos (hΓ N) f g, map_add]

theorem qCoeff_zero (n : ℕ) : ModularFormClass.qCoeff (⇑(0 : ModularForm Γ₀(N) k)) n = 0 := by
  unfold ModularFormClass.qCoeff
  rw [ModularForm.coe_zero, UpperHalfPlane.qExpansion_zero, map_zero]

theorem qCoeff_smul (c : ℂ) (f : ModularForm Γ₀(N) k) (n : ℕ) :
    ModularFormClass.qCoeff (⇑(c • f)) n = c * ModularFormClass.qCoeff (⇑f) n := by
  unfold ModularFormClass.qCoeff
  rw [show (⇑(c • f) : ℍ → ℂ) = c • (⇑f) from by ext z; rfl,
    ModularForm.qExpansion_smul one_pos (hΓ N) c f, map_smul, smul_eq_mul]

noncomputable def coeffL (N : ℕ) (k : ℤ) (n : ℕ) : ModularForm Γ₀(N) k →ₗ[ℂ] ℂ where
  toFun f := ModularFormClass.qCoeff (⇑f) n
  map_add' f g := qCoeff_add f g n
  map_smul' c f := qCoeff_smul c f n

@[scoped simp] theorem coeffL_apply (n : ℕ) (f : ModularForm Γ₀(N) k) :
    coeffL N k n f = ModularFormClass.qCoeff (⇑f) n := rfl

theorem eq_zero_of_forall_qCoeff (f : ModularForm Γ₀(N) k) (h : ∀ n, ModularFormClass.qCoeff (⇑f) n = 0) : f = 0 :=
  ModularFormClass.eq_of_forall_qCoeff_eq (hΓ N) fun n => by rw [h n, qCoeff_zero]

end QCoeff

section Window

variable {L V : Type*} [Field L] [AddCommGroup V] [Module L V] [FiniteDimensional L V]

def winKer (c : ℕ → V →ₗ[L] L) (n : ℕ) : Submodule L V where
  carrier := {v | ∀ m < n, c m v = 0}
  add_mem' {v w} hv hw m hm := by rw [map_add, hv m hm, hw m hm, add_zero]
  zero_mem' m _ := map_zero _
  smul_mem' a v hv m hm := by rw [map_smul, hv m hm, smul_zero]

omit [FiniteDimensional L V] in
theorem winKer_antitone (c : ℕ → V →ₗ[L] L) : Antitone (winKer c) :=
  fun _ _ hnm v hv m hm => hv m (lt_of_lt_of_le hm hnm)

theorem exists_window (c : ℕ → V →ₗ[L] L) (hc : ∀ v, (∀ n, c n v = 0) → v = 0) :
    ∃ n₀ : ℕ, ∀ v, (∀ m < n₀, c m v = 0) → v = 0 := by
  obtain ⟨n₀, hn₀⟩ := IsArtinian.monotone_stabilizes
    (⟨fun n => OrderDual.toDual (winKer c n), fun a b h => winKer_antitone c h⟩ : ℕ →o (Submodule L V)ᵒᵈ)
  refine ⟨n₀, fun v hv => hc v fun n => ?_⟩
  have hmem : v ∈ winKer c (max n₀ (n + 1)) := by
    have e := hn₀ (max n₀ (n + 1)) (le_max_left _ _)
    have e' : winKer c n₀ = winKer c (max n₀ (n + 1)) := congrArg OrderDual.ofDual e
    rw [← e']; exact hv
  exact hmem n (lt_of_lt_of_le (Nat.lt_succ_self n) (le_max_right _ _))

end Window

end RedRank
p2m_reactivate "P2MW.S_ModPForms_finiteDimensional_modPMod.RedRank"

namespace RedRank

section Lattice

variable {N : ℕ} {k : ℤ}

local notation "Γ₀(" N ")" => Subgroup.map (Matrix.SpecialLinearGroup.mapGL ℝ) (CongruenceSubgroup.Gamma0 N)
local notation "MF" => ModularForm Γ₀(N) k

def latt (W : Submodule ℂ MF) : Submodule ℤ MF where
  carrier := {v | v ∈ W ∧ ∀ n, ∃ m : ℤ, ModularFormClass.qCoeff (⇑v) n = m}
  add_mem' {v w} hv hw := ⟨W.add_mem hv.1 hw.1, fun n => by
    obtain ⟨a, ha⟩ := hv.2 n; obtain ⟨b, hb⟩ := hw.2 n
    exact ⟨a + b, by rw [qCoeff_add, ha, hb, Int.cast_add]⟩⟩
  zero_mem' := ⟨W.zero_mem, fun n => ⟨0, by rw [qCoeff_zero, Int.cast_zero]⟩⟩
  smul_mem' z v hv := ⟨by rw [← Int.cast_smul_eq_zsmul ℂ]; exact W.smul_mem _ hv.1, fun n => by
    obtain ⟨a, ha⟩ := hv.2 n
    exact ⟨z * a, by rw [← Int.cast_smul_eq_zsmul ℂ, qCoeff_smul, ha, Int.cast_mul]⟩⟩

theorem mem_latt {W : Submodule ℂ MF} {v : MF} :
    v ∈ latt W ↔ v ∈ W ∧ ∀ n, ∃ m : ℤ, ModularFormClass.qCoeff (⇑v) n = m := Iff.rfl

noncomputable def ic {W : Submodule ℂ MF} (v : latt W) (n : ℕ) : ℤ := ((mem_latt.mp v.2).2 n).choose

theorem ic_spec {W : Submodule ℂ MF} (v : latt W) (n : ℕ) :
    ModularFormClass.qCoeff (⇑(v : MF)) n = (ic v n : ℂ) := ((mem_latt.mp v.2).2 n).choose_spec

theorem ic_eq_of_qCoeff_eq {W : Submodule ℂ MF} (v : latt W) (n : ℕ) (m : ℤ)
    (h : ModularFormClass.qCoeff (⇑(v : MF)) n = m) : ic v n = m :=
  Int.cast_injective (α := ℂ) ((ic_spec v n).symm.trans h)

theorem ic_add {W : Submodule ℂ MF} (v w : latt W) (n : ℕ) : ic (v + w) n = ic v n + ic w n :=
  ic_eq_of_qCoeff_eq _ _ _ (by
    rw [Submodule.coe_add, qCoeff_add, ic_spec, ic_spec, Int.cast_add])

theorem ic_zsmul {W : Submodule ℂ MF} (z : ℤ) (v : latt W) (n : ℕ) : ic (z • v) n = z * ic v n :=
  ic_eq_of_qCoeff_eq _ _ _ (by
    rw [Submodule.coe_smul, ← Int.cast_smul_eq_zsmul ℂ, qCoeff_smul, ic_spec, Int.cast_mul])

noncomputable def icL (W : Submodule ℂ MF) : latt W →ₗ[ℤ] (ℕ → ℤ) where
  toFun v n := ic v n
  map_add' v w := funext fun n => ic_add v w n
  map_smul' z v := funext fun n => by rw [RingHom.id_apply, Pi.smul_apply, smul_eq_mul, ic_zsmul]

theorem exists_window_of (W : Submodule ℂ MF) [FiniteDimensional ℂ W] :
    ∃ n₀ : ℕ, ∀ v ∈ W, (∀ m < n₀, ModularFormClass.qCoeff (⇑v) m = 0) → v = 0 := by
  obtain ⟨n₀, h⟩ := exists_window (V := W) (fun n => (coeffL N k n).comp W.subtype) (fun v hv =>
    Subtype.ext (eq_zero_of_forall_qCoeff (v : MF) fun n => hv n))
  exact ⟨n₀, fun v hv h0 => congrArg Subtype.val (h ⟨v, hv⟩ fun m hm => h0 m hm)⟩

theorem latt_finite_free (W : Submodule ℂ MF) [FiniteDimensional ℂ W] :
    Module.Finite ℤ (latt W) ∧ Module.Free ℤ (latt W) := by
  obtain ⟨n₀, hn₀⟩ := exists_window_of (N := N) (k := k) W
  let e : latt W →ₗ[ℤ] (Fin n₀ → ℤ) := (LinearMap.funLeft ℤ ℤ (Fin.val : Fin n₀ → ℕ)).comp (icL W)
  have hinj : Function.Injective e := by
    intro v w hvw
    rw [← sub_eq_zero]
    apply Subtype.ext
    refine hn₀ _ (mem_latt.mp (v - w).2).1 fun m hm => ?_
    have := congrFun hvw ⟨m, hm⟩
    change ic v m = ic w m at this
    rw [Submodule.coe_sub, show ((v : MF) - (w : MF)) = (v : MF) + (-1 : ℂ) • (w : MF) by rw [neg_one_smul, sub_eq_add_neg],
      qCoeff_add, qCoeff_smul, ic_spec, ic_spec, this]
    ring
  haveI : Module.Finite ℤ (latt W) := Module.Finite.of_injective e hinj
  haveI : NoZeroSMulDivisors ℤ (latt W) := by
    refine ⟨fun {z v} h => ?_⟩
    by_cases hz : z = 0
    · exact Or.inl hz
    · right
      have h2 : e (z • v) = 0 := by rw [h, map_zero]
      rw [map_smul] at h2
      exact hinj ((smul_eq_zero.mp h2).resolve_left hz |>.trans (map_zero e).symm)
  exact ⟨inferInstance, Module.free_of_finite_type_torsion_free'⟩

end Lattice
p2m_reactivate "P2MW.S_ModPForms_finiteDimensional_modPMod.RedRank"

end RedRank
p2m_reactivate "P2MW.S_ModPForms_finiteDimensional_modPMod.RedRank"

namespace RedRank

section Reduction

variable {N : ℕ} {k : ℤ}

local notation "Γ₀(" N ")" => Subgroup.map (Matrix.SpecialLinearGroup.mapGL ℝ) (CongruenceSubgroup.Gamma0 N)
local notation "MF" => ModularForm Γ₀(N) k

noncomputable def red (F : Type*) [CommRing F] {W : Submodule ℂ MF} (v : latt W) : PowerSeries F :=
  PowerSeries.mk fun n => (ic v n : F)

@[scoped simp] theorem coeff_red (F : Type*) [CommRing F] {W : Submodule ℂ MF} (v : latt W) (n : ℕ) :
    PowerSeries.coeff n (red F v) = (ic v n : F) := by
  rw [red, PowerSeries.coeff_mk]

theorem red_add (F : Type*) [CommRing F] {W : Submodule ℂ MF} (v w : latt W) : red F (v + w) = red F v + red F w := by
  ext n; simp only [coeff_red, map_add, ic_add, Int.cast_add]

theorem red_zsmul (F : Type*) [CommRing F] {W : Submodule ℂ MF} (z : ℤ) (v : latt W) : red F (z • v) = (z : F) • red F v := by
  ext n; simp only [coeff_red, map_smul, ic_zsmul, Int.cast_mul, smul_eq_mul]

noncomputable def redL (F : Type*) [CommRing F] (W : Submodule ℂ MF) : latt W →ₗ[ℤ] PowerSeries F where
  toFun := red F
  map_add' := red_add F
  map_smul' z v := by rw [red_zsmul, RingHom.id_apply, Int.cast_smul_eq_zsmul]

theorem redL_apply (F : Type*) [CommRing F] {W : Submodule ℂ MF} (v : latt W) : redL F W v = red F v := rfl

end Reduction
p2m_reactivate "P2MW.S_ModPForms_finiteDimensional_modPMod.RedRank"

end RedRank
p2m_reactivate "P2MW.S_ModPForms_finiteDimensional_modPMod.RedRank"

namespace RedRank

section Main

variable {N : ℕ} {k : ℤ}

local notation "Γ₀(" N ")" => Subgroup.map (Matrix.SpecialLinearGroup.mapGL ℝ) (CongruenceSubgroup.Gamma0 N)
local notation "MF" => ModularForm Γ₀(N) k

theorem red_mem_span (F : Type) [Field F] {W : Submodule ℂ MF} {J : Type*} [Fintype J]
    (b : Module.Basis J ℤ (latt W)) (v : latt W) :
    red F v ∈ Submodule.span F (Set.range fun j => red F (b j)) := by
  classical
  have hv : v = ∑ j, b.repr v j • b j := (b.sum_repr v).symm
  rw [hv, ← redL_apply, map_sum]
  refine Submodule.sum_mem _ fun j _ => ?_
  rw [map_smul, redL_apply, ← Int.cast_smul_eq_zsmul F]
  exact Submodule.smul_mem _ _ (Submodule.subset_span ⟨j, rfl⟩)

variable (N k)

theorem modPMod_finite [NeZero N] (F : Type) [Field F] : Module.Finite F ↥(ModPForms.modPMod N k F) := by
  classical
  haveI : FiniteDimensional ℂ MF :=
    (ModularForm.finiteDimensional_and_finrank_le_of_isArithmetic Γ₀(N) k (hΓ N)).1
  obtain ⟨hfin, hfree⟩ := latt_finite_free (N := N) (k := k) (⊤ : Submodule ℂ MF)
  haveI := hfin; haveI := hfree
  let b := Module.Free.chooseBasis ℤ (latt (⊤ : Submodule ℂ MF))
  let S : Submodule F (PowerSeries F) := Submodule.span F (Set.range fun j => red F (b j))
  haveI : FiniteDimensional F S := FiniteDimensional.span_of_finite F (Set.finite_range _)
  have hle : ModPForms.modPMod N k F ≤ S := by
    refine Submodule.span_le.mpr ?_
    rintro φ ⟨g, a, hga, rfl⟩
    let v : latt (⊤ : Submodule ℂ MF) := ⟨g, Submodule.mem_top, fun n => ⟨a n, hga n⟩⟩
    have : (PowerSeries.mk fun n => ((a n : ℤ) : F)) = red F v := by
      ext n
      rw [PowerSeries.coeff_mk, coeff_red, ic_eq_of_qCoeff_eq v n (a n) (hga n)]
    rw [this]
    exact red_mem_span F b v
  exact Submodule.finiteDimensional_of_le hle

end Main
p2m_reactivate "P2MW.S_ModPForms_finiteDimensional_modPMod.RedRank"

end RedRank
p2m_reactivate "P2MW.S_ModPForms_finiteDimensional_modPMod.RedRank"

theorem solution (N : ℕ) [NeZero N] (k : ℤ) (F : Type) [Field F] :
    FiniteDimensional F ↥(ModPForms.modPMod N k F) :=
  RedRank.modPMod_finite N k F
