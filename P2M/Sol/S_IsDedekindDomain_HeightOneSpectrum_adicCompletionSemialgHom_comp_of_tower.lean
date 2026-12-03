import Mathlib.Algebra.Category.CommBialgCat
import Mathlib
import Definitions.Def_DedekindDomain_Completion_BaseChange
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
namespace P2MW.S_IsDedekindDomain_HeightOneSpectrum_adicCompletionSemialgHom_comp_of_tower

set_option autoImplicit false
set_option synthInstance.maxHeartbeats 1600000
set_option maxSynthPendingDepth 3
open IsDedekindDomain NumberField

set_option maxHeartbeats 800000

theorem solution
    (K K' K'' : Type) [Field K] [NumberField K] [Field K'] [NumberField K'] [Field K''] [NumberField K'']
    [Algebra K K'] [Algebra K' K''] [Algebra K K''] [IsScalarTower K K' K'']
    (w'' : HeightOneSpectrum (𝓞 K''))
    (h : HeightOneSpectrum.under (𝓞 K) w'' = HeightOneSpectrum.under (𝓞 K) (HeightOneSpectrum.under (𝓞 K') w''))
    (x : (HeightOneSpectrum.under (𝓞 K) (HeightOneSpectrum.under (𝓞 K') w'')).adicCompletion K) :
    HeightOneSpectrum.Extension.adicCompletionSemialgHom K' K''
        (⟨w'', rfl⟩ : (HeightOneSpectrum.under (𝓞 K') w'').Extension (𝓞 K''))
      (HeightOneSpectrum.Extension.adicCompletionSemialgHom K K'
        (⟨HeightOneSpectrum.under (𝓞 K') w'', rfl⟩ :
          (HeightOneSpectrum.under (𝓞 K) (HeightOneSpectrum.under (𝓞 K') w'')).Extension (𝓞 K')) x) =
    HeightOneSpectrum.Extension.adicCompletionSemialgHom K K''
        (⟨w'', h⟩ : (HeightOneSpectrum.under (𝓞 K) (HeightOneSpectrum.under (𝓞 K') w'')).Extension (𝓞 K'')) x := by

  let w' := HeightOneSpectrum.under (𝓞 K') w''
  let w := HeightOneSpectrum.under (𝓞 K) w'
  let ι₁ := HeightOneSpectrum.Extension.adicCompletionSemialgHom K K' (⟨w', rfl⟩ : w.Extension (𝓞 K'))
  let ι₂ := HeightOneSpectrum.Extension.adicCompletionSemialgHom K' K'' (⟨w'', rfl⟩ : w'.Extension (𝓞 K''))
  let ι₃ := HeightOneSpectrum.Extension.adicCompletionSemialgHom K K'' (⟨w'', h⟩ : w.Extension (𝓞 K''))
  have hf : Continuous (fun y : w.adicCompletion K => ι₂ (ι₁ y)) :=
    (HeightOneSpectrum.Extension.adicCompletionSemialgHom_continuous K' K'' _).comp
      (HeightOneSpectrum.Extension.adicCompletionSemialgHom_continuous K K' _)
  have hg : Continuous (fun y : w.adicCompletion K => ι₃ y) :=
    HeightOneSpectrum.Extension.adicCompletionSemialgHom_continuous K K'' _
  have hdense : DenseRange (fun k : WithVal (w.valuation K) => (k : w.adicCompletion K)) :=
    (HeightOneSpectrum.adicCompletion.ofCompletion_surjective K w).denseRange.comp
      (UniformSpace.Completion.denseRange_coe (α := WithVal (w.valuation K)))
      (HeightOneSpectrum.adicCompletion.continuous_ofCompletion K w)
  have key := hdense.equalizer hf hg (by
    funext k
    show ι₂ (ι₁ ((k : WithVal (w.valuation K)) : w.adicCompletion K)) = ι₃ ((k : WithVal (w.valuation K)) : w.adicCompletion K)
    rw [HeightOneSpectrum.Extension.adicCompletionSemialgHom_coe]
    show ι₂ ((((WithVal.equiv (w'.valuation K')).symm (algebraMap K K' k.ofVal)) : WithVal (w'.valuation K')) : w'.adicCompletion K') = _
    rw [HeightOneSpectrum.Extension.adicCompletionSemialgHom_coe, HeightOneSpectrum.Extension.adicCompletionSemialgHom_coe]
    congr 2
    show (WithVal.equiv (HeightOneSpectrum.valuation K'' w'')).symm (algebraMap K' K'' (algebraMap K K' k.ofVal)) =
      (WithVal.equiv (HeightOneSpectrum.valuation K'' w'')).symm (algebraMap K K'' k.ofVal)
    rw [← IsScalarTower.algebraMap_apply])
  exact congrFun key x
