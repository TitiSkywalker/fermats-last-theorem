module
import Mathlib.RingTheory.Ideal.Operations
public import Definitions.Def_IharaLemma_IdempotentSplitting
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
namespace P2MW.S_IharaLemma_map_le_cornerSubmodule_of_forall_ne_exists_intertwining

set_option autoImplicit false

namespace CohL2
namespace E1

open IharaLemma

variable {𝒪 : Type} [CommRing 𝒪] {B' : Type} [CommRing B'] [Algebra 𝒪 B']
variable {V : Type} [AddCommGroup V] [Module 𝒪 V]
variable {V' : Type} [AddCommGroup V'] [Module 𝒪 V'] [Module B' V'] [IsScalarTower 𝒪 B' V']

theorem smul_mem_ideal_smul_top (J : Ideal 𝒪) (t : B') {v' : V'}
    (h : v' ∈ (J • ⊤ : Submodule 𝒪 V')) : t • v' ∈ (J • ⊤ : Submodule 𝒪 V') := by
  refine Submodule.smul_induction_on h ?_ ?_
  · intro a ha v _
    rw [smul_comm]
    exact Submodule.smul_mem_smul ha Submodule.mem_top
  · intro x y hx hy
    rw [smul_add]; exact Submodule.add_mem _ hx hy

theorem map_pow_apply (f : V →ₗ[𝒪] V') (g : V →ₗ[𝒪] V) (b' : B')
    (hfg : ∀ v : V, f (g v) = b' • f v) (n : ℕ) (v : V) : f ((g ^ n) v) = (b' ^ n) • f v := by
  induction n generalizing v with
  | zero => simp
  | succ n ih =>
    rw [pow_succ, Module.End.mul_apply, ih (g v), hfg, smul_smul, ← pow_succ]

theorem pow_mul_eq_of_mul_mul_eq {u b e : B'} (h : u * b * e = e) (n : ℕ) :
    u ^ n * b ^ n * e = e := by
  induction n with
  | zero => simp
  | succ n ih =>
    calc u ^ (n + 1) * b ^ (n + 1) * e = u ^ n * b ^ n * (u * b * e) := by ring
      _ = e := by rw [h, ih]

end CohL2.E1

open CohL2.E1 IharaLemma in
theorem solution
    {𝒪 : Type} [CommRing 𝒪] {B' : Type} [CommRing B'] [Algebra 𝒪 B']
    {V : Type} [AddCommGroup V] [Module 𝒪 V]
    {V' : Type} [AddCommGroup V'] [Module 𝒪 V'] [Module B' V'] [IsScalarTower 𝒪 B' V']
    (f : V →ₗ[𝒪] V') (S' : IdempotentSplitting B') (i' : Fin S'.n)
    (W : Submodule 𝒪 V) (I : Ideal 𝒪)
    (hsep : ∀ v' : V', (∀ k : ℕ, v' ∈ (I ^ k • ⊤ : Submodule 𝒪 V')) → v' = 0)
    (hyp : ∀ j' : Fin S'.n, j' ≠ i' →
      ∃ (g : V →ₗ[𝒪] V) (b' : B'), b' ∉ S'.𝔪 j' ∧ (∀ v : V, f (g v) = b' • f v) ∧
        (∀ w ∈ W, g w ∈ W) ∧ (∀ k : ℕ, ∃ n : ℕ, ∀ w ∈ W, (g ^ n) w ∈ (I ^ k • ⊤ : Submodule 𝒪 V))) :
    ∀ w ∈ W, f w ∈ cornerSubmodule (M := V') (S'.e i') := by
  intro w hw

  have hzero : ∀ j' : Fin S'.n, j' ≠ i' → S'.e j' • f w = 0 := by
    intro j' hj'
    obtain ⟨g, b', hb', hfg, -, hnil⟩ := hyp j' hj'
    obtain ⟨u', hu'⟩ := exists_mul_mul_eq_of_notMem (S'.idem j') (S'.𝔪 j') (S'.mem_of_isMaximal_of_ne j') hb'
    apply hsep
    intro k
    obtain ⟨n, hn⟩ := hnil k
    have h1 : S'.e j' • f w = (u' ^ n * S'.e j') • ((b' ^ n) • f w) := by
      rw [smul_smul]
      congr 1
      calc S'.e j' = u' ^ n * b' ^ n * S'.e j' := (pow_mul_eq_of_mul_mul_eq hu' n).symm
        _ = u' ^ n * S'.e j' * b' ^ n := by ring
    rw [h1, ← map_pow_apply f g b' hfg n w]
    apply smul_mem_ideal_smul_top

    have hmap := Submodule.mem_map_of_mem (f := f) (hn w hw)
    rw [Submodule.map_smul''] at hmap
    exact Submodule.smul_mono (le_refl (I ^ k)) le_top hmap

  have hsum : f w = ∑ j, S'.e j • f w := by
    rw [← Finset.sum_smul, S'.coi.complete, one_smul]
  rw [hsum, Finset.sum_eq_single i' (fun j _ hj => hzero j hj) (fun h => absurd (Finset.mem_univ i') h)]
  exact ⟨f w, rfl⟩
