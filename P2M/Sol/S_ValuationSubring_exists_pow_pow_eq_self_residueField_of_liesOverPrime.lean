import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Geometry.RingedSpace.LocallyRingedSpace.ResidueField
import Mathlib
import Definitions.Def_ValuationSubring_ReduceAt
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
namespace P2MW.S_ValuationSubring_exists_pow_pow_eq_self_residueField_of_liesOverPrime
set_option autoImplicit false

theorem solution
    (A : ValuationSubring (AlgebraicClosure ℚ)) {q : ℕ} (hq : q.Prime) (hA : A.LiesOverPrime q)
    (a : IsLocalRing.ResidueField A) :
    ∃ r : ℕ, 0 < r ∧ a ^ q ^ r = a := by
  haveI : Fact q.Prime := ⟨hq⟩
  haveI : CharP (IsLocalRing.ResidueField A) q := ValuationSubring.charP_residueField_of_liesOverPrime_def hq hA
  letI : Algebra (ZMod q) (IsLocalRing.ResidueField A) := ZMod.algebra _ q
  haveI : Algebra.IsAlgebraic ℚ (AlgebraicClosure ℚ) := AlgebraicClosure.isAlgebraic ℚ
  obtain ⟨a₀, rfl⟩ := IsLocalRing.residue_surjective a
  have halg : IsAlgebraic (ZMod q) (IsLocalRing.residue A a₀) := ValuationSubring.isAlgebraic_residue A hq a₀
  have hint : IsIntegral (ZMod q) (IsLocalRing.residue A a₀) := halg.isIntegral
  set x : IsLocalRing.ResidueField A := IsLocalRing.residue A a₀ with hxdef
  haveI : FiniteDimensional (ZMod q) ↥(IntermediateField.adjoin (ZMod q) ({x} : Set (IsLocalRing.ResidueField A))) :=
    IntermediateField.adjoin.finiteDimensional hint
  haveI : Finite ↥(IntermediateField.adjoin (ZMod q) ({x} : Set (IsLocalRing.ResidueField A))) :=
    Module.finite_of_finite (ZMod q)
  letI : Fintype ↥(IntermediateField.adjoin (ZMod q) ({x} : Set (IsLocalRing.ResidueField A))) := Fintype.ofFinite _
  refine ⟨Module.finrank (ZMod q) ↥(IntermediateField.adjoin (ZMod q) ({x} : Set (IsLocalRing.ResidueField A))),
    Module.finrank_pos, ?_⟩
  have hmem : x ∈ IntermediateField.adjoin (ZMod q) ({x} : Set (IsLocalRing.ResidueField A)) :=
    IntermediateField.mem_adjoin_simple_self (ZMod q) x
  have h := FiniteField.pow_card (⟨x, hmem⟩ : ↥(IntermediateField.adjoin (ZMod q) ({x} : Set (IsLocalRing.ResidueField A))))
  rw [Module.card_eq_pow_finrank (K := ZMod q), ZMod.card] at h
  have h' := congrArg (fun z : ↥(IntermediateField.adjoin (ZMod q) ({x} : Set (IsLocalRing.ResidueField A))) =>
    (z : IsLocalRing.ResidueField A)) h
  simp only [SubmonoidClass.coe_pow] at h'
  exact h'
