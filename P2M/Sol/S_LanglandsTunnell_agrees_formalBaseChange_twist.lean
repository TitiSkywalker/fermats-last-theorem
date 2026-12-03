import Definitions.Def_LanglandsTunnell_BcWeight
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
import Definitions.Def_AutomorphicForm_FormalBaseChange
import Mathlib.Algebra.Category.MonCat.FilteredColimits
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.CategoryTheory.Limits.Shapes.ConcreteCategory
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.GroupTheory.Nilpotent
import Mathlib.GroupTheory.SpecificGroups.KleinFour
import Mathlib.LinearAlgebra.RootSystem.Defs
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.WittVector.IsPoly
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Tactic.ReduceModChar
namespace P2MW.S_LanglandsTunnell_agrees_formalBaseChange_twist

set_option autoImplicit false

open NumberField IsDedekindDomain Matrix AutomorphicForm

private theorem ta_sq {R : Type*} [CommRing R] (A : Matrix (Fin 2) (Fin 2) R) :
    A * A = A.trace • A - A.det • (1 : Matrix (Fin 2) (Fin 2) R) := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [Matrix.mul_apply, Fin.sum_univ_two, Matrix.trace_fin_two, Matrix.det_fin_two] <;> ring

private theorem ta_pow_add_two {R : Type*} [CommRing R] (A : Matrix (Fin 2) (Fin 2) R) (k : ℕ) :
    A ^ (k + 2) = A.trace • A ^ (k + 1) - A.det • A ^ k := by
  rw [pow_add, pow_two, ta_sq, mul_sub, Matrix.mul_smul, Matrix.mul_smul, mul_one, ← pow_succ]

private theorem ta_satakePow_trace_det {R : Type*} [CommRing R] (A : Matrix (Fin 2) (Fin 2) R) :
    ∀ k : ℕ, satakePow k A.trace A.det = (A ^ k).trace
  | 0 => by simp [Matrix.trace_one]
  | 1 => by simp
  | (k + 2) => by
    rw [satakePow_add_two, ta_satakePow_trace_det A (k + 1), ta_satakePow_trace_det A k,
      ta_pow_add_two, Matrix.trace_sub, Matrix.trace_smul, Matrix.trace_smul, smul_eq_mul, smul_eq_mul]

private def ta_companion {R : Type*} [CommRing R] (s e : R) : Matrix (Fin 2) (Fin 2) R :=
  !![0, -e; 1, s]

private theorem ta_trace_companion {R : Type*} [CommRing R] (s e : R) : (ta_companion s e).trace = s := by
  simp [ta_companion, Matrix.trace_fin_two]

private theorem ta_det_companion {R : Type*} [CommRing R] (s e : R) : (ta_companion s e).det = e := by
  simp [ta_companion, Matrix.det_fin_two]

private theorem ta_satakePow_eq_trace_companion_pow {R : Type*} [CommRing R] (k : ℕ) (s e : R) :
    satakePow k s e = (ta_companion s e ^ k).trace := by
  rw [← ta_satakePow_trace_det (ta_companion s e) k, ta_trace_companion, ta_det_companion]

private theorem ta_satakePow_smul {R : Type*} [CommRing R] (k : ℕ) (c s e : R) :
    satakePow k (c * s) (c ^ 2 * e) = c ^ k * satakePow k s e := by
  have htr : (c • ta_companion s e).trace = c * s := by
    rw [Matrix.trace_smul, ta_trace_companion, smul_eq_mul]
  have hdet : (c • ta_companion s e).det = c ^ 2 * e := by
    rw [Matrix.det_smul, ta_det_companion, Fintype.card_fin]
  rw [← htr, ← hdet, ta_satakePow_trace_det, smul_pow, Matrix.trace_smul, smul_eq_mul,
    ← ta_satakePow_eq_trace_companion_pow]

private theorem ta_formalBaseChange_twist_a (F K : Type) [Field F] [NumberField F] [Field K] [NumberField K]
    [Algebra (𝓞 F) (𝓞 K)] [Algebra.IsIntegral (𝓞 F) (𝓞 K)] {R : Type*} [CommRing R]
    (π : HeckeEigensystem F R) (χ : HeightOneSpectrum (𝓞 F) → R) (𝔓 : HeightOneSpectrum (𝓞 K)) :
    (formalBaseChange F K (π.twist χ)).a 𝔓
      = ((formalBaseChange F K π).twist (LanglandsTunnell.bcWeight F K χ)).a 𝔓 := by
  rw [formalBaseChange_a, HeckeEigensystem.twist_a, HeckeEigensystem.twist_b, ta_satakePow_smul,
    HeckeEigensystem.twist_a, formalBaseChange_a, LanglandsTunnell.bcWeight_apply]

private theorem ta_formalBaseChange_twist_b (F K : Type) [Field F] [NumberField F] [Field K] [NumberField K]
    [Algebra (𝓞 F) (𝓞 K)] [Algebra.IsIntegral (𝓞 F) (𝓞 K)] {R : Type*} [CommRing R]
    (π : HeckeEigensystem F R) (χ : HeightOneSpectrum (𝓞 F) → R) (𝔓 : HeightOneSpectrum (𝓞 K)) :
    (formalBaseChange F K (π.twist χ)).b 𝔓
      = ((formalBaseChange F K π).twist (LanglandsTunnell.bcWeight F K χ)).b 𝔓 := by
  rw [formalBaseChange_b, HeckeEigensystem.twist_b, mul_pow, ← pow_mul, HeckeEigensystem.twist_b,
    formalBaseChange_b, LanglandsTunnell.bcWeight_apply, ← pow_mul, mul_comm 2]

theorem solution (F K : Type) [Field F] [NumberField F] [Field K] [NumberField K]
    [Algebra (𝓞 F) (𝓞 K)] [Algebra.IsIntegral (𝓞 F) (𝓞 K)] {R : Type*} [CommRing R]
    (π : HeckeEigensystem F R) (χ : HeightOneSpectrum (𝓞 F) → R) :
    HeckeEigensystem.AgreesAwayFromFinite (formalBaseChange F K (π.twist χ))
      ((formalBaseChange F K π).twist (LanglandsTunnell.bcWeight F K χ)) :=
  ⟨∅, fun 𝔓 _ => ⟨ta_formalBaseChange_twist_a F K π χ 𝔓, ta_formalBaseChange_twist_b F K π χ 𝔓⟩⟩
