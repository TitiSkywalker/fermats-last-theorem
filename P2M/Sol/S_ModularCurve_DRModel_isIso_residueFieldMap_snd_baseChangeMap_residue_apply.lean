import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib
import Definitions.Def_ModularCurve_DRResolvedModelPackageV4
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
namespace P2MW.S_ModularCurve_DRModel_isIso_residueFieldMap_snd_baseChangeMap_residue_apply

set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry ModularCurve AlgebraicCurve

namespace E86C3

theorem isIso_residueFieldMap_of_isClosedImmersion {X Y : Scheme.{0}} (f : X ⟶ Y) [IsClosedImmersion f]
    (x : X) : IsIso (f.residueFieldMap x) := by
  refine (ConcreteCategory.isIso_iff_bijective _).mpr ⟨(f.residueFieldMap x).hom.injective, ?_⟩
  have hs : Function.Surjective (f.stalkMap x ≫ X.residue x).hom := by
    rw [CommRingCat.hom_comp, RingHom.coe_comp]
    exact (X.residue_surjective x).comp (SurjectiveOnStalks.stalkMap_surjective f x)
  rw [← Scheme.residue_residueFieldMap, CommRingCat.hom_comp, RingHom.coe_comp] at hs
  exact Function.Surjective.of_comp hs

end E86C3

theorem solution (p : ℕ) [Fact p.Prime]
    (O : Type) [CommRing O] [IsLocalRing O]
    (s : Spec (CommRingCat.of (IsLocalRing.ResidueField O)) ⟶
      pullback (DRModel.toBase p) (Spec.map (CommRingCat.ofHom (algebraMap ℤ (IsLocalRing.ResidueField O)))))
    (hs : s ≫ pullback.snd _ _ = 𝟙 _) :
    IsIso ((pullback.snd (DRModel.toBase p) (Spec.map (CommRingCat.ofHom (algebraMap ℤ O)))).residueFieldMap
      ((DRModel.baseChangeMap (IsLocalRing.residue O)).base
        (s.base (IsLocalRing.closedPoint (IsLocalRing.ResidueField O))))) := by

  haveI hsCI : IsClosedImmersion s :=
    isClosedImmersion_of_comp_eq_id (pullback.snd _ _) s hs
  haveI hρ : IsClosedImmersion (Spec.map (CommRingCat.ofHom (IsLocalRing.residue O))) :=
    IsClosedImmersion.spec_of_surjective _ IsLocalRing.residue_surjective
  haveI hιCI : IsClosedImmersion (DRModel.baseChangeMap (p := p) (IsLocalRing.residue O)) :=
    MorphismProperty.pullbackMap (P := @IsClosedImmersion) (inferInstance : IsClosedImmersion (𝟙 _)) hρ
      (by rw [Category.id_comp])
      (by rw [← Spec.map_comp, ← CommRingCat.ofHom_comp]
          exact congrArg (fun h => Spec.map (CommRingCat.ofHom h)) (RingHom.ext_int _ _))
  set ι := DRModel.baseChangeMap (p := p) (IsLocalRing.residue O) with hι
  set π := pullback.snd (DRModel.toBase p) (Spec.map (CommRingCat.ofHom (algebraMap ℤ O))) with hπ

  have hιπ : ι ≫ π = pullback.snd _ _ ≫ Spec.map (CommRingCat.ofHom (IsLocalRing.residue O)) :=
    pullback.lift_snd _ _ _
  have hcomp : (s ≫ ι) ≫ π = Spec.map (CommRingCat.ofHom (IsLocalRing.residue O)) :=
    calc (s ≫ ι) ≫ π = s ≫ (ι ≫ π) := Category.assoc _ _ _
      _ = s ≫ (pullback.snd _ _ ≫ Spec.map (CommRingCat.ofHom (IsLocalRing.residue O))) :=
          congrArg (fun t => s ≫ t) hιπ
      _ = (s ≫ pullback.snd _ _) ≫ Spec.map (CommRingCat.ofHom (IsLocalRing.residue O)) :=
          (Category.assoc _ _ _).symm
      _ = 𝟙 _ ≫ Spec.map (CommRingCat.ofHom (IsLocalRing.residue O)) :=
          congrArg (fun t => t ≫ Spec.map (CommRingCat.ofHom (IsLocalRing.residue O))) hs
      _ = Spec.map (CommRingCat.ofHom (IsLocalRing.residue O)) := Category.id_comp _
  haveI hsι : IsClosedImmersion (s ≫ ι) :=
    MorphismProperty.IsStableUnderComposition.comp_mem (P := @IsClosedImmersion) s ι hsCI hιCI

  have h2 : IsIso ((s ≫ ι).residueFieldMap (IsLocalRing.closedPoint (IsLocalRing.ResidueField O))) :=
    E86C3.isIso_residueFieldMap_of_isClosedImmersion _ _
  have h3 : IsIso (((s ≫ ι) ≫ π).residueFieldMap (IsLocalRing.closedPoint (IsLocalRing.ResidueField O))) := by
    rw [Scheme.Hom.residueFieldMap_congr hcomp]
    haveI := E86C3.isIso_residueFieldMap_of_isClosedImmersion
      (Spec.map (CommRingCat.ofHom (IsLocalRing.residue O))) (IsLocalRing.closedPoint (IsLocalRing.ResidueField O))
    infer_instance
  rw [Scheme.residueFieldMap_comp] at h3
  exact @IsIso.of_isIso_comp_right _ _ _ _ _ _ _ h2 h3
