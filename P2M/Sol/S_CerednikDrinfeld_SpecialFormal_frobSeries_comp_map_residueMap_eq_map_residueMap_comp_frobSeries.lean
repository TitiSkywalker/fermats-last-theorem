import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.RingTheory.MvPowerSeries.Expand
import Mathlib
import Definitions.Def_CerednikDrinfeld_SpecialFormalModule
import Definitions.Def_CerednikDrinfeld_SpecialFormalFunctorG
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
namespace P2MW.S_CerednikDrinfeld_SpecialFormal_frobSeries_comp_map_residueMap_eq_map_residueMap_comp_frobSeries

set_option autoImplicit false

open CerednikDrinfeld CerednikDrinfeld.SpecialFormal

theorem solution
    {r : ℕ} [Fact r.Prime] {O B : Type} [CommRing O] [CommRing B] (ψ₁ ψ₂ : O →+* B)
    (h : ∀ x : O, ψ₁ x ^ r - ψ₂ x ∈ pIdeal r B)
    (β : Series (O ⧸ pIdeal r O)) (hβ : ∀ i, MvPowerSeries.constantCoeff (β i) = 0) :
    (Rigidified.frobSeries (p := r) (B ⧸ pIdeal r B) 1).comp (Series.map (residueMap ψ₁) β) =
      (Series.map (residueMap ψ₂) β).comp (Rigidified.frobSeries (p := r) (B ⧸ pIdeal r B) 1) := by
  classical

  by_cases htop : pIdeal r B = ⊤
  · haveI : Subsingleton (B ⧸ pIdeal r B) := Ideal.Quotient.subsingleton_iff.2 htop
    funext i; ext d; exact Subsingleton.elim _ _

  haveI : CharP (B ⧸ pIdeal r B) r := CharP.quotient B r (fun hu => htop (Ideal.eq_top_of_isUnit_mem _ (Ideal.subset_span rfl) hu))
  have hr0 : r ≠ 0 := (Fact.out : r.Prime).ne_zero

  have hres : (frobenius (B ⧸ pIdeal r B) r).comp (residueMap (p := r) ψ₁) = residueMap (p := r) ψ₂ := by
    apply Ideal.Quotient.ringHom_ext
    apply RingHom.ext; intro x
    show frobenius (B ⧸ pIdeal r B) r (residueMap (p := r) ψ₁ (Ideal.Quotient.mk _ x)) = residueMap (p := r) ψ₂ (Ideal.Quotient.mk _ x)
    simp only [residueMap, Ideal.quotientMap_mk, frobenius_def]
    rw [← map_pow]
    exact (Ideal.Quotient.mk_eq_mk_iff_sub_mem _ _).2 (h x)
  have hS : ∀ i, (Series.map (residueMap (p := r) ψ₁) β) i = MvPowerSeries.map (residueMap (p := r) ψ₁) (β i) := fun i => rfl
  have hS2 : ∀ i, (Series.map (residueMap (p := r) ψ₂) β) i = MvPowerSeries.map (residueMap (p := r) ψ₂) (β i) := fun i => rfl
  have hβ1 : MvPowerSeries.HasSubst (Series.map (residueMap (p := r) ψ₁) β) :=
    MvPowerSeries.hasSubst_of_constantCoeff_zero fun i => by rw [hS, MvPowerSeries.constantCoeff_map, hβ i, map_zero]
  funext i
  show MvPowerSeries.subst (Series.map (residueMap (p := r) ψ₁) β) ((MvPowerSeries.X i : MvPowerSeries (Fin 2) (B ⧸ pIdeal r B)) ^ (r ^ 1)) =
    MvPowerSeries.subst (fun s => (MvPowerSeries.X s : MvPowerSeries (Fin 2) (B ⧸ pIdeal r B)) ^ (r ^ 1)) ((Series.map (residueMap (p := r) ψ₂) β) i)
  rw [pow_one, MvPowerSeries.subst_pow hβ1, MvPowerSeries.subst_X hβ1, hS, hS2,
    ← MvPowerSeries.coe_substAlgHom (MvPowerSeries.HasSubst.X_pow hr0)]
  change _ = MvPowerSeries.expand r hr0 (MvPowerSeries.map (residueMap (p := r) ψ₂) (β i))
  rw [← hres, ← MvPowerSeries.map_map, ← MvPowerSeries.map_expand, MvPowerSeries.map_frobenius_expand]
