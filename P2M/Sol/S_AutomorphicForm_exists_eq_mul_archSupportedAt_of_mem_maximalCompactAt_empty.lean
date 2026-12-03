import Mathlib.Algebra.Category.Semigrp.Basic
import Definitions.Def_AutomorphicForm_AdelicLsXi
import Definitions.Def_AutomorphicForm_CarrierPins
import Definitions.Def_NumberField_AdelicLevel
import Definitions.Def_AutomorphicForm_RowIsometryInvariance
import Definitions.Def_AutomorphicForm_AdelicMaximalCompact

import Definitions.Def_AutomorphicForm_ArchType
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
namespace P2MW.S_AutomorphicForm_exists_eq_mul_archSupportedAt_of_mem_maximalCompactAt_empty

set_option autoImplicit false

noncomputable section

namespace PEELW

open NumberField NumberField.AdelicLevel IsDedekindDomain AutomorphicForm AutomorphicForm.WindowedSiegel

variable (F : Type) [Field F] [NumberField F] (w : InfinitePlace F)

theorem gl_ext {g h : AdelicGL2 (𝓞 F) F} (h₁ : glArch (𝓞 F) F g = glArch (𝓞 F) F h)
    (h₂ : glFin (𝓞 F) F g = glFin (𝓞 F) F h) : g = h := by
  apply Units.ext
  ext i j
  apply Prod.ext
  · have := congrFun (congrFun (congrArg (fun m : GL (Fin 2) (InfiniteAdeleRing F) => (m : Matrix (Fin 2) (Fin 2) (InfiniteAdeleRing F))) h₁) i) j
    rwa [glArch_apply, glArch_apply] at this
  · have := congrFun (congrFun (congrArg (fun m : GL (Fin 2) (FiniteAdeleRing (𝓞 F) F) => (m : Matrix (Fin 2) (Fin 2) (FiniteAdeleRing (𝓞 F) F))) h₂) i) j
    rwa [glFin_apply, glFin_apply] at this

omit [NumberField F] in
theorem glArch_ext {g h : GL (Fin 2) (InfiniteAdeleRing F)}
    (H : ∀ w' : InfinitePlace F, archComponent F w' g = archComponent F w' h) : g = h := by
  refine Units.ext (Matrix.ext fun i j => funext fun w' => ?_)
  have := congrFun (congrFun (congrArg (fun m : GL (Fin 2) w'.Completion => (m : Matrix (Fin 2) (Fin 2) w'.Completion)) (H w')) i) j
  rwa [archComponent_apply, archComponent_apply] at this

variable (k : AdelicGL2 (𝓞 F) F)

def kOne : AdelicGL2 (𝓞 F) F := adelicArchGLInclAt F w (archComponent F w (glArch (𝓞 F) F k))

theorem glFin_kOne : glFin (𝓞 F) F (kOne F w k) = 1 := by
  rw [kOne, adelicArchGLInclAt, MonoidHom.comp_apply, glFin_adelicArchGLIncl]

theorem archComponent_kOne_self :
    archComponent F w (glArch (𝓞 F) F (kOne F w k)) = archComponent F w (glArch (𝓞 F) F k) := by
  rw [kOne, adelicArchGLInclAt, MonoidHom.comp_apply, glArch_adelicArchGLIncl, archComponent_archGLIncl_self]

theorem archComponent_kOne_of_ne {w' : InfinitePlace F} (hw : w' ≠ w) :
    archComponent F w' (glArch (𝓞 F) F (kOne F w k)) = 1 := by
  rw [kOne, adelicArchGLInclAt, MonoidHom.comp_apply, glArch_adelicArchGLIncl, archComponent_archGLIncl_of_ne _ hw]

theorem kOne_comm : kOne F w k * k = k * kOne F w k := by
  refine gl_ext F (glArch_ext F fun w' => ?_) ?_
  · simp only [map_mul]
    rcases eq_or_ne w' w with rfl | hw
    · rw [archComponent_kOne_self]
    · rw [archComponent_kOne_of_ne F _ k hw, one_mul, mul_one]
  · simp only [map_mul]
    rw [glFin_kOne, one_mul, mul_one]

theorem isRowIsometry_kOne (hk : k ∈ adelicMaximalCompact F) (w' : InfinitePlace F) :
    IsRowIsometry (archComponent F w' (glArch (𝓞 F) F (kOne F w k))) := by
  rcases eq_or_ne w' w with rfl | hw
  · rw [archComponent_kOne_self]; exact isRowIsometry_archComponent hk _
  · rw [archComponent_kOne_of_ne F _ k hw]; exact isRowIsometry_one

theorem kOne_mem (hk : k ∈ adelicMaximalCompact F) : kOne F w k ∈ adelicMaximalCompact F := by
  refine ⟨?_, isRowIsometry_kOne F w k hk⟩
  rw [glFin_kOne]; exact (finiteIntegralGL2 (𝓞 F) F).one_mem

theorem main (hk : k ∈ maximalCompactAt F ∅) :
    ∃ k₁ k₂ : AdelicGL2 (𝓞 F) F,
      k = k₁ * k₂ ∧ k₁ * k₂ = k₂ * k₁ ∧
      glFin (𝓞 F) F k₁ = 1 ∧
      (∀ w' : InfinitePlace F, w' ≠ w → archComponent F w' (glArch (𝓞 F) F k₁) = 1) ∧
      archComponent F w (glArch (𝓞 F) F k₁) = archComponent F w (glArch (𝓞 F) F k) ∧
      (∀ w' : InfinitePlace F, IsRowIsometry (archComponent F w' (glArch (𝓞 F) F k₁))) ∧
      k₂ ∈ maximalCompactAt F ∅ ∧ archComponent F w (glArch (𝓞 F) F k₂) = 1 := by
  have hk' := mem_maximalCompactAt_iff.mp hk
  refine ⟨kOne F w k, (kOne F w k)⁻¹ * k, (mul_inv_cancel_left _ _).symm, ?_, glFin_kOne F w k,
    fun w' hw => archComponent_kOne_of_ne F w k hw, archComponent_kOne_self F w k, isRowIsometry_kOne F w k hk'.1,
    ?_, ?_⟩
  · rw [mul_inv_cancel_left, mul_assoc, ← kOne_comm, ← mul_assoc, inv_mul_cancel, one_mul]
  · rw [mem_maximalCompactAt_iff]
    refine ⟨(adelicMaximalCompact F).mul_mem ((adelicMaximalCompact F).inv_mem (kOne_mem F w k hk'.1)) hk'.1,
      fun v hv => ?_⟩
    rw [map_mul, map_inv, map_mul, map_inv, glFin_kOne, map_one, inv_one, one_mul]
    exact hk'.2 v hv
  · rw [map_mul, map_inv, map_mul, map_inv, archComponent_kOne_self, inv_mul_cancel]

end PEELW

end

open MeasureTheory NumberField NumberField.AdelicHaar NumberField.AdelicLevel IsDedekindDomain
open AutomorphicForm AutomorphicForm.WindowedSiegel Filter Topology
open scoped NNReal

theorem solution
    (F : Type) [Field F] [NumberField F] (k : AdelicGL2 (𝓞 F) F) (_hk : k ∈ maximalCompactAt F ∅) (w : InfinitePlace F) :
    ∃ k₁ k₂ : AdelicGL2 (𝓞 F) F,
      k = k₁ * k₂ ∧ k₁ * k₂ = k₂ * k₁ ∧
      glFin (𝓞 F) F k₁ = 1 ∧
      (∀ w' : InfinitePlace F, w' ≠ w → archComponent F w' (glArch (𝓞 F) F k₁) = 1) ∧
      archComponent F w (glArch (𝓞 F) F k₁) = archComponent F w (glArch (𝓞 F) F k) ∧
      (∀ w' : InfinitePlace F, IsRowIsometry (archComponent F w' (glArch (𝓞 F) F k₁))) ∧
      k₂ ∈ maximalCompactAt F ∅ ∧ archComponent F w (glArch (𝓞 F) F k₂) = 1 := by
  exact PEELW.main F w k _hk
