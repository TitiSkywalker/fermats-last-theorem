import Mathlib
import Definitions.Def_AlgebraicGeometry_SmoothProperCurveBase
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
namespace P2MW.S_AlgebraicGeometry_exists_restrict_twist_of_isPullback_model_of_comp_eq

set_option autoImplicit false

universe u

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry NeronModelInfra AlgebraicGeometry.SmoothProperCurve

theorem solution
    {A : Type u} [CommRing A] (R₀ : Type u) [CommRing R₀] [Algebra A R₀] (k : Type u) [CommRing k] [Algebra A k] [Algebra R₀ k]
    [IsScalarTower A R₀ k]
    {X : Scheme.{u}} (cX : X ⟶ Spec (CommRingCat.of A))
    (φ : Spec (CommRingCat.of k) ⟶ Spec (CommRingCat.of k)) (hφ : φ ≫ specMap R₀ k = specMap R₀ k)
    (F : pullback cX (specMap A k) ⟶ pullback cX (specMap A k))
    (hF₁ : F ≫ pullback.fst cX (specMap A k) = pullback.fst cX (specMap A k))
    (hF₂ : F ≫ pullback.snd cX (specMap A k) = pullback.snd cX (specMap A k) ≫ φ)
    {C : Scheme.{u}} (c : C ⟶ Spec (CommRingCat.of k)) (i : SchemeHomOver c (baseChange A cX k))
    {Cₚ : Scheme.{u}} (cₚ : Cₚ ⟶ Spec (CommRingCat.of R₀)) (iₚ : Cₚ ⟶ pullback cX (specMap A R₀)) (g : C ⟶ Cₚ)
    (hg : IsPullback g c cₚ (specMap R₀ k))
    (hgi : g ≫ iₚ ≫ pullback.fst cX (specMap A R₀) = i.1 ≫ pullback.fst cX (specMap A k)) :
    ∃ F_C : C ⟶ C,
      F_C ≫ i.1 = i.1 ≫ F ∧ F_C ≫ g = g ∧ IsPullback F_C c c φ ∧
      ∀ x : SchemeHomOver (𝟙 (Spec (CommRingCat.of k))) c, ∃ x' : SchemeHomOver (𝟙 (Spec (CommRingCat.of k))) c,
        x'.1 ≫ F_C = φ ≫ x.1 ∧
        x'.1 ≫ i.1 ≫ pullback.fst cX (specMap A k) = φ ≫ x.1 ≫ i.1 ≫ pullback.fst cX (specMap A k) := by

  have hφ' : (c ≫ φ) ≫ specMap R₀ k = g ≫ cₚ := by rw [Category.assoc, hφ]; exact hg.w.symm
  let F_C : C ⟶ C := hg.lift g (c ≫ φ) hφ'.symm
  have hFg : F_C ≫ g = g := hg.lift_fst _ _ _
  have hFc : F_C ≫ c = c ≫ φ := hg.lift_snd _ _ _

  have hAk : specMap A k = specMap R₀ k ≫ specMap A R₀ := by
    show Spec.map _ = Spec.map _ ≫ Spec.map _
    rw [← Spec.map_comp, ← CommRingCat.ofHom_comp, ← IsScalarTower.algebraMap_eq]
  have hφA : φ ≫ specMap A k = specMap A k := by rw [hAk, ← Category.assoc, hφ]
  refine ⟨F_C, ?_, hFg, ?_, ?_⟩
  ·
    apply pullback.hom_ext
    · rw [Category.assoc, Category.assoc, hF₁, ← hgi, ← Category.assoc, hFg]
    · rw [Category.assoc, Category.assoc, hF₂, i.2, ← Category.assoc, i.2, hFc]
  ·
    refine IsPullback.of_right ?_ hFc hg
    rw [hFg]

    refine IsPullback.of_iso hg (Iso.refl _) (Iso.refl _) (Iso.refl _) (Iso.refl _) ?_ ?_ ?_ ?_ <;>
      simp [hφ]
  ·
    intro x
    have hx : (φ ≫ x.1 ≫ g) ≫ cₚ = 𝟙 _ ≫ specMap R₀ k := by
      simp only [Category.assoc, Category.id_comp]
      rw [hg.w, reassoc_of% x.2, hφ]
    refine ⟨⟨hg.lift (φ ≫ x.1 ≫ g) (𝟙 _) hx, hg.lift_snd _ _ _⟩, ?_, ?_⟩
    ·
      apply hg.hom_ext
      · rw [Category.assoc, hFg, hg.lift_fst, Category.assoc]
      · rw [Category.assoc, hFc, ← Category.assoc, hg.lift_snd, Category.id_comp, Category.assoc, x.2, Category.comp_id]
    · show hg.lift (φ ≫ x.1 ≫ g) (𝟙 _) hx ≫ i.1 ≫ _ = _
      rw [← hgi, ← Category.assoc, hg.lift_fst, Category.assoc, Category.assoc]
