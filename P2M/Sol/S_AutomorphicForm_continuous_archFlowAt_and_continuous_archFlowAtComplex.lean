import Definitions.Def_AutomorphicForm_ArchDerivCasimirComplex
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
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
namespace P2MW.S_AutomorphicForm_continuous_archFlowAt_and_continuous_archFlowAtComplex

set_option autoImplicit false

open MeasureTheory NumberField NumberField.AdelicLevel NumberField.AdelicHaar NumberField.InfinitePlace
open AutomorphicForm
open IsDedekindDomain

attribute [local instance] NumberField.AdelicHaar.glBorel

open NumberField.InfinitePlace.Completion
open scoped Classical

namespace C0Proof

variable (K : Type) [Field K] [NumberField K]

theorem continuous_archFlowMatrix_entry (d : ArchDir) (i j : Fin 2) :
    Continuous fun t : ℝ => (archFlowMatrix d t : Matrix (Fin 2) (Fin 2) ℝ) i j := by
  cases d <;> fin_cases i <;> fin_cases j <;>
    simp only [archFlowMatrix, splitTorusGL2_coe, unipotentGL2_coe, lowerUnipotentGL2_coe,
      Matrix.of_apply, Matrix.cons_val', Matrix.cons_val_zero, Matrix.cons_val_one,
      Matrix.empty_val', Matrix.cons_val_fin_one] <;>
    first
      | exact continuous_const
      | exact continuous_id
      | exact Real.continuous_exp
      | exact Real.continuous_exp.comp continuous_neg

theorem continuous_archFlowMatrixComplex_entry (d : ArchDirComplex) (i j : Fin 2) :
    Continuous fun t : ℝ => (archFlowMatrixComplex d t : Matrix (Fin 2) (Fin 2) ℂ) i j := by
  have hc : Continuous fun t : ℝ => (t : ℂ) := Complex.continuous_ofReal
  have hcI : Continuous fun t : ℝ => (t : ℂ) * Complex.I := hc.mul continuous_const
  cases d <;> fin_cases i <;> fin_cases j <;>
    simp only [archFlowMatrixComplex, splitTorusGL2Complex, unipotentGL2_coe, lowerUnipotentGL2_coe,
      Matrix.of_apply, Matrix.cons_val', Matrix.cons_val_zero, Matrix.cons_val_one,
      Matrix.empty_val', Matrix.cons_val_fin_one] <;>
    first
      | exact continuous_const
      | exact hc
      | exact hcI
      | exact Complex.continuous_exp.comp hc
      | exact Complex.continuous_exp.comp hc.neg
      | exact Complex.continuous_exp.comp hcI
      | exact Complex.continuous_exp.comp hcI.neg

theorem val_adelicArchGLInclAt_apply (w : InfinitePlace K) (k : GL (Fin 2) w.Completion) (i j : Fin 2) :
    ((adelicArchGLInclAt K w k : AdelicGL2 (𝓞 K) K) : Matrix (Fin 2) (Fin 2) (AdeleRing (𝓞 K) K)) i j =
      (fun v => (Function.update (1 : Π v : InfinitePlace K, Matrix (Fin 2) (Fin 2) v.Completion) w
        (k : Matrix (Fin 2) (Fin 2) w.Completion)) v i j, (1 : Matrix (Fin 2) (Fin 2) (FiniteAdeleRing (𝓞 K) K)) i j) := rfl

theorem continuous_adelicArchGLInclAt_comp {w : InfinitePlace K} (k : ℝ → GL (Fin 2) w.Completion)
    (hk : ∀ i j, Continuous fun t => (k t : Matrix (Fin 2) (Fin 2) w.Completion) i j)
    (hki : ∀ i j, Continuous fun t => (((k t)⁻¹ : GL (Fin 2) w.Completion) : Matrix (Fin 2) (Fin 2) w.Completion) i j) :
    Continuous fun t => (adelicArchGLInclAt K w (k t) : AdelicGL2 (𝓞 K) K) := by
  have key : ∀ (m : ℝ → Matrix (Fin 2) (Fin 2) w.Completion), (∀ i j, Continuous fun t => m t i j) →
      Continuous fun t => fun i j => ((fun v => (Function.update (1 : Π v : InfinitePlace K, Matrix (Fin 2) (Fin 2) v.Completion) w
        (m t)) v i j, (1 : Matrix (Fin 2) (Fin 2) (FiniteAdeleRing (𝓞 K) K)) i j) : AdeleRing (𝓞 K) K) := by
    intro m hm
    have hM : Continuous fun t => (fun i j => m t i j : Matrix (Fin 2) (Fin 2) w.Completion) :=
      continuous_pi fun i => continuous_pi fun j => hm i j
    have hU : Continuous fun t => Function.update (1 : Π v : InfinitePlace K, Matrix (Fin 2) (Fin 2) v.Completion) w (m t) :=
      continuous_const.update w hM
    refine continuous_pi fun i => continuous_pi fun j => ?_
    refine Continuous.prodMk ?_ continuous_const
    exact continuous_pi fun v => ((continuous_apply j).comp ((continuous_apply i).comp ((continuous_apply v).comp hU)))
  refine Units.continuous_iff.mpr ⟨?_, ?_⟩
  · have : (fun t => ((adelicArchGLInclAt K w (k t) : AdelicGL2 (𝓞 K) K) : Matrix (Fin 2) (Fin 2) (AdeleRing (𝓞 K) K))) =
        fun t => fun i j => ((fun v => (Function.update (1 : Π v : InfinitePlace K, Matrix (Fin 2) (Fin 2) v.Completion) w
          ((k t : Matrix (Fin 2) (Fin 2) w.Completion))) v i j, (1 : Matrix (Fin 2) (Fin 2) (FiniteAdeleRing (𝓞 K) K)) i j) : AdeleRing (𝓞 K) K) := by
      funext t; ext i j; exact val_adelicArchGLInclAt_apply K w (k t) i j
    change Continuous fun t => ((adelicArchGLInclAt K w (k t) : AdelicGL2 (𝓞 K) K) : Matrix (Fin 2) (Fin 2) (AdeleRing (𝓞 K) K))
    rw [this]; exact key _ hk
  · have : (fun t => (((adelicArchGLInclAt K w (k t))⁻¹ : AdelicGL2 (𝓞 K) K) : Matrix (Fin 2) (Fin 2) (AdeleRing (𝓞 K) K))) =
        fun t => fun i j => ((fun v => (Function.update (1 : Π v : InfinitePlace K, Matrix (Fin 2) (Fin 2) v.Completion) w
          (((k t)⁻¹ : GL (Fin 2) w.Completion) : Matrix (Fin 2) (Fin 2) w.Completion)) v i j,
            (1 : Matrix (Fin 2) (Fin 2) (FiniteAdeleRing (𝓞 K) K)) i j) : AdeleRing (𝓞 K) K) := by
      funext t; rw [← map_inv]; ext i j; exact val_adelicArchGLInclAt_apply K w (k t)⁻¹ i j
    change Continuous fun t => (((adelicArchGLInclAt K w (k t))⁻¹ : AdelicGL2 (𝓞 K) K) : Matrix (Fin 2) (Fin 2) (AdeleRing (𝓞 K) K))
    rw [this]; exact key _ hki

end C0Proof

open C0Proof in
theorem solution
    (K : Type) [Field K] [NumberField K] :
    (∀ (w : InfinitePlace K) (hw : w.IsReal) (d : ArchDir), Continuous fun t : ℝ => archFlowAt hw d t) ∧
    (∀ (w : InfinitePlace K) (hw : w.IsComplex) (d : ArchDirComplex), Continuous fun t : ℝ => archFlowAtComplex hw d t) := by
  refine ⟨fun w hw d => ?_, fun w hw d => ?_⟩
  ·
    show Continuous fun t : ℝ => (adelicArchGLInclAt K w (glEquivOfRingEquiv (ringEquivRealOfIsReal hw).symm (archFlowMatrix d t)) : AdelicGL2 (𝓞 K) K)
    refine continuous_adelicArchGLInclAt_comp K _ (fun i j => ?_) (fun i j => ?_)
    · show Continuous fun t => (ringEquivRealOfIsReal hw).symm ((archFlowMatrix d t : Matrix (Fin 2) (Fin 2) ℝ) i j)
      exact (isometryEquivRealOfIsReal hw).symm.continuous.comp (continuous_archFlowMatrix_entry d i j)
    · have : (fun t => ((((glEquivOfRingEquiv (ringEquivRealOfIsReal hw).symm (archFlowMatrix d t))⁻¹ : GL (Fin 2) w.Completion)) : Matrix (Fin 2) (Fin 2) w.Completion) i j) =
          fun t => (ringEquivRealOfIsReal hw).symm ((archFlowMatrix d (-t) : Matrix (Fin 2) (Fin 2) ℝ) i j) := by
        funext t
        have hinv : (archFlowMatrix d t)⁻¹ = archFlowMatrix d (-t) :=
          inv_eq_of_mul_eq_one_right (by rw [← archFlowMatrix_add, add_neg_cancel, archFlowMatrix_zero])
        rw [← map_inv, hinv]; rfl
      rw [this]
      exact (isometryEquivRealOfIsReal hw).symm.continuous.comp ((continuous_archFlowMatrix_entry d i j).comp continuous_neg)
  ·
    show Continuous fun t : ℝ => (adelicArchGLInclAt K w (glEquivOfRingEquiv (ringEquivComplexOfIsComplex hw).symm (archFlowMatrixComplex d t)) : AdelicGL2 (𝓞 K) K)
    refine continuous_adelicArchGLInclAt_comp K _ (fun i j => ?_) (fun i j => ?_)
    · show Continuous fun t => (ringEquivComplexOfIsComplex hw).symm ((archFlowMatrixComplex d t : Matrix (Fin 2) (Fin 2) ℂ) i j)
      exact (isometryEquivComplexOfIsComplex hw).symm.continuous.comp (continuous_archFlowMatrixComplex_entry d i j)
    · have : (fun t => ((((glEquivOfRingEquiv (ringEquivComplexOfIsComplex hw).symm (archFlowMatrixComplex d t))⁻¹ : GL (Fin 2) w.Completion)) : Matrix (Fin 2) (Fin 2) w.Completion) i j) =
          fun t => (ringEquivComplexOfIsComplex hw).symm ((archFlowMatrixComplex d (-t) : Matrix (Fin 2) (Fin 2) ℂ) i j) := by
        funext t
        have hinv : (archFlowMatrixComplex d t)⁻¹ = archFlowMatrixComplex d (-t) :=
          inv_eq_of_mul_eq_one_right (by rw [← archFlowMatrixComplex_add, add_neg_cancel, archFlowMatrixComplex_zero])
        rw [← map_inv, hinv]; rfl
      rw [this]
      exact (isometryEquivComplexOfIsComplex hw).symm.continuous.comp ((continuous_archFlowMatrixComplex_entry d i j).comp continuous_neg)
