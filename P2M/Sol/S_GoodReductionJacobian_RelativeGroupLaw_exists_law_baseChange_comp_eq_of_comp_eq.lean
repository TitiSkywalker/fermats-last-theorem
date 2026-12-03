import Mathlib
import Definitions.Def_AlgebraicGeometry_RelativeGroupLaw
import Definitions.Def_GoodReductionJacobian_RelativeGroupLawBaseChange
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
namespace P2MW.S_GoodReductionJacobian_RelativeGroupLaw_exists_law_baseChange_comp_eq_of_comp_eq

set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry NeronModelInfra GoodReductionJacobian

namespace LawRestrict

variable {S : Type} [CommRing S] {A : Scheme.{0}} {f : A ⟶ Spec (CommRingCat.of S)}

theorem mul_val_congr (L : RelativeGroupLaw S f)
    {T : Scheme.{0}} {t₁ t₂ : T ⟶ Spec (CommRingCat.of S)} (ht : t₁ = t₂)
    (P₁ Q₁ : SchemeHomOver t₁ f) (P₂ Q₂ : SchemeHomOver t₂ f) (hP : P₁.1 = P₂.1) (hQ : Q₁.1 = Q₂.1) :
    (L.mul t₁ P₁ Q₁).1 = (L.mul t₂ P₂ Q₂).1 := by
  subst ht
  obtain rfl : P₁ = P₂ := Subtype.ext hP
  obtain rfl : Q₁ = Q₂ := Subtype.ext hQ
  rfl

theorem baseChange_compat (L : RelativeGroupLaw S f) {Z : Type} [CommRing Z] (ι : Spec (CommRingCat.of Z) ⟶ Spec (CommRingCat.of S))
    (T : Scheme.{0}) (t : T ⟶ Spec (CommRingCat.of Z)) (P Q : SchemeHomOver t (pullback.snd f ι)) :
    ((L.baseChange ι).mul t P Q).1 ≫ pullback.fst f ι =
      (L.mul (t ≫ ι) ⟨P.1 ≫ pullback.fst f ι, by rw [Category.assoc, pullback.condition, ← Category.assoc, P.2]⟩
        ⟨Q.1 ≫ pullback.fst f ι, by rw [Category.assoc, pullback.condition, ← Category.assoc, Q.2]⟩).1 := by
  rw [RelativeGroupLaw.baseChange_mul, RelativeGroupLaw.baseChangePointOfBase_coe, pullback.lift_fst]
  rfl

theorem clause1 (L : RelativeGroupLaw S f) {Z' Z'' : Type} [CommRing Z'] [CommRing Z'']
    (ι' : Spec (CommRingCat.of Z') ⟶ Spec (CommRingCat.of S)) (ι'' : Spec (CommRingCat.of Z'') ⟶ Spec (CommRingCat.of S))
    (σ : Spec (CommRingCat.of Z'') ⟶ Spec (CommRingCat.of Z')) (hσ : σ ≫ ι' = ι'')
    (L' : RelativeGroupLaw Z' (pullback.snd f ι')) (L'' : RelativeGroupLaw Z'' (pullback.snd f ι''))
    (hL' : ∀ (T : Scheme.{0}) (t' : T ⟶ Spec (CommRingCat.of Z')) (P Q : SchemeHomOver t' (pullback.snd f ι')),
        (L'.mul t' P Q).1 ≫ pullback.fst f ι' =
          (L.mul (t' ≫ ι') ⟨P.1 ≫ pullback.fst f ι', by rw [Category.assoc, pullback.condition, ← Category.assoc, P.2]⟩
            ⟨Q.1 ≫ pullback.fst f ι', by rw [Category.assoc, pullback.condition, ← Category.assoc, Q.2]⟩).1)
    (hL'' : ∀ (T : Scheme.{0}) (t'' : T ⟶ Spec (CommRingCat.of Z'')) (P Q : SchemeHomOver t'' (pullback.snd f ι'')),
        (L''.mul t'' P Q).1 ≫ pullback.fst f ι'' =
          (L.mul (t'' ≫ ι'') ⟨P.1 ≫ pullback.fst f ι'', by rw [Category.assoc, pullback.condition, ← Category.assoc, P.2]⟩
            ⟨Q.1 ≫ pullback.fst f ι'', by rw [Category.assoc, pullback.condition, ← Category.assoc, Q.2]⟩).1)
    (κ : pullback f ι'' ⟶ pullback f ι') (hκ₁ : κ ≫ pullback.fst f ι' = pullback.fst f ι'')
    (hκ₂ : κ ≫ pullback.snd f ι' = pullback.snd f ι'' ≫ σ)
    (T : Scheme.{0}) (t'' : T ⟶ Spec (CommRingCat.of Z'')) (P Q : SchemeHomOver t'' (pullback.snd f ι''))
    (P' Q' : SchemeHomOver (t'' ≫ σ) (pullback.snd f ι')) (hP' : P'.1 = P.1 ≫ κ) (hQ' : Q'.1 = Q.1 ≫ κ) :
    (L''.mul t'' P Q).1 ≫ κ = (L'.mul (t'' ≫ σ) P' Q').1 := by
  apply pullback.hom_ext
  · rw [Category.assoc, hκ₁, hL'', hL']
    apply mul_val_congr
    · rw [Category.assoc, hσ]
    · show P.1 ≫ pullback.fst f ι'' = P'.1 ≫ pullback.fst f ι'
      rw [hP', Category.assoc, hκ₁]
    · show Q.1 ≫ pullback.fst f ι'' = Q'.1 ≫ pullback.fst f ι'
      rw [hQ', Category.assoc, hκ₁]
  · rw [Category.assoc, hκ₂, ← Category.assoc, (L''.mul t'' P Q).2, (L'.mul (t'' ≫ σ) P' Q').2]

end LawRestrict

open LawRestrict in
theorem solution
    {S S' S'' : Type} [CommRing S] [CommRing S'] [CommRing S''] [Algebra S S'] [Algebra S S''] [Algebra S' S'']
    [IsScalarTower S S' S'']
    {A : Scheme.{0}} {f : A ⟶ Spec (CommRingCat.of S)} (L : RelativeGroupLaw S f)
    (L' : RelativeGroupLaw S' (pullback.snd f (Spec.map (CommRingCat.ofHom (algebraMap S S')))))
    (hL' : ∀ (T : Scheme.{0}) (t' : T ⟶ Spec (CommRingCat.of S'))
        (P Q : SchemeHomOver t' (pullback.snd f (Spec.map (CommRingCat.ofHom (algebraMap S S'))))),
        (L'.mul t' P Q).1 ≫ pullback.fst f (Spec.map (CommRingCat.ofHom (algebraMap S S'))) =
          (L.mul (t' ≫ Spec.map (CommRingCat.ofHom (algebraMap S S')))
            ⟨P.1 ≫ pullback.fst f (Spec.map (CommRingCat.ofHom (algebraMap S S'))),
              by rw [Category.assoc, pullback.condition, ← Category.assoc, P.2]⟩
            ⟨Q.1 ≫ pullback.fst f (Spec.map (CommRingCat.ofHom (algebraMap S S'))),
              by rw [Category.assoc, pullback.condition, ← Category.assoc, Q.2]⟩).1) :
    ∃ L'' : RelativeGroupLaw S'' (pullback.snd f (Spec.map (CommRingCat.ofHom (algebraMap S S'')))),
      (∀ (T : Scheme.{0}) (t'' : T ⟶ Spec (CommRingCat.of S''))
          (P Q : SchemeHomOver t'' (pullback.snd f (Spec.map (CommRingCat.ofHom (algebraMap S S''))))),
          (L''.mul t'' P Q).1 ≫
              pullback.lift (pullback.fst f (Spec.map (CommRingCat.ofHom (algebraMap S S''))))
                (pullback.snd f (Spec.map (CommRingCat.ofHom (algebraMap S S''))) ≫
                  Spec.map (CommRingCat.ofHom (algebraMap S' S'')))
                (by rw [pullback.condition, Category.assoc, ← Spec.map_comp, ← CommRingCat.ofHom_comp,
                  ← IsScalarTower.algebraMap_eq]) =
            (L'.mul (t'' ≫ Spec.map (CommRingCat.ofHom (algebraMap S' S'')))
              ⟨P.1 ≫ pullback.lift (pullback.fst f (Spec.map (CommRingCat.ofHom (algebraMap S S''))))
                  (pullback.snd f (Spec.map (CommRingCat.ofHom (algebraMap S S''))) ≫
                    Spec.map (CommRingCat.ofHom (algebraMap S' S'')))
                  (by rw [pullback.condition, Category.assoc, ← Spec.map_comp, ← CommRingCat.ofHom_comp,
                    ← IsScalarTower.algebraMap_eq]),
                by rw [Category.assoc, pullback.lift_snd, ← Category.assoc, P.2]⟩
              ⟨Q.1 ≫ pullback.lift (pullback.fst f (Spec.map (CommRingCat.ofHom (algebraMap S S''))))
                  (pullback.snd f (Spec.map (CommRingCat.ofHom (algebraMap S S''))) ≫
                    Spec.map (CommRingCat.ofHom (algebraMap S' S'')))
                  (by rw [pullback.condition, Category.assoc, ← Spec.map_comp, ← CommRingCat.ofHom_comp,
                    ← IsScalarTower.algebraMap_eq]),
                by rw [Category.assoc, pullback.lift_snd, ← Category.assoc, Q.2]⟩).1) ∧
      (∀ (T : Scheme.{0}) (t'' : T ⟶ Spec (CommRingCat.of S''))
          (P Q : SchemeHomOver t'' (pullback.snd f (Spec.map (CommRingCat.ofHom (algebraMap S S''))))),
          (L''.mul t'' P Q).1 ≫ pullback.fst f (Spec.map (CommRingCat.ofHom (algebraMap S S''))) =
            (L.mul (t'' ≫ Spec.map (CommRingCat.ofHom (algebraMap S S'')))
              ⟨P.1 ≫ pullback.fst f (Spec.map (CommRingCat.ofHom (algebraMap S S''))),
                by rw [Category.assoc, pullback.condition, ← Category.assoc, P.2]⟩
              ⟨Q.1 ≫ pullback.fst f (Spec.map (CommRingCat.ofHom (algebraMap S S''))),
                by rw [Category.assoc, pullback.condition, ← Category.assoc, Q.2]⟩).1) := by
  refine ⟨L.baseChange (Spec.map (CommRingCat.ofHom (algebraMap S S''))), fun T t'' P Q => ?_,
    fun T t'' P Q => baseChange_compat L _ T t'' P Q⟩
  exact clause1 L _ _ (Spec.map (CommRingCat.ofHom (algebraMap S' S'')))
    (by rw [← Spec.map_comp, ← CommRingCat.ofHom_comp, ← IsScalarTower.algebraMap_eq]) L' _ hL'
    (fun T t P Q => baseChange_compat L _ T t P Q) _ (pullback.lift_fst _ _ _) (pullback.lift_snd _ _ _) T t'' P Q _ _ rfl rfl
