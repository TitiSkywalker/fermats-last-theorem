import Mathlib.Algebra.Order.Archimedean.Real.Hom
import Mathlib.NumberTheory.NumberField.Completion.Ramification
import Definitions.Def_AutomorphicForm_ConstantTerm
import Definitions.Def_AutomorphicForm_WindowedSiegelSet
import Definitions.Def_NumberField_AdelicBox
import Definitions.Def_AutomorphicForm_ArchDerivCasimir
import Definitions.Def_NumberField_AdelicTraceFin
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
namespace P2MW.S_NumberField_AdelicLevel_diagOne_mul_archRealGLAt_unipotent_eq_and_stdAddChar_single_half

set_option autoImplicit false

open NumberField NumberField.AdelicLevel NumberField.AdelicBox
open AutomorphicForm IsDedekindDomain

noncomputable section

namespace Elem17

open NumberField.InfinitePlace NumberField.InfinitePlace.Completion

variable {F : Type} [Field F] [NumberField F]

theorem map_diagOne {A B : Type*} [CommRing A] [CommRing B] (f : A →+* B) (a : Aˣ) :
    Matrix.GeneralLinearGroup.map f (diagOne a) = diagOne (Units.map f.toMonoidHom a) := by
  ext i j
  change f ((diagOne a : Matrix (Fin 2) (Fin 2) A) i j) =
    (diagOne (Units.map f.toMonoidHom a) : Matrix (Fin 2) (Fin 2) B) i j
  rw [diagOne_coe_apply, diagOne_coe_apply]
  fin_cases i <;> fin_cases j <;> simp

omit [NumberField F] in
theorem glArch_ext {x y : GL (Fin 2) (InfiniteAdeleRing F)}
    (h : ∀ w : InfinitePlace F, archComponent F w x = archComponent F w y) : x = y := by
  refine Matrix.GeneralLinearGroup.ext fun i j => funext fun w => ?_
  exact congrArg (fun g : GL (Fin 2) w.Completion => (g : Matrix (Fin 2) (Fin 2) w.Completion) i j) (h w)

theorem archComponent_glArch_diagOne (w : InfinitePlace F) (a : (AdeleRing (𝓞 F) F)ˣ) :
    archComponent F w (glArch (𝓞 F) F (diagOne a)) =
      diagOne (Units.map (archEval F w).toMonoidHom (Units.map (adeleArch (𝓞 F) F).toMonoidHom a)) := by
  change Matrix.GeneralLinearGroup.map (archEval F w)
    (Matrix.GeneralLinearGroup.map (adeleArch (𝓞 F) F) (diagOne a)) = _
  rw [map_diagOne, map_diagOne]

theorem glFin_diagOne_of_snd_eq_one (a : (AdeleRing (𝓞 F) F)ˣ) (ha : ((a : AdeleRing (𝓞 F) F)).2 = 1) :
    glFin (𝓞 F) F (diagOne a) = 1 := by
  change Matrix.GeneralLinearGroup.map (adeleFin (𝓞 F) F) (diagOne a) = 1
  rw [map_diagOne]
  have : Units.map (adeleFin (𝓞 F) F).toMonoidHom a = 1 := Units.ext ha
  rw [this, map_one]

theorem glArch_archRealGLAt {w : InfinitePlace F} (hw : w.IsReal) (m : GL (Fin 2) ℝ) :
    glArch (𝓞 F) F (archRealGLAt hw m) = archGLIncl F w (glEquivOfRingEquiv (ringEquivRealOfIsReal hw).symm m) :=
  glArch_adelicArchGLIncl F _

theorem archComponent_glArch_archRealGLAt_self {w : InfinitePlace F} (hw : w.IsReal) (m : GL (Fin 2) ℝ) :
    archComponent F w (glArch (𝓞 F) F (archRealGLAt hw m)) =
      glEquivOfRingEquiv (ringEquivRealOfIsReal hw).symm m := by
  rw [glArch_archRealGLAt, archComponent_archGLIncl_self]

theorem archComponent_glArch_archRealGLAt_of_ne {w w' : InfinitePlace F} (hw : w.IsReal) (hw' : w' ≠ w)
    (m : GL (Fin 2) ℝ) : archComponent F w' (glArch (𝓞 F) F (archRealGLAt hw m)) = 1 := by
  rw [glArch_archRealGLAt, archComponent_archGLIncl_of_ne F hw']

theorem glFin_archRealGLAt {w : InfinitePlace F} (hw : w.IsReal) (m : GL (Fin 2) ℝ) :
    glFin (𝓞 F) F (archRealGLAt hw m) = 1 :=
  glFin_adelicArchGLIncl F _

end Elem17

namespace Elem17

variable {F : Type} [Field F] [NumberField F]

theorem map_unipotentGL2 {A B : Type*} [CommRing A] [CommRing B] (f : A →+* B) (x : A) :
    Matrix.GeneralLinearGroup.map f (unipotentGL2 x) = unipotentGL2 (f x) := by
  ext i j
  change f ((unipotentGL2 x : Matrix (Fin 2) (Fin 2) A) i j) = (unipotentGL2 (f x) : Matrix (Fin 2) (Fin 2) B) i j
  rw [unipotentGL2_coe, unipotentGL2_coe]
  fin_cases i <;> fin_cases j <;> simp

theorem archComponent_glArch_unipotentGL2 (w : InfinitePlace F) (X : AdeleRing (𝓞 F) F) :
    archComponent F w (glArch (𝓞 F) F (unipotentGL2 X)) = unipotentGL2 (X.1 w) := by
  change Matrix.GeneralLinearGroup.map (archEval F w)
    (Matrix.GeneralLinearGroup.map (adeleArch (𝓞 F) F) (unipotentGL2 X)) = _
  rw [map_unipotentGL2, map_unipotentGL2]
  rfl

theorem glFin_unipotentGL2 (X : AdeleRing (𝓞 F) F) :
    glFin (𝓞 F) F (unipotentGL2 X) = unipotentGL2 X.2 := by
  change Matrix.GeneralLinearGroup.map (adeleFin (𝓞 F) F) (unipotentGL2 X) = _
  rw [map_unipotentGL2]
  rfl

theorem glEquivOfRingEquiv_unipotentGL2 {A B : Type*} [NormedField A] [NormedField B] (e : A ≃+* B) (x : A) :
    glEquivOfRingEquiv e (unipotentGL2 x) = unipotentGL2 (e x) := by
  refine Matrix.GeneralLinearGroup.ext fun i j => ?_
  rw [glEquivOfRingEquiv_apply_entry, unipotentGL2_coe, unipotentGL2_coe]
  fin_cases i <;> fin_cases j <;> simp

open scoped Classical in
open NumberField.InfinitePlace NumberField.InfinitePlace.Completion NumberField.StandardAddChar in

theorem stdAddChar_single_half (w : InfinitePlace F) (hw : w.IsReal) :
    stdAddChar F (show (AdeleRing (𝓞 F) F) from
      (Pi.single w ((ringEquivRealOfIsReal hw).symm (1 / 2)), 0)) = -1 := by
  classical
  show (adelicTraceData F).psiK _ = -1
  rw [AdelicTraceData.psiK_apply, AdelicTraceData.adelicTrace_apply, psiQ_apply]
  have hfin : (adelicTraceData F).traceFin
      ((show (AdeleRing (𝓞 F) F) from (Pi.single w ((ringEquivRealOfIsReal hw).symm (1 / 2)), 0))).2 = 0 := by
    show (adelicTraceData F).traceFin 0 = 0
    exact map_zero _
  have hinf : (adelicTraceData F).traceInf
      ((show (AdeleRing (𝓞 F) F) from (Pi.single w ((ringEquivRealOfIsReal hw).symm (1 / 2)), 0))).1 =
        algebraMap ℚ (InfiniteAdeleRing ℚ) (1 / 2 : ℚ) := by
    show traceInfHom F (Pi.single w ((ringEquivRealOfIsReal hw).symm (1 / 2))) = _
    rw [traceInfHom_apply]
    have hsum : infTraceSum F (Pi.single w ((ringEquivRealOfIsReal hw).symm (1 / 2))) = ((1 / 2 : ℚ) : ℝ) := by
      unfold infTraceSum
      rw [Finset.sum_eq_single w]
      · rw [Pi.single_eq_same, mult_isReal ⟨w, hw⟩]
        have hre : (extensionEmbedding w ((ringEquivRealOfIsReal hw).symm (1 / 2))).re = 1 / 2 := by
          rw [← extensionEmbeddingOfIsReal_apply hw, Complex.ofReal_re, ← ringEquivRealOfIsReal_apply,
            RingEquiv.apply_symm_apply]
        rw [hre]
        push_cast
        ring
      · intro w' _ hw'
        rw [Pi.single_eq_of_ne hw', map_zero, Complex.zero_re, mul_zero]
      · intro h; exact absurd (Finset.mem_univ w) h
    rw [hsum, ratArchLine_ratCast]
  rw [hfin, AddChar.map_zero_eq_one, mul_one, hinf, psiArch_algebraMap]
  have : (2 * Real.pi * Complex.I) * (((1 / 2 : ℚ)) : ℂ) = Real.pi * Complex.I := by
    push_cast; ring
  rw [this, Complex.exp_pi_mul_I]

end Elem17

end

open scoped Classical in
open Elem17 NumberField.InfinitePlace NumberField.InfinitePlace.Completion in
theorem solution
    (K : Type) [Field K] [NumberField K]
    (w : InfinitePlace K) (hw : w.IsReal) (a : (AdeleRing (𝓞 K) K)ˣ) (ha : ((a : (AdeleRing (𝓞 K) K))).2 = 1) (x : ℝ) :
    diagOne a * archRealGLAt hw (unipotentGL2 x) =
        unipotentGL2 (show (AdeleRing (𝓞 K) K) from (Pi.single w (((a : (AdeleRing (𝓞 K) K))).1 w *
            (InfinitePlace.Completion.ringEquivRealOfIsReal hw).symm x), 0)) * diagOne a ∧
      NumberField.StandardAddChar.stdAddChar K
        (show (AdeleRing (𝓞 K) K) from (Pi.single w ((InfinitePlace.Completion.ringEquivRealOfIsReal hw).symm (1 / 2)), 0)) = -1 := by
  classical
  refine ⟨?_, stdAddChar_single_half w hw⟩
  refine eq_of_glArch_eq_of_glFin_eq (glArch_ext fun w' => ?_) ?_
  · rw [map_mul, map_mul, map_mul, map_mul, archComponent_glArch_diagOne, archComponent_glArch_unipotentGL2]
    by_cases hww : w' = w
    · subst hww
      rw [archComponent_glArch_archRealGLAt_self, glEquivOfRingEquiv_unipotentGL2]
      refine Matrix.GeneralLinearGroup.ext fun i j => ?_
      rw [Units.val_mul, Units.val_mul, Matrix.mul_apply, Matrix.mul_apply, Fin.sum_univ_two, Fin.sum_univ_two,
        diagOne_coe_apply, diagOne_coe_apply, diagOne_coe_apply, diagOne_coe_apply,
        unipotentGL2_coe, unipotentGL2_coe]
      simp only [Units.coe_map]
      show _ = _
      fin_cases i <;> fin_cases j
      · simp
      · simp
        exact Or.inl rfl
      · simp
      · simp
    · rw [archComponent_glArch_archRealGLAt_of_ne hw hww, mul_one]
      have h0 : ((show (AdeleRing (𝓞 K) K) from (Pi.single w (((a : (AdeleRing (𝓞 K) K))).1 w *
          (InfinitePlace.Completion.ringEquivRealOfIsReal hw).symm x), 0))).1 w' = 0 := by
        show Pi.single (M := fun v : InfinitePlace K => v.Completion) w
          (((a : (AdeleRing (𝓞 K) K))).1 w * (ringEquivRealOfIsReal hw).symm x) w' = 0
        exact Pi.single_eq_of_ne hww _
      rw [h0, unipotentGL2_zero, one_mul]
  · rw [map_mul, map_mul, glFin_diagOne_of_snd_eq_one a ha, glFin_archRealGLAt, glFin_unipotentGL2]
    show (1 : GL (Fin 2) (FiniteAdeleRing (𝓞 K) K)) * 1 = unipotentGL2 0 * 1
    rw [unipotentGL2_zero]
