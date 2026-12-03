import Definitions.Def_CerednikDrinfeld_SpecialFormalFunctorG
import Mathlib.Algebra.Ring.IsFormallyReal
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.CategoryTheory.MarkovCategory.Positive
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
namespace P2MW.S_CerednikDrinfeld_SpecialFormal_Rigidified_frobSeries_comp_map_eq_map_comp_frobSeries_of_forall_eq_pow

set_option autoImplicit false

open CerednikDrinfeld CerednikDrinfeld.SpecialFormal

theorem solution
    {p : ℕ} [Fact p.Prime] {O : Type} [CommRing O] {B : Type} [CommRing B]
    (ψ χ : O →+* B) (j : ℕ)
    (hχ : ∀ x : O ⧸ pIdeal p O, residueMap ψ x = (residueMap χ x) ^ (p ^ j))
    (e : Series (O ⧸ pIdeal p O)) (he : ∀ i, MvPowerSeries.constantCoeff (e i) = 0) :
    (Rigidified.frobSeries (p := p) (B ⧸ pIdeal p B) j).comp (Series.map (residueMap χ) e) =
      (Series.map (residueMap ψ) e).comp (Rigidified.frobSeries (p := p) (B ⧸ pIdeal p B) j) := by
  classical
  have hp : p.Prime := Fact.out
  funext i
  rcases subsingleton_or_nontrivial (B ⧸ pIdeal p B) with hB | hB
  · ext m; exact Subsingleton.elim _ _
  haveI : CharP (B ⧸ pIdeal p B) p := (CharP.charP_iff_prime_eq_zero hp).mpr (by
    rw [← map_natCast (Ideal.Quotient.mk (pIdeal p B)) p, Ideal.Quotient.eq_zero_iff_mem]
    exact Ideal.subset_span rfl)
  have hs : MvPowerSeries.HasSubst (Series.map (residueMap χ) e) :=
    MvPowerSeries.hasSubst_of_constantCoeff_zero (fun l => by
      show MvPowerSeries.constantCoeff (MvPowerSeries.map (residueMap χ) (e l)) = 0
      rw [MvPowerSeries.constantCoeff_map, he, map_zero])

  have hL : (Rigidified.frobSeries (p := p) (B ⧸ pIdeal p B) j).comp (Series.map (residueMap χ) e) i =
      (MvPowerSeries.map (residueMap χ) (e i)) ^ (p ^ j) := by
    show MvPowerSeries.subst (Series.map (residueMap χ) e) ((MvPowerSeries.X i : MvPowerSeries (Fin 2) _) ^ (p ^ j)) = _
    rw [← MvPowerSeries.substAlgHom_apply hs, map_pow, MvPowerSeries.substAlgHom_X]
    rfl

  have hR : (Series.map (residueMap ψ) e).comp (Rigidified.frobSeries (p := p) (B ⧸ pIdeal p B) j) i =
      MvPowerSeries.expand (p ^ j) (pow_ne_zero j hp.ne_zero) (MvPowerSeries.map (residueMap ψ) (e i)) := by
    show MvPowerSeries.subst (fun l => (MvPowerSeries.X l : MvPowerSeries (Fin 2) (B ⧸ pIdeal p B)) ^ (p ^ j))
      (MvPowerSeries.map (residueMap ψ) (e i)) = _
    rw [MvPowerSeries.expand, MvPowerSeries.substAlgHom_apply]
  have hψχ : residueMap ψ = (iterateFrobenius (B ⧸ pIdeal p B) p j).comp (residueMap χ) :=
    RingHom.ext fun x => by rw [RingHom.comp_apply, iterateFrobenius_def, hχ]
  rw [hL, hR, hψχ, ← MvPowerSeries.map_iterateFrobenius_expand p hp.ne_zero (MvPowerSeries.map (residueMap χ) (e i)) j,
    MvPowerSeries.map_expand]
  congr 1
