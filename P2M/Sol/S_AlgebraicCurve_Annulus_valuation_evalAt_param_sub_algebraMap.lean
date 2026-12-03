import Definitions.Def_AlgebraicCurve_SemistableCharts
import Definitions.Def_AlgebraicCurve_StandardAnnulus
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
namespace P2MW.S_AlgebraicCurve_Annulus_valuation_evalAt_param_sub_algebraMap

set_option autoImplicit false

open AlgebraicCurve IsLocalRing AlgebraicCurve.RationalFunctionField

theorem solution
    {L : Type*} [Field L] {A : ValuationSubring L} {F : Type*} [Field F] [Algebra L F]
    (An : Annulus A F) (P : Place L F) (hP : P ∈ An.dom) (a : L) :
    (A.valuation (P.evalAt An.param) ≠ A.valuation a →
        A.valuation (P.evalAt (An.param - algebraMap L F a)) =
          max (A.valuation (P.evalAt An.param)) (A.valuation a)) ∧
      (A.valuation (P.evalAt An.param) = A.valuation a →
        A.valuation (P.evalAt (An.param - algebraMap L F a)) ≤ A.valuation a ∧
          (a ≠ 0 → ∀ h : a⁻¹ * P.evalAt An.param ∈ A,
            (A.valuation (P.evalAt (An.param - algebraMap L F a)) = A.valuation a ↔
              IsLocalRing.residue A ⟨a⁻¹ * P.evalAt An.param, h⟩ ≠ 1))) := by
  classical
  obtain ⟨hrat, hzmem, ⟨hbA, hbmax⟩, hb0, -⟩ := An.mem_dom P hP
  have hev : P.evalAt (An.param - algebraMap L F a) = P.evalAt An.param - a := by
    rw [AlgebraicCurve.GaussReduction.evalAt_sub_of_mem P hrat hzmem (P.algebraMap_mem' a),
      AlgebraicCurve.GaussReduction.evalAt_algebraMap_const P hrat a]
  rw [hev]
  set b : L := P.evalAt An.param with hb
  refine ⟨fun hne => ?_, fun heq => ⟨?_, ?_⟩⟩
  ·
    have hne' : A.valuation b ≠ A.valuation (-a) := by rwa [Valuation.map_neg]
    rw [sub_eq_add_neg, Valuation.map_add_of_distinct_val _ hne', Valuation.map_neg]
  ·
    calc A.valuation (b - a) ≤ max (A.valuation b) (A.valuation a) := Valuation.map_sub _ _ _
      _ = A.valuation a := by rw [heq, max_self]
  · intro ha0 h
    have hva : A.valuation a ≠ 0 := by
      rwa [ne_eq, Valuation.zero_iff]
    have hfac : b - a = a * (a⁻¹ * b - 1) := by
      field_simp
    have hmul : A.valuation a * A.valuation (a⁻¹ * b - 1) = A.valuation a ↔
        A.valuation (a⁻¹ * b - 1) = 1 := by
      constructor
      · intro h2
        exact mul_left_cancel₀ hva (by rw [h2, mul_one])
      · intro h2
        rw [h2, mul_one]
    rw [hfac, Valuation.map_mul, hmul]

    have hcoe : a⁻¹ * b - 1 = (((⟨a⁻¹ * b, h⟩ : A) - 1 : A) : L) := rfl
    rw [hcoe, ← ValuationSubring.valuation_eq_one_iff, ← IsLocalRing.notMem_maximalIdeal, ne_eq, not_iff_not]
    rw [← IsLocalRing.residue_eq_zero_iff, map_sub, map_one, sub_eq_zero]
