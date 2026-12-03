import Definitions.Def_AutomorphicForm_WindowedSiegelSet
import Mathlib.Analysis.CStarAlgebra.Module.Synonym
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.PiTensorProduct
import Definitions.Def_AutomorphicForm_WeylIntertwining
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
namespace P2MW.S_AutomorphicForm_WindowedSiegel_sum_mult_mul_log_topNormSq_mul_rowNormSq_div_eq_neg_log_archHeight_sub_log_archHeight_weyl_mul

set_option autoImplicit false

open NumberField NumberField.AdelicLevel IsDedekindDomain

noncomputable section

namespace WeightBridge

section PerPlace

variable {F : Type*} [NormedField F]

open AutomorphicForm.WindowedSiegel

theorem val_weyl_mul (x w' : GL (Fin 2) F) (hw : (w' : Matrix (Fin 2) (Fin 2) F) = !![0, 1; 1, 0]) :
    ((w' * x : GL (Fin 2) F) : Matrix (Fin 2) (Fin 2) F) =
      !![(x : Matrix (Fin 2) (Fin 2) F) 1 0, (x : Matrix (Fin 2) (Fin 2) F) 1 1;
         (x : Matrix (Fin 2) (Fin 2) F) 0 0, (x : Matrix (Fin 2) (Fin 2) F) 0 1] := by
  rw [Units.val_mul, hw]
  ext i j
  fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_two]

theorem localHeight_mul_localHeight_weyl_mul (x w' : GL (Fin 2) F)
    (hw : (w' : Matrix (Fin 2) (Fin 2) F) = !![0, 1; 1, 0]) :
    localHeight x * localHeight (w' * x) =
      (topNormSq (x : Matrix (Fin 2) (Fin 2) F) * rowNormSq (x : Matrix (Fin 2) (Fin 2) F) /
        ‖(x : Matrix (Fin 2) (Fin 2) F).det‖ ^ 2)⁻¹ := by
  have hx := val_weyl_mul x w' hw
  have hdet : 0 < ‖(x : Matrix (Fin 2) (Fin 2) F).det‖ :=
    norm_pos_iff.mpr (Matrix.GeneralLinearGroup.det_ne_zero x)
  have hrow : 0 < rowNormSq (x : Matrix (Fin 2) (Fin 2) F) := rowNormSq_pos x
  have htop : 0 < topNormSq (x : Matrix (Fin 2) (Fin 2) F) := by
    have h := rowNormSq_pos (w' * x)
    rw [hx] at h
    unfold rowNormSq at h
    unfold topNormSq
    simpa using h
  have hdet' : (((w' * x : GL (Fin 2) F) : Matrix (Fin 2) (Fin 2) F)).det = -(x : Matrix (Fin 2) (Fin 2) F).det := by
    rw [hx, Matrix.det_fin_two_of, Matrix.det_fin_two]
    ring
  have hrow' : rowNormSq ((w' * x : GL (Fin 2) F) : Matrix (Fin 2) (Fin 2) F) = topNormSq (x : Matrix (Fin 2) (Fin 2) F) := by
    rw [hx]; unfold rowNormSq topNormSq; simp
  unfold localHeight
  rw [hdet', norm_neg, hrow']
  field_simp

end PerPlace

variable (K : Type) [Field K] [NumberField K]

theorem val_wK : ((AdelicLevel.glArch (𝓞 K) K (AutomorphicForm.adelicWeyl (𝓞 K) K) : GL (Fin 2) (InfiniteAdeleRing K)) :
    Matrix (Fin 2) (Fin 2) (InfiniteAdeleRing K)) = !![0, 1; 1, 0] := by
  ext i j
  rw [AdelicLevel.glArch_apply]
  change (algebraMap K (AdeleRing (𝓞 K) K)
      (((AutomorphicForm.gl2Weyl : GL (Fin 2) K) : Matrix (Fin 2) (Fin 2) K) i j)).1 = _
  fin_cases i <;> fin_cases j <;> simp [AutomorphicForm.gl2Weyl] <;> rfl

theorem val_archComponent_wK (v : InfinitePlace K) :
    ((archComponent K v (AdelicLevel.glArch (𝓞 K) K (AutomorphicForm.adelicWeyl (𝓞 K) K)) : GL (Fin 2) v.Completion) :
      Matrix (Fin 2) (Fin 2) v.Completion) = !![0, 1; 1, 0] := by
  ext i j
  rw [archComponent_apply, val_wK]
  fin_cases i <;> fin_cases j <;> simp <;> rfl

theorem weight_top_eq_archWeight :
    (fun x : GL (Fin 2) (InfiniteAdeleRing K) =>
            (∑ w : NumberField.InfinitePlace K, (w.mult : ℝ) *
            Real.log
              (AutomorphicForm.WindowedSiegel.topNormSq
                  ((NumberField.AdelicLevel.archComponent K w x : GL (Fin 2) w.Completion) :
                    Matrix (Fin 2) (Fin 2) w.Completion) *
                AutomorphicForm.WindowedSiegel.rowNormSq
                  ((NumberField.AdelicLevel.archComponent K w x : GL (Fin 2) w.Completion) :
                    Matrix (Fin 2) (Fin 2) w.Completion) /
                ‖((NumberField.AdelicLevel.archComponent K w x : GL (Fin 2) w.Completion) :
                    Matrix (Fin 2) (Fin 2) w.Completion).det‖ ^ 2))) =
    (fun y : GL (Fin 2) (InfiniteAdeleRing K) =>
            -Real.log (AutomorphicForm.WindowedSiegel.archHeight K y)
              - Real.log (AutomorphicForm.WindowedSiegel.archHeight K
                  (AdelicLevel.glArch (𝓞 K) K (AutomorphicForm.adelicWeyl (𝓞 K) K) * y))) := by
  funext x
  unfold AutomorphicForm.WindowedSiegel.archHeight
  rw [Real.log_prod (fun v _ => (pow_pos (AutomorphicForm.WindowedSiegel.localHeight_pos _) _).ne'),
    Real.log_prod (fun v _ => (pow_pos (AutomorphicForm.WindowedSiegel.localHeight_pos _) _).ne'),
    neg_sub_left, ← Finset.sum_add_distrib, ← Finset.sum_neg_distrib]
  refine Finset.sum_congr rfl fun v _ => ?_
  rw [Real.log_pow, Real.log_pow, ← mul_add, ← mul_neg, map_mul,
    ← Real.log_mul (AutomorphicForm.WindowedSiegel.localHeight_pos _).ne'
      (AutomorphicForm.WindowedSiegel.localHeight_pos _).ne',
    ← Real.log_inv]
  congr 1
  conv_rhs => rw [mul_comm]
  rw [localHeight_mul_localHeight_weyl_mul _ _ (val_archComponent_wK K v), inv_inv]

end WeightBridge

end

theorem solution
    (K : Type) [Field K] [NumberField K] :
    (fun x : GL (Fin 2) (InfiniteAdeleRing K) =>
            (∑ w : NumberField.InfinitePlace K, (w.mult : ℝ) *
            Real.log
              (AutomorphicForm.WindowedSiegel.topNormSq
                  ((NumberField.AdelicLevel.archComponent K w x : GL (Fin 2) w.Completion) :
                    Matrix (Fin 2) (Fin 2) w.Completion) *
                AutomorphicForm.WindowedSiegel.rowNormSq
                  ((NumberField.AdelicLevel.archComponent K w x : GL (Fin 2) w.Completion) :
                    Matrix (Fin 2) (Fin 2) w.Completion) /
                ‖((NumberField.AdelicLevel.archComponent K w x : GL (Fin 2) w.Completion) :
                    Matrix (Fin 2) (Fin 2) w.Completion).det‖ ^ 2))) =
    (fun y : GL (Fin 2) (InfiniteAdeleRing K) =>
            -Real.log (AutomorphicForm.WindowedSiegel.archHeight K y)
              - Real.log (AutomorphicForm.WindowedSiegel.archHeight K
                  (AdelicLevel.glArch (𝓞 K) K (AutomorphicForm.adelicWeyl (𝓞 K) K) * y))) :=
  WeightBridge.weight_top_eq_archWeight K
