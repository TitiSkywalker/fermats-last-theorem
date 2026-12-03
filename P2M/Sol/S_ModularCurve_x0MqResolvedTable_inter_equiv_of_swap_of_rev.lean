import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
import Mathlib.GroupTheory.IsPerfect
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Tactic.ENatToNat
import Mathlib
import Definitions.Def_AlgebraicGeometry_MazurRapoportAppendixPicNeronCarriers
import Definitions.Def_ModularCurve_X0MqResolvedTable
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
namespace P2MW.S_ModularCurve_x0MqResolvedTable_inter_equiv_of_swap_of_rev

set_option autoImplicit false

open ModularCurve MazurRapoportAppendix
open scoped BigOperators

theorem solution
    {ι : Type*} [Fintype ι] [DecidableEq ι] (e : ι → ℕ)
    (Φ : X0MqComponents e ≃ X0MqComponents e)
    (hΦ0 : Φ (Sum.inl 0) = Sum.inl 1) (hΦ1 : Φ (Sum.inl 1) = Sum.inl 0)
    (hΦr : ∀ (x : ι) (k k' : Fin (e x - 1)), k.val + k'.val + 2 = e x → Φ (Sum.inr ⟨x, k⟩) = Sum.inr ⟨x, k'⟩)
    (a b : X0MqComponents e) :
    (x0MqResolvedTable e).inter (Φ a) (Φ b) = (x0MqResolvedTable e).inter a b := by

  have hr : ∀ (x : ι) (k : Fin (e x - 1)),
      Φ (Sum.inr ⟨x, k⟩) = Sum.inr ⟨x, ⟨e x - 2 - k.val, by have := k.isLt; omega⟩⟩ :=
    fun x k => hΦr x k _ (by have := k.isLt; simp only; omega)

  have hl : ∀ i : Fin 2, Φ (Sum.inl i) = Sum.inl (Fin.rev i) := by
    intro i
    fin_cases i
    · simpa using hΦ0
    · simpa using hΦ1

  have hadj : ∀ a b : X0MqComponents e, x0MqAdj e (Φ a) (Φ b) = x0MqAdj e a b := by
    intro a b
    rcases a with i | ⟨x, k⟩ <;> rcases b with j | ⟨y, l⟩
    · simp only [hl, x0MqAdj, ne_eq, Fin.rev_inj]
    · rw [hl, hr]
      have hl' := l.isLt
      simp only [x0MqAdj]
      congr 1
      apply propext
      fin_cases i <;> simp [Fin.ext_iff] <;> omega
    · rw [hl, hr]
      have hk := k.isLt
      simp only [x0MqAdj]
      congr 1
      apply propext
      fin_cases j <;> simp [Fin.ext_iff] <;> omega
    · rw [hr, hr]
      have hk := k.isLt
      have hl' := l.isLt
      simp only [x0MqAdj]
      congr 1
      apply propext
      constructor
      · rintro ⟨rfl, h⟩
        exact ⟨rfl, by omega⟩
      · rintro ⟨rfl, h⟩
        exact ⟨rfl, by omega⟩
  have hdiag : (∑ j', (x0MqAdj e (Φ a) j' : ℤ)) = ∑ j, (x0MqAdj e a j : ℤ) := by
    rw [← Φ.sum_comp]
    exact Finset.sum_congr rfl fun j _ => by rw [hadj]
  simp only [x0MqResolvedTable, hadj, Φ.injective.eq_iff, hdiag]
