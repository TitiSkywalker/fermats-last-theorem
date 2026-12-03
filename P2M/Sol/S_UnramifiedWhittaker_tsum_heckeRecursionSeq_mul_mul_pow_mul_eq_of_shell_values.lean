import Mathlib.Analysis.Complex.Basic
import Definitions.Def_UnramifiedWhittaker_HeckeRecursion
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
namespace P2MW.S_UnramifiedWhittaker_tsum_heckeRecursionSeq_mul_mul_pow_mul_eq_of_shell_values

set_option autoImplicit false

open UnramifiedWhittaker

namespace Ws47
namespace ResidueId

open Finset

theorem heckeRecursionSeq_zero (N lam om : ℂ) : heckeRecursionSeq N lam om 0 = 1 := by
  simp [heckeRecursionSeq]

theorem heckeRecursionSeq_one (N lam om : ℂ) : heckeRecursionSeq N lam om 1 = lam / N := by
  simp [heckeRecursionSeq]

theorem heckeRecursionSeq_add_two (N lam om : ℂ) (m : ℕ) :
    heckeRecursionSeq N lam om (m + 2) =
      (lam * heckeRecursionSeq N lam om (m + 1) - om * heckeRecursionSeq N lam om m) / N := by
  rw [heckeRecursionSeq]

theorem heckePoly_mul_sum_range_succ (N lam om T : ℂ) (M : ℕ) :
    (1 - lam / N * T + om / N * T ^ 2) *
        ∑ m ∈ range (M + 1), heckeRecursionSeq N lam om m * T ^ m =
      1 - heckeRecursionSeq N lam om (M + 1) * T ^ (M + 1) +
        om / N * heckeRecursionSeq N lam om M * T ^ (M + 2) := by
  induction M with
  | zero =>
    rw [zero_add, sum_range_one, heckeRecursionSeq_zero, heckeRecursionSeq_one, pow_zero, mul_one]
    ring
  | succ M ih =>
    rw [sum_range_succ, mul_add, ih, show M + 1 + 1 = M + 2 from rfl, heckeRecursionSeq_add_two N lam om M]
    ring

theorem tsum_mul_pow_mul_heckePoly (N lam om T : ℂ)
    (hsum : Summable fun m : ℕ => heckeRecursionSeq N lam om m * T ^ m) :
    (∑' m : ℕ, heckeRecursionSeq N lam om m * T ^ m) * (1 - lam / N * T + om / N * T ^ 2) = 1 := by
  set c : ℕ → ℂ := fun m => heckeRecursionSeq N lam om m * T ^ m with hc
  have tail : ∀ k : ℕ, ∑' m, c (m + k) = (∑' m, c m) - ∑ i ∈ Finset.range k, c i := by
    intro k
    have := hsum.sum_add_tsum_nat_add k
    linear_combination this
  have hs : ∀ k : ℕ, Summable fun m => c (m + k) := fun k => (summable_nat_add_iff k).mpr hsum
  have hrec : ∀ m, c (m + 2) = lam / N * T * c (m + 1) - om / N * T ^ 2 * c m := by
    intro m
    simp only [hc]
    rw [heckeRecursionSeq_add_two]
    ring
  have T2 : ∑' m, c (m + 2) = lam / N * T * ∑' m, c (m + 1) - om / N * T ^ 2 * ∑' m, c m := by
    rw [show (fun m => c (m + 2)) = fun m => lam / N * T * c (m + 1) - om / N * T ^ 2 * c m from funext hrec]
    rw [((hs 1).mul_left _).tsum_sub (hsum.mul_left _), tsum_mul_left, tsum_mul_left]
  rw [tail 2, tail 1] at T2
  have h0 : c 0 = 1 := by simp [hc, heckeRecursionSeq]
  have h1 : c 1 = lam / N * T := by simp [hc, heckeRecursionSeq]
  simp only [Finset.sum_range_succ, Finset.sum_range_zero, h0, h1, zero_add] at T2
  linear_combination T2

end Ws47.ResidueId

theorem solution
    (N lam om y c w : ℂ) (k : ℕ) (I : ℕ → ℂ)
    (hI0 : ∀ m, m < k → I m = 0) (hIk : I k = c * w) (hI1 : ∀ m, k < m → I m = w)
    (hy : Summable fun m : ℕ => heckeRecursionSeq N lam om m * y ^ m) :
    (∑' m : ℕ, heckeRecursionSeq N lam om m * I m * y ^ m) * (1 - lam / N * y + om / N * y ^ 2) =
      w * (c * heckeRecursionSeq N lam om k * y ^ k +
        (heckeRecursionSeq N lam om (k + 1) - c * (lam / N) * heckeRecursionSeq N lam om k) *
          y ^ (k + 1) +
        (c - 1) * (om / N) * heckeRecursionSeq N lam om k * y ^ (k + 2)) := by

  have hshift : (fun m : ℕ => heckeRecursionSeq N lam om (m + (k + 1)) * I (m + (k + 1)) * y ^ (m + (k + 1))) =
      fun m : ℕ => w * (heckeRecursionSeq N lam om (m + (k + 1)) * y ^ (m + (k + 1))) := by
    funext m
    rw [hI1 (m + (k + 1)) (by omega)]
    ring
  have hfs : Summable fun m : ℕ => heckeRecursionSeq N lam om m * I m * y ^ m := by
    rw [← summable_nat_add_iff (k + 1)]
    change Summable (fun m : ℕ => heckeRecursionSeq N lam om (m + (k + 1)) * I (m + (k + 1)) * y ^ (m + (k + 1)))
    rw [hshift]
    exact ((summable_nat_add_iff (k + 1)).mpr hy).mul_left w

  have splitf := hfs.sum_add_tsum_nat_add (k + 1)
  have splitu := hy.sum_add_tsum_nat_add (k + 1)
  have tailf : ∑' m : ℕ, heckeRecursionSeq N lam om (m + (k + 1)) * I (m + (k + 1)) * y ^ (m + (k + 1)) =
      w * ∑' m : ℕ, heckeRecursionSeq N lam om (m + (k + 1)) * y ^ (m + (k + 1)) := by
    change (∑' m : ℕ, (fun m : ℕ => heckeRecursionSeq N lam om (m + (k + 1)) * I (m + (k + 1)) * y ^ (m + (k + 1))) m) = _
    rw [hshift, tsum_mul_left]
  have headf : ∑ m ∈ Finset.range (k + 1), heckeRecursionSeq N lam om m * I m * y ^ m = c * w * heckeRecursionSeq N lam om k * y ^ k := by
    rw [Finset.sum_range_succ, Finset.sum_eq_zero (fun m hm => ?_), zero_add, hIk]
    · ring
    · rw [hI0 m (Finset.mem_range.mp hm), mul_zero, zero_mul]
  rw [headf, tailf] at splitf

  have ef : ∑' m : ℕ, heckeRecursionSeq N lam om m * I m * y ^ m =
      c * w * heckeRecursionSeq N lam om k * y ^ k +
        w * ((∑' m : ℕ, heckeRecursionSeq N lam om m * y ^ m) - ∑ m ∈ Finset.range (k + 1), heckeRecursionSeq N lam om m * y ^ m) := by
    linear_combination (-1 : ℂ) * splitf + w * splitu

  have key := Ws47.ResidueId.tsum_mul_pow_mul_heckePoly N lam om y hy
  have rowA := Ws47.ResidueId.heckePoly_mul_sum_range_succ N lam om y k
  rw [ef]
  linear_combination w * key - w * rowA
