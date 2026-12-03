import Mathlib.CategoryTheory.Preadditive.Injective.Resolution
import Mathlib.CategoryTheory.Triangulated.HomologicalFunctor
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LongExactSequence
import Mathlib
import Definitions.Def_GroupCohomology_RelationModule
import Definitions.Def_GroupCohomology_RelationModuleRes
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
namespace P2MW.S_Rep_map_delta_resMap_comp_eq_map_map_delta

set_option autoImplicit false
open CategoryTheory

namespace Alpha1Infl

variable {k G G' : Type} [CommRing k] [Group G] [Group G'] (π : G' →* G)

open groupCohomology

lemma cochainsMap_square {A B : Rep k G} {A' B' : Rep k G'} (f : A ⟶ B) (f' : A' ⟶ B')
    (φ : Rep.res π A ⟶ A') (ψ : Rep.res π B ⟶ B') (w : (Rep.resFunctor π).map f ≫ ψ = φ ≫ f') :
    (cochainsFunctor k G).map f ≫ cochainsMap π ψ = cochainsMap π φ ≫ (cochainsFunctor k G').map f' := by
  have h₁ : cochainsMap ((MonoidHom.id G).comp π) ((Rep.resFunctor π).map f ≫ ψ) =
      (cochainsFunctor k G).map f ≫ cochainsMap π ψ := cochainsMap_comp (MonoidHom.id G) π f ψ
  have h₂ : cochainsMap (π.comp (MonoidHom.id G')) ((Rep.resFunctor (MonoidHom.id G')).map φ ≫ f') =
      cochainsMap π φ ≫ (cochainsFunctor k G').map f' := cochainsMap_comp π (MonoidHom.id G') φ f'
  rw [← h₁, ← h₂, w]
  rfl

noncomputable def homπ {X : ShortComplex (Rep k G)} {X' : ShortComplex (Rep k G')}
    (φ₁ : Rep.res π X.X₁ ⟶ X'.X₁) (φ₂ : Rep.res π X.X₂ ⟶ X'.X₂) (φ₃ : Rep.res π X.X₃ ⟶ X'.X₃)
    (w₁ : (Rep.resFunctor π).map X.f ≫ φ₂ = φ₁ ≫ X'.f) (w₂ : (Rep.resFunctor π).map X.g ≫ φ₃ = φ₂ ≫ X'.g) :
    X.map (cochainsFunctor k G) ⟶ X'.map (cochainsFunctor k G') where
  τ₁ := cochainsMap π φ₁
  τ₂ := cochainsMap π φ₂
  τ₃ := cochainsMap π φ₃
  comm₁₂ := (cochainsMap_square π X.f X'.f φ₁ φ₂ w₁).symm
  comm₂₃ := (cochainsMap_square π X.g X'.g φ₂ φ₃ w₂).symm

lemma shortExact_map_res {X : ShortComplex (Rep k G)} (hX : X.ShortExact) : (X.map (Rep.resFunctor π)).ShortExact where
  exact := by
    rw [← ShortComplex.exact_map_iff_of_faithful _ (forget₂ (Rep k G') (ModuleCat k))]
    exact hX.exact.map (forget₂ (Rep k G) (ModuleCat k))
  mono_f := (Rep.mono_iff_injective _).2 ((Rep.mono_iff_injective X.f).1 hX.mono_f)
  epi_g := (Rep.epi_iff_surjective _).2 ((Rep.epi_iff_surjective X.g).1 hX.epi_g)

end Alpha1Infl

open Alpha1Infl groupCohomology in
theorem solution {G G' : Type} [Group G] [Group G'] [Fintype G] [Fintype G']
    (π : G' →* G) (C : Rep ℤ G) (C' : Rep ℤ G') (j : Rep.res π C ⟶ C')
    (B : Rep ℤ G) [Fintype B]
    (hX : (Rep.relationSeqInt B).ShortExact) (hX' : (Rep.relationSeqInt (Rep.res π B)).ShortExact)
    (φ : Rep.relationModuleInt B ⟶ C) (y : groupCohomology B 1) :
    (groupCohomology.map (MonoidHom.id G')
        (Rep.relationModuleInt.resMap π B ≫ (Rep.resFunctor π).map φ ≫ j) 2).hom
      ((groupCohomology.δ hX' 1 2 rfl).hom ((groupCohomology.map π (𝟙 (Rep.res π B)) 1).hom y)) =
    (groupCohomology.map π j 2).hom
      ((groupCohomology.map (MonoidHom.id G) φ 2).hom ((groupCohomology.δ hX 1 2 rfl).hom y)) := by

  have hXr := shortExact_map_res (k := ℤ) π hX

  have wcov : Rep.freeResMap π B ≫ (Rep.resFunctor π).map (Rep.freeCover B) = Rep.freeCover (Rep.res π B) :=
    Rep.freeResMap_comp_resFunctor_map_freeCover π B
  let ρ₁ : Rep.relationSeqInt (Rep.res π B) ⟶ (Rep.relationSeqInt B).map (Rep.resFunctor π) :=
    { τ₁ := Rep.relationModuleInt.resMap π B
      τ₂ := Rep.freeResMap π B
      τ₃ := 𝟙 _
      comm₁₂ := rfl
      comm₂₃ := by
        change Rep.freeResMap π B ≫ (Rep.resFunctor π).map (Rep.freeCover B) = Rep.freeCover (Rep.res π B) ≫ 𝟙 _
        rw [wcov, Category.comp_id] }
  have n₁ := HomologicalComplex.HomologySequence.δ_naturality ((cochainsFunctor ℤ G').mapShortComplex.map ρ₁)
    (map_cochainsFunctor_shortExact hX') (map_cochainsFunctor_shortExact hXr) 1 2 rfl

  have n₂ := HomologicalComplex.HomologySequence.δ_naturality
    (homπ (k := ℤ) π (X := Rep.relationSeqInt B) (X' := (Rep.relationSeqInt B).map (Rep.resFunctor π))
      (𝟙 _) (𝟙 _) (𝟙 _) (by (try simp); (try erw [Category.comp_id]); (try erw [Category.id_comp]))
      (by (try simp); (try erw [Category.comp_id]); (try erw [Category.id_comp])))
    (map_cochainsFunctor_shortExact hX) (map_cochainsFunctor_shortExact hXr) 1 2 rfl

  have e₁ := congrArg (fun F => F.hom ((groupCohomology.map π (𝟙 (Rep.res π B)) 1).hom y)) n₁
  have e₂ := congrArg (fun F => F.hom y) n₂
  simp only [ModuleCat.hom_comp, LinearMap.comp_apply] at e₁ e₂
  rw [show ((cochainsFunctor ℤ G').mapShortComplex.map ρ₁).τ₃ = 𝟙 _ from (cochainsFunctor ℤ G').map_id _] at e₁
  erw [HomologicalComplex.homologyMap_id] at e₁
  erw [ModuleCat.id_apply] at e₁
  have e₁' : (groupCohomology.map (MonoidHom.id G') (Rep.relationModuleInt.resMap π B) 2).hom
      ((δ hX' 1 2 rfl).hom ((groupCohomology.map π (𝟙 (Rep.res π B)) 1).hom y)) =
      (δ hXr 1 2 rfl).hom ((groupCohomology.map π (𝟙 (Rep.res π B)) 1).hom y) := e₁
  have e₂' : (δ hXr 1 2 rfl).hom ((groupCohomology.map π (𝟙 (Rep.res π B)) 1).hom y) =
      (groupCohomology.map π (𝟙 (Rep.res π (Rep.relationModuleInt B))) 2).hom ((δ hX 1 2 rfl).hom y) := e₂.symm
  rw [groupCohomology.map_id_comp, ModuleCat.hom_comp, LinearMap.comp_apply, e₁', e₂']
  have hmaps : groupCohomology.map π (𝟙 (Rep.res π (Rep.relationModuleInt B))) 2 ≫
      groupCohomology.map (MonoidHom.id G') ((Rep.resFunctor π).map φ ≫ j) 2 =
      groupCohomology.map (MonoidHom.id G) φ 2 ≫ groupCohomology.map π j 2 := by
    rw [← groupCohomology.map_comp, ← groupCohomology.map_comp]
    rfl
  have := congrArg (fun F => F.hom ((δ hX 1 2 rfl).hom y)) hmaps
  simp only [ModuleCat.hom_comp, LinearMap.comp_apply] at this
  exact this
