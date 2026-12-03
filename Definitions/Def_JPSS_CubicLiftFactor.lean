import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.CategoryTheory.MarkovCategory.Positive
import Mathlib.LinearAlgebra.RootSystem.Defs
import Mathlib.RingTheory.WittVector.IsPoly
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Tactic.ReduceModChar
import Mathlib
import Definitions.Def_AutomorphicForm_FormalBaseChange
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

set_option autoImplicit false

open IsDedekindDomain NumberField Polynomial

noncomputable section

namespace AutomorphicForm

variable {R : Type*} [CommRing R]

def gl3LFactorPoly (e1 e2 e3 : R) : Polynomial R :=
  1 - C e1 * X + C e2 * X ^ 2 - C e3 * X ^ 3

@[simp] theorem gl3LFactorPoly_def (e1 e2 e3 : R) :
    gl3LFactorPoly e1 e2 e3 = 1 - C e1 * X + C e2 * X ^ 2 - C e3 * X ^ 3 := rfl

@[simp] theorem coeff_zero_gl3LFactorPoly (e1 e2 e3 : R) :
    (gl3LFactorPoly e1 e2 e3).coeff 0 = 1 := by
  simp [gl3LFactorPoly, coeff_one, coeff_X_pow]

@[simp] theorem coeff_one_gl3LFactorPoly (e1 e2 e3 : R) :
    (gl3LFactorPoly e1 e2 e3).coeff 1 = -e1 := by
  simp [gl3LFactorPoly, coeff_one, coeff_C_mul, coeff_X_pow]

@[simp] theorem coeff_two_gl3LFactorPoly (e1 e2 e3 : R) :
    (gl3LFactorPoly e1 e2 e3).coeff 2 = e2 := by
  simp [gl3LFactorPoly, coeff_one, coeff_C_mul, coeff_X_pow]

@[simp] theorem coeff_three_gl3LFactorPoly (e1 e2 e3 : R) :
    (gl3LFactorPoly e1 e2 e3).coeff 3 = -e3 := by
  simp [gl3LFactorPoly, coeff_one, coeff_C_mul, coeff_X_pow]

theorem gl3LFactorPoly_inj {e1 e2 e3 e1' e2' e3' : R}
    (h : gl3LFactorPoly e1 e2 e3 = gl3LFactorPoly e1' e2' e3') :
    e1 = e1' ∧ e2 = e2' ∧ e3 = e3' := by
  refine ⟨?_, ?_, ?_⟩
  · have := congrArg (·.coeff 1) h
    simp only [coeff_one_gl3LFactorPoly] at this; exact neg_injective this
  · have := congrArg (·.coeff 2) h
    simpa only [coeff_two_gl3LFactorPoly] using this
  · have := congrArg (·.coeff 3) h
    simp only [coeff_three_gl3LFactorPoly] at this; exact neg_injective this

section Factor

variable (R : Type*) [CommRing R]
  (F K : Type) [Field F] [NumberField F] [Field K] [NumberField K]
  [Algebra (𝓞 F) (𝓞 K)] [Algebra.IsIntegral (𝓞 F) (𝓞 K)]

structure JPSSConverseFactored where

  notion : CuspidalityNotion R

  cubicDeg : ∃ S : Finset (HeightOneSpectrum (𝓞 K)), IsDegreeThreeOutside F K S

  ConverseHyp : HeckeEigensystem K R → Prop

  jl_converse : ∀ Φ : HeckeEigensystem K R, ConverseHyp Φ →
    notion.IsCusp K Φ ∨ Φ.IsConstantOnFibers F

  formalLift_converseHyp : ∀ π : HeckeEigensystem F R, notion.IsCusp F π →
    ConverseHyp (formalBaseChange F K π)

variable {R F K}

variable (R F K)

structure JPSSGL3Factored extends JPSSConverseFactored R F K where

  IsGL3Automorphic : (HeightOneSpectrum (𝓞 F) → R × R × R) → Prop

  RankinNice : HeckeEigensystem F R → (HeightOneSpectrum (𝓞 F) → R × R × R) → Prop

  IsIrreducibleInduced : (HeightOneSpectrum (𝓞 K) → R) → Prop

  gl3_induction : ∀ χ : HeightOneSpectrum (𝓞 K) → R, IsIrreducibleInduced χ →
    ∃ σ : HeightOneSpectrum (𝓞 F) → R × R × R, IsGL3Automorphic σ

  rankin_nice : ∀ π : HeckeEigensystem F R, notion.IsCusp F π →
    ∀ σ, IsGL3Automorphic σ → RankinNice π σ

  euler_compare : ∀ π : HeckeEigensystem F R,
    (∀ χ : HeightOneSpectrum (𝓞 K) → R, IsIrreducibleInduced χ →
        ∃ σ, IsGL3Automorphic σ ∧ RankinNice π σ) →
    ConverseHyp (formalBaseChange F K π)

  formalLift_converseHyp_eq : ∀ π hπ,
    formalLift_converseHyp π hπ =
      euler_compare π (fun χ hirr =>
        let ⟨σ, hσ⟩ := gl3_induction χ hirr; ⟨σ, hσ, rankin_nice π hπ σ hσ⟩)

variable {R F K}

end Factor

section SAT

variable (R : Type*) [CommRing R]
  (F K : Type) [Field F] [NumberField F] [Field K] [NumberField K]
  [Algebra (𝓞 F) (𝓞 K)] [Algebra.IsIntegral (𝓞 F) (𝓞 K)]

end SAT

end AutomorphicForm

end
