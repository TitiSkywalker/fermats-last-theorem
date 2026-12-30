module
public import Definitions.Def_GaloisRep_TameCharacter
import Mathlib.Data.Rat.Floor
import Mathlib.Algebra.Order.Round
import Lean.Compiler.LCNF.Main
import Lean.Elab.AssertExists
import Lean.Elab.BinderPredicates
import Lean.Elab.BuiltinCommand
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
import Lean.Elab.BuiltinTerm
import Lean.Elab.CheckTactic
import Lean.Elab.Command.WithWeakNamespace
import Lean.Elab.ConfigEval.Builtins
import Lean.Elab.Declaration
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
import Lean.Elab.Tactic.Calc
import Lean.Elab.Tactic.Cbv
import Lean.Elab.Tactic.CbvSimproc
import Lean.Elab.Tactic.Classical
import Lean.Elab.Tactic.Congr
import Lean.Elab.Tactic.Conv.Cbv
import Lean.Elab.Tactic.Conv.Change
import Lean.Elab.Tactic.Conv.Congr
import Lean.Elab.Tactic.Conv.Delta
import Lean.Elab.Tactic.Conv.Lets
import Lean.Elab.Tactic.Conv.Pattern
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
import Lean.Elab.Tactic.Ext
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
import Lean.Elab.Tactic.Omega.Frontend
import Lean.Elab.Tactic.RCases
import Lean.Elab.Tactic.Repeat
import Lean.Elab.Tactic.Rewrites
import Lean.Elab.Tactic.Rfl
import Lean.Elab.Tactic.Show
import Lean.Elab.Tactic.ShowTerm
import Lean.Elab.Tactic.SimpArith
import Lean.Elab.Tactic.Simpa
import Lean.Elab.Tactic.Simproc
import Lean.Elab.Tactic.SolveByElim
import Lean.Elab.Tactic.Symm
import Lean.Elab.Time
import Lean.Compiler.LCNF.CompilerM
import Lean.Elab.BuiltinDo.Basic
import Lean.Elab.BuiltinDo.Forward
import Lean.Elab.Calc
import Lean.Elab.MutualDef
import Lean.Elab.MutualInductive
import Lean.Elab.Notation
import Lean.Elab.StructInstHint
import Lean.Elab.Tactic.BVDecide.BVCheck
import Lean.Elab.Tactic.Change
import Lean.Elab.Tactic.Conv.Simp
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
import Lean.Elab.Tactic.Induction
import Lean.Elab.Tactic.Lets
import Lean.Elab.Tactic.Omega.Core
import Lean.Elab.Tactic.Unfold
import Lean.Linter.MissingDocs
import Lean.Meta.CheckTactic
import Lean.Meta.Tactic
import Lean.Meta.Tactic.Cbv.CbvSimproc
import Lean.Server.CodeActions.Attr
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_ValuationSubring_tameCharacter_pow_left

namespace DichTameRows

open ValuationSubring
open scoped Pointwise

variable (P : ValuationSubring (AlgebraicClosure ℚ))

private theorem tameCharacter_of_mem (π : AlgebraicClosure ℚ) (σ : AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ)
    (h : σ π / π ∈ P) : P.tameCharacter π σ = IsLocalRing.residue P ⟨σ π / π, h⟩ := by
  unfold ValuationSubring.tameCharacter
  exact dif_pos h

private theorem tameCharacter_of_not_mem (π : AlgebraicClosure ℚ) (σ : AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ)
    (h : σ π / π ∉ P) : P.tameCharacter π σ = 0 := by
  unfold ValuationSubring.tameCharacter
  exact dif_neg h

private theorem tameCharacter_pow_left_of_mem (π : AlgebraicClosure ℚ) {σ : AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ}
    (hσπ : σ π / π ∈ P) (m : ℕ) :
    P.tameCharacter (π ^ m) σ = P.tameCharacter π σ ^ m := by
  have hq : σ (π ^ m) / π ^ m = (σ π / π) ^ m := by rw [map_pow, div_pow]
  have hmem : σ (π ^ m) / π ^ m ∈ P := by
    rw [hq]
    exact pow_mem hσπ m
  rw [tameCharacter_of_mem P _ _ hmem, tameCharacter_of_mem P _ _ hσπ, ← map_pow]
  congr 1
  exact Subtype.ext (by simp only; exact hq)

private theorem pow_not_mem {u : AlgebraicClosure ℚ} (hu : u ∉ P) {m : ℕ} (hm : 0 < m) : u ^ m ∉ P := by
  have hu0 : u ≠ 0 := by
    rintro rfl
    exact hu (ValuationSubring.zero_mem P)
  have hinv : u⁻¹ ∈ P := (P.mem_or_inv_mem u).resolve_left hu
  have hmax : (⟨u⁻¹, hinv⟩ : P) ∈ IsLocalRing.maximalIdeal P :=
    coe_mem_nonunits_iff.mp ((mem_nonunits_iff_or P).mpr (Or.inr (by rwa [inv_inv])))
  have hpow : (⟨u⁻¹, hinv⟩ : P) ^ m ∈ IsLocalRing.maximalIdeal P :=
    Ideal.pow_mem_of_mem _ hmax m hm
  have hnu : ((⟨u⁻¹, hinv⟩ : P) ^ m : P).1 ∈ P.nonunits := coe_mem_nonunits_iff.mpr hpow
  rw [SubmonoidClass.coe_pow] at hnu
  change (u⁻¹) ^ m ∈ P.nonunits at hnu
  rcases (mem_nonunits_iff_or P).mp hnu with h | h
  · exact absurd h (pow_ne_zero m (inv_ne_zero hu0))
  · rwa [inv_pow, inv_inv] at h

private theorem tameCharacter_pow_left (π : AlgebraicClosure ℚ) (σ : AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ)
    (m : ℕ) : P.tameCharacter (π ^ m) σ = P.tameCharacter π σ ^ m := by
  by_cases hσπ : σ π / π ∈ P
  · exact tameCharacter_pow_left_of_mem P π hσπ m
  rcases Nat.eq_zero_or_pos m with rfl | hm
  · have h1 : σ (π ^ 0) / π ^ 0 ∈ P := by
      rw [pow_zero, map_one, div_one]
      exact ValuationSubring.one_mem P
    rw [tameCharacter_of_mem P _ _ h1, pow_zero (P.tameCharacter π σ), ← map_one (IsLocalRing.residue P)]
    congr 1
    exact Subtype.ext (by change σ (π ^ 0) / π ^ 0 = 1; rw [pow_zero, map_one, div_one])
  · have hq : σ (π ^ m) / π ^ m = (σ π / π) ^ m := by rw [map_pow, div_pow]
    have hnot : σ (π ^ m) / π ^ m ∉ P := by
      rw [hq]
      exact pow_not_mem P hσπ hm
    rw [tameCharacter_of_not_mem P _ _ hnot, tameCharacter_of_not_mem P _ _ hσπ, zero_pow hm.ne']

end DichTameRows

theorem solution
    (P : ValuationSubring (AlgebraicClosure ℚ)) (π : AlgebraicClosure ℚ)
    (σ : AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ)
    (m : ℕ) : P.tameCharacter (π ^ m) σ = P.tameCharacter π σ ^ m :=
  DichTameRows.tameCharacter_pow_left P π σ m
