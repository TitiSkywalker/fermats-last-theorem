import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Order.CompletePartialOrder
import Mathlib
import Definitions.Def_AlgebraicGeometry_NeronModelPropertyBundleCarrier
import Definitions.Def_AlgebraicGeometry_RelativeGroupLaw
import Definitions.Def_AlgebraicCurve_DivisorClassGroup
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
import Definitions.Def_ModularCurve_X0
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
import Definitions.Def_EllipticCurve_FrobeniusTrace
import Definitions.Def_GaloisRep_Flat
import Definitions.Def_ModularCurve_IgusaScheme
namespace P2MW.S_ModularCurve_IgusaScheme_smoothOfRelativeDimension_one_pullback_of_chartFin_of_chartInf

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry NeronModelInfra GoodReductionJacobian ModularCurve AlgebraicCurve IsLocalRing ModularCurve.IgusaScheme

noncomputable section

set_option autoImplicit false

set_option maxHeartbeats 16000000 in
set_option synthInstance.maxHeartbeats 1600000 in
theorem solution
    (N : ℕ) [NeZero N] (ℓ : ℕ) [Fact ℓ.Prime]
    (k : Type) [Field k] (φ : ↥(GaloisRep.ratLocalizedAt ℓ) →+* k)
    (hFin : SmoothOfRelativeDimension 1
      (pullback.snd
        (Spec.map (CommRingCat.ofHom
          (algebraMap ↥(GaloisRep.ratLocalizedAt ℓ) ↥(chartAlgFin N ℓ))))
        (Spec.map (CommRingCat.ofHom φ))))
    (hInf : SmoothOfRelativeDimension 1
      (pullback.snd
        (Spec.map (CommRingCat.ofHom
          (algebraMap ↥(GaloisRep.ratLocalizedAt ℓ) ↥(chartAlgInf N ℓ))))
        (Spec.map (CommRingCat.ofHom φ)))) :
    SmoothOfRelativeDimension 1
      (pullback.snd (igusaTo N ℓ) (Spec.map (CommRingCat.ofHom φ))) := by
  classical
  set g := Spec.map (CommRingCat.ofHom φ) with hg

  let gFin : pullback (Spec.map (CommRingCat.ofHom
        (algebraMap ↥(GaloisRep.ratLocalizedAt ℓ) ↥(chartAlgFin N ℓ)))) g ⟶
      pullback (igusaTo N ℓ) g :=
    pullback.map _ _ _ _ (ιFin N ℓ) (𝟙 _) (𝟙 _)
      (by rw [Category.comp_id, ιFin_igusaTo]) (by rw [Category.comp_id, Category.id_comp])
  let gInf : pullback (Spec.map (CommRingCat.ofHom
        (algebraMap ↥(GaloisRep.ratLocalizedAt ℓ) ↥(chartAlgInf N ℓ)))) g ⟶
      pullback (igusaTo N ℓ) g :=
    pullback.map _ _ _ _ (ιInf N ℓ) (𝟙 _) (𝟙 _)
      (by rw [Category.comp_id, ιInf_igusaTo]) (by rw [Category.comp_id, Category.id_comp])
  haveI hgFinOI : IsOpenImmersion gFin := inferInstance
  haveI hgInfOI : IsOpenImmersion gInf := inferInstance
  have hgFinSnd : gFin ≫ pullback.snd (igusaTo N ℓ) g =
      pullback.snd _ _ := by first
      | simp only [gFin, pullback.map_snd, Category.comp_id]
      | simp only [gFin, pullback.lift_snd, Category.comp_id]
      | simp [gFin]
  have hgInfSnd : gInf ≫ pullback.snd (igusaTo N ℓ) g =
      pullback.snd _ _ := by first
      | simp only [gInf, pullback.map_snd, Category.comp_id]
      | simp only [gInf, pullback.lift_snd, Category.comp_id]
      | simp [gInf]
  have hF2 : SmoothOfRelativeDimension 1 (gFin ≫ pullback.snd (igusaTo N ℓ) g) := hgFinSnd ▸ hFin
  have hI2 : SmoothOfRelativeDimension 1 (gInf ≫ pullback.snd (igusaTo N ℓ) g) := hgInfSnd ▸ hInf
  have hgFinFst : gFin ≫ pullback.fst (igusaTo N ℓ) g =
      pullback.fst _ _ ≫ ιFin N ℓ := by first
      | simp only [gFin, pullback.map_fst, Category.comp_id]
      | simp only [gFin, pullback.lift_fst, Category.comp_id]
      | simp [gFin]
  have hgInfFst : gInf ≫ pullback.fst (igusaTo N ℓ) g =
      pullback.fst _ _ ≫ ιInf N ℓ := by first
      | simp only [gInf, pullback.map_fst, Category.comp_id]
      | simp only [gInf, pullback.lift_fst, Category.comp_id]
      | simp [gInf]

  have hpc : pullback.snd (igusaTo N ℓ) g ≫ g = pullback.fst (igusaTo N ℓ) g ≫ igusaTo N ℓ :=
    (pullback.condition (f := igusaTo N ℓ) (g := g)).symm
  have hBot : IsPullback (pullback.snd (igusaTo N ℓ) g) (pullback.fst (igusaTo N ℓ) g)
      g (igusaTo N ℓ) := (IsPullback.of_hasPullback (igusaTo N ℓ) g).flip
  have hOutFin : IsPullback (gFin ≫ pullback.snd (igusaTo N ℓ) g)
      (pullback.fst _ g) g (ιFin N ℓ ≫ igusaTo N ℓ) :=
    hgFinSnd.symm ▸ (ιFin_igusaTo N ℓ).symm ▸
      (IsPullback.of_hasPullback (Spec.map (CommRingCat.ofHom
        (algebraMap ↥(GaloisRep.ratLocalizedAt ℓ) ↥(chartAlgFin N ℓ)))) g).flip
  have hOutInf : IsPullback (gInf ≫ pullback.snd (igusaTo N ℓ) g)
      (pullback.fst _ g) g (ιInf N ℓ ≫ igusaTo N ℓ) :=
    hgInfSnd.symm ▸ (ιInf_igusaTo N ℓ).symm ▸
      (IsPullback.of_hasPullback (Spec.map (CommRingCat.ofHom
        (algebraMap ↥(GaloisRep.ratLocalizedAt ℓ) ↥(chartAlgInf N ℓ)))) g).flip
  have hpbFin : IsPullback gFin (pullback.fst _ g)
      (pullback.fst (igusaTo N ℓ) g) (ιFin N ℓ) := by
    exact hOutFin.of_right hgFinFst hBot
  have hpbInf : IsPullback gInf (pullback.fst _ g)
      (pullback.fst (igusaTo N ℓ) g) (ιInf N ℓ) := by
    exact hOutInf.of_right hgInfFst hBot

  haveI hιFinOI : IsOpenImmersion (ιFin N ℓ) := inferInstance
  haveI hιInfOI : IsOpenImmersion (ιInf N ℓ) := inferInstance
  have hrFin : Set.range gFin.base =
      (pullback.fst (igusaTo N ℓ) g).base ⁻¹' Set.range (ιFin N ℓ).base := by
    have hsurj : Function.Surjective hpbFin.isoPullback.hom.base :=
      (ConcreteCategory.bijective_of_isIso hpbFin.isoPullback.hom.base).2
    have hstep : Set.range gFin.base =
        Set.range (pullback.fst (pullback.fst (igusaTo N ℓ) g) (ιFin N ℓ)).base := by
      apply le_antisymm
      · rintro _ ⟨w, rfl⟩
        refine ⟨hpbFin.isoPullback.hom.base w, ?_⟩
        conv_rhs => rw [← hpbFin.isoPullback_hom_fst]
        first
        | rfl
        | exact (Scheme.comp_base_apply _ _ _).symm
        | simp
      · rintro _ ⟨y, rfl⟩
        obtain ⟨w, rfl⟩ := hsurj y
        refine ⟨w, ?_⟩
        conv_lhs => rw [← hpbFin.isoPullback_hom_fst]
        first
        | rfl
        | exact Scheme.comp_base_apply _ _ _
        | simp
    rw [hstep, IsOpenImmersion.range_pullbackFst]
    first
    | done
    | rfl
    | simp only [Scheme.Hom.coe_opensRange]
    | simp
  have hrInf : Set.range gInf.base =
      (pullback.fst (igusaTo N ℓ) g).base ⁻¹' Set.range (ιInf N ℓ).base := by
    have hsurj : Function.Surjective hpbInf.isoPullback.hom.base :=
      (ConcreteCategory.bijective_of_isIso hpbInf.isoPullback.hom.base).2
    have hstep : Set.range gInf.base =
        Set.range (pullback.fst (pullback.fst (igusaTo N ℓ) g) (ιInf N ℓ)).base := by
      apply le_antisymm
      · rintro _ ⟨w, rfl⟩
        refine ⟨hpbInf.isoPullback.hom.base w, ?_⟩
        conv_rhs => rw [← hpbInf.isoPullback_hom_fst]
        first
        | rfl
        | exact (Scheme.comp_base_apply _ _ _).symm
        | simp
      · rintro _ ⟨y, rfl⟩
        obtain ⟨w, rfl⟩ := hsurj y
        refine ⟨w, ?_⟩
        conv_lhs => rw [← hpbInf.isoPullback_hom_fst]
        first
        | rfl
        | exact Scheme.comp_base_apply _ _ _
        | simp
    rw [hstep, IsOpenImmersion.range_pullbackFst]
    first
    | done
    | rfl
    | simp only [Scheme.Hom.coe_opensRange]
    | simp

  have hcov : ∀ x : ↥(pullback (igusaTo N ℓ) g),
      x ∈ Set.range gFin.base ∨ x ∈ Set.range gInf.base := by
    intro x
    rcases mem_range_ιFin_or_mem_range_ιInf N ℓ ((pullback.fst (igusaTo N ℓ) g).base x)
      with hF | hI
    · exact Or.inl (hrFin ▸ hF)
    · exact Or.inr (hrInf ▸ hI)

  let 𝒰 : (pullback (igusaTo N ℓ) g).OpenCover :=
    Scheme.Cover.mkOfCovers (ULift.{0} Bool)
      (fun b => if b.down then
        pullback (Spec.map (CommRingCat.ofHom
          (algebraMap ↥(GaloisRep.ratLocalizedAt ℓ) ↥(chartAlgFin N ℓ)))) g
        else pullback (Spec.map (CommRingCat.ofHom
          (algebraMap ↥(GaloisRep.ratLocalizedAt ℓ) ↥(chartAlgInf N ℓ)))) g)
      (fun b => match b with
        | ⟨true⟩ => gFin
        | ⟨false⟩ => gInf)
      (fun x => by
        rcases hcov x with ⟨y, hy⟩ | ⟨y, hy⟩
        · exact ⟨⟨true⟩, y, hy⟩
        · exact ⟨⟨false⟩, y, hy⟩)
      (map_prop := fun b => match b with
        | ⟨true⟩ => hgFinOI
        | ⟨false⟩ => hgInfOI)
  refine IsZariskiLocalAtSource.of_openCover (P := @SmoothOfRelativeDimension 1) 𝒰 ?_
  rintro ⟨(_ | _)⟩
  · exact hI2
  · exact hF2
