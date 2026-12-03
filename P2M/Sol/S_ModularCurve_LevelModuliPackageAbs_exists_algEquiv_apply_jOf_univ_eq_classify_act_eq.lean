import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.CategoryTheory.Limits.Shapes.ConcreteCategory
import Mathlib.Data.FinEnum
import Mathlib.NumberTheory.NumberField.CMField
import Mathlib.RingTheory.Bialgebra.Hom
import Definitions.Def_ModularCurve_LevelModuliPackage
import Definitions.Def_ModularCurve_LevelModuliPackageAbs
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
namespace P2MW.S_ModularCurve_LevelModuliPackageAbs_exists_algEquiv_apply_jOf_univ_eq_classify_act_eq

set_option autoImplicit false
open ModularCurve

theorem solution
    (A : Type) [CommRing A] (D : ModularCurve.LevelModuliDatum A) (P₀ : LevelModuliPackageAbs A D)
    (σ σ' : D.ProblemAut)
    (hσ : ∀ (T : Type) [CommRing T] [Algebra A T] (y : D.Pt T), σ'.act (σ.act y) = y)
    (hσ' : ∀ (T : Type) [CommRing T] [Algebra A T] (y : D.Pt T), σ.act (σ'.act y) = y) :
    ∃ e : P₀.B₀ ≃ₐ[A] P₀.B₀,
      e (D.jOf P₀.univ) = D.jOf P₀.univ ∧
      ∀ (T : Type) [CommRing T] [Algebra A T] (x : D.Pt T),
        P₀.classify (σ.act x) = (P₀.classify x).comp (e : P₀.B₀ →ₐ[A] P₀.B₀) := by

  set e : P₀.B₀ →ₐ[A] P₀.B₀ := P₀.classify (σ.act P₀.univ) with he
  set e' : P₀.B₀ →ₐ[A] P₀.B₀ := P₀.classify (σ'.act P₀.univ) with he'
  have hme : D.map e P₀.univ = σ.act P₀.univ := P₀.map_classify _
  have hme' : D.map e' P₀.univ = σ'.act P₀.univ := P₀.map_classify _

  have key : ∀ (φ ψ : P₀.B₀ →ₐ[A] P₀.B₀), D.map φ P₀.univ = D.map ψ P₀.univ → φ = ψ :=
    fun φ ψ h =>
      (P₀.classify_unique (D.map ψ P₀.univ) φ h).trans (P₀.classify_unique (D.map ψ P₀.univ) ψ rfl).symm
  have h1 : e.comp e' = AlgHom.id A P₀.B₀ := key _ _ (by
    rw [D.map_comp, hme', ← σ'.act_map, hme, hσ, D.map_id])
  have h2 : e'.comp e = AlgHom.id A P₀.B₀ := key _ _ (by
    rw [D.map_comp, hme, ← σ.act_map, hme', hσ', D.map_id])
  have hcoe : (AlgEquiv.ofAlgHom e e' h1 h2 : P₀.B₀ →ₐ[A] P₀.B₀) = e := AlgHom.ext fun _ => rfl
  refine ⟨AlgEquiv.ofAlgHom e e' h1 h2, ?_, ?_⟩
  · change e (D.jOf P₀.univ) = D.jOf P₀.univ
    rw [← D.jOf_map, hme, σ.jOf_act]
  · intro T _ _ x
    rw [hcoe]
    symm
    apply P₀.classify_unique
    rw [D.map_comp, hme, ← σ.act_map, P₀.map_classify]
