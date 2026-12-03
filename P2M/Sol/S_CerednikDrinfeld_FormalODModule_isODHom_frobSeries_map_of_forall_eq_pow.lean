import Definitions.Def_CerednikDrinfeld_SpecialFormalFunctorG
import Mathlib.Algebra.Ring.IsFormallyReal
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.RingTheory.MvPowerSeries.Expand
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
namespace P2MW.S_CerednikDrinfeld_FormalODModule_isODHom_frobSeries_map_of_forall_eq_pow

set_option autoImplicit false

open CerednikDrinfeld CerednikDrinfeld.SpecialFormal

namespace FrobODHom

variable {p : ℕ} [Fact p.Prime] {C D : Type} [CommRing C] [CommRing D]

theorem map_pow_eq_subst_X_pow {σ : Type} (f g : C →+* D) (j : ℕ) (hp : (p : D) = 0)
    (hg : ∀ x : C, g x = (f x) ^ (p ^ j)) (φ : MvPowerSeries σ C) :
    (MvPowerSeries.map f φ) ^ (p ^ j) =
      MvPowerSeries.subst (fun s => (MvPowerSeries.X s : MvPowerSeries σ D) ^ (p ^ j)) (MvPowerSeries.map g φ) := by
  classical
  have hpp : p.Prime := Fact.out
  rcases subsingleton_or_nontrivial D with hD | hD
  · ext m; exact Subsingleton.elim _ _
  haveI : CharP D p := (CharP.charP_iff_prime_eq_zero hpp).mpr hp
  have hgf : g = (iterateFrobenius D p j).comp f :=
    RingHom.ext fun x => by rw [RingHom.comp_apply, iterateFrobenius_def, hg]
  have hR : MvPowerSeries.subst (fun s => (MvPowerSeries.X s : MvPowerSeries σ D) ^ (p ^ j)) (MvPowerSeries.map g φ) =
      MvPowerSeries.expand (p ^ j) (pow_ne_zero j hpp.ne_zero) (MvPowerSeries.map g φ) := by
    rw [MvPowerSeries.expand, MvPowerSeries.substAlgHom_apply]
  rw [hR, hgf, ← MvPowerSeries.map_iterateFrobenius_expand p hpp.ne_zero (MvPowerSeries.map f φ) j,
    MvPowerSeries.map_expand]
  congr 1

theorem subst_X_pow {τ : Type} (a : Fin 2 → MvPowerSeries τ D)
    (ha : ∀ i, MvPowerSeries.constantCoeff (a i) = 0) (i : Fin 2) (n : ℕ) :
    MvPowerSeries.subst a ((MvPowerSeries.X i : MvPowerSeries (Fin 2) D) ^ n) = (a i) ^ n := by
  rw [← MvPowerSeries.substAlgHom_apply (MvPowerSeries.hasSubst_of_constantCoeff_zero ha), map_pow,
    MvPowerSeries.substAlgHom_X]

theorem constantCoeff_map_eq_zero (f : C →+* D) {φ : Series C}
    (hφ0 : ∀ i, MvPowerSeries.constantCoeff (φ i) = 0) (i : Fin 2) :
    MvPowerSeries.constantCoeff ((φ.map f) i) = 0 := by
  show MvPowerSeries.constantCoeff (MvPowerSeries.map f (φ i)) = 0
  rw [MvPowerSeries.constantCoeff_map, hφ0, map_zero]

end FrobODHom

open FrobODHom in
theorem solution
    {p : ℕ} [Fact p.Prime] {C : Type} [CommRing C] {D : Type} [CommRing D]
    (f g : C →+* D) (j : ℕ) (hp : (p : D) = 0) (hg : ∀ x : C, g x = (f x) ^ (p ^ j))
    (G : FormalODModule p C) :
    FormalODModule.IsODHom (G.map f) (G.map g) (Rigidified.frobSeries (p := p) D j) := by
  classical
  have hpp : p.Prime := Fact.out
  have hq : p ^ j ≠ 0 := pow_ne_zero j hpp.ne_zero
  have h0 : ∀ i, MvPowerSeries.constantCoeff (Rigidified.frobSeries (p := p) D j i) = 0 := fun i => by
    show MvPowerSeries.constantCoeff ((MvPowerSeries.X i : MvPowerSeries (Fin 2) D) ^ (p ^ j)) = 0
    rw [map_pow, MvPowerSeries.constantCoeff_X, zero_pow hq]
  refine ⟨⟨h0, fun i => ?_⟩, fun a => ?_, ?_⟩
  ·
    have hF0 : ∀ l, MvPowerSeries.constantCoeff ((G.map f).F.toPowerSeries l) = 0 :=
      (G.map f).F.constantCoeff_eq_zero
    show MvPowerSeries.subst (G.map f).F.toPowerSeries ((MvPowerSeries.X i : MvPowerSeries (Fin 2) D) ^ (p ^ j)) = _
    rw [subst_X_pow _ hF0 i]
    show (MvPowerSeries.map f (G.F.toPowerSeries i)) ^ (p ^ j) = _
    rw [map_pow_eq_subst_X_pow f g j hp hg]
    show _ = MvPowerSeries.subst _ (MvPowerSeries.map g (G.F.toPowerSeries i))
    congr 1
    funext s
    rcases s with l | l
    · simp only [Sum.elim_inl]
      show _ = MvPowerSeries.subst _ ((MvPowerSeries.X l : MvPowerSeries (Fin 2) D) ^ (p ^ j))
      rw [subst_X_pow _ (fun l => MvPowerSeries.constantCoeff_X _) l]
    · simp only [Sum.elim_inr]
      show _ = MvPowerSeries.subst _ ((MvPowerSeries.X l : MvPowerSeries (Fin 2) D) ^ (p ^ j))
      rw [subst_X_pow _ (fun l => MvPowerSeries.constantCoeff_X _) l]
  ·
    funext i
    show MvPowerSeries.subst ((G.act a).map f) ((MvPowerSeries.X i : MvPowerSeries (Fin 2) D) ^ (p ^ j)) =
      MvPowerSeries.subst (Rigidified.frobSeries (p := p) D j) (MvPowerSeries.map g (G.act a i))
    rw [subst_X_pow _ (constantCoeff_map_eq_zero f (G.isLawHom_act a).1) i]
    show (MvPowerSeries.map f (G.act a i)) ^ (p ^ j) = _
    rw [map_pow_eq_subst_X_pow f g j hp hg]
    rfl
  ·
    funext i
    show MvPowerSeries.subst (G.varpi.map f) ((MvPowerSeries.X i : MvPowerSeries (Fin 2) D) ^ (p ^ j)) =
      MvPowerSeries.subst (Rigidified.frobSeries (p := p) D j) (MvPowerSeries.map g (G.varpi i))
    rw [subst_X_pow _ (constantCoeff_map_eq_zero f G.isLawHom_varpi.1) i]
    show (MvPowerSeries.map f (G.varpi i)) ^ (p ^ j) = _
    rw [map_pow_eq_subst_X_pow f g j hp hg]
    rfl
