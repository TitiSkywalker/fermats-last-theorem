import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Order.CompletePartialOrder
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
namespace P2MW.S_AutomorphicForm_formalBaseChange_formalBaseChange

set_option autoImplicit false
set_option maxHeartbeats 1600000
set_option synthInstance.maxHeartbeats 1600000

open NumberField IsDedekindDomain AutomorphicForm

theorem C6E4.satakePow_add_two_mul {R : Type*} [CommRing R] (s e : R) :
    ∀ n k : ℕ, satakePow (k + 2 * n) s e = satakePow n s e * satakePow (k + n) s e - e ^ n * satakePow k s e := by
  intro n
  induction n using Nat.twoStepInduction with
  | zero => intro k; simp; ring
  | one => intro k; rw [show k + 2 * 1 = k + 2 by ring, satakePow_add_two, satakePow_one, pow_one]
  | more n ih0 ih1 =>
    intro k
    have h1 := ih1 (k + 1)
    have h0 := ih0 (k + 2)
    rw [show k + 2 * (n + 2) = (k + 2 * n + 2) + 2 by ring, satakePow_add_two,
      show k + 2 * n + 2 + 1 = k + 1 + 2 * (n + 1) by ring, h1,
      show k + 2 * n + 2 = k + 2 + 2 * n by ring, h0, satakePow_add_two n,
      show k + 1 + (n + 1) = k + (n + 2) by ring, show k + 2 + n = k + (n + 2) by ring,
      satakePow_add_two k]
    ring

theorem C6E4.satakePow_satakePow {R : Type*} [CommRing R] (m n : ℕ) (s e : R) :
    satakePow m (satakePow n s e) (e ^ n) = satakePow (n * m) s e := by
  induction m using Nat.twoStepInduction with
  | zero => simp
  | one => simp
  | more m ih0 ih1 =>
    rw [satakePow_add_two, ih1, ih0, show n * (m + 2) = n * m + 2 * n by ring,
      C6E4.satakePow_add_two_mul s e n (n * m), show n * m + n = n * (m + 1) by ring]

theorem C6E4.formalBaseChange_formalBaseChange
    (F K M : Type) [Field F] [NumberField F] [Field K] [NumberField K] [Field M] [NumberField M]
    [Algebra (𝓞 F) (𝓞 K)] [Algebra.IsIntegral (𝓞 F) (𝓞 K)]
    [Algebra (𝓞 K) (𝓞 M)] [Algebra.IsIntegral (𝓞 K) (𝓞 M)]
    [Algebra (𝓞 F) (𝓞 M)] [Algebra.IsIntegral (𝓞 F) (𝓞 M)]
    [IsScalarTower (𝓞 F) (𝓞 K) (𝓞 M)]
    {R : Type*} [CommRing R] (π : HeckeEigensystem F R) :
    formalBaseChange K M (formalBaseChange F K π) = formalBaseChange F M π := by

  have hunder : ∀ 𝔓 : HeightOneSpectrum (𝓞 M), (𝔓.under (𝓞 K)).under (𝓞 F) = 𝔓.under (𝓞 F) := by
    intro 𝔓
    ext1
    exact Ideal.under_under 𝔓.asIdeal

  have hdeg : ∀ 𝔓 : HeightOneSpectrum (𝓞 M),
      (𝔓.under (𝓞 F)).asIdeal.inertiaDeg' 𝔓.asIdeal
        = ((𝔓.under (𝓞 K)).under (𝓞 F)).asIdeal.inertiaDeg' (𝔓.under (𝓞 K)).asIdeal
          * (𝔓.under (𝓞 K)).asIdeal.inertiaDeg' 𝔓.asIdeal := by
    intro 𝔓
    rw [hunder]
    haveI : (𝔓.under (𝓞 K)).asIdeal.LiesOver (𝔓.under (𝓞 F)).asIdeal := by
      rw [← hunder]; exact ⟨rfl⟩
    haveI : 𝔓.asIdeal.LiesOver (𝔓.under (𝓞 K)).asIdeal := ⟨rfl⟩
    haveI : 𝔓.asIdeal.LiesOver (𝔓.under (𝓞 F)).asIdeal := ⟨rfl⟩
    haveI := (𝔓.under (𝓞 F)).isMaximal
    exact Ideal.inertiaDeg_algebra_tower (𝔓.under (𝓞 F)).asIdeal (𝔓.under (𝓞 K)).asIdeal 𝔓.asIdeal

  unfold formalBaseChange
  congr 1
  · funext 𝔓
    simp only []
    rw [hdeg 𝔓, ← C6E4.satakePow_satakePow, hunder]
  · funext 𝔓
    simp only []
    rw [hdeg 𝔓, pow_mul, hunder]

theorem solution
    (F K M : Type) [Field F] [NumberField F] [Field K] [NumberField K] [Field M] [NumberField M]
    [Algebra (𝓞 F) (𝓞 K)] [Algebra.IsIntegral (𝓞 F) (𝓞 K)]
    [Algebra (𝓞 K) (𝓞 M)] [Algebra.IsIntegral (𝓞 K) (𝓞 M)]
    [Algebra (𝓞 F) (𝓞 M)] [Algebra.IsIntegral (𝓞 F) (𝓞 M)]
    [IsScalarTower (𝓞 F) (𝓞 K) (𝓞 M)]
    {R : Type*} [CommRing R] (π : HeckeEigensystem F R) :
    formalBaseChange K M (formalBaseChange F K π) = formalBaseChange F M π :=
  C6E4.formalBaseChange_formalBaseChange F K M π
