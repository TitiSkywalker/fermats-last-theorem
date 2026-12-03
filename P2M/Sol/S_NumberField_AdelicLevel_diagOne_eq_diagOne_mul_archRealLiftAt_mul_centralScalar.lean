import Definitions.Def_NumberField_AdelicBox
import Mathlib.Algebra.Order.Archimedean.Real.Hom
import Mathlib.NumberTheory.NumberField.Completion.Ramification
import Definitions.Def_AutomorphicForm_ConstantTerm
import Definitions.Def_AutomorphicForm_WindowedSiegelSet
import Definitions.Def_AutomorphicForm_ArchDerivCasimir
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
namespace P2MW.S_NumberField_AdelicLevel_diagOne_eq_diagOne_mul_archRealLiftAt_mul_centralScalar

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

theorem map_scalar {A B : Type*} [CommRing A] [CommRing B] (f : A →+* B) (a : Aˣ) :
    Matrix.GeneralLinearGroup.map f (Matrix.GeneralLinearGroup.scalar (Fin 2) a) =
      Matrix.GeneralLinearGroup.scalar (Fin 2) (Units.map f.toMonoidHom a) := by
  ext i j
  change f ((Matrix.scalar (Fin 2) (a : A)) i j) = (Matrix.scalar (Fin 2) ((Units.map f.toMonoidHom a : Bˣ) : B)) i j
  rw [Matrix.scalar_apply, Matrix.scalar_apply, Matrix.diagonal_apply, Matrix.diagonal_apply]
  split_ifs
  · rfl
  · exact map_zero f

theorem scalar_coe_apply {A : Type*} [CommRing A] (a : Aˣ) (i j : Fin 2) :
    ((Matrix.GeneralLinearGroup.scalar (Fin 2) a : GL (Fin 2) A) : Matrix (Fin 2) (Fin 2) A) i j =
      if i = j then (a : A) else 0 := by
  change (Matrix.scalar (Fin 2) (a : A)) i j = _
  rw [Matrix.scalar_apply, Matrix.diagonal_apply]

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

theorem archComponent_glArch_centralScalar (w : InfinitePlace F) (z : (AdeleRing (𝓞 F) F)ˣ) :
    archComponent F w (glArch (𝓞 F) F (centralScalar (𝓞 F) F z)) =
      Matrix.GeneralLinearGroup.scalar (Fin 2)
        (Units.map (archEval F w).toMonoidHom (Units.map (adeleArch (𝓞 F) F).toMonoidHom z)) := by
  change Matrix.GeneralLinearGroup.map (archEval F w)
    (Matrix.GeneralLinearGroup.map (adeleArch (𝓞 F) F) (Matrix.GeneralLinearGroup.scalar (Fin 2) z)) = _
  rw [map_scalar, map_scalar]

theorem glFin_centralScalar_of_snd_eq_one (z : (AdeleRing (𝓞 F) F)ˣ) (hz : ((z : AdeleRing (𝓞 F) F)).2 = 1) :
    glFin (𝓞 F) F (centralScalar (𝓞 F) F z) = 1 := by
  change Matrix.GeneralLinearGroup.map (adeleFin (𝓞 F) F) (Matrix.GeneralLinearGroup.scalar (Fin 2) z) = 1
  rw [map_scalar]
  have : Units.map (adeleFin (𝓞 F) F).toMonoidHom z = 1 := Units.ext hz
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

end

open Elem17 NumberField.InfinitePlace NumberField.InfinitePlace.Completion in
theorem solution
    (K : Type) [Field K] [NumberField K]
    (w : InfinitePlace K) (hw : w.IsReal) (ε : ℝ) (hε : ε = 1 ∨ ε = -1) (u : ℝ) (hu : 0 < u)
    (a b' z : (AdeleRing (𝓞 K) K)ˣ)
    (ha : ((a : (AdeleRing (𝓞 K) K))).2 = 1) (hb' : ((b' : (AdeleRing (𝓞 K) K))).2 = 1) (hz : ((z : (AdeleRing (𝓞 K) K))).2 = 1)
    (hab : ∀ w' : InfinitePlace K, w' ≠ w → ((a : (AdeleRing (𝓞 K) K))).1 w' = ((b' : (AdeleRing (𝓞 K) K))).1 w')
    (hbw : ((b' : (AdeleRing (𝓞 K) K))).1 w = 1)
    (haw : InfinitePlace.Completion.ringEquivRealOfIsReal hw (((a : (AdeleRing (𝓞 K) K))).1 w) = ε * u)
    (hzw' : ∀ w' : InfinitePlace K, w' ≠ w → ((z : (AdeleRing (𝓞 K) K))).1 w' = 1)
    (hzw : InfinitePlace.Completion.ringEquivRealOfIsReal hw (((z : (AdeleRing (𝓞 K) K))).1 w) = Real.sqrt u) :
    diagOne a = diagOne b' * archRealLiftAt hw (Matrix.of.symm !![ε * Real.sqrt u, 0; 0, (Real.sqrt u)⁻¹]) *
        centralScalar (𝓞 K) K z ∧
      archComponent K w (glArch (𝓞 K) K (diagOne b')) = 1 := by
  have hsq : Real.sqrt u ≠ 0 := (Real.sqrt_pos.mpr hu).ne'
  have hε0 : ε ≠ 0 := by rcases hε with rfl | rfl <;> norm_num
  have hA : Matrix.of (Matrix.of.symm !![ε * Real.sqrt u, 0; 0, (Real.sqrt u)⁻¹]) =
      !![ε * Real.sqrt u, 0; 0, (Real.sqrt u)⁻¹] := Equiv.apply_symm_apply _ _
  have hdet : (Matrix.of (Matrix.of.symm !![ε * Real.sqrt u, 0; 0, (Real.sqrt u)⁻¹])).det ≠ 0 := by
    rw [hA, Matrix.det_fin_two_of]
    simp only [zero_mul, sub_zero]
    exact mul_ne_zero (mul_ne_zero hε0 hsq) (inv_ne_zero hsq)
  rw [archRealLiftAt_of_det_ne_zero hw hdet]
  set m : GL (Fin 2) ℝ := Matrix.GeneralLinearGroup.mkOfDetNeZero _ hdet with hm
  have hmij : ∀ i j, (m : Matrix (Fin 2) (Fin 2) ℝ) i j = !![ε * Real.sqrt u, 0; 0, (Real.sqrt u)⁻¹] i j := by
    intro i j
    show (Matrix.of (Matrix.of.symm !![ε * Real.sqrt u, 0; 0, (Real.sqrt u)⁻¹])) i j = _
    rw [hA]

  have hbcomp : archComponent K w (glArch (𝓞 K) K (diagOne b')) = 1 := by
    rw [archComponent_glArch_diagOne]
    have : Units.map (archEval K w).toMonoidHom (Units.map (adeleArch (𝓞 K) K).toMonoidHom b') = 1 :=
      Units.ext hbw
    rw [this, map_one]
  refine ⟨?_, hbcomp⟩
  refine eq_of_glArch_eq_of_glFin_eq (glArch_ext fun w' => ?_) ?_
  · rw [map_mul, map_mul, map_mul, map_mul]
    by_cases hww : w' = w
    · subst hww
      rw [hbcomp, one_mul, archComponent_glArch_archRealGLAt_self, archComponent_glArch_diagOne,
        archComponent_glArch_centralScalar]
      refine Matrix.GeneralLinearGroup.ext fun i j => ?_
      rw [Units.val_mul, Matrix.mul_apply, Fin.sum_univ_two, diagOne_coe_apply,
        glEquivOfRingEquiv_apply_entry, glEquivOfRingEquiv_apply_entry, hmij, hmij,
        scalar_coe_apply, scalar_coe_apply]
      simp only [Units.coe_map]
      fin_cases i <;> fin_cases j
      · show ((a : AdeleRing (𝓞 K) K)).1 w' = _
        simp
        apply (ringEquivRealOfIsReal hw).injective
        rw [haw]
        simp only [map_mul, map_inv₀, RingEquiv.apply_symm_apply]
        rw [show (ringEquivRealOfIsReal hw) ((archEval K w') ((adeleArch (𝓞 K) K) ↑z)) = Real.sqrt u from hzw,
          mul_assoc, Real.mul_self_sqrt hu.le]
      · show (0 : w'.Completion) = _
        simp
      · show (0 : w'.Completion) = _
        simp
      · show (1 : w'.Completion) = _
        simp
        apply (ringEquivRealOfIsReal hw).injective
        simp only [map_mul, map_inv₀, map_one, RingEquiv.apply_symm_apply]
        rw [show (ringEquivRealOfIsReal hw) ((archEval K w') ((adeleArch (𝓞 K) K) ↑z)) = Real.sqrt u from hzw,
          inv_mul_cancel₀ hsq]
    · rw [archComponent_glArch_archRealGLAt_of_ne hw hww, mul_one, archComponent_glArch_diagOne,
        archComponent_glArch_diagOne, archComponent_glArch_centralScalar]
      have hz1 : Units.map (archEval K w').toMonoidHom (Units.map (adeleArch (𝓞 K) K).toMonoidHom z) = 1 :=
        Units.ext (hzw' w' hww)
      rw [hz1, map_one, mul_one]
      congr 1
      exact Units.ext (hab w' hww)
  · rw [map_mul, map_mul, glFin_diagOne_of_snd_eq_one a ha, glFin_diagOne_of_snd_eq_one b' hb',
      glFin_archRealGLAt, glFin_centralScalar_of_snd_eq_one z hz, one_mul, one_mul]
