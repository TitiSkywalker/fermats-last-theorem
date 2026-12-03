import Definitions.Def_ModelTransfer_ClearedData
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
import Definitions.Def_FLTPrelim_Modularity
namespace P2MW.S_FLT_ModelTransfer_reducedChange_smul_reductionMod

open WeierstrassCurve FLT.ModelTransfer

theorem solution {V W : WeierstrassCurve ℤ} {C : WeierstrassCurve.VariableChange ℚ}
    (hC : C • (V.map (Int.castRingHom ℚ)) = W.map (Int.castRingHom ℚ))
    (D : FLT.ModelTransfer.ClearedData C) {q : ℕ} [Fact q.Prime] (hq : ¬ q ∣ D.N) :
    (FLT.ModelTransfer.reducedChange D hq) • (V.reductionMod q) = W.reductionMod q := by
  have hN : ((D.N : ZMod q)) ≠ 0 := N_ne_zero_zmod D hq
  have key₁ := congrArg (fun m : ℤ => ((m : ZMod q))) (intId₁ hC D)
  have key₂ := congrArg (fun m : ℤ => ((m : ZMod q))) (intId₂ hC D)
  have key₃ := congrArg (fun m : ℤ => ((m : ZMod q))) (intId₃ hC D)
  have key₄ := congrArg (fun m : ℤ => ((m : ZMod q))) (intId₄ hC D)
  have key₆ := congrArg (fun m : ℤ => ((m : ZMod q))) (intId₆ hC D)
  push_cast at key₁ key₂ key₃ key₄ key₆
  have hext : ∀ X Y : WeierstrassCurve (ZMod q), X.a₁ = Y.a₁ → X.a₂ = Y.a₂ → X.a₃ = Y.a₃ →
      X.a₄ = Y.a₄ → X.a₆ = Y.a₆ → X = Y := by
    rintro ⟨_, _, _, _, _⟩ ⟨_, _, _, _, _⟩ rfl rfl rfl rfl rfl
    rfl
  apply hext
  · show ((((reducedChange D hq).u)⁻¹ : (ZMod q)ˣ) : ZMod q)
        * ((V.reductionMod q).a₁ + 2 * (reducedChange D hq).s) = (W.reductionMod q).a₁
    simp only [reducedChange_u_inv, reducedChange_s, reductionMod, map_a₁, eq_intCast]
    field_simp
    linear_combination -key₁
  · show ((((reducedChange D hq).u)⁻¹ : (ZMod q)ˣ) : ZMod q) ^ 2
        * ((V.reductionMod q).a₂ - (reducedChange D hq).s * (V.reductionMod q).a₁
          + 3 * (reducedChange D hq).r - (reducedChange D hq).s ^ 2)
        = (W.reductionMod q).a₂
    simp only [reducedChange_u_inv, reducedChange_s, reducedChange_r, reductionMod, map_a₁,
      map_a₂, eq_intCast]
    field_simp
    linear_combination -key₂
  · show ((((reducedChange D hq).u)⁻¹ : (ZMod q)ˣ) : ZMod q) ^ 3
        * ((V.reductionMod q).a₃ + (reducedChange D hq).r * (V.reductionMod q).a₁
          + 2 * (reducedChange D hq).t)
        = (W.reductionMod q).a₃
    simp only [reducedChange_u_inv, reducedChange_r, reducedChange_t, reductionMod, map_a₁,
      map_a₃, eq_intCast]
    field_simp
    linear_combination -key₃
  · show ((((reducedChange D hq).u)⁻¹ : (ZMod q)ˣ) : ZMod q) ^ 4
        * ((V.reductionMod q).a₄ - (reducedChange D hq).s * (V.reductionMod q).a₃
          + 2 * (reducedChange D hq).r * (V.reductionMod q).a₂
          - ((reducedChange D hq).t + (reducedChange D hq).r * (reducedChange D hq).s)
            * (V.reductionMod q).a₁
          + 3 * (reducedChange D hq).r ^ 2
          - 2 * (reducedChange D hq).s * (reducedChange D hq).t)
        = (W.reductionMod q).a₄
    simp only [reducedChange_u_inv, reducedChange_s, reducedChange_r, reducedChange_t,
      reductionMod, map_a₁, map_a₂, map_a₃, map_a₄, eq_intCast]
    field_simp
    linear_combination -key₄
  · show ((((reducedChange D hq).u)⁻¹ : (ZMod q)ˣ) : ZMod q) ^ 6
        * ((V.reductionMod q).a₆ + (reducedChange D hq).r * (V.reductionMod q).a₄
          + (reducedChange D hq).r ^ 2 * (V.reductionMod q).a₂ + (reducedChange D hq).r ^ 3
          - (reducedChange D hq).t * (V.reductionMod q).a₃ - (reducedChange D hq).t ^ 2
          - (reducedChange D hq).r * (reducedChange D hq).t * (V.reductionMod q).a₁)
        = (W.reductionMod q).a₆
    simp only [reducedChange_u_inv, reducedChange_r, reducedChange_t, reductionMod, map_a₁,
      map_a₂, map_a₃, map_a₄, map_a₆, eq_intCast]
    field_simp
    linear_combination -key₆
