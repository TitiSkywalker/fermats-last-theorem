import Mathlib
import Definitions.Def_ModularCurve_FullLevelLevelAutAt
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
namespace P2MW.S_ModularCurve_FullLevel_exists_isLevelAutAt_apply_conj_of_coeffMap_ringEquiv

set_option autoImplicit false
set_option synthInstance.maxHeartbeats 1600000
set_option maxHeartbeats 0

open scoped MatrixGroups

theorem solution
    (L : Type) [Field L] [CharZero L] (n : ℕ) (ζ : L) (m : ℕ) [NeZero m]
    (N₀ : ℕ) (H : Subgroup (ZMod N₀)ˣ) (γ : SL(2, ℤ))
    (K : IntermediateField L (LaurentSeries L))
    (σL : L ≃+* L) (τc : ↥K ≃+* ↥K)
    (hτc : ∀ x : ↥K, ((τc x : ↥K) : LaurentSeries L) = ModularCurve.coeffMap σL.toRingHom ((x : ↥K) : LaurentSeries L))
    (σ : ↥K ≃ₐ[L] ↥K) (hσ : ModularCurve.FullLevel.IsLevelAutAt L n ζ m N₀ H γ K σ) :
    ∃ σ' : ↥K ≃ₐ[L] ↥K, ModularCurve.FullLevel.IsLevelAutAt L n (σL ζ) m N₀ H γ K σ' ∧
      ∀ x : ↥K, σ' x = τc (σ (τc.symm x)) := by
  classical

  have hτc' : ∀ y : ↥K, ((τc.symm y : ↥K) : LaurentSeries L) = ModularCurve.coeffMap σL.symm.toRingHom ((y : ↥K) : LaurentSeries L) := by
    intro y
    have h := hτc (τc.symm y)
    rw [RingEquiv.apply_symm_apply] at h
    rw [h, ModularCurve.coeffMap_coeffMap]
    have : σL.symm.toRingHom.comp σL.toRingHom = RingHom.id L := RingHom.ext fun a => σL.symm_apply_apply a
    rw [this, ModularCurve.coeffMap_id]

  have hconst : ∀ c : L, ((algebraMap L ↥K c : ↥K) : LaurentSeries L) = algebraMap L (LaurentSeries L) c := fun c => rfl
  have hτc_alg : ∀ c : L, τc (algebraMap L ↥K c) = algebraMap L ↥K (σL c) := by
    intro c; apply Subtype.ext
    rw [hτc, hconst, hconst, ModularCurve.coeffMap_algebraMap]; rfl
  have hτc'_alg : ∀ c : L, τc.symm (algebraMap L ↥K c) = algebraMap L ↥K (σL.symm c) := by
    intro c; apply Subtype.ext
    rw [hτc', hconst, hconst, ModularCurve.coeffMap_algebraMap]; rfl

  let e : ↥K ≃+* ↥K := (τc.symm.trans σ.toRingEquiv).trans τc
  have he : ∀ x : ↥K, e x = τc (σ (τc.symm x)) := fun x => rfl
  have hcomm : ∀ c : L, e (algebraMap L ↥K c) = algebraMap L ↥K c := by
    intro c
    rw [he, hτc'_alg, AlgEquiv.commutes, hτc_alg, RingEquiv.apply_symm_apply]
  let σ' : ↥K ≃ₐ[L] ↥K := AlgEquiv.ofRingEquiv (f := e) hcomm
  have hσ' : ∀ x : ↥K, σ' x = τc (σ (τc.symm x)) := fun x => rfl
  refine ⟨σ', ?_, hσ'⟩

  intro k f g pf pg hf hg hg0 x hx ι' hι'

  have hfix : τc.symm x = x := by
    apply Subtype.ext
    rw [hτc', hx, ModularCurve.coeffEmb, ModularCurve.coeffMap_coeffMap]
    exact ModularCurve.coeffMap_congr (RingHom.ext_rat _ _) _
  have h1 : ((σ' x : ↥K) : LaurentSeries L) = ModularCurve.coeffMap σL.toRingHom ((σ x : ↥K) : LaurentSeries L) := by
    rw [hσ', hfix, hτc]
  rw [h1, ModularCurve.coeffMap_coeffMap]
  exact hσ k f g pf pg hf hg hg0 x hx (ι'.comp σL.toRingHom) (by simpa using hι')
