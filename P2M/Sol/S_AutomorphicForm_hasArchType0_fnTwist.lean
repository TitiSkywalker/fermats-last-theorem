import Mathlib
import Definitions.Def_AutomorphicForm_ArchWeightChar
import Definitions.Def_AutomorphicForm_FnTwist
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
namespace P2MW.S_AutomorphicForm_hasArchType0_fnTwist

set_option autoImplicit false

open NumberField AutomorphicForm
open NumberField.AdelicLevel IsDedekindDomain

namespace RtwTwist

noncomputable section

variable (F : Type) [Field F] [NumberField F]

theorem det_adelicArchGLInclAt_eq_one (w : InfinitePlace F) (k : GL (Fin 2) w.Completion)
    (hk : (k : Matrix (Fin 2) (Fin 2) w.Completion).det = 1) :
    Matrix.GeneralLinearGroup.det (adelicArchGLInclAt F w k) = 1 := by
  apply Units.ext
  rw [Matrix.GeneralLinearGroup.val_det_apply, Units.val_one]
  set A : AdelicGL2 (𝓞 F) F := adelicArchGLInclAt F w k with hA
  have hAdef : A = adelicArchGLIncl F (archGLIncl F w k) := rfl
  refine Prod.ext ?_ ?_
  ·
    have h1 : ((A : Matrix (Fin 2) (Fin 2) (AdeleRing (𝓞 F) F)).det).1
        = ((adeleArch (𝓞 F) F).mapMatrix (A : Matrix (Fin 2) (Fin 2) (AdeleRing (𝓞 F) F))).det :=
      (adeleArch_apply (𝓞 F) F _).symm.trans (RingHom.map_det (adeleArch (𝓞 F) F) _)
    have h2 : (adeleArch (𝓞 F) F).mapMatrix (A : Matrix (Fin 2) (Fin 2) (AdeleRing (𝓞 F) F))
        = ((glArch (𝓞 F) F A : GL (Fin 2) (InfiniteAdeleRing F)) : Matrix (Fin 2) (Fin 2) (InfiniteAdeleRing F)) := by
      ext i j; rfl
    rw [show (1 : AdeleRing (𝓞 F) F).1 = 1 from rfl, h1, h2, hAdef, glArch_adelicArchGLIncl]

    funext v
    have h3 : (((archGLIncl F w k : GL (Fin 2) (InfiniteAdeleRing F)) : Matrix (Fin 2) (Fin 2) (InfiniteAdeleRing F)).det) v
        = ((Pi.evalRingHom (fun v : InfinitePlace F => v.Completion) v).mapMatrix
            ((archGLIncl F w k : GL (Fin 2) (InfiniteAdeleRing F)) : Matrix (Fin 2) (Fin 2) (InfiniteAdeleRing F))).det :=
      (Pi.evalRingHom_apply (fun v : InfinitePlace F => v.Completion) v _).symm.trans
        (RingHom.map_det (Pi.evalRingHom (fun v : InfinitePlace F => v.Completion) v) _)
    rw [h3, show (1 : InfiniteAdeleRing F) v = 1 from rfl]
    have h4 : ((archGLIncl F w k : GL (Fin 2) (InfiniteAdeleRing F)) : Matrix (Fin 2) (Fin 2) (InfiniteAdeleRing F))
        = archMatrixUpdate F w (k : Matrix (Fin 2) (Fin 2) w.Completion) := rfl
    by_cases hv : v = w
    · subst hv
      have h5 : (Pi.evalRingHom (fun v : InfinitePlace F => v.Completion) v).mapMatrix
          (archMatrixUpdate F v (k : Matrix (Fin 2) (Fin 2) v.Completion)) = (k : Matrix (Fin 2) (Fin 2) v.Completion) := by
        ext i j; simp [RingHom.mapMatrix_apply, Matrix.map_apply, archMatrixUpdate_apply_self]
      rw [h4, h5, hk]
    · have h5 : (Pi.evalRingHom (fun v : InfinitePlace F => v.Completion) v).mapMatrix
          (archMatrixUpdate F w (k : Matrix (Fin 2) (Fin 2) w.Completion)) = 1 := by
        ext i j; simp [RingHom.mapMatrix_apply, Matrix.map_apply, archMatrixUpdate_apply_of_ne F w _ i j hv]
      rw [h4, h5, Matrix.det_one]
  ·
    have h1 : ((A : Matrix (Fin 2) (Fin 2) (AdeleRing (𝓞 F) F)).det).2
        = ((adeleFin (𝓞 F) F).mapMatrix (A : Matrix (Fin 2) (Fin 2) (AdeleRing (𝓞 F) F))).det :=
      (adeleFin_apply (𝓞 F) F _).symm.trans (RingHom.map_det (adeleFin (𝓞 F) F) _)
    have h2 : (adeleFin (𝓞 F) F).mapMatrix (A : Matrix (Fin 2) (Fin 2) (AdeleRing (𝓞 F) F))
        = ((glFin (𝓞 F) F A : GL (Fin 2) (FiniteAdeleRing (𝓞 F) F)) : Matrix (Fin 2) (Fin 2) (FiniteAdeleRing (𝓞 F) F)) := by
      ext i j; rfl
    rw [show (1 : AdeleRing (𝓞 F) F).2 = 1 from rfl, h1, h2, hAdef, glFin_adelicArchGLIncl, Units.val_one, Matrix.det_one]

end

end RtwTwist

open RtwTwist in
theorem solution
    (F : Type) [Field F] [NumberField F]
    (η : (AdeleRing (𝓞 F) F)ˣ →* ℂˣ)
    (χ : ∀ w : InfinitePlace F, rowIsometrySubgroup₀ w.Completion →* ℂˣ)
    {φ : AdelicGL2 (𝓞 F) F → ℂ} (hφ : HasArchType₀ F χ φ) :
    HasArchType₀ F χ (fnTwist F η φ) := by
  intro w k g
  have hk : ((k : GL (Fin 2) w.Completion) : Matrix (Fin 2) (Fin 2) w.Completion).det = 1 :=
    ((mem_rowIsometrySubgroup₀_iff w.Completion).mp k.2).1
  have hdet := det_adelicArchGLInclAt_eq_one F w (k : GL (Fin 2) w.Completion) hk
  simp only [fnTwist_apply, chiDet, map_mul, hdet, mul_one, hφ w k g]
  ring
