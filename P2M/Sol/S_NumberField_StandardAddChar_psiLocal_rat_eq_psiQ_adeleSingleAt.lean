import Mathlib
import Definitions.Def_LanglandsTunnell_StandardLocalConstantsAt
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
namespace P2MW.S_NumberField_StandardAddChar_psiLocal_rat_eq_psiQ_adeleSingleAt

set_option autoImplicit false

open NumberField NumberField.StandardAddChar IsDedekindDomain

namespace PSIBAux

open NumberField.AdelicTrace

theorem algebraMap_trace_ringOfIntegers_rat (a : 𝓞 ℚ) :
    algebraMap ℤ (𝓞 ℚ) (Algebra.trace ℤ (𝓞 ℚ) a) = a := by
  obtain ⟨n, rfl⟩ : ∃ n : ℤ, algebraMap ℤ (𝓞 ℚ) n = a :=
    ⟨Rat.ringOfIntegersEquiv a, by
      apply Rat.ringOfIntegersEquiv.injective
      simp⟩
  rw [Algebra.trace_algebraMap, NumberField.RingOfIntegers.rank, Module.finrank_self, one_smul]

theorem traceInt_rat : traceInt ℚ = AddMonoidHom.id _ := by
  symm
  refine eq_traceInt ℚ continuous_id (fun a => ?_)
  rw [traceInt_diag, AddMonoidHom.id_apply, algebraMap_trace_ringOfIntegers_rat]
  rfl

theorem traceFinHom_rat (y : FiniteAdeleRing (𝓞 ℚ) ℚ) : traceFinHom ℚ y = y := by
  obtain ⟨k, hk⟩ := NumberField.AdelicBox.exists_algebraMap_add_mem_integralFiniteAdeles (𝓞 ℚ) ℚ y

  set w : Π v : HeightOneSpectrum (𝓞 ℚ), v.adicCompletionIntegers ℚ :=
    fun v => ⟨(algebraMap ℚ (FiniteAdeleRing (𝓞 ℚ) ℚ) k + y) v, hk v⟩ with hw
  have hsm : (RestrictedProduct.structureMap (fun v : HeightOneSpectrum (𝓞 ℚ) => v.adicCompletion ℚ)
      (fun v => (v.adicCompletionIntegers ℚ : Set (v.adicCompletion ℚ))) Filter.cofinite w
        : FiniteAdeleRing (𝓞 ℚ) ℚ) = algebraMap ℚ (FiniteAdeleRing (𝓞 ℚ) ℚ) k + y :=
    RestrictedProduct.ext _ _ fun v => rfl
  have hz : traceFinHom ℚ (algebraMap ℚ (FiniteAdeleRing (𝓞 ℚ) ℚ) k + y)
      = algebraMap ℚ (FiniteAdeleRing (𝓞 ℚ) ℚ) k + y := by
    have h := traceFinHom_structureMap ℚ w
    rw [traceInt_rat, AddMonoidHom.id_apply, hsm] at h
    exact h
  have hk' : traceFinHom ℚ (algebraMap ℚ (FiniteAdeleRing (𝓞 ℚ) ℚ) k)
      = algebraMap ℚ (FiniteAdeleRing (𝓞 ℚ) ℚ) k := by
    rw [traceFinHom_algebraMap]
    congr 1
    exact trace_rat_apply k
  have hsplit : y = (algebraMap ℚ (FiniteAdeleRing (𝓞 ℚ) ℚ) k + y)
      - algebraMap ℚ (FiniteAdeleRing (𝓞 ℚ) ℚ) k := by ring
  conv_lhs => rw [hsplit]
  rw [map_sub, hz, hk', ← hsplit]

theorem stdAddChar_rat_zero_eq_psiQ (y : FiniteAdeleRing (𝓞 ℚ) ℚ) :
    stdAddChar ℚ ((0 : InfiniteAdeleRing ℚ), y) = psiQ ((0 : InfiniteAdeleRing ℚ), y) := by
  change (adelicTraceData ℚ).psiK ((0 : InfiniteAdeleRing ℚ), y) = _
  rw [AdelicTraceData.psiK_apply, AdelicTraceData.adelicTrace_apply]
  change psiQ ((adelicTraceData ℚ).traceInf 0, traceFinHom ℚ y) = _
  rw [map_zero, traceFinHom_rat]

end PSIBAux

theorem solution
    (p : HeightOneSpectrum (𝓞 ℚ)) (x : p.adicCompletion ℚ) :
    psiLocal ℚ p x = psiQ (adeleSingleAt ℚ p x) := by
  rw [psiLocal_apply, adeleSingleAt_apply, PSIBAux.stdAddChar_rat_zero_eq_psiQ]
