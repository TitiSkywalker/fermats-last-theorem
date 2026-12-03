import Definitions.Def_ModularCurve_GenusNumerics
import Mathlib.Data.Int.Range
import Mathlib.FieldTheory.Finite.Basic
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
namespace P2MW.S_ModularCurve_nuThree_prime

open ModularCurve

theorem solution {p : ℕ} (hp : p.Prime) (hp3 : p ≠ 3) :
    nuThree p = if p % 3 = 1 then 2 else 0 := by
  haveI : Fact p.Prime := ⟨hp⟩
  haveI : Fact (Nat.Prime 3) := ⟨Nat.prime_three⟩
  have hord_iff : ∀ x : ZMod p, x ^ 2 + x + 1 = 0 ↔ orderOf x = 3 := by
    intro x
    constructor
    · intro hx
      refine orderOf_eq_prime ?_ ?_
      · linear_combination (x - 1) * hx
      · rintro rfl
        have h3 : (3 : ZMod p) = 0 := by linear_combination hx
        have hcast : ((3 : ℕ) : ZMod p) = 0 := by exact_mod_cast h3
        exact hp3 ((Nat.prime_dvd_prime_iff_eq hp Nat.prime_three).mp
          ((CharP.cast_eq_zero_iff (ZMod p) p 3).mp hcast))
    · intro hx
      have hx3 : x ^ 3 = 1 := by rw [← hx]; exact pow_orderOf_eq_one x
      have hx1 : x ≠ 1 := by rintro rfl; rw [orderOf_one] at hx; omega
      have hfac : (x - 1) * (x ^ 2 + x + 1) = 0 := by linear_combination hx3
      rcases mul_eq_zero.mp hfac with h | h
      · exact absurd (by linear_combination h : x = 1) hx1
      · exact h
  by_cases h1 : p % 3 = 1
  · rw [if_pos h1]
    have hdvd : 3 ∣ Fintype.card (ZMod p)ˣ := by
      rw [ZMod.card_units p]; have := hp.two_le; omega
    obtain ⟨u, hu⟩ := exists_prime_orderOf_dvd_card 3 hdvd
    have hζord : orderOf (u : ZMod p) = 3 := by rw [orderOf_units]; exact hu
    have hζ : (u : ZMod p) ^ 2 + (u : ZMod p) + 1 = 0 := (hord_iff _).mpr hζord
    set ζ := (u : ZMod p) with hζdef
    have hζ' : (-1 - ζ) ^ 2 + (-1 - ζ) + 1 = 0 := by linear_combination hζ
    have hne : ζ ≠ -1 - ζ := by
      intro hcontra
      have h3 : (3 : ZMod p) = 0 := by linear_combination 4 * hζ - (2 * ζ + 1) * hcontra
      have hcast : ((3 : ℕ) : ZMod p) = 0 := by exact_mod_cast h3
      exact hp3 ((Nat.prime_dvd_prime_iff_eq hp Nat.prime_three).mp
        ((CharP.cast_eq_zero_iff (ZMod p) p 3).mp hcast))
    show Nat.card {x : ZMod p // x ^ 2 + x + 1 = 0} = 2
    rw [Nat.card_eq_two_iff]
    refine ⟨⟨ζ, hζ⟩, ⟨-1 - ζ, hζ'⟩, ?_, ?_⟩
    · simp only [ne_eq, Subtype.mk.injEq]; exact hne
    · rw [Set.eq_univ_iff_forall]
      rintro ⟨x, hx⟩
      simp only [Set.mem_insert_iff, Set.mem_singleton_iff, Subtype.mk.injEq]
      have hfac : (x - ζ) * (x + ζ + 1) = 0 := by linear_combination hx - hζ
      rcases mul_eq_zero.mp hfac with hd | hd
      · exact Or.inl (by linear_combination hd)
      · exact Or.inr (by linear_combination hd)
  · rw [if_neg h1]
    have hempty : IsEmpty {x : ZMod p // x ^ 2 + x + 1 = 0} := by
      refine ⟨fun z => ?_⟩
      obtain ⟨x, hx⟩ := z
      have hord : orderOf x = 3 := (hord_iff x).mp hx
      have hx0 : x ≠ 0 := by
        rintro rfl; exact one_ne_zero (α := ZMod p) (by linear_combination hx)
      have hdvd : (3 : ℕ) ∣ p - 1 := by
        rw [← hord]; exact ZMod.orderOf_dvd_card_sub_one hx0
      have := hp.two_le; omega
    exact @Nat.card_of_isEmpty _ hempty
