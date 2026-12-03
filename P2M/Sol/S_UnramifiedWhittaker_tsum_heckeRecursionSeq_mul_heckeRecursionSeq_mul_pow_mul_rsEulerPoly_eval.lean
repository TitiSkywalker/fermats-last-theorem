import Mathlib.Analysis.Complex.Basic
import Definitions.Def_UnramifiedWhittaker_HeckeRecursion
import Definitions.Def_LanglandsTunnell_RankinSelbergEuler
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
namespace P2MW.S_UnramifiedWhittaker_tsum_heckeRecursionSeq_mul_heckeRecursionSeq_mul_pow_mul_rsEulerPoly_eval

set_option autoImplicit false

open Polynomial UnramifiedWhittaker

namespace RS9

section Algebra

variable {R : Type*} [CommRing R]

theorem mul_mul_recursion_of_recursion (s p s' p' : R) (h h' : ℕ → R)
    (hh : ∀ m, h (m + 2) = s * h (m + 1) - p * h m)
    (hh' : ∀ m, h' (m + 2) = s' * h' (m + 1) - p' * h' m) (m : ℕ) :
    h (m + 4) * h' (m + 4) =
      s * s' * (h (m + 3) * h' (m + 3))
        - (s ^ 2 * p' + s' ^ 2 * p - 2 * p * p') * (h (m + 2) * h' (m + 2))
        + s * s' * p * p' * (h (m + 1) * h' (m + 1))
        - p ^ 2 * p' ^ 2 * (h m * h' m) := by
  have e2 : h (m + 2) = s * h (m + 1) - p * h m := hh m
  have e3 : h (m + 3) = s * h (m + 2) - p * h (m + 1) := hh (m + 1)
  have e4 : h (m + 4) = s * h (m + 3) - p * h (m + 2) := hh (m + 2)
  have f2 : h' (m + 2) = s' * h' (m + 1) - p' * h' m := hh' m
  have f3 : h' (m + 3) = s' * h' (m + 2) - p' * h' (m + 1) := hh' (m + 1)
  have f4 : h' (m + 4) = s' * h' (m + 3) - p' * h' (m + 2) := hh' (m + 2)
  rw [e4, f4, e3, f3, e2, f2]
  ring

theorem eval_rsEulerPoly_zero (s p s' p' x : R) :
    (LanglandsTunnell.RankinSelberg.rsEulerPoly s p s' p' 0).eval x =
      1 - s * s' * x + (s ^ 2 * p' + p * s' ^ 2 - 2 * p * p') * x ^ 2
        - s * p * s' * p' * x ^ 3 + p ^ 2 * p' ^ 2 * x ^ 4 := by
  simp only [LanglandsTunnell.RankinSelberg.rsEulerPoly, eval_add, eval_mul, eval_C, eval_X, eval_pow]
  ring

end Algebra

section Analytic

theorem tsum_mul_mul_pow_mul_eval_rsEulerPoly (s p s' p' : ℂ) (h h' : ℕ → ℂ)
    (h0 : h 0 = 1) (h1 : h 1 = s) (h0' : h' 0 = 1) (h1' : h' 1 = s')
    (hh : ∀ m, h (m + 2) = s * h (m + 1) - p * h m)
    (hh' : ∀ m, h' (m + 2) = s' * h' (m + 1) - p' * h' m)
    (x : ℂ) (hsum : Summable fun m : ℕ => h m * h' m * x ^ m) :
    (∑' m : ℕ, h m * h' m * x ^ m) *
        (LanglandsTunnell.RankinSelberg.rsEulerPoly s p s' p' 0).eval x =
      1 - p * p' * x ^ 2 := by
  set c : ℕ → ℂ := fun m => h m * h' m * x ^ m with hc

  have tail : ∀ k : ℕ, ∑' m, c (m + k) = (∑' m, c m) - ∑ i ∈ Finset.range k, c i := by
    intro k
    have := hsum.sum_add_tsum_nat_add k
    linear_combination this
  have hs : ∀ k : ℕ, Summable fun m => c (m + k) := fun k => (summable_nat_add_iff k).mpr hsum

  have hrec : ∀ m, c (m + 4) = s * s' * x * c (m + 3) - (s ^ 2 * p' + s' ^ 2 * p - 2 * p * p') * x ^ 2 * c (m + 2)
      + s * s' * p * p' * x ^ 3 * c (m + 1) - p ^ 2 * p' ^ 2 * x ^ 4 * c m := by
    intro m
    have key := mul_mul_recursion_of_recursion s p s' p' h h' hh hh' m
    simp only [hc]
    rw [key]
    ring
  have T4 : ∑' m, c (m + 4) =
      s * s' * x * ∑' m, c (m + 3) - (s ^ 2 * p' + s' ^ 2 * p - 2 * p * p') * x ^ 2 * ∑' m, c (m + 2)
        + s * s' * p * p' * x ^ 3 * ∑' m, c (m + 1) - p ^ 2 * p' ^ 2 * x ^ 4 * ∑' m, c m := by
    rw [show (fun m => c (m + 4)) = fun m =>
        s * s' * x * c (m + 3) - (s ^ 2 * p' + s' ^ 2 * p - 2 * p * p') * x ^ 2 * c (m + 2)
          + s * s' * p * p' * x ^ 3 * c (m + 1) - p ^ 2 * p' ^ 2 * x ^ 4 * c m from funext hrec]
    rw [((((hs 3).mul_left _).sub ((hs 2).mul_left _)).add ((hs 1).mul_left _)).tsum_sub
        (hsum.mul_left _)]
    rw [(((hs 3).mul_left _).sub ((hs 2).mul_left _)).tsum_add ((hs 1).mul_left _)]
    rw [((hs 3).mul_left _).tsum_sub ((hs 2).mul_left _)]
    rw [tsum_mul_left, tsum_mul_left, tsum_mul_left, tsum_mul_left]
  rw [tail 4, tail 3, tail 2, tail 1] at T4
  have h2 : h 2 = s * s - p := by rw [hh 0, h1, h0]; ring
  have h3 : h 3 = s * (s * s - p) - p * s := by rw [hh 1, h2, h1]
  have h2' : h' 2 = s' * s' - p' := by rw [hh' 0, h1', h0']; ring
  have h3' : h' 3 = s' * (s' * s' - p') - p' * s' := by rw [hh' 1, h2', h1']
  simp only [Finset.sum_range_succ, Finset.sum_range_zero, hc, h0, h1, h2, h3, h0', h1', h2', h3',
    zero_add, pow_zero, pow_one] at T4
  rw [eval_rsEulerPoly_zero]
  linear_combination T4

theorem pow_mul_heckeRecursionSeq_rec (N lam om : ℂ) (hN : N ≠ 0) :
    (N ^ 0 * heckeRecursionSeq N lam om 0 = 1) ∧ (N ^ 1 * heckeRecursionSeq N lam om 1 = lam) ∧
      ∀ m, N ^ (m + 2) * heckeRecursionSeq N lam om (m + 2) =
        lam * (N ^ (m + 1) * heckeRecursionSeq N lam om (m + 1))
          - N * om * (N ^ m * heckeRecursionSeq N lam om m) := by
  refine ⟨by simp [heckeRecursionSeq], by rw [heckeRecursionSeq, pow_one]; field_simp, fun m => ?_⟩
  rw [heckeRecursionSeq]
  field_simp
  ring

theorem tsum_heckeRecursionSeq_mul_heckeRecursionSeq_mul_pow_mul_eval_rsEulerPoly
    (N lam om lam' om' : ℂ) (hN : N ≠ 0) (y : ℂ)
    (hsum : Summable fun m : ℕ => heckeRecursionSeq N lam om m * heckeRecursionSeq N lam' om' m * y ^ m) :
    (∑' m : ℕ, heckeRecursionSeq N lam om m * heckeRecursionSeq N lam' om' m * y ^ m) *
        (LanglandsTunnell.RankinSelberg.rsEulerPoly lam (N * om) lam' (N * om') 0).eval (y / N ^ 2) =
      1 - om * om' * (y / N) ^ 2 := by
  obtain ⟨a0, a1, ha⟩ := pow_mul_heckeRecursionSeq_rec N lam om hN
  obtain ⟨b0, b1, hb⟩ := pow_mul_heckeRecursionSeq_rec N lam' om' hN
  have hfun : (fun m : ℕ => heckeRecursionSeq N lam om m * heckeRecursionSeq N lam' om' m * y ^ m) =
      fun m : ℕ => (N ^ m * heckeRecursionSeq N lam om m) * (N ^ m * heckeRecursionSeq N lam' om' m) *
        (y / N ^ 2) ^ m := by
    funext m
    rw [div_pow, ← pow_mul, mul_comm 2 m, pow_mul]
    field_simp
  rw [hfun] at hsum ⊢
  rw [tsum_mul_mul_pow_mul_eval_rsEulerPoly lam (N * om) lam' (N * om') _ _ a0 a1 b0 b1 ha hb _ hsum]
  field_simp

end Analytic

end RS9

theorem solution
    (N lam om lam' om' : ℂ) (hN : N ≠ 0) (y : ℂ)
    (hsum : Summable fun m : ℕ =>
      heckeRecursionSeq N lam om m * heckeRecursionSeq N lam' om' m * y ^ m) :
    (∑' m : ℕ, heckeRecursionSeq N lam om m * heckeRecursionSeq N lam' om' m * y ^ m) *
        (LanglandsTunnell.RankinSelberg.rsEulerPoly lam (N * om) lam' (N * om') 0).eval (y / N ^ 2) =
      1 - om * om' * (y / N) ^ 2 :=
  RS9.tsum_heckeRecursionSeq_mul_heckeRecursionSeq_mul_pow_mul_eval_rsEulerPoly N lam om lam' om' hN y hsum
