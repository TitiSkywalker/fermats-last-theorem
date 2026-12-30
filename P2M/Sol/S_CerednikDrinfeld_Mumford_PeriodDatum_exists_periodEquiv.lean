module
public import Definitions.Def_CerednikDrinfeld_MumfordPeriod
import Mathlib.Algebra.EuclideanDomain.Field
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
import Lean.Linter.EnvLinter.Frontend
import Std.Sync.Channel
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
import Lean.Linter.EnvLinter.Basic
import Lean.Linter.MissingDocs
import Lean.Meta.CheckTactic
import Lean.Meta.Tactic
import Lean.Meta.Tactic.Cbv.CbvSimproc
import Lean.Server.CodeActions.Attr
import Std.Async.IO
import Aesop.Tree.Data
import Batteries.Tactic.OpenPrivate
import Std.Time.DateTime.PlainDateTime
import Std.Time.Zoned.TimeZone
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_CerednikDrinfeld_Mumford_PeriodDatum_exists_periodEquiv

set_option autoImplicit false

open ModularCurve CerednikDrinfeld CerednikDrinfeld.Mumford

theorem solution
    {E V : Type} [Fintype E] [DecidableEq V] {D : DegeneracyData E V}
    {K L : Type} [Field K] [Field L] [Algebra K L] {ord : Additive Kˣ →+ ℤ}
    (P : PeriodDatum D K L ord) :
    ∃ e : ↥(ribbonKernel D) ≃ₗ[ℤ] ↥(LinearMap.ker P.π),
      ∀ x : ↥(ribbonKernel D), ((e x : ↥P.U) : P.TorusPoints) = P.QL x := by

  have hinj : Function.Injective (unitsBaseChange K L) := by
    intro u v huv
    have huv' : Units.map (algebraMap K L).toMonoidHom (Additive.toMul u)
        = Units.map (algebraMap K L).toMonoidHom (Additive.toMul v) := huv
    have hval := congrArg (fun w : Lˣ => (w : L)) huv'
    simp only [RingHom.toMonoidHom_eq_coe, MonoidHom.coe_coe] at hval
    exact Additive.toMul.injective (Units.ext ((algebraMap K L).injective hval))

  have pos : ∀ z : ↥(ribbonKernel D), z ≠ 0 → 0 < ribbonGram D z z := by
    intro z hz
    have hz1 : (z : E → ℤ) ≠ 0 := fun h => hz (Subtype.ext h)
    obtain ⟨e₀, he₀⟩ := Function.ne_iff.mp hz1
    rw [ribbonGram_apply]
    refine Finset.sum_pos' (fun e _ => ?_) ⟨e₀, Finset.mem_univ _, ?_⟩
    · exact mul_nonneg (by positivity) (mul_self_nonneg _)
    · exact mul_pos (by exact_mod_cast (D.w e₀).pos) (mul_self_pos.mpr he₀)
  have hQinj : Function.Injective P.Q := by
    intro x x' hxx'
    by_contra hne
    have hz : x - x' ≠ 0 := sub_ne_zero.mpr hne
    have hQ : P.Q (x - x') (x - x') = 0 := by
      rw [LinearMap.map_sub₂, hxx', sub_self]
    have h0 : ribbonGram D (x - x') (x - x') = 0 := by
      rw [← P.ord_Q, hQ, map_zero]
    exact (pos (x - x') hz).ne' h0
  have hQLinj : Function.Injective P.QL := by
    intro x x' h
    apply hQinj
    refine LinearMap.ext fun y => ?_
    have hy := LinearMap.congr_fun h y
    simp only [PeriodDatum.QL_apply] at hy
    exact hinj hy

  have hlat : ∀ x, P.periodLattice.mkQ (P.QL x) = 0 := fun x =>
    (Submodule.Quotient.mk_eq_zero _).mpr (LinearMap.mem_range_self _ x)
  have hmemU : ∀ x, P.QL x ∈ P.U := by
    intro x
    simp only [PeriodDatum.U, Submodule.mem_comap]
    rw [hlat x]
    exact Submodule.zero_mem _
  let f : ↥(ribbonKernel D) →ₗ[ℤ] ↥P.U := LinearMap.codRestrict P.U P.QL hmemU
  have hker : ∀ x, f x ∈ LinearMap.ker P.π := by
    intro x
    rw [LinearMap.mem_ker]
    exact hlat x
  let g : ↥(ribbonKernel D) →ₗ[ℤ] ↥(LinearMap.ker P.π) := LinearMap.codRestrict (LinearMap.ker P.π) f hker
  have hg : ∀ x, ((g x : ↥P.U) : P.TorusPoints) = P.QL x := fun x => rfl
  refine ⟨LinearEquiv.ofBijective g ⟨?_, ?_⟩, fun x => ?_⟩
  · intro x x' h
    apply hQLinj
    rw [← hg x, ← hg x', h]
  · rintro ⟨u, hu⟩
    rw [LinearMap.mem_ker] at hu
    have hu' : (u : P.TorusPoints) ∈ P.periodLattice := (Submodule.Quotient.mk_eq_zero _).mp hu
    obtain ⟨x, hx⟩ := LinearMap.mem_range.mp hu'
    refine ⟨x, ?_⟩
    apply Subtype.ext
    apply Subtype.ext
    rw [hg x]
    exact hx
  · rw [LinearEquiv.ofBijective_apply]
    exact hg x
