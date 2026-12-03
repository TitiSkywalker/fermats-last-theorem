import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.DirectSum.Internal
import Mathlib.CategoryTheory.FiberedCategory.BasedCategory
import Mathlib
import Definitions.Def_GroupCohomology_RepPi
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
namespace P2MW.S_GroupCohomology_RepPi_forall_exists_comp_proj_and_iff_exists_eq_comp_of_coind

set_option autoImplicit false
open CategoryTheory

theorem solution
    {G : Type} [Group G] {ι : Type} [Finite ι] (D : ι → Subgroup G) (Y : ∀ i, Rep ℤ ↥(D i))
    {R P : Rep ℤ G} (f : R ⟶ P)
    (T : ι → Type) [∀ i, AddCommGroup (T i)]
    (Λ : ∀ i, (Rep.res (D i).subtype R ⟶ Y i) →+ T i)
    (hsurj : ∀ i, Function.Surjective (Λ i))
    (hker : ∀ (i) (s : Rep.res (D i).subtype R ⟶ Y i),
      Λ i s = 0 ↔ ∃ χ : Rep.res (D i).subtype P ⟶ Y i, s = (Rep.resFunctor (D i).subtype).map f ≫ χ) :
    (∀ t : ∀ i, T i, ∃ s : R ⟶ GroupCohomology.RepPi.obj (fun i => Rep.coind (D i).subtype (Y i)),
        ∀ i, Λ i (((Rep.resCoindAdjunction ℤ (D i).subtype).homEquiv R (Y i)).symm
          (s ≫ GroupCohomology.RepPi.proj (fun i => Rep.coind (D i).subtype (Y i)) i)) = t i) ∧
    (∀ s : R ⟶ GroupCohomology.RepPi.obj (fun i => Rep.coind (D i).subtype (Y i)),
        (∀ i, Λ i (((Rep.resCoindAdjunction ℤ (D i).subtype).homEquiv R (Y i)).symm
          (s ≫ GroupCohomology.RepPi.proj (fun i => Rep.coind (D i).subtype (Y i)) i)) = 0) ↔
        ∃ χ : P ⟶ GroupCohomology.RepPi.obj (fun i => Rep.coind (D i).subtype (Y i)), s = f ≫ χ) := by
  constructor
  · intro t
    choose s hs using fun i => hsurj i (t i)
    refine ⟨GroupCohomology.RepPi.lift _ (fun i => ((Rep.resCoindAdjunction ℤ (D i).subtype).homEquiv R (Y i)) (s i)),
      fun i => ?_⟩
    erw [GroupCohomology.RepPi.lift_proj _ _ i, Equiv.symm_apply_apply]
    exact hs i
  · intro s
    constructor
    · intro h
      have h' : ∀ i, ∃ χ : Rep.res (D i).subtype P ⟶ Y i,
          ((Rep.resCoindAdjunction ℤ (D i).subtype).homEquiv R (Y i)).symm
            (s ≫ GroupCohomology.RepPi.proj (fun i => Rep.coind (D i).subtype (Y i)) i) =
            (Rep.resFunctor (D i).subtype).map f ≫ χ := fun i => (hker i _).1 (h i)
      choose χ hχ using h'
      refine ⟨GroupCohomology.RepPi.lift _ (fun i => ((Rep.resCoindAdjunction ℤ (D i).subtype).homEquiv P (Y i)) (χ i)), ?_⟩
      apply GroupCohomology.RepPi.hom_ext
      intro i
      rw [Category.assoc, GroupCohomology.RepPi.lift_proj]
      have e := (Rep.resCoindAdjunction ℤ (D i).subtype).homEquiv_naturality_left f (χ i)
      rw [← hχ i, Equiv.apply_symm_apply] at e
      exact e
    · rintro ⟨χ, rfl⟩ i
      rw [hker]
      refine ⟨((Rep.resCoindAdjunction ℤ (D i).subtype).homEquiv P (Y i)).symm
        (χ ≫ GroupCohomology.RepPi.proj (fun i => Rep.coind (D i).subtype (Y i)) i), ?_⟩
      rw [Category.assoc, Adjunction.homEquiv_naturality_left_symm]
