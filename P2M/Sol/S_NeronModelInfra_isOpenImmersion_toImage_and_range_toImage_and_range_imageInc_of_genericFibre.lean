import Mathlib.AlgebraicGeometry.Group.Affine
import Mathlib.AlgebraicGeometry.Morphisms.Proper
import Mathlib.CategoryTheory.Groupoid.Discrete
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.GroupTheory.IsPerfect
import Mathlib.Topology.Category.Compactum
import Mathlib
import Definitions.Def_AlgebraicGeometry_NeronModelPropertyBundleCarrier
import Definitions.Def_AlgebraicGeometry_MazurRapoportAppendixGenericFibreOpenImmersionDVR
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
namespace P2MW.S_NeronModelInfra_isOpenImmersion_toImage_and_range_toImage_and_range_imageInc_of_genericFibre

set_option autoImplicit false
set_option backward.isDefEq.respectTransparency false

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry NeronModelInfra

universe u

theorem solution
    {R : Type u} [CommRing R] [IsDomain R] [IsDiscreteValuationRing R]
    (K : Type u) [Field K] [Algebra R K] [IsFractionRing R K]
    {XK : Scheme.{u}} (gK : XK ⟶ Spec (CommRingCat.of K))
    [IsSeparated gK] [LocallyOfFiniteType gK] [QuasiCompact gK]
    {Y₁ Y₂ : Scheme.{u}} (f₁ : Y₁ ⟶ Spec (CommRingCat.of R)) (f₂ : Y₂ ⟶ Spec (CommRingCat.of R))
    (hf₁ : Smooth f₁ ∧ IsSeparated f₁ ∧ LocallyOfFiniteType f₁ ∧ QuasiCompact f₁)
    (hf₂ : Smooth f₂ ∧ IsSeparated f₂ ∧ LocallyOfFiniteType f₂ ∧ QuasiCompact f₂)
    (e₁ : SchemeHomOver (pullback.snd f₁ (specGenericFibreInclusion R K)) gK) (he₁ : IsOpenImmersion e₁.1)
    (e₂ : SchemeHomOver (pullback.snd f₂ (specGenericFibreInclusion R K)) gK) (he₂ : IsIso e₂.1)
    (δ : pullback e₁.1 e₂.1 ⟶ pullback f₁ f₂)
    (hδ₁ : δ ≫ pullback.fst f₁ f₂ = pullback.fst e₁.1 e₂.1 ≫ pullback.fst f₁ (specGenericFibreInclusion R K))
    (hδ₂ : δ ≫ pullback.snd f₁ f₂ = pullback.snd e₁.1 e₂.1 ≫ pullback.fst f₂ (specGenericFibreInclusion R K)) :
    IsOpenImmersion δ.toImage ∧
      Set.range δ.toImage.base =
        {d | f₁.base ((pullback.fst f₁ f₂).base (δ.imageι.base d)) ≠ IsLocalRing.closedPoint R} ∧
      Set.range δ.imageι.base = closure (Set.range δ.base) := by
  classical
  obtain ⟨_, hsep₁, _, hqc₁⟩ := hf₁
  obtain ⟨_, hsep₂, _, hqc₂⟩ := hf₂
  haveI := he₁; haveI := he₂

  have hc : pullback.fst e₁.1 e₂.1 ≫ pullback.fst f₁ (specGenericFibreInclusion R K) =
      δ ≫ pullback.fst f₁ f₂ := hδ₁.symm
  let c : pullback e₁.1 e₂.1 ⟶ pullback (pullback.fst f₁ (specGenericFibreInclusion R K)) (pullback.fst f₁ f₂) :=
    pullback.lift (pullback.fst e₁.1 e₂.1) δ hc
  have hc₁ : c ≫ pullback.fst _ _ = pullback.fst e₁.1 e₂.1 := pullback.lift_fst _ _ _
  have hc₂ : c ≫ pullback.snd _ _ = δ := pullback.lift_snd _ _ _

  have : IsClosedImmersion (c ≫ pullback.fst (pullback.fst f₁ (specGenericFibreInclusion R K))
      (pullback.fst f₁ f₂)) := by rw [hc₁]; infer_instance
  have hcci : IsClosedImmersion c := IsClosedImmersion.of_comp c (pullback.fst _ _)

  have hδimm : IsImmersion δ := by rw [← hc₂]; infer_instance
  have hδqc : QuasiCompact δ := by rw [← hc₂]; infer_instance
  refine ⟨inferInstance, ?_, ?_⟩
  swap
  ·
    change Set.range δ.ker.subschemeι = closure (Set.range δ)
    rw [Scheme.IdealSheafData.range_subschemeι, Scheme.Hom.support_ker]
  ·
    obtain ⟨ϖ, hϖ⟩ := IsDiscreteValuationRing.exists_irreducible R
    have hrange := NeronModelInfra.range_specGenericFibreInclusion_eq_basicOpen R K hϖ

    have hgen : ∀ q : PrimeSpectrum R, q ≠ IsLocalRing.closedPoint R ↔
        q ∈ Set.range (specGenericFibreInclusion R K).base := by
      intro q
      rw [hrange]
      change q ≠ IsLocalRing.closedPoint R ↔ q ∈ PrimeSpectrum.basicOpen ϖ
      rw [PrimeSpectrum.mem_basicOpen]
      constructor
      · intro hq hmem
        apply hq
        apply PrimeSpectrum.ext
        change q.asIdeal = IsLocalRing.maximalIdeal R
        refine ((IsLocalRing.maximalIdeal.isMaximal R).eq_of_le q.isPrime.ne_top ?_).symm
        rw [hϖ.maximalIdeal_eq, Ideal.span_singleton_le_iff_mem]
        exact hmem
      · rintro hq rfl
        apply hq
        change ϖ ∈ IsLocalRing.maximalIdeal R
        rw [hϖ.maximalIdeal_eq]
        exact Ideal.mem_span_singleton_self ϖ
    apply Set.Subset.antisymm
    · rintro _ ⟨x, rfl⟩
      show f₁.base ((pullback.fst f₁ f₂).base (δ.imageι.base (δ.toImage.base x))) ≠ _
      have e1 : δ.imageι.base (δ.toImage.base x) = δ.base x := by
        rw [← Scheme.Hom.comp_apply, Scheme.Hom.toImage_imageι]
      have hm : δ ≫ pullback.fst f₁ f₂ ≫ f₁ = pullback.fst e₁.1 e₂.1 ≫
          pullback.snd f₁ (specGenericFibreInclusion R K) ≫ specGenericFibreInclusion R K := by
        rw [← Category.assoc, hδ₁, Category.assoc, pullback.condition]
      have e2 : f₁.base ((pullback.fst f₁ f₂).base (δ.base x)) =
          (specGenericFibreInclusion R K).base ((pullback.snd f₁ (specGenericFibreInclusion R K)).base
            ((pullback.fst e₁.1 e₂.1).base x)) := by
        rw [← Scheme.Hom.comp_apply, ← Scheme.Hom.comp_apply, hm, Scheme.Hom.comp_apply,
          Scheme.Hom.comp_apply]
      rw [e1, e2]
      exact (hgen _).mpr ⟨_, rfl⟩
    · intro d hd
      change f₁.base ((pullback.fst f₁ f₂).base (δ.imageι.base d)) ≠ _ at hd

      have h1 : (pullback.fst f₁ f₂).base (δ.imageι.base d) ∈
          Set.range (pullback.fst f₁ (specGenericFibreInclusion R K)).base := by
        rw [Scheme.Pullback.range_fst]
        exact (hgen _).mp hd
      have h2 : δ.imageι.base d ∈ Set.range (pullback.snd (pullback.fst f₁ (specGenericFibreInclusion R K))
          (pullback.fst f₁ f₂)).base := by
        rw [Scheme.Pullback.range_snd]
        exact h1

      have h3 : δ.imageι.base d ∈ closure (Set.range δ.base) := by
        rw [← Scheme.Hom.support_ker, ← Scheme.IdealSheafData.range_subschemeι]
        exact ⟨d, rfl⟩

      have h4 : δ.imageι.base d ∈ Set.range δ.base := by
        obtain ⟨u, hu⟩ := h2
        have hq₂ := (pullback.snd (pullback.fst f₁ (specGenericFibreInclusion R K))
          (pullback.fst f₁ f₂)).isOpenEmbedding
        have hcl : IsClosed (Set.range c.base) := c.isClosedEmbedding.isClosed_range
        have : Set.range δ.base = (pullback.snd (pullback.fst f₁ (specGenericFibreInclusion R K))
            (pullback.fst f₁ f₂)).base '' Set.range c.base := by
          rw [← Set.range_comp, ← hc₂]
          rfl
        rw [this] at h3 ⊢
        have hu' : u ∈ closure (Set.range c.base) := by
          rw [hq₂.isEmbedding.closure_eq_preimage_closure_image, Set.mem_preimage, hu]
          exact h3
        rw [hcl.closure_eq] at hu'
        exact ⟨u, hu', hu⟩
      obtain ⟨x, hx⟩ := h4
      refine ⟨x, δ.imageι.isClosedEmbedding.injective ?_⟩
      rw [← hx, ← Scheme.Hom.comp_apply, Scheme.Hom.toImage_imageι]
