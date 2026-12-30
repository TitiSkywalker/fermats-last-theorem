module
import Mathlib.Algebra.Order.Algebra
import Mathlib.Analysis.Normed.Group.Completion
import Mathlib.Tactic.Positivity.Finset
import Mathlib.Analysis.SpecialFunctions.Pow.Deriv
public import Definitions.Def_EisensteinGeneral_LocalCorrection
import Lean.Compiler.LCNF.Main
import Lean.Elab.AssertExists
import Lean.Elab.BinderPredicates
import Lean.Elab.BuiltinCommand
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
import Lean.Elab.BuiltinTerm
import Lean.Elab.CheckTactic
import Lean.Elab.Command.WithWeakNamespace
import Lean.Elab.ConfigEval.Builtins
import Lean.Elab.Declaration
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
import Lean.Elab.Tactic.Calc
import Lean.Elab.Tactic.Cbv
import Lean.Elab.Tactic.CbvSimproc
import Lean.Elab.Tactic.Classical
import Lean.Elab.Tactic.Congr
import Lean.Elab.Tactic.Conv.Cbv
import Lean.Elab.Tactic.Conv.Change
import Lean.Elab.Tactic.Conv.Congr
import Lean.Elab.Tactic.Conv.Delta
import Lean.Elab.Tactic.Conv.Lets
import Lean.Elab.Tactic.Conv.Pattern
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
import Lean.Elab.Tactic.Ext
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
import Lean.Elab.Tactic.Omega.Frontend
import Lean.Elab.Tactic.RCases
import Lean.Elab.Tactic.Repeat
import Lean.Elab.Tactic.Rewrites
import Lean.Elab.Tactic.Rfl
import Lean.Elab.Tactic.Show
import Lean.Elab.Tactic.ShowTerm
import Lean.Elab.Tactic.SimpArith
import Lean.Elab.Tactic.Simpa
import Lean.Elab.Tactic.Simproc
import Lean.Elab.Tactic.SolveByElim
import Lean.Elab.Tactic.Symm
import Lean.Elab.Time
import Lean.Compiler.LCNF.CompilerM
import Lean.Elab.BuiltinDo.Basic
import Lean.Elab.BuiltinDo.Forward
import Lean.Elab.Calc
import Lean.Elab.MutualDef
import Lean.Elab.MutualInductive
import Lean.Elab.Notation
import Lean.Elab.StructInstHint
import Lean.Elab.Tactic.BVDecide.BVCheck
import Lean.Elab.Tactic.Change
import Lean.Elab.Tactic.Conv.Simp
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
import Lean.Elab.Tactic.Induction
import Lean.Elab.Tactic.Lets
import Lean.Elab.Tactic.Omega.Core
import Lean.Elab.Tactic.Unfold
import Lean.Linter.MissingDocs
import Lean.Meta.CheckTactic
import Lean.Meta.Tactic
import Lean.Meta.Tactic.Cbv.CbvSimproc
import Lean.Server.CodeActions.Attr
import Std.Time.DateTime.Timestamp
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_EisensteinGeneral_LocalCorrection_norm_corrOff_le_of_le_re

set_option autoImplicit false

open EisensteinGeneral.LocalCorrection

namespace S3aAux

theorem norm_cpow_neg_two_mul_le {N : ℕ} (hN : 1 ≤ N) {σ₁ : ℝ} {s : ℂ} (hs : σ₁ ≤ s.re) :
    ‖((N : ℕ) : ℂ) ^ (-(2 * s))‖ ≤ (N : ℝ) ^ (2 * max 0 (-σ₁)) := by
  rw [Complex.norm_natCast_cpow_of_pos hN]
  refine Real.rpow_le_rpow_of_exponent_le (by exact_mod_cast hN) ?_
  have h' := le_max_right 0 (-σ₁)
  simp only [Complex.neg_re, Complex.mul_re, Complex.re_ofNat, Complex.im_ofNat, sub_zero]
  linarith

theorem geomSum_norm_le {χϖ : ℂ} (hχ : ‖χϖ‖ = 1) {N : ℕ} (hN : 1 ≤ N) (M : ℕ) {σ₁ : ℝ} {s : ℂ}
    (hs : σ₁ ≤ s.re) : ‖geomSum χϖ N M s‖ ≤ ((M : ℝ) + 1) * ((N : ℝ) ^ (2 * max 0 (-σ₁))) ^ M := by
  have hb1 : (1 : ℝ) ≤ (N : ℝ) ^ (2 * max 0 (-σ₁)) :=
    Real.one_le_rpow (by exact_mod_cast hN) (by positivity)
  have hterm : ∀ k ∈ Finset.range (M + 1),
      ‖(χϖ * ((N : ℕ) : ℂ) ^ (-(2 * s))) ^ k‖ ≤ ((N : ℝ) ^ (2 * max 0 (-σ₁))) ^ M := by
    intro k hk
    rw [norm_pow, norm_mul, hχ, one_mul]
    calc ‖((N : ℕ) : ℂ) ^ (-(2 * s))‖ ^ k ≤ ((N : ℝ) ^ (2 * max 0 (-σ₁))) ^ k :=
          pow_le_pow_left₀ (norm_nonneg _) (norm_cpow_neg_two_mul_le hN hs) k
      _ ≤ ((N : ℝ) ^ (2 * max 0 (-σ₁))) ^ M :=
          pow_le_pow_right₀ hb1 (Nat.lt_succ_iff.mp (Finset.mem_range.mp hk))
  unfold geomSum
  refine (norm_sum_le _ _).trans ?_
  refine (Finset.sum_le_card_nsmul _ _ _ hterm).trans ?_
  rw [Finset.card_range, nsmul_eq_mul, Nat.cast_succ]

theorem succ_le_two_pow (M : ℕ) : M + 1 ≤ 2 ^ M := by
  induction M with
  | zero => simp
  | succ n ih => rw [pow_succ]; omega

end S3aAux

open S3aAux in
theorem solution
    {χϖ : ℂ} (hχ : ‖χϖ‖ = 1) {N : ℕ} (hN : 2 ≤ N) (e : ℤ) {σ₁ : ℝ} (k' : ℕ)
    (hk' : 2 * max 0 (-σ₁) ≤ k') {s : ℂ} (hs : σ₁ ≤ s.re) :
    ‖corrOff χϖ N e s‖ ≤ ((N : ℝ) ^ (-e).toNat) ^ (k' + 1) := by
  have hN1 : 1 ≤ N := le_trans (by norm_num) hN
  have hN1' : (1 : ℝ) ≤ N := by exact_mod_cast hN1
  have hR : (0 : ℝ) ≤ max 0 (-σ₁) := le_max_left _ _
  unfold corrOff
  split_ifs with he
  · calc ‖geomSum χϖ N (-e).toNat s‖ ≤ (((-e).toNat : ℝ) + 1) * ((N : ℝ) ^ (2 * max 0 (-σ₁))) ^ (-e).toNat :=
          geomSum_norm_le hχ hN1 (-e).toNat hs
      _ ≤ (N : ℝ) ^ (-e).toNat * ((N : ℝ) ^ k') ^ (-e).toNat := by
          refine mul_le_mul ?_ ?_ (by positivity) (by positivity)
          · calc (((-e).toNat : ℝ) + 1) = (((-e).toNat + 1 : ℕ) : ℝ) := by push_cast; ring
              _ ≤ ((2 ^ (-e).toNat : ℕ) : ℝ) := by exact_mod_cast succ_le_two_pow (-e).toNat
              _ = (2 : ℝ) ^ (-e).toNat := by push_cast; ring
              _ ≤ (N : ℝ) ^ (-e).toNat := pow_le_pow_left₀ (by norm_num) (by exact_mod_cast hN) _
          · refine pow_le_pow_left₀ (by positivity) ?_ _
            calc (N : ℝ) ^ (2 * max 0 (-σ₁)) ≤ (N : ℝ) ^ ((k' : ℕ) : ℝ) := Real.rpow_le_rpow_of_exponent_le hN1' hk'
              _ = (N : ℝ) ^ k' := Real.rpow_natCast _ _
      _ = ((N : ℝ) ^ (-e).toNat) ^ (k' + 1) := by ring
  · rw [norm_zero]; positivity
