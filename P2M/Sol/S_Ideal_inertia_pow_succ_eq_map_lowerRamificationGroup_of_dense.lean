import Mathlib
import Definitions.Def_Mathlib_RingTheory_Valuation_LowerRamificationGroup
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
namespace P2MW.S_Ideal_inertia_pow_succ_eq_map_lowerRamificationGroup_of_dense

set_option autoImplicit false

open scoped Pointwise

theorem solution
    {B : Type*} [CommRing B] {G : Type*} [Group G] [MulSemiringAction G B] (Q : Ideal B)
    {Γ : Type*} [Group Γ] (j : Γ →* G) (hj : ∀ σ : G, (∀ x ∈ Q, σ • x ∈ Q) → σ ∈ j.range)
    {R : Type*} [CommRing R] [IsLocalRing R] [MulSemiringAction Γ R]
    (f : B →+* R) (hf : ∀ (γ : Γ) (x : B), f (j γ • x) = γ • f x)
    (hcomap : ∀ n : ℕ, (IsLocalRing.maximalIdeal R ^ n).comap f = Q ^ n)
    (hdense : ∀ (n : ℕ) (y : R), ∃ x : B, y - f x ∈ IsLocalRing.maximalIdeal R ^ n) (i : ℕ) :
    (Q ^ (i + 1)).inertia G = (IsLocalRing.lowerRamificationGroup R Γ i).map j := by
  ext σ
  constructor
  · intro hσ
    have hσ' : ∀ x : B, σ • x - x ∈ Q ^ (i + 1) := hσ

    obtain ⟨γ, rfl⟩ : σ ∈ j.range := hj σ (fun x hx => by
      have h1 : σ • x - x ∈ Q := Ideal.pow_le_self (Nat.succ_ne_zero i) (hσ' x)
      have h2 : σ • x = (σ • x - x) + x := by abel
      rw [h2]
      exact Q.add_mem h1 hx)
    refine Subgroup.mem_map.mpr ⟨γ, ?_, rfl⟩
    rw [IsLocalRing.mem_lowerRamificationGroup]
    intro y
    obtain ⟨x, hx⟩ := hdense (i + 1) y
    have hy : y = f x + (y - f x) := by abel
    have h1 : γ • f x - f x ∈ IsLocalRing.maximalIdeal R ^ (i + 1) := by
      rw [← hf, ← map_sub, ← Ideal.mem_comap, hcomap]
      exact hσ' x
    have h2 : γ • (y - f x) - (y - f x) ∈ IsLocalRing.maximalIdeal R ^ (i + 1) := by
      refine Ideal.sub_mem _ ?_ hx
      rw [← IsLocalRing.pointwise_smul_maximalIdeal_pow γ (i + 1)]
      exact Ideal.smul_mem_pointwise_smul _ _ _ hx
    have h3 : γ • y - y = (γ • f x - f x) + (γ • (y - f x) - (y - f x)) := by
      conv_lhs => rw [hy]
      rw [smul_add]
      abel
    rw [h3]
    exact Ideal.add_mem _ h1 h2
  · intro hσ
    obtain ⟨γ, hγ, rfl⟩ := Subgroup.mem_map.mp hσ
    intro x
    change j γ • x - x ∈ Q ^ (i + 1)
    rw [← hcomap, Ideal.mem_comap, map_sub, hf]
    exact (IsLocalRing.mem_lowerRamificationGroup.mp hγ) (f x)
