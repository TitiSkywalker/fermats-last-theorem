import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Quandle
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.NumberField.CMField
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Invariants
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.PiTensorProduct
import Mathlib.RingTheory.WittVector.IsPoly
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib
import Definitions.Def_Dieudonne_DatumAndHonda
import Lean.Compiler.LCNF.Main
import Lean.Elab.BinderPredicates
import Lean.Elab.BuiltinDo.For
import Lean.Elab.BuiltinDo.If
import Lean.Elab.BuiltinDo.Jump
import Lean.Elab.BuiltinDo.Let
import Lean.Elab.BuiltinDo.Match
import Lean.Elab.BuiltinDo.MatchExpr
import Lean.Elab.BuiltinDo.Misc
import Lean.Elab.BuiltinDo.Repeat
import Lean.Elab.BuiltinDo.TryCatch
import Lean.Elab.BuiltinEvalCommand
import Lean.Elab.CheckTactic
import Lean.Elab.Command.WithWeakNamespace
import Lean.Elab.ConfigEval.Builtins
import Lean.Elab.DocString
import Lean.Elab.ErrorExplanation
import Lean.Elab.Extra
import Lean.Elab.GenInjective
import Lean.Elab.GuardMsgs
import Lean.Elab.Idbg
import Lean.Elab.Inductive
import Lean.Elab.InfoTrees
import Lean.Elab.InheritDoc
import Lean.Elab.LetRec
import Lean.Elab.Macro
import Lean.Elab.MacroRules
import Lean.Elab.MatchExpr
import Lean.Elab.Mixfix
import Lean.Elab.Print
import Lean.Elab.Quotation
import Lean.Elab.RecommendedSpelling
import Lean.Elab.StructInst
import Lean.Elab.Structure
import Lean.Elab.Tactic.AsAuxLemma
import Lean.Elab.Tactic.BVDecide.BVTrace
import Lean.Elab.Tactic.BVDecide.Normalize
import Lean.Elab.Tactic.Cbv
import Lean.Elab.Tactic.CbvSimproc
import Lean.Elab.Tactic.Congr
import Lean.Elab.Tactic.Conv.Cbv
import Lean.Elab.Tactic.Conv.Change
import Lean.Elab.Tactic.Conv.Congr
import Lean.Elab.Tactic.Conv.Delta
import Lean.Elab.Tactic.Conv.Lets
import Lean.Elab.Tactic.Conv.Rewrite
import Lean.Elab.Tactic.Conv.Unfold
import Lean.Elab.Tactic.Decide
import Lean.Elab.Tactic.DiscrTreeKey
import Lean.Elab.Tactic.Do.Internal.VCGen.Frontend
import Lean.Elab.Tactic.Do.ProofMode.Cases
import Lean.Elab.Tactic.Do.ProofMode.Clear
import Lean.Elab.Tactic.Do.ProofMode.Constructor
import Lean.Elab.Tactic.Do.ProofMode.Delab
import Lean.Elab.Tactic.Do.ProofMode.Exfalso
import Lean.Elab.Tactic.Do.ProofMode.Have
import Lean.Elab.Tactic.Do.ProofMode.LeftRight
import Lean.Elab.Tactic.Do.ProofMode.Refine
import Lean.Elab.Tactic.Do.ProofMode.RenameI
import Lean.Elab.Tactic.Do.ProofMode.Revert
import Lean.Elab.Tactic.Do.ProofMode.Specialize
import Lean.Elab.Tactic.Do.Spec
import Lean.Elab.Tactic.Do.Syntax
import Lean.Elab.Tactic.ExposeNames
import Lean.Elab.Tactic.Generalize
import Lean.Elab.Tactic.Grind.BuiltinTactic
import Lean.Elab.Tactic.Grind.Cbv
import Lean.Elab.Tactic.Grind.DSimp
import Lean.Elab.Tactic.Grind.DSimprocDSLBuiltin
import Lean.Elab.Tactic.Grind.Have
import Lean.Elab.Tactic.Grind.Lint
import Lean.Elab.Tactic.Grind.RegisterSymDSimp
import Lean.Elab.Tactic.Grind.RegisterSymSimp
import Lean.Elab.Tactic.Grind.Rewrite
import Lean.Elab.Tactic.Grind.ShowState
import Lean.Elab.Tactic.Grind.SimprocDSLBuiltin
import Lean.Elab.Tactic.Grind.Sym
import Lean.Elab.Tactic.Grind.Trace
import Lean.Elab.Tactic.Guard
import Lean.Elab.Tactic.Impossible
import Lean.Elab.Tactic.Injection
import Lean.Elab.Tactic.Match
import Lean.Elab.Tactic.NormCast
import Lean.Elab.Tactic.Repeat
import Lean.Elab.Tactic.Rewrites
import Lean.Elab.Tactic.Rfl
import Lean.Elab.Tactic.Show
import Lean.Elab.Tactic.ShowTerm
import Lean.Elab.Tactic.SimpArith
import Lean.Elab.Tactic.Simpa
import Lean.Elab.Tactic.Simproc
import Lean.Elab.Tactic.Symm
import Lean.Elab.Time
import Lean.Compiler.LCNF.CompilerM
import Lean.Elab.BuiltinDo.Basic
import Lean.Elab.BuiltinDo.Forward
import Lean.Elab.Notation
import Lean.Elab.StructInstHint
import Lean.Elab.Tactic.BVDecide.BVCheck
import Lean.Elab.Tactic.Change
import Lean.Elab.Tactic.Delta
import Lean.Elab.Tactic.Do.Internal.VCGen.Driver
import Lean.Elab.Tactic.Do.Internal.VCGen.FrameProcAttr
import Lean.Elab.Tactic.Do.ProofMode.Assumption
import Lean.Elab.Tactic.Do.ProofMode.Frame
import Lean.Elab.Tactic.Do.ProofMode.Intro
import Lean.Elab.Tactic.Do.ProofMode.Pure
import Lean.Elab.Tactic.Do.VCGen
import Lean.Elab.Tactic.Do.VCGen.SuggestInvariant
import Lean.Elab.Tactic.Grind.Filter
import Lean.Elab.Tactic.Lets
import Lean.Elab.Tactic.Unfold
import Lean.Linter.MissingDocs
import Lean.Meta.CheckTactic
import Lean.Meta.Tactic
import Lean.Meta.Tactic.Cbv.CbvSimproc
namespace P2MW.S_Deformation_DieudonneDatum_exists_free_cover_of_isNilpotent

set_option autoImplicit false

open Module LinearMap Function Finset
open Fin.NatCast Fin.CommRing

universe u v

namespace HondaFreeCover

section Cyclic

variable {A : Type u} [CommRing A] (ℓ : A) (m n : ℕ) (κ : Type)

def wa (j : Fin (n + 1)) : A := if j.val < m then 1 else ℓ

def wb (j : Fin (n + 1)) : A := if j.val < m then ℓ else 1

theorem wa_mul_wb (j : Fin (n + 1)) : wa ℓ m n j * wb ℓ m n j = ℓ := by
  unfold wa wb; split_ifs <;> simp

def cycF : (κ × Fin (n + 1) → A) →ₗ[A] (κ × Fin (n + 1) → A) where
  toFun x kj := wa ℓ m n (kj.2 - 1) * x (kj.1, kj.2 - 1)
  map_add' x y := by ext kj; simp [mul_add]
  map_smul' c x := by ext kj; simp [mul_left_comm]

def cycV : (κ × Fin (n + 1) → A) →ₗ[A] (κ × Fin (n + 1) → A) where
  toFun x kj := wb ℓ m n kj.2 * x (kj.1, kj.2 + 1)
  map_add' x y := by ext kj; simp [mul_add]
  map_smul' c x := by ext kj; simp [mul_left_comm]

theorem cycF_apply (x : κ × Fin (n + 1) → A) (k : κ) (j : Fin (n + 1)) :
    cycF ℓ m n κ x (k, j) = wa ℓ m n (j - 1) * x (k, j - 1) := rfl

theorem cycV_apply (x : κ × Fin (n + 1) → A) (k : κ) (j : Fin (n + 1)) :
    cycV ℓ m n κ x (k, j) = wb ℓ m n j * x (k, j + 1) := rfl

def cycDatum : Deformation.DieudonneDatum ℓ (κ × Fin (n + 1) → A) where
  F := cycF ℓ m n κ
  V := cycV ℓ m n κ
  fv := by
    refine LinearMap.ext fun x => funext fun ⟨k, j⟩ => ?_
    simp only [LinearMap.coe_comp, Function.comp_apply, LinearMap.smul_apply, LinearMap.id_coe,
      id_eq, Pi.smul_apply, smul_eq_mul]
    rw [cycF_apply, cycV_apply, sub_add_cancel, ← mul_assoc, wa_mul_wb]
  vf := by
    refine LinearMap.ext fun x => funext fun ⟨k, j⟩ => ?_
    simp only [LinearMap.coe_comp, Function.comp_apply, LinearMap.smul_apply, LinearMap.id_coe,
      id_eq, Pi.smul_apply, smul_eq_mul]
    rw [cycV_apply, cycF_apply, add_sub_cancel_right, ← mul_assoc, mul_comm (wb ℓ m n j),
      wa_mul_wb]

theorem cycV_pow_apply (t : ℕ) (x : κ × Fin (n + 1) → A) (k : κ) (j : Fin (n + 1)) :
    (cycV ℓ m n κ ^ t) x (k, j) =
      (∏ s ∈ Finset.range t, wb ℓ m n (j + (s : Fin (n + 1)))) * x (k, j + (t : Fin (n + 1))) := by
  induction t generalizing x with
  | zero => simp
  | succ t ih =>
    rw [pow_succ, Module.End.mul_apply, ih, cycV_apply, Finset.prod_range_succ, Nat.cast_succ,
      ← add_assoc]
    ring

theorem cycF_pow_apply (t : ℕ) (x : κ × Fin (n + 1) → A) (k : κ) (j : Fin (n + 1)) :
    (cycF ℓ m n κ ^ t) x (k, j) =
      (∏ s ∈ Finset.range t, wa ℓ m n (j - 1 - (s : Fin (n + 1)))) *
        x (k, j - (t : Fin (n + 1))) := by
  induction t generalizing j with
  | zero => simp
  | succ t ih =>
    rw [pow_succ', Module.End.mul_apply, cycF_apply, ih, Finset.prod_range_succ', Nat.cast_succ,
      Nat.cast_zero, sub_zero]
    have h1 : ∀ s : ℕ, (j - 1 - 1 - (s : Fin (n + 1))) = j - 1 - ((s + 1 : ℕ) : Fin (n + 1)) := by
      intro s; push_cast; ring
    have h2 : j - 1 - (t : Fin (n + 1)) = j - ((t : Fin (n + 1)) + 1) := by ring
    simp_rw [h1, h2]
    ring

theorem prod_range_wb (j : Fin (n + 1)) :
    (∏ s ∈ Finset.range (n + 1), wb ℓ m n (j + (s : Fin (n + 1)))) =
      ∏ i : Fin (n + 1), wb ℓ m n i := by
  rw [← Fin.prod_univ_eq_prod_range (fun s => wb ℓ m n (j + (s : Fin (n + 1)))) (n + 1)]
  simp_rw [Fin.cast_val_eq_self]
  exact Fintype.prod_equiv (Equiv.addLeft j) _ _ fun i => rfl

theorem prod_range_wa (j : Fin (n + 1)) :
    (∏ s ∈ Finset.range (n + 1), wa ℓ m n (j - 1 - (s : Fin (n + 1)))) =
      ∏ i : Fin (n + 1), wa ℓ m n i := by
  rw [← Fin.prod_univ_eq_prod_range (fun s => wa ℓ m n (j - 1 - (s : Fin (n + 1)))) (n + 1)]
  simp_rw [Fin.cast_val_eq_self]
  exact Fintype.prod_equiv (Equiv.subLeft (j - 1)) _ _ fun i => rfl

theorem card_filter_lt (hm : m ≤ n + 1) :
    (Finset.univ.filter fun i : Fin (n + 1) => i.val < m).card = m := by
  rcases Nat.lt_or_ge m (n + 1) with h | h
  · have : (Finset.univ.filter fun i : Fin (n + 1) => i.val < m) = Finset.Iio (⟨m, h⟩ : Fin (n + 1)) := by
      ext i; simp [Fin.lt_def]
    rw [this, Fin.card_Iio]
  · have hm' : m = n + 1 := le_antisymm hm h
    subst hm'
    have : (Finset.univ.filter fun i : Fin (n + 1) => i.val < n + 1) = Finset.univ := by
      ext i; simpa using i.isLt
    rw [this, Finset.card_univ, Fintype.card_fin]

theorem prod_wb (hm : m ≤ n + 1) : ∏ i : Fin (n + 1), wb ℓ m n i = ℓ ^ m := by
  unfold wb
  rw [Finset.prod_ite, Finset.prod_const_one, mul_one, Finset.prod_const, card_filter_lt m n hm]

theorem prod_wa (hm : m ≤ n + 1) : ∏ i : Fin (n + 1), wa ℓ m n i = ℓ ^ (n + 1 - m) := by
  unfold wa
  rw [Finset.prod_ite, Finset.prod_const_one, one_mul, Finset.prod_const]
  congr 1
  have h := Finset.card_filter_add_card_filter_not
    (s := (Finset.univ : Finset (Fin (n + 1)))) (fun i : Fin (n + 1) => i.val < m)
  rw [card_filter_lt m n hm, Finset.card_univ, Fintype.card_fin] at h
  omega

theorem cycV_pow_eq (hm : m ≤ n + 1) :
    cycV ℓ m n κ ^ (n + 1) = ℓ ^ m • (LinearMap.id : (κ × Fin (n + 1) → A) →ₗ[A] _) := by
  refine LinearMap.ext fun x => funext fun ⟨k, j⟩ => ?_
  rw [cycV_pow_apply, prod_range_wb, prod_wb ℓ m n hm, Fin.natCast_self, add_zero]
  simp

theorem cycF_pow_eq (hm : m ≤ n + 1) :
    cycF ℓ m n κ ^ (n + 1) = ℓ ^ (n + 1 - m) • (LinearMap.id : (κ × Fin (n + 1) → A) →ₗ[A] _) := by
  refine LinearMap.ext fun x => funext fun ⟨k, j⟩ => ?_
  rw [cycF_pow_apply, prod_range_wa, prod_wa ℓ m n hm, Fin.natCast_self, sub_zero]
  simp

end Cyclic

section Universal

variable {A : Type u} [CommRing A] {ℓ : A} (m n : ℕ)
  {D : Type v} [AddCommGroup D] [Module A D] (M : Deformation.DieudonneDatum ℓ D)

def uvec (d : D) (j : Fin (n + 1)) : D :=
  if j.val < m then (M.F ^ j.val) d else (M.V ^ (n + 1 - j.val)) d

variable {m n} (hn : n + 1 = 2 * m) {d : D} (hFd : (M.F ^ m) d = 0) (hVd : (M.V ^ m) d = 0)

theorem F_Vpow_succ (k : ℕ) (x : D) : M.F ((M.V ^ (k + 1)) x) = ℓ • (M.V ^ k) x := by
  rw [pow_succ', Module.End.mul_apply, M.F_V_apply]

theorem V_Fpow_succ (k : ℕ) (x : D) : M.V ((M.F ^ (k + 1)) x) = ℓ • (M.F ^ k) x := by
  rw [pow_succ', Module.End.mul_apply, M.V_F_apply]

theorem val_add_one_of_val_lt (i : Fin (n + 1)) (h : i.val < n) : (i + 1).val = i.val + 1 := by
  apply Fin.val_add_one_of_lt
  rw [Fin.lt_def, Fin.val_last]; exact h

theorem add_one_eq_zero_of_val_eq (i : Fin (n + 1)) (h : i.val = n) : i + 1 = 0 := by
  have : i = Fin.last n := Fin.ext h
  rw [this, Fin.last_add_one]

include hn hFd hVd in

theorem F_uvec (i : Fin (n + 1)) :
    M.F (uvec m n M d i) = wa ℓ m n i • uvec m n M d (i + 1) := by
  unfold uvec wa
  rcases lt_trichotomy (i.val + 1) m with h | h | h
  · have hi : i.val < n := by omega
    rw [val_add_one_of_val_lt i hi, if_pos (by omega), if_pos (by omega), if_pos h, one_smul,
      pow_succ', Module.End.mul_apply]
  · have hi : i.val < n := by omega
    rw [val_add_one_of_val_lt i hi, if_pos (by omega), if_pos (by omega), if_neg (by omega),
      one_smul]
    have h1 : n + 1 - (i.val + 1) = m := by omega
    rw [h1, hVd, ← Module.End.mul_apply, ← pow_succ', h, hFd]
  · rcases Nat.lt_or_ge i.val n with hi | hi
    · rw [val_add_one_of_val_lt i hi, if_neg (by omega), if_neg (by omega), if_neg (by omega)]
      have h1 : n + 1 - i.val = (n - i.val) + 1 := by omega
      have h2 : n + 1 - (i.val + 1) = n - i.val := by omega
      rw [h1, h2, F_Vpow_succ]
    · have hi' : i.val = n := le_antisymm (Nat.lt_succ_iff.mp i.isLt) hi
      rw [add_one_eq_zero_of_val_eq i hi', if_neg (by omega), Fin.val_zero, if_neg (by omega),
        if_pos (by omega), pow_zero, Module.End.one_apply]
      have h1 : n + 1 - i.val = 0 + 1 := by omega
      rw [h1, F_Vpow_succ, pow_zero, Module.End.one_apply]

include hn hFd hVd in

theorem V_uvec (i : Fin (n + 1)) :
    M.V (uvec m n M d i) = wb ℓ m n (i - 1) • uvec m n M d (i - 1) := by
  unfold uvec wb
  rcases eq_or_ne i 0 with rfl | hi0
  · have h0 : ((0 : Fin (n + 1)) - 1).val = n := by rw [Fin.coe_sub_one, if_pos rfl]
    rw [h0, Fin.val_zero, if_pos (by omega), if_neg (by omega), if_neg (by omega), one_smul,
      pow_zero, Module.End.one_apply]
    have h1 : n + 1 - n = 1 := by omega
    rw [h1, pow_one]
  · have h1 : (i - 1).val = i.val - 1 := by rw [Fin.coe_sub_one, if_neg hi0]
    have hi1 : 0 < i.val := Nat.pos_of_ne_zero fun h => hi0 (Fin.ext h)
    rw [h1]
    rcases lt_trichotomy i.val m with h | h | h
    · rw [if_pos h, if_pos (by omega), if_pos (by omega)]
      have h2 : i.val = (i.val - 1) + 1 := by omega
      conv_lhs => rw [h2]
      rw [V_Fpow_succ]
    · rw [if_neg (by omega), if_pos (by omega), if_pos (by omega)]
      have h2 : n + 1 - i.val = m := by omega
      have h3 : m = (m - 1) + 1 := by omega
      rw [h2, hVd, map_zero, h, ← V_Fpow_succ, ← h3, hFd, map_zero]
    · rw [if_neg (by omega), if_neg (by omega), if_neg (by omega), one_smul]
      have h2 : n + 1 - (i.val - 1) = (n + 1 - i.val) + 1 := by
        have := i.isLt; omega
      rw [h2, pow_succ' M.V (n + 1 - i.val), Module.End.mul_apply]

theorem uvec_zero (hm : 0 < m) : uvec m n M d 0 = d := by
  unfold uvec
  rw [Fin.val_zero, if_pos hm, pow_zero, Module.End.one_apply]

end Universal

section CoverMap

variable {A : Type u} [CommRing A] {ℓ : A}
  {D : Type v} [AddCommGroup D] [Module A D] (M : Deformation.DieudonneDatum ℓ D)
  (m : ℕ) {n : ℕ} (hn : n + 1 = 2 * m) {κ : Type} [Fintype κ] (d : κ → D)
  (hFd : ∀ k, (M.F ^ m) (d k) = 0) (hVd : ∀ k, (M.V ^ m) (d k) = 0)

def coverMap : (κ × Fin (n + 1) → A) →ₗ[A] D :=
  Fintype.linearCombination A fun kj => uvec m n M (d kj.1) kj.2

theorem coverMap_apply (x : κ × Fin (n + 1) → A) :
    coverMap M m d x = ∑ kj : κ × Fin (n + 1), x kj • uvec m n M (d kj.1) kj.2 :=
  Fintype.linearCombination_apply _ _ _

include hn hFd hVd in
theorem coverMap_F : coverMap M m d ∘ₗ cycF ℓ m n κ = M.F ∘ₗ coverMap (n := n) M m d := by
  ext x
  rw [LinearMap.comp_apply, LinearMap.comp_apply, coverMap_apply, coverMap_apply, map_sum]
  let e : κ × Fin (n + 1) ≃ κ × Fin (n + 1) := (Equiv.refl κ).prodCongr (Equiv.addRight 1)
  rw [← Fintype.sum_equiv e
    (fun ki => (cycF ℓ m n κ x) (e ki) • uvec m n M (d (e ki).1) (e ki).2)
    (fun kj => (cycF ℓ m n κ x) kj • uvec m n M (d kj.1) kj.2) (fun _ => rfl)]
  refine Finset.sum_congr rfl fun ki _ => ?_
  obtain ⟨k, i⟩ := ki
  simp only [e, Equiv.prodCongr_apply, Equiv.coe_refl, Prod.map_apply, id_eq, Equiv.coe_addRight]
  rw [cycF_apply, add_sub_cancel_right, map_smul, F_uvec M hn (hFd k) (hVd k), smul_smul,
    mul_comm]

include hn hFd hVd in
theorem coverMap_V : coverMap M m d ∘ₗ cycV ℓ m n κ = M.V ∘ₗ coverMap (n := n) M m d := by
  ext x
  rw [LinearMap.comp_apply, LinearMap.comp_apply, coverMap_apply, coverMap_apply, map_sum]
  let e : κ × Fin (n + 1) ≃ κ × Fin (n + 1) := (Equiv.refl κ).prodCongr (Equiv.subRight 1)
  rw [← Fintype.sum_equiv e
    (fun ki => (cycV ℓ m n κ x) (e ki) • uvec m n M (d (e ki).1) (e ki).2)
    (fun kj => (cycV ℓ m n κ x) kj • uvec m n M (d kj.1) kj.2) (fun _ => rfl)]
  refine Finset.sum_congr rfl fun ki _ => ?_
  obtain ⟨k, i⟩ := ki
  simp only [e, Equiv.prodCongr_apply, Equiv.coe_refl, Prod.map_apply, id_eq, Equiv.subRight_apply]
  rw [cycV_apply, sub_add_cancel, map_smul, V_uvec M hn (hFd k) (hVd k), smul_smul, mul_comm]

theorem coverMap_surjective (hm : 0 < m) (hd : Submodule.span A (Set.range d) = ⊤) :
    Function.Surjective (coverMap (n := n) M m d) := by
  classical
  rw [← LinearMap.range_eq_top, eq_top_iff, ← hd, Submodule.span_le]
  rintro _ ⟨k, rfl⟩
  refine ⟨Pi.single (k, (0 : Fin (n + 1))) 1, ?_⟩
  rw [coverMap, Fintype.linearCombination_apply_single, one_smul]
  exact uvec_zero M hm

end CoverMap

section Transport

variable {A : Type u} [CommRing A] {ℓ : A}
  {X : Type*} [AddCommGroup X] [Module A X] {Y : Type*} [AddCommGroup Y] [Module A Y]

def transport (M : Deformation.DieudonneDatum ℓ X) (Φ : Y ≃ₗ[A] X) :
    Deformation.DieudonneDatum ℓ Y where
  F := Φ.symm.toLinearMap ∘ₗ M.F ∘ₗ Φ.toLinearMap
  V := Φ.symm.toLinearMap ∘ₗ M.V ∘ₗ Φ.toLinearMap
  fv := by
    ext y
    simp only [LinearMap.coe_comp, LinearEquiv.coe_coe, Function.comp_apply,
      LinearEquiv.apply_symm_apply, LinearMap.smul_apply, LinearMap.id_coe, id_eq]
    rw [M.F_V_apply, map_smul, LinearEquiv.symm_apply_apply]
  vf := by
    ext y
    simp only [LinearMap.coe_comp, LinearEquiv.coe_coe, Function.comp_apply,
      LinearEquiv.apply_symm_apply, LinearMap.smul_apply, LinearMap.id_coe, id_eq]
    rw [M.V_F_apply, map_smul, LinearEquiv.symm_apply_apply]

theorem conj_pow (f : X →ₗ[A] X) (Φ : Y ≃ₗ[A] X) (t : ℕ) :
    (Φ.symm.toLinearMap ∘ₗ f ∘ₗ Φ.toLinearMap) ^ t = Φ.symm.toLinearMap ∘ₗ (f ^ t) ∘ₗ Φ.toLinearMap := by
  induction t with
  | zero =>
    ext y
    simp
  | succ t ih =>
    rw [pow_succ, ih, pow_succ]
    ext y
    simp

theorem conj_smul_id (Φ : Y ≃ₗ[A] X) (c : A) :
    Φ.symm.toLinearMap ∘ₗ (c • (LinearMap.id : X →ₗ[A] X)) ∘ₗ Φ.toLinearMap = c • LinearMap.id := by
  ext y
  simp

end Transport

end HondaFreeCover

theorem solution
    {A : Type u} [CommRing A] {ℓ : A} {D : Type v} [AddCommGroup D] [Module A D]
    [Module.Finite A D] (M : Deformation.DieudonneDatum ℓ D)
    (hF : IsNilpotent M.F) (hV : IsNilpotent M.V) :
    ∃ (r N k : ℕ) (M₁ : Deformation.DieudonneDatum ℓ (Fin r → A)) (π : (Fin r → A) →ₗ[A] D),
      Function.Surjective π ∧ π ∘ₗ M₁.F = M.F ∘ₗ π ∧ π ∘ₗ M₁.V = M.V ∘ₗ π ∧
      0 < k ∧ M₁.F ^ N = ℓ ^ k • LinearMap.id ∧ M₁.V ^ N = ℓ ^ k • LinearMap.id := by
  obtain ⟨a, ha⟩ := hF
  obtain ⟨b, hb⟩ := hV
  obtain ⟨g, d, hd⟩ := Module.Finite.exists_fin (R := A) (M := D)

  set m := max a b + 1 with hm
  have hm0 : 0 < m := Nat.succ_pos _
  have hFm : M.F ^ m = 0 := pow_eq_zero_of_le (by omega) ha
  have hVm : M.V ^ m = 0 := pow_eq_zero_of_le (by omega) hb
  set n := 2 * m - 1 with hn'
  have hn : n + 1 = 2 * m := by omega
  have hmn : m ≤ n + 1 := by omega
  have hFd : ∀ k, (M.F ^ m) (d k) = 0 := fun k => by rw [hFm, LinearMap.zero_apply]
  have hVd : ∀ k, (M.V ^ m) (d k) = 0 := fun k => by rw [hVm, LinearMap.zero_apply]

  let Φ : (Fin (g * (n + 1)) → A) ≃ₗ[A] (Fin g × Fin (n + 1) → A) :=
    LinearEquiv.funCongrLeft A A finProdFinEquiv
  let C := HondaFreeCover.cycDatum ℓ m n (Fin g)
  refine ⟨g * (n + 1), n + 1, m, HondaFreeCover.transport C Φ,
    HondaFreeCover.coverMap M m d ∘ₗ Φ.toLinearMap, ?_, ?_, ?_, hm0, ?_, ?_⟩
  · exact (HondaFreeCover.coverMap_surjective M m d hm0 hd).comp Φ.surjective
  · refine LinearMap.ext fun y => ?_
    change HondaFreeCover.coverMap M m d (Φ (Φ.symm (C.F (Φ y)))) =
      M.F (HondaFreeCover.coverMap M m d (Φ y))
    rw [LinearEquiv.apply_symm_apply]
    exact LinearMap.congr_fun (HondaFreeCover.coverMap_F M m hn d hFd hVd) (Φ y)
  · refine LinearMap.ext fun y => ?_
    change HondaFreeCover.coverMap M m d (Φ (Φ.symm (C.V (Φ y)))) =
      M.V (HondaFreeCover.coverMap M m d (Φ y))
    rw [LinearEquiv.apply_symm_apply]
    exact LinearMap.congr_fun (HondaFreeCover.coverMap_V M m hn d hFd hVd) (Φ y)
  · change (Φ.symm.toLinearMap ∘ₗ C.F ∘ₗ Φ.toLinearMap) ^ (n + 1) = _
    rw [HondaFreeCover.conj_pow]
    change Φ.symm.toLinearMap ∘ₗ (HondaFreeCover.cycF ℓ m n (Fin g) ^ (n + 1)) ∘ₗ Φ.toLinearMap = _
    rw [HondaFreeCover.cycF_pow_eq ℓ m n (Fin g) hmn, HondaFreeCover.conj_smul_id]
    congr 2
    omega
  · change (Φ.symm.toLinearMap ∘ₗ C.V ∘ₗ Φ.toLinearMap) ^ (n + 1) = _
    rw [HondaFreeCover.conj_pow]
    change Φ.symm.toLinearMap ∘ₗ (HondaFreeCover.cycV ℓ m n (Fin g) ^ (n + 1)) ∘ₗ Φ.toLinearMap = _
    rw [HondaFreeCover.cycV_pow_eq ℓ m n (Fin g) hmn, HondaFreeCover.conj_smul_id]
