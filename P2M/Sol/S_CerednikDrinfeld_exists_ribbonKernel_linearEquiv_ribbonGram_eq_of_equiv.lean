module
public import Definitions.Def_CerednikDrinfeld_Ribbon
import Mathlib.Algebra.Order.Pi
import Mathlib.RingTheory.PrincipalIdealDomain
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
namespace P2MW.S_CerednikDrinfeld_exists_ribbonKernel_linearEquiv_ribbonGram_eq_of_equiv

set_option autoImplicit false

open CerednikDrinfeld

namespace RX

section Helpers

variable {E V : Type} [Fintype E] [DecidableEq V]

private theorem pushforward_apply (f : E → V) (x : E → ℤ) (v : V) :
    pushforward f x v = ∑ e, if f e = v then x e else 0 := by
  simp only [pushforward, Matrix.mulVecLin_apply, Matrix.mulVec, dotProduct, degeneracyMatrix, Matrix.of_apply, ite_mul,
    one_mul, zero_mul]

private theorem mem_ribbonKernel_iff' (D : DegeneracyData E V) (x : E → ℤ) :
    x ∈ ribbonKernel D ↔ pushforward D.a x = 0 ∧ pushforward D.b x = 0 := by
  rw [mem_ribbonKernel, Fin.forall_fin_two]
  simp [jointDelta]

end Helpers

end RX

open RX in

theorem solution
    {E₁ V₁ E₂ V₂ : Type} [Fintype E₁] [DecidableEq V₁] [Fintype E₂] [DecidableEq V₂]
    (D₁ : DegeneracyData E₁ V₁) (D₂ : DegeneracyData E₂ V₂)
    (eE : E₁ ≃ E₂) (eV : V₁ ≃ V₂)
    (ha : ∀ e, D₂.a (eE e) = eV (D₁.a e)) (hb : ∀ e, D₂.b (eE e) = eV (D₁.b e)) (hw : ∀ e, D₂.w (eE e) = D₁.w e) :
    ∃ φ : ↥(ribbonKernel D₁) ≃ₗ[ℤ] ↥(ribbonKernel D₂),
      (∀ (x : ↥(ribbonKernel D₁)) (e : E₁), (φ x : E₂ → ℤ) (eE e) = (x : E₁ → ℤ) e) ∧
      (∀ x y : ↥(ribbonKernel D₁), ribbonGram D₂ (φ x) (φ y) = ribbonGram D₁ x y) := by
  classical

  let φ₀ : (E₁ → ℤ) ≃ₗ[ℤ] (E₂ → ℤ) := LinearEquiv.funCongrLeft ℤ ℤ eE.symm
  have hφ₀ : ∀ (x : E₁ → ℤ) (e₂ : E₂), φ₀ x e₂ = x (eE.symm e₂) := fun x e₂ => rfl

  have key : ∀ (f₁ : E₁ → V₁) (f₂ : E₂ → V₂), (∀ e, f₂ (eE e) = eV (f₁ e)) →
      ∀ (x : E₁ → ℤ) (v₂ : V₂), pushforward f₂ (φ₀ x) v₂ = pushforward f₁ x (eV.symm v₂) := by
    intro f₁ f₂ hf x v₂
    rw [pushforward_apply, pushforward_apply, ← Equiv.sum_comp eE]
    refine Finset.sum_congr rfl fun e _ => ?_
    rw [hφ₀, Equiv.symm_apply_apply, hf]
    have hiff : eV (f₁ e) = v₂ ↔ f₁ e = eV.symm v₂ := Equiv.apply_eq_iff_eq_symm_apply eV
    by_cases hc : f₁ e = eV.symm v₂
    · rw [if_pos (hiff.mpr hc), if_pos hc]
    · rw [if_neg (fun h => hc (hiff.mp h)), if_neg hc]
  have hmem : ∀ x : E₁ → ℤ, x ∈ ribbonKernel D₁ ↔ φ₀ x ∈ ribbonKernel D₂ := by
    intro x
    rw [mem_ribbonKernel_iff', mem_ribbonKernel_iff']
    constructor
    · rintro ⟨h1, h2⟩
      refine ⟨funext fun v₂ => ?_, funext fun v₂ => ?_⟩
      · rw [key D₁.a D₂.a ha, h1]; rfl
      · rw [key D₁.b D₂.b hb, h2]; rfl
    · rintro ⟨h1, h2⟩
      refine ⟨funext fun v₁ => ?_, funext fun v₁ => ?_⟩
      · have := congrFun h1 (eV v₁); rw [key D₁.a D₂.a ha, Equiv.symm_apply_apply] at this; exact this
      · have := congrFun h2 (eV v₁); rw [key D₁.b D₂.b hb, Equiv.symm_apply_apply] at this; exact this
  have hmap : (ribbonKernel D₁).map (φ₀ : (E₁ → ℤ) →ₗ[ℤ] (E₂ → ℤ)) = ribbonKernel D₂ := by
    apply le_antisymm
    · rintro _ ⟨x, hx, rfl⟩
      exact (hmem x).mp hx
    · intro y hy
      refine ⟨φ₀.symm y, ?_, by simp⟩
      show φ₀.symm y ∈ ribbonKernel D₁
      rw [hmem, LinearEquiv.apply_symm_apply]
      exact hy
  refine ⟨LinearEquiv.ofSubmodules φ₀ _ _ hmap, fun x e => ?_, fun x y => ?_⟩
  · show φ₀ (x : E₁ → ℤ) (eE e) = (x : E₁ → ℤ) e
    rw [hφ₀, Equiv.symm_apply_apply]
  · rw [ribbonGram_apply, ribbonGram_apply, ← Equiv.sum_comp eE]
    refine Finset.sum_congr rfl fun e _ => ?_
    show (D₂.w (eE e) : ℤ) * (φ₀ (x : E₁ → ℤ) (eE e) * φ₀ (y : E₁ → ℤ) (eE e)) = _
    rw [hw, hφ₀, hφ₀, Equiv.symm_apply_apply]
