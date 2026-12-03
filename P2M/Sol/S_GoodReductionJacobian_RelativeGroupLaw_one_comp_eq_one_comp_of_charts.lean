import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Order.Category.OmegaCompletePartialOrder
import Mathlib.Order.CompletePartialOrder
import Mathlib
import Definitions.Def_AlgebraicGeometry_RelativeGroupLaw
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
namespace P2MW.S_GoodReductionJacobian_RelativeGroupLaw_one_comp_eq_one_comp_of_charts

set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry NeronModelInfra GoodReductionJacobian

universe u

theorem solution
    {S B₁ B₂ : Type u} [CommRing S] [CommRing B₁] [CommRing B₂] [Algebra S B₁] [Algebra S B₂]
    {Y A₁ A₂ : Scheme.{u}} (f : Y ⟶ Spec (CommRingCat.of S))
    (f₁ : A₁ ⟶ Spec (CommRingCat.of B₁)) (ι₁ : A₁ ⟶ Y)
    (h₁ : ι₁ ≫ f = f₁ ≫ Spec.map (CommRingCat.ofHom (algebraMap S B₁)))
    (f₂ : A₂ ⟶ Spec (CommRingCat.of B₂)) (ι₂ : A₂ ⟶ Y) [Mono ι₂]
    (h₂ : IsPullback ι₂ f₂ f (Spec.map (CommRingCat.ofHom (algebraMap S B₂))))
    (L₁ : RelativeGroupLaw B₁ f₁) (L₂ : RelativeGroupLaw B₂ f₂)
    (hagree : ∀ {T : Scheme.{u}} (t₁ : T ⟶ Spec (CommRingCat.of B₁)) (t₂ : T ⟶ Spec (CommRingCat.of B₂))
        (a b : SchemeHomOver t₁ f₁) (a' b' : SchemeHomOver t₂ f₂),
        a.1 ≫ ι₁ = a'.1 ≫ ι₂ → b.1 ≫ ι₁ = b'.1 ≫ ι₂ → (L₁.mul t₁ a b).1 ≫ ι₁ = (L₂.mul t₂ a' b').1 ≫ ι₂)
    {T : Scheme.{u}} (t₁ : T ⟶ Spec (CommRingCat.of B₁)) (t₂ : T ⟶ Spec (CommRingCat.of B₂))
    (ht : t₁ ≫ Spec.map (CommRingCat.ofHom (algebraMap S B₁)) = t₂ ≫ Spec.map (CommRingCat.ofHom (algebraMap S B₂))) :
    (L₁.one t₁).1 ≫ ι₁ = (L₂.one t₂).1 ≫ ι₂ := by

  set e := L₁.one t₁ with he_def
  have hcomp : (e.1 ≫ ι₁) ≫ f = t₂ ≫ Spec.map (CommRingCat.ofHom (algebraMap S B₂)) := by
    rw [Category.assoc, h₁, ← Category.assoc, e.2, ht]
  let e' : SchemeHomOver t₂ f₂ := ⟨h₂.lift (e.1 ≫ ι₁) t₂ hcomp, h₂.lift_snd _ _ _⟩
  have he' : e.1 ≫ ι₁ = e'.1 ≫ ι₂ := (h₂.lift_fst _ _ _).symm

  have hmul := hagree t₁ t₂ e e e' e' he' he'
  rw [L₁.one_mul, he'] at hmul
  have hidem : L₂.mul t₂ e' e' = e' := Subtype.ext ((cancel_mono ι₂).mp hmul.symm)

  have hone : e' = L₂.one t₂ := by
    letI := L₂.pointGroup t₂
    have : e' * e' = e' := hidem
    exact mul_eq_left.mp this
  rw [he', hone]
