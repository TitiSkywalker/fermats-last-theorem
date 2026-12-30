module
public import Definitions.Def_CerednikDrinfeld_Ribbon
import Mathlib.Algebra.Order.Pi
import Mathlib.RingTheory.PrincipalIdealDomain
import Mathlib.RingTheory.UniqueFactorizationDomain.FactorSet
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
import Lean.Elab.Tactic.Do.LetElim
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
import Lean.Util.Profiler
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
namespace P2MW.S_CerednikDrinfeld_exists_ribbonKernel_monoidHom_apply_perm_eq_sgn_mul

set_option autoImplicit false

open CerednikDrinfeld

namespace ActZ

section Helpers

variable {E V : Type} [Fintype E] [DecidableEq V]

theorem pushforward_apply (f : E → V) (x : E → ℤ) (v : V) :
    pushforward f x v = ∑ e, if f e = v then x e else 0 := by
  simp only [pushforward, Matrix.mulVecLin_apply, Matrix.mulVec, dotProduct, degeneracyMatrix, Matrix.of_apply, ite_mul,
    one_mul, zero_mul]

theorem mem_ribbonKernel_iff' (D : DegeneracyData E V) (x : E → ℤ) :
    x ∈ ribbonKernel D ↔ pushforward D.a x = 0 ∧ pushforward D.b x = 0 := by
  rw [mem_ribbonKernel, Fin.forall_fin_two]
  simp [jointDelta]

theorem pushforward_relabel (f g : E → V) (π : Equiv.Perm E) (ρ : Equiv.Perm V) (s : ℤ)
    (hfg : ∀ e, f (π e) = ρ (g e)) (x : E → ℤ) (v : V) :
    pushforward f (fun e' => s * x (π.symm e')) v = s * pushforward g x (ρ.symm v) := by
  rw [pushforward_apply, pushforward_apply, Finset.mul_sum, ← Equiv.sum_comp π]
  refine Finset.sum_congr rfl fun e _ => ?_
  rw [Equiv.symm_apply_apply, hfg]
  have hiff : ρ (g e) = v ↔ g e = ρ.symm v := Equiv.apply_eq_iff_eq_symm_apply ρ
  by_cases hc : g e = ρ.symm v
  · rw [if_pos (hiff.mpr hc), if_pos hc]
  · rw [if_neg (fun h => hc (hiff.mp h)), if_neg hc, mul_zero]

end Helpers

section Main

variable {E V : Type} [Fintype E] [DecidableEq E] [DecidableEq V] (D : DegeneracyData E V)
  {S : Type} [Group S] (πV : S →* Equiv.Perm V) (πE : S →* Equiv.Perm E) (sgn : S →* ℤˣ)

def T (σ : S) : (E → ℤ) →ₗ[ℤ] (E → ℤ) where
  toFun x := fun e' => ((sgn σ : ℤˣ) : ℤ) * x ((πE σ).symm e')
  map_add' x y := by ext e'; simp [mul_add]
  map_smul' c x := by ext e'; simp [mul_left_comm]

theorem T_apply (σ : S) (x : E → ℤ) (e' : E) : T πE sgn σ x e' = ((sgn σ : ℤˣ) : ℤ) * x ((πE σ).symm e') := rfl

theorem T_one_apply (x : E → ℤ) : T πE sgn 1 x = x := by
  ext e'
  rw [T_apply, map_one, map_one, Units.val_one, one_mul, Equiv.Perm.one_symm, Equiv.Perm.one_apply]

theorem T_mul_apply (σ τ : S) (x : E → ℤ) : T πE sgn (σ * τ) x = T πE sgn σ (T πE sgn τ x) := by
  ext e'
  rw [T_apply, T_apply, T_apply, map_mul, map_mul, Units.val_mul, Equiv.Perm.mul_def, Equiv.symm_trans_apply, mul_assoc]

variable (hsame : ∀ (σ : S) (e : E), sgn σ = 1 → D.a (πE σ e) = πV σ (D.a e) ∧ D.b (πE σ e) = πV σ (D.b e))
  (hswap : ∀ (σ : S) (e : E), sgn σ = -1 → D.a (πE σ e) = πV σ (D.b e) ∧ D.b (πE σ e) = πV σ (D.a e))

include hsame hswap in

theorem T_mem (σ : S) (x : E → ℤ) (hx : x ∈ ribbonKernel D) : T πE sgn σ x ∈ ribbonKernel D := by
  rw [mem_ribbonKernel_iff'] at hx ⊢
  obtain ⟨ha, hb⟩ := hx
  rcases Int.units_eq_one_or (sgn σ) with h1 | h1
  · have hA := fun e => (hsame σ e h1).1
    have hB := fun e => (hsame σ e h1).2
    constructor
    · funext v
      show pushforward D.a (fun e' => ((sgn σ : ℤˣ) : ℤ) * x ((πE σ).symm e')) v = 0
      rw [pushforward_relabel D.a D.a (πE σ) (πV σ) _ hA, ha]; simp
    · funext v
      show pushforward D.b (fun e' => ((sgn σ : ℤˣ) : ℤ) * x ((πE σ).symm e')) v = 0
      rw [pushforward_relabel D.b D.b (πE σ) (πV σ) _ hB, hb]; simp
  · have hA := fun e => (hswap σ e h1).1
    have hB := fun e => (hswap σ e h1).2
    constructor
    · funext v
      show pushforward D.a (fun e' => ((sgn σ : ℤˣ) : ℤ) * x ((πE σ).symm e')) v = 0
      rw [pushforward_relabel D.a D.b (πE σ) (πV σ) _ hA, hb]; simp
    · funext v
      show pushforward D.b (fun e' => ((sgn σ : ℤˣ) : ℤ) * x ((πE σ).symm e')) v = 0
      rw [pushforward_relabel D.b D.a (πE σ) (πV σ) _ hB, ha]; simp

include hsame hswap in

def act (σ : S) : ↥(ribbonKernel D) ≃ₗ[ℤ] ↥(ribbonKernel D) where
  toFun x := ⟨T πE sgn σ x, T_mem D πV πE sgn hsame hswap σ x x.2⟩
  invFun x := ⟨T πE sgn σ⁻¹ x, T_mem D πV πE sgn hsame hswap σ⁻¹ x x.2⟩
  map_add' x y := Subtype.ext (map_add _ _ _)
  map_smul' c x := Subtype.ext (LinearMap.map_smul _ _ _)
  left_inv x := Subtype.ext (by
    show T πE sgn σ⁻¹ (T πE sgn σ x) = x
    rw [← T_mul_apply, inv_mul_cancel, T_one_apply])
  right_inv x := Subtype.ext (by
    show T πE sgn σ (T πE sgn σ⁻¹ x) = x
    rw [← T_mul_apply, mul_inv_cancel, T_one_apply])

include hsame hswap in
theorem act_apply_coe (σ : S) (x : ↥(ribbonKernel D)) :
    ((act D πV πE sgn hsame hswap σ x : ↥(ribbonKernel D)) : E → ℤ) = T πE sgn σ x := rfl

include hsame hswap in

def actHom : S →* (↥(ribbonKernel D) ≃ₗ[ℤ] ↥(ribbonKernel D)) where
  toFun := act D πV πE sgn hsame hswap
  map_one' := by
    apply LinearEquiv.ext; intro x; apply Subtype.ext
    rw [act_apply_coe, T_one_apply]; rfl
  map_mul' σ τ := by
    apply LinearEquiv.ext; intro x; apply Subtype.ext
    rw [act_apply_coe, T_mul_apply, LinearEquiv.mul_eq_trans, LinearEquiv.trans_apply, act_apply_coe, act_apply_coe]

end Main

end ActZ

open ActZ in
theorem solution
    {E V : Type} [Fintype E] [DecidableEq E] [DecidableEq V] (D : DegeneracyData E V)
    {S : Type} [Group S] (πV : S →* Equiv.Perm V) (πE : S →* Equiv.Perm E) (sgn : S →* ℤˣ)
    (hw : ∀ (σ : S) (e : E), D.w (πE σ e) = D.w e)
    (hsame : ∀ (σ : S) (e : E), sgn σ = 1 → D.a (πE σ e) = πV σ (D.a e) ∧ D.b (πE σ e) = πV σ (D.b e))
    (hswap : ∀ (σ : S) (e : E), sgn σ = -1 → D.a (πE σ e) = πV σ (D.b e) ∧ D.b (πE σ e) = πV σ (D.a e)) :
    ∃ actZ : S →* (↥(ribbonKernel D) ≃ₗ[ℤ] ↥(ribbonKernel D)),
      (∀ (σ : S) (x : ↥(ribbonKernel D)) (e : E),
        (actZ σ x : E → ℤ) (πE σ e) = ((sgn σ : ℤˣ) : ℤ) * (x : E → ℤ) e) ∧
      (∀ (σ : S) (x y : ↥(ribbonKernel D)), ribbonGram D (actZ σ x) (actZ σ y) = ribbonGram D x y) := by
  classical
  refine ⟨actHom D πV πE sgn hsame hswap, fun σ x e => ?_, fun σ x y => ?_⟩
  · show T πE sgn σ (x : E → ℤ) (πE σ e) = _
    rw [T_apply, Equiv.symm_apply_apply]
  · show ribbonGram D (act D πV πE sgn hsame hswap σ x) (act D πV πE sgn hsame hswap σ y) = ribbonGram D x y
    rw [ribbonGram_apply, ribbonGram_apply, ← Equiv.sum_comp (πE σ)]
    refine Finset.sum_congr rfl fun e _ => ?_
    show (D.w (πE σ e) : ℤ) * (T πE sgn σ (x : E → ℤ) (πE σ e) * T πE sgn σ (y : E → ℤ) (πE σ e)) = _
    rw [hw, T_apply, T_apply, Equiv.symm_apply_apply]
    have hs : ((sgn σ : ℤˣ) : ℤ) * ((sgn σ : ℤˣ) : ℤ) = 1 := by
      rcases Int.units_eq_one_or (sgn σ) with h | h <;> simp [h]
    rw [mul_mul_mul_comm, hs, one_mul]
