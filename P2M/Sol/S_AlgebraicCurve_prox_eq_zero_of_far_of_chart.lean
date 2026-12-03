import Definitions.Def_AlgebraicCurve_ChordalProximity
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Tactic.Monotonicity.Lemmas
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
namespace P2MW.S_AlgebraicCurve_prox_eq_zero_of_far_of_chart

set_option Elab.async false
set_option autoImplicit false

open AlgebraicCurve

namespace SupplyLoc

variable {L : Type*} [Field L]

private lemma le_iSup_fin {ι : Type*} [Finite ι] (f : ι → ℝ) (i : ι) : f i ≤ ⨆ k, f k :=
  le_ciSup (Set.finite_range f).bddAbove i

private lemma add_eq_of_lt (ν : AbsoluteValue L ℝ) (hna : IsNonarchimedean ⇑ν) {z w : L}
    (h : ν z < ν w) : ν (z + w) = ν w := by
  refine le_antisymm ((hna z w).trans (max_le h.le le_rfl)) ?_
  have key := hna (z + w) (-z)
  rw [show z + w + -z = w from by ring, ν.map_neg] at key
  rcases max_cases (ν (z + w)) (ν z) with ⟨he, _⟩ | ⟨he, _⟩
  · rw [he] at key; exact key
  · rw [he] at key; exact absurd (lt_of_le_of_lt key h) (lt_irrefl _)

private lemma sub_le_max (ν : AbsoluteValue L ℝ) (hna : IsNonarchimedean ⇑ν) (a b : L) :
    ν (a - b) ≤ max (ν a) (ν b) := by
  have h := hna a (-b)
  rwa [← sub_eq_add_neg, ν.map_neg] at h

private theorem iSup_eq_one_of_chart (ν : AbsoluteValue L ℝ) {r : ℕ} (x : Fin r → L) (j : Fin r)
    (hxj : x j = 1) (hx : ∀ i, ν (x i) ≤ 1) : (⨆ i, ν (x i)) = 1 := by
  haveI : Nonempty (Fin r) := ⟨j⟩
  refine le_antisymm (ciSup_le hx) ?_
  have h : ν (x j) ≤ ⨆ i, ν (x i) := le_iSup_fin (fun i => ν (x i)) j
  rwa [hxj, ν.map_one] at h

end SupplyLoc

theorem solution {L : Type*} [Field L]
    (ν : AbsoluteValue L ℝ) (hna : IsNonarchimedean ⇑ν) {r : ℕ}
    (x y : Fin r → L) (j b : Fin r) (hxj : x j = 1) (hyb : y b = 1)
    (hx : ∀ i, ν (x i) ≤ 1) (hyj : ν (y j) < 1) :
    prox ν x y = 0 := by
  haveI : Nonempty (Fin r) := ⟨j⟩
  have hX : (⨆ i, ν (x i)) = 1 := SupplyLoc.iSup_eq_one_of_chart ν x j hxj hx
  have hjb : ν (x j * y b - x b * y j) = 1 := by
    have hid : x j * y b - x b * y j = -(x b * y j) + 1 := by rw [hxj, hyb]; ring
    have hlt : ν (-(x b * y j)) < ν (1 : L) := by
      rw [ν.map_neg, ν.map_mul, ν.map_one]
      calc ν (x b) * ν (y j) ≤ 1 * ν (y j) := mul_le_mul_of_nonneg_right (hx b) (ν.nonneg _)
        _ = ν (y j) := one_mul _
        _ < 1 := hyj
    rw [hid, SupplyLoc.add_eq_of_lt ν hna hlt, ν.map_one]
  have hM : (⨆ p : Fin r × Fin r, ν (x p.1 * y p.2 - x p.2 * y p.1)) = ⨆ i, ν (y i) := by
    refine le_antisymm (ciSup_le fun p => ?_) (ciSup_le fun i => ?_)
    · refine (SupplyLoc.sub_le_max ν hna _ _).trans (max_le ?_ ?_)
      · rw [ν.map_mul]
        calc ν (x p.1) * ν (y p.2) ≤ 1 * ν (y p.2) := mul_le_mul_of_nonneg_right (hx p.1) (ν.nonneg _)
          _ = ν (y p.2) := one_mul _
          _ ≤ ⨆ i, ν (y i) := SupplyLoc.le_iSup_fin (fun i => ν (y i)) p.2
      · rw [ν.map_mul]
        calc ν (x p.2) * ν (y p.1) ≤ 1 * ν (y p.1) := mul_le_mul_of_nonneg_right (hx p.2) (ν.nonneg _)
          _ = ν (y p.1) := one_mul _
          _ ≤ ⨆ i, ν (y i) := SupplyLoc.le_iSup_fin (fun i => ν (y i)) p.1
    · by_cases hcmp : ν (x i * y j) < ν (y i)
      · have hid : x j * y i - x i * y j = -(x i * y j) + y i := by rw [hxj]; ring
        have hlt : ν (-(x i * y j)) < ν (y i) := by rwa [ν.map_neg]
        have hcarry : ν (x j * y i - x i * y j) = ν (y i) := by
          rw [hid, SupplyLoc.add_eq_of_lt ν hna hlt]
        calc ν (y i) = ν (x j * y i - x i * y j) := hcarry.symm
          _ ≤ ⨆ p : Fin r × Fin r, ν (x p.1 * y p.2 - x p.2 * y p.1) :=
              SupplyLoc.le_iSup_fin (fun p : Fin r × Fin r => ν (x p.1 * y p.2 - x p.2 * y p.1)) (j, i)
      · have h1 : ν (y i) ≤ 1 := by
          refine (not_lt.mp hcmp).trans ?_
          rw [ν.map_mul]
          calc ν (x i) * ν (y j) ≤ 1 * ν (y j) := mul_le_mul_of_nonneg_right (hx i) (ν.nonneg _)
            _ = ν (y j) := one_mul _
            _ ≤ 1 := hyj.le
        calc ν (y i) ≤ 1 := h1
          _ = ν (x j * y b - x b * y j) := hjb.symm
          _ ≤ ⨆ p : Fin r × Fin r, ν (x p.1 * y p.2 - x p.2 * y p.1) :=
              SupplyLoc.le_iSup_fin (fun p : Fin r × Fin r => ν (x p.1 * y p.2 - x p.2 * y p.1)) (j, b)
  unfold prox
  rw [hX, hM, Real.log_one]
  ring
