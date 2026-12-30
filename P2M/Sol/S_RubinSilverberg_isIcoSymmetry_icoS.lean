module
public import Definitions.Def_EllipticCurve_RubinSilverbergFamily
public import Mathlib.RingTheory.RootsOfUnity.PrimitiveRoots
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
import Std.Time.DateTime.WallTime
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_RubinSilverberg_isIcoSymmetry_icoS

open RubinSilverberg

theorem solution {K : Type*} [Field K] [CharZero K] (ζ : K) (hζ : IsPrimitiveRoot ζ 5) : IsIcoSymmetry (icoS ζ) := by
  have h5 : ζ ^ 5 = 1 := hζ.pow_eq_one
  have h : ∀ k : ℕ, ζ ^ (5 * k) = 1 := fun k => by rw [pow_mul, h5, one_pow]
  have hζ0 : ζ ≠ 0 := by
    intro h0; rw [h0] at h5; norm_num at h5
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · simp only [icoS, Matrix.det_fin_two_of]
    linear_combination h5
  · intro n d
    simp only [icoS, Matrix.of_apply, Matrix.cons_val', Matrix.cons_val_zero, Matrix.cons_val_one,
      Matrix.empty_val', Matrix.cons_val_fin_one, kleinVHom]
    ring_nf
    simp only [show ζ ^ 35 = 1 from h 7, show ζ ^ 30 = 1 from h 6, show ζ ^ 25 = 1 from h 5]
    ring
  · intro n d
    simp only [icoS, Matrix.of_apply, Matrix.cons_val', Matrix.cons_val_zero, Matrix.cons_val_one,
      Matrix.empty_val', Matrix.cons_val_fin_one, kleinHHom]
    ring_nf
    simp only [show ζ ^ 60 = 1 from h 12, show ζ ^ 55 = 1 from h 11, show ζ ^ 50 = 1 from h 10,
      show ζ ^ 45 = 1 from h 9, show ζ ^ 40 = 1 from h 8]
    ring
  · intro n d
    simp only [icoS, Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one,
      Matrix.empty_val', Matrix.cons_val_fin_one, kleinTHom]
    ring_nf
    simp only [show ζ ^ 90 = 1 from h 18, show ζ ^ 85 = 1 from h 17, show ζ ^ 80 = 1 from h 16,
      show ζ ^ 70 = 1 from h 14, show ζ ^ 65 = 1 from h 13, show ζ ^ 60 = 1 from h 12]
    ring
  · intro u hV hden
    have hu : u ≠ 0 := by
      rintro rfl; apply hV; simp [kleinV]
    have hf : u ^ 10 + 11 * u ^ 5 - 1 ≠ 0 := by
      intro h'; apply hV; simp [kleinV, h']
    have hm : moeb (icoS ζ) u = ζ * u := by
      simp [moeb, icoS]
      field_simp
    have hd : moebDen (icoS ζ) u = ζ ^ 2 := by
      simp [moebDen, icoS]
    have hT : kleinT (ζ * u) = kleinT u := by
      unfold kleinT; ring_nf
      simp only [show ζ ^ 30 = 1 from h 6, show ζ ^ 25 = 1 from h 5, show ζ ^ 20 = 1 from h 4,
        show ζ ^ 10 = 1 from h 2, h5]
      ring
    have hfz : (ζ * u) ^ 10 + 11 * (ζ * u) ^ 5 - 1 = u ^ 10 + 11 * u ^ 5 - 1 := by
      ring_nf; simp only [show ζ ^ 10 = 1 from h 2, h5]; ring
    have hG : 57 * (ζ * u) ^ 15 - 247 * (ζ * u) ^ 10 - 171 * (ζ * u) ^ 5 - 1
        = 57 * u ^ 15 - 247 * u ^ 10 - 171 * u ^ 5 - 1 := by
      ring_nf; simp only [show ζ ^ 15 = 1 from h 3, show ζ ^ 10 = 1 from h 2, h5]; ring
    have hΓ : (ζ * u) ^ 15 - 171 * (ζ * u) ^ 10 + 247 * (ζ * u) ^ 5 + 57
        = u ^ 15 - 171 * u ^ 10 + 247 * u ^ 5 + 57 := by
      ring_nf; simp only [show ζ ^ 15 = 1 from h 3, show ζ ^ 10 = 1 from h 2, h5]; ring
    rw [hm, hd]
    simp only [icoS, Matrix.of_apply, Matrix.cons_val', Matrix.cons_val_zero, Matrix.cons_val_one,
      Matrix.empty_val', Matrix.cons_val_fin_one]
    unfold rsBeta rsGamma
    rw [hT, hfz, hG, hΓ]
    have hD1 : (144 : K) * (ζ ^ 4 * u ^ 4) * (u ^ 10 + 11 * u ^ 5 - 1) ^ 4 ≠ 0 :=
      mul_ne_zero (mul_ne_zero (by norm_num) (mul_ne_zero (pow_ne_zero _ hζ0) (pow_ne_zero _ hu)))
        (pow_ne_zero _ hf)
    have hD2 : (144 : K) * u ^ 4 * (u ^ 10 + 11 * u ^ 5 - 1) ^ 4 ≠ 0 :=
      mul_ne_zero (mul_ne_zero (by norm_num) (pow_ne_zero _ hu)) (pow_ne_zero _ hf)
    constructor
    · rw [mul_pow, zero_mul, add_zero, ← mul_div_assoc, ← mul_div_assoc, div_eq_div_iff hD1 hD2]
      linear_combination
        (-(ζ ^ 2 * (kleinT u * (57 * u ^ 15 - 247 * u ^ 10 - 171 * u ^ 5 - 1))
          * (144 * u ^ 4 * (u ^ 10 + 11 * u ^ 5 - 1) ^ 4))) * h5
    · ring
