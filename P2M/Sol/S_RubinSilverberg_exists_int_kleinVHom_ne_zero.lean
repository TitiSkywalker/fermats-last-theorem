module
import Mathlib.Algebra.Polynomial.Roots
public import Definitions.Def_EllipticCurve_RubinSilverbergFamily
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
import Std.Time.DateTime.Timestamp
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_RubinSilverberg_exists_int_kleinVHom_ne_zero

open Polynomial RubinSilverberg

namespace Slope

variable {K : Type*} [Field K] [CharZero K]

theorem map_kleinVHom {R S : Type*} [CommRing R] [CommRing S] (f : R →+* S) (n d : R) :
    f (kleinVHom n d) = kleinVHom (f n) (f d) := by
  simp [kleinVHom, map_add, map_mul, map_pow, map_ofNat]

theorem kleinVHom_smul_row {R : Type*} [CommRing R] (c n d : R) : kleinVHom (c * n) (c * d) = c ^ 12 * kleinVHom n d := by
  unfold kleinVHom; ring

theorem exists_int_kleinVHom_ne_zero (β γ u₀ : K) (hV : kleinV u₀ ≠ 0) :
    ∃ l : ℤ, kleinVHom (β + l * u₀) (γ + l) ≠ 0 := by
  classical

  set r : K[X] := kleinVHom (C u₀ + C β * X) (1 + C γ * X) with hr
  have hr0 : r.eval 0 = kleinV u₀ := by
    rw [hr, ← coe_evalRingHom, map_kleinVHom]
    simp [kleinVHom, kleinV]
  have hrne : r ≠ 0 := fun h ↦ hV (by rw [← hr0, h, eval_zero])

  have hinj : Function.Injective (fun n : ℕ ↦ ((n + 1 : ℕ) : K)⁻¹) := by
    intro m n hmn
    have := inv_injective hmn
    exact_mod_cast (Nat.succ_injective (Nat.cast_injective this) : m = n)
  obtain ⟨n, hn⟩ : ∃ n : ℕ, ((n + 1 : ℕ) : K)⁻¹ ∉ r.roots.toFinset := by
    by_contra h
    push Not at h
    exact not_injective_infinite_finite (fun n : ℕ ↦ (⟨_, h n⟩ : r.roots.toFinset))
      (fun m n hmn ↦ hinj (congrArg Subtype.val hmn))
  rw [Multiset.mem_toFinset, mem_roots hrne, IsRoot.def] at hn
  refine ⟨(n + 1 : ℕ), ?_⟩
  set L : K := ((n + 1 : ℕ) : K) with hL
  have hL0 : L ≠ 0 := by rw [hL]; exact_mod_cast Nat.succ_ne_zero n
  have e : kleinVHom (β + ((n + 1 : ℕ) : ℤ) * u₀) (γ + ((n + 1 : ℕ) : ℤ)) = L ^ 12 * r.eval L⁻¹ := by
    rw [hr, ← coe_evalRingHom, map_kleinVHom, coe_evalRingHom]
    simp only [eval_add, eval_mul, eval_C, eval_X, eval_one]
    rw [← kleinVHom_smul_row]
    have hc : (((n + 1 : ℕ) : ℤ) : K) = L := by rw [hL]; push_cast; ring
    rw [hc]
    congr 1 <;> field_simp <;> ring
  rw [e]
  exact mul_ne_zero (pow_ne_zero 12 hL0) hn

end Slope

open RubinSilverberg in

theorem solution {K : Type*} [Field K] [CharZero K] (β γ u₀ : K) (hV : kleinV u₀ ≠ 0) : ∃ l : ℤ, kleinVHom (β + l * u₀) (γ + l) ≠ 0 :=
  Slope.exists_int_kleinVHom_ne_zero β γ u₀ hV

