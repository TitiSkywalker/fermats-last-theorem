import Mathlib
import Definitions.Def_LocalLanglands_HeckeCosetSystem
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
namespace P2MW.S_HeckeIntegralSeam_exists_isHeckeCosetSystem_and_isHeckeCosetSystem_mul_inv_of_conj_eq

set_option autoImplicit false

namespace R1LtCommonTransversal

open HeckeIntegralSeam

variable {G : Type*} [Group G] {U : Subgroup G} {g w z : G}

theorem mul_inv_mem_doubleCoset (hw : w ∈ U) (hz : z ∈ Subgroup.center G)
    (hconj : w * g * w⁻¹ = z * g⁻¹) {x : G} (hx : x ∈ HeckePair.doubleCoset U g) :
    z * x⁻¹ ∈ HeckePair.doubleCoset U g := by
  have hzc : ∀ y : G, y * z = z * y := fun y => Subgroup.mem_center_iff.mp hz y
  obtain ⟨a, ha, b, hb, rfl⟩ := HeckePair.mem_doubleCoset_iff.mp hx
  refine HeckePair.mem_doubleCoset_iff.mpr ⟨b⁻¹ * w, U.mul_mem (U.inv_mem hb) hw,
    w⁻¹ * a⁻¹, U.mul_mem (U.inv_mem hw) (U.inv_mem ha), ?_⟩
  calc b⁻¹ * w * g * (w⁻¹ * a⁻¹) = b⁻¹ * (w * g * w⁻¹) * a⁻¹ := by simp only [mul_assoc]
    _ = b⁻¹ * (z * g⁻¹) * a⁻¹ := by rw [hconj]
    _ = (b⁻¹ * z) * g⁻¹ * a⁻¹ := by simp only [mul_assoc]
    _ = (z * b⁻¹) * g⁻¹ * a⁻¹ := by rw [hzc]
    _ = z * (a * g * b)⁻¹ := by simp only [mul_inv_rev, mul_assoc]

theorem exists_eq_mul_mul_of_mem_doubleCoset {r t : G}
    (hr : r ∈ HeckePair.doubleCoset U g) (ht : t ∈ HeckePair.doubleCoset U g) :
    ∃ u₁ ∈ U, ∃ u₂ ∈ U, u₁ * t * u₂ = r := by
  obtain ⟨a, ha, b, hb, rfl⟩ := HeckePair.mem_doubleCoset_iff.mp hr
  obtain ⟨c, hc, d, hd, rfl⟩ := HeckePair.mem_doubleCoset_iff.mp ht
  refine ⟨a * c⁻¹, U.mul_mem ha (U.inv_mem hc), d⁻¹ * b, U.mul_mem (U.inv_mem hd) hb, ?_⟩
  calc a * c⁻¹ * (c * g * d) * (d⁻¹ * b) = a * (c⁻¹ * c) * g * (d * d⁻¹) * b := by
        simp only [mul_assoc]
    _ = a * g * b := by rw [inv_mul_cancel, mul_inv_cancel, mul_one, mul_one]

variable {ι : Type*} {reps : ι → G}

theorem exists_isHeckeCosetSystem_and_isHeckeCosetSystem_mul_inv
    (hsys : IsHeckeCosetSystem U g reps) (hw : w ∈ U) (hz : z ∈ Subgroup.center G)
    (hconj : w * g * w⁻¹ = z * g⁻¹) :
    ∃ ε : ι → G, IsHeckeCosetSystem U g ε ∧
      (∀ i, (QuotientGroup.mk (ε i) : G ⧸ U) = QuotientGroup.mk (reps i)) ∧
      IsHeckeCosetSystem U g (fun i => z * (ε i)⁻¹) := by
  have hzc : ∀ y : G, y * z = z * y := fun y => Subgroup.mem_center_iff.mp hz y
  have hzc' : ∀ y : G, y * z⁻¹ = z⁻¹ * y := fun y =>
    Subgroup.mem_center_iff.mp (Subgroup.inv_mem _ hz) y

  obtain ⟨t, ht⟩ : ∃ t : ι → G, ∀ i, t i = z * (reps i)⁻¹ := ⟨_, fun _ => rfl⟩
  have ht_mem : ∀ i, t i ∈ HeckePair.doubleCoset U g := fun i => by
    rw [ht]; exact mul_inv_mem_doubleCoset hw hz hconj (hsys.mem_doubleCoset i)

  have ht_inj : ∀ i j, t i * (t j)⁻¹ ∈ U → i = j := by
    intro i j hij
    apply hsys.mk_injective
    rw [QuotientGroup.eq]
    have : t i * (t j)⁻¹ = (reps i)⁻¹ * reps j := by
      rw [ht, ht]
      calc z * (reps i)⁻¹ * (z * (reps j)⁻¹)⁻¹ = z * (reps i)⁻¹ * (reps j * z⁻¹) := by
            rw [mul_inv_rev, inv_inv]
        _ = z * (reps i)⁻¹ * (z⁻¹ * reps j) := by rw [hzc']
        _ = z * ((reps i)⁻¹ * z⁻¹) * reps j := by simp only [mul_assoc]
        _ = (z * z⁻¹) * ((reps i)⁻¹ * reps j) := by rw [hzc']; simp only [mul_assoc]
        _ = (reps i)⁻¹ * reps j := by rw [mul_inv_cancel, one_mul]
    rwa [this] at hij

  have ht_cov : ∀ x ∈ HeckePair.doubleCoset U g, ∃ i, x * (t i)⁻¹ ∈ U := by
    intro x hx
    obtain ⟨i, hi⟩ := hsys.covers _ (mul_inv_mem_doubleCoset hw hz hconj hx)
    refine ⟨i, ?_⟩
    rw [QuotientGroup.eq] at hi

    have : x * (t i)⁻¹ = (z * x⁻¹)⁻¹ * reps i := by
      rw [ht, mul_inv_rev, inv_inv, mul_inv_rev, inv_inv, hzc', mul_assoc]
    rw [this]; exact hi

  have hcommon : ∀ i, ∃ e : G, (∃ u ∈ U, e = reps i * u) ∧ (∃ u ∈ U, e = u * t i) := by
    intro i
    obtain ⟨u₁, hu₁, u₂, hu₂, h⟩ :=
      exists_eq_mul_mul_of_mem_doubleCoset (hsys.mem_doubleCoset i) (ht_mem i)
    refine ⟨u₁ * t i, ⟨u₂⁻¹, U.inv_mem hu₂, ?_⟩, ⟨u₁, hu₁, rfl⟩⟩
    rw [← h, mul_assoc (u₁ * t i), mul_inv_cancel, mul_one]
  choose ε hεl hεr using hcommon
  have hε_left : ∀ i, (QuotientGroup.mk (ε i) : G ⧸ U) = QuotientGroup.mk (reps i) := by
    intro i
    obtain ⟨u, hu, hue⟩ := hεl i
    rw [QuotientGroup.eq, hue, mul_inv_rev, mul_assoc, inv_mul_cancel, mul_one]
    exact U.inv_mem hu
  have hε_right : ∀ i, ε i * (t i)⁻¹ ∈ U := by
    intro i
    obtain ⟨u, hu, hue⟩ := hεr i
    rw [hue, mul_assoc, mul_inv_cancel, mul_one]; exact hu
  have hε_mem : ∀ i, ε i ∈ HeckePair.doubleCoset U g := by
    intro i
    obtain ⟨u, hu, hue⟩ := hεl i
    rw [hue]; exact HeckePair.doubleCoset_mul_mem (hsys.mem_doubleCoset i) hu
  refine ⟨ε, ⟨hε_mem, fun x hx => ?_, fun i j hij => ?_⟩, hε_left, ⟨fun i => ?_, fun x hx => ?_,
    fun i j hij => ?_⟩⟩
  · obtain ⟨i, hi⟩ := hsys.covers x hx
    exact ⟨i, hi.trans (hε_left i).symm⟩
  · exact hsys.mk_injective ((hε_left i).symm.trans ((show _ = _ from hij).trans (hε_left j)))
  · exact mul_inv_mem_doubleCoset hw hz hconj (hε_mem i)
  ·
    obtain ⟨i, hi⟩ := ht_cov _ (mul_inv_mem_doubleCoset hw hz hconj hx)
    refine ⟨i, ?_⟩
    rw [QuotientGroup.eq]
    have h1 : z * x⁻¹ * (t i)⁻¹ * (ε i * (t i)⁻¹)⁻¹ ∈ U := U.mul_mem hi (U.inv_mem (hε_right i))
    have h2 : z * x⁻¹ * (t i)⁻¹ * (ε i * (t i)⁻¹)⁻¹ = x⁻¹ * (z * (ε i)⁻¹) := by
      calc z * x⁻¹ * (t i)⁻¹ * (ε i * (t i)⁻¹)⁻¹ = z * x⁻¹ * ((t i)⁻¹ * (t i)) * (ε i)⁻¹ := by
            simp only [mul_inv_rev, inv_inv, mul_assoc]
        _ = z * x⁻¹ * (ε i)⁻¹ := by rw [inv_mul_cancel, mul_one]
        _ = x⁻¹ * z * (ε i)⁻¹ := by rw [← hzc x⁻¹]
        _ = x⁻¹ * (z * (ε i)⁻¹) := mul_assoc _ _ _
    rw [h2] at h1; exact h1
  ·
    have hij' : (z * (ε i)⁻¹)⁻¹ * (z * (ε j)⁻¹) ∈ U := QuotientGroup.eq.mp hij
    have h2 : ε i * (ε j)⁻¹ ∈ U := by
      have : (z * (ε i)⁻¹)⁻¹ * (z * (ε j)⁻¹) = ε i * (ε j)⁻¹ := by
        simp only [mul_inv_rev, inv_inv, mul_assoc, inv_mul_cancel_left]
      rwa [this] at hij'
    apply ht_inj
    have h3 := U.mul_mem (U.mul_mem (U.inv_mem (hε_right i)) h2) (hε_right j)
    have h4 : (ε i * (t i)⁻¹)⁻¹ * (ε i * (ε j)⁻¹) * (ε j * (t j)⁻¹) = t i * (t j)⁻¹ := by
      simp only [mul_inv_rev, inv_inv, mul_assoc, inv_mul_cancel_left]
    rwa [h4] at h3

end R1LtCommonTransversal

open R1LtCommonTransversal HeckeIntegralSeam in
theorem solution
    {G : Type*} [Group G] {U : Subgroup G} {g w z : G} {ι : Type*} {reps : ι → G}
    (hsys : HeckeIntegralSeam.IsHeckeCosetSystem U g reps) (hw : w ∈ U)
    (hz : z ∈ Subgroup.center G) (hconj : w * g * w⁻¹ = z * g⁻¹) :
    ∃ ε : ι → G, HeckeIntegralSeam.IsHeckeCosetSystem U g ε ∧
      (∀ i, (QuotientGroup.mk (ε i) : G ⧸ U) = QuotientGroup.mk (reps i)) ∧
      HeckeIntegralSeam.IsHeckeCosetSystem U g (fun i => z * (ε i)⁻¹) :=
  exists_isHeckeCosetSystem_and_isHeckeCosetSystem_mul_inv hsys hw hz hconj
