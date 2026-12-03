import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Modules.Sheaf
import Mathlib.AlgebraicGeometry.Morphisms.UniversallyOpen
import Mathlib.AlgebraicGeometry.Morphisms.WeaklyEtale
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.CategoryTheory.Groupoid.Discrete
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.GroupTheory.IsPerfect
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.SuccPred.Tree
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.WittVector.IsPoly
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Category.Compactum
import Mathlib
import Definitions.Def_AlgebraicGeometry_NeronModelPropertyBundleCarrier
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
namespace P2MW.S_AlgebraicGeometry_smoothOfRelativeDimension_of_smooth_of_genericFibre

set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry NeronModelInfra

universe u

namespace RelDimSpread29

open RingHom in

theorem appLE_basicOpen_of_appLE
    {P : ∀ {R S : Type u} [CommRing R] [CommRing S], (R →+* S) → Prop}
    (hPa : StableUnderCompositionWithLocalizationAwayTarget P) (hPl : LocalizationAwayPreserves P)
    {X Y : Scheme.{u}} (f : X ⟶ Y) (U : Y.affineOpens) (V : X.affineOpens) (e : V.1 ≤ f ⁻¹ᵁ U.1)
    (h : P (f.appLE U V e).hom) (r : Γ(Y, U)) (s : Γ(X, V))
    (e' : X.basicOpen s ≤ f ⁻¹ᵁ Y.basicOpen r) :
    P (f.appLE (Y.basicOpen r) (X.basicOpen s) e').hom := by
  have hle : X.basicOpen s ≤ X.basicOpen (f.appLE U V e r) := by
    rw [Scheme.basicOpen_appLE]
    exact le_inf (X.basicOpen_le s) e'
  have ha : IsAffineOpen (X.basicOpen (f.appLE U V e r)) := V.2.basicOpen _
  set s' := X.presheaf.map (homOfLE (X.basicOpen_le (f.appLE U V e r))).op s with hs'
  have hBss' : X.basicOpen s = X.basicOpen s' := by
    rw [hs', Scheme.basicOpen_res]
    exact (inf_eq_right.mpr hle).symm
  haveI := V.2.isLocalization_basicOpen (f.appLE U V e r)
  haveI := U.2.isLocalization_basicOpen r
  haveI := ha.isLocalization_basicOpen s'
  have heq : f.appLE (Y.basicOpen r) (X.basicOpen s') (hBss' ▸ e') =
      f.appLE (Y.basicOpen r) (X.basicOpen (f.appLE U V e r)) (by simp [Scheme.Hom.appLE]) ≫
        CommRingCat.ofHom (algebraMap _ _) := by
    simp only [Scheme.Hom.appLE, homOfLE_leOfHom, Category.assoc]
    congr
    apply X.presheaf.map_comp
  rw [f.appLE_congr _ rfl hBss' (fun f => P f.hom), heq]
  apply hPa _ s' _
  rw [U.2.appLE_eq_away_map f V.2]
  exact hPl _ _ _ _ h

theorem bot_mem_of_isOpen {R : Type u} [CommRing R] [IsDomain R] {O : Set (PrimeSpectrum R)}
    (hO : IsOpen O) {p : PrimeSpectrum R} (hp : p ∈ O) :
    (⟨⊥, Ideal.isPrime_bot⟩ : PrimeSpectrum R) ∈ O := by
  by_contra hc
  have hcl : p ∈ closure ({⟨⊥, Ideal.isPrime_bot⟩} : Set (PrimeSpectrum R)) :=
    (PrimeSpectrum.le_iff_mem_closure ⟨⊥, Ideal.isPrime_bot⟩ p).mp bot_le
  exact (closure_minimal (Set.singleton_subset_iff.mpr hc) hO.isClosed_compl) hcl hp

theorem isLocalizationAway_of_irreducible {R : Type u} [CommRing R] [IsDomain R] [IsDiscreteValuationRing R]
    (K : Type u) [Field K] [Algebra R K] [IsFractionRing R K] {ϖ : R} (hϖ : Irreducible ϖ) :
    IsLocalization.Away ϖ K := by
  have h := IsLocalization.iff_of_le_of_exists_dvd (M := Submonoid.powers ϖ) (S := K) (nonZeroDivisors R)
    (Submonoid.powers_le.mpr (mem_nonZeroDivisors_of_ne_zero hϖ.ne_zero)) (by
      intro n hn
      obtain ⟨k, u, rfl⟩ := IsDiscreteValuationRing.eq_unit_mul_pow_irreducible
        (nonZeroDivisors.ne_zero hn) hϖ
      exact ⟨ϖ ^ k, (Submonoid.mem_powers_iff _ _).mpr ⟨k, rfl⟩, ↑u⁻¹,
        (by rw [mul_comm (↑u : R), mul_assoc, Units.mul_inv, mul_one] : ↑u * ϖ ^ k * ↑u⁻¹ = ϖ ^ k).symm⟩)
  exact h.mpr inferInstance

end RelDimSpread29

open RelDimSpread29

theorem solution
    {R : Type u} [CommRing R] [IsDomain R] [IsDiscreteValuationRing R]
    (K : Type u) [Field K] [Algebra R K] [IsFractionRing R K]
    {Y : Scheme.{u}} (f : Y ⟶ Spec (CommRingCat.of R)) [Smooth f] (d : ℕ)
    [SmoothOfRelativeDimension d (pullback.snd f (specGenericFibreInclusion R K))] :
    SmoothOfRelativeDimension d f := by

  obtain ⟨ϖ, hϖ⟩ := IsDiscreteValuationRing.exists_irreducible R
  haveI : IsLocalization.Away ϖ K := isLocalizationAway_of_irreducible K hϖ
  haveI : IsOpenImmersion (specGenericFibreInclusion R K) := by
    rw [specGenericFibreInclusion_eq]; exact IsOpenImmersion.of_isLocalization ϖ
  haveI hι : SmoothOfRelativeDimension 0 (specGenericFibreInclusion R K) := by
    rw [specGenericFibreInclusion_eq, HasRingHomProperty.Spec_iff (P := @SmoothOfRelativeDimension 0)]
    apply RingHom.locally_of (RingHom.isStandardSmoothOfRelativeDimension_respectsIso (n := 0))
    show (algebraMap R K).IsStandardSmoothOfRelativeDimension 0
    rw [RingHom.isStandardSmoothOfRelativeDimension_algebraMap]
    exact Algebra.IsStandardSmoothOfRelativeDimension.localization_away ϖ
  have ho : SmoothOfRelativeDimension d (pullback.fst f (specGenericFibreInclusion R K) ≫ f) := by
    rw [pullback.condition]
    exact (inferInstance : SmoothOfRelativeDimension (d + 0)
      (pullback.snd f (specGenericFibreInclusion R K) ≫ specGenericFibreInclusion R K))

  have hopen : IsOpenMap f.base := f.isOpenMap

  have hPa := fun n => (RingHom.isStandardSmoothOfRelativeDimension_stableUnderCompositionWithLocalizationAway
    (n := n)).2
  have hPl := fun n => (RingHom.isStandardSmoothOfRelativeDimension_localizationPreserves (n := n)).away
  refine ⟨fun x => ?_⟩

  obtain ⟨U₂, hU₂, V₂, hV₂, hxV₂, e₂, h₂⟩ := Smooth.exists_isStandardSmooth f x
  obtain ⟨m, hm⟩ : ∃ m, (f.appLE U₂ V₂ e₂).hom.IsStandardSmoothOfRelativeDimension m := by
    letI := (f.appLE U₂ V₂ e₂).hom.toAlgebra
    obtain ⟨_, _, _, _, ⟨P⟩⟩ := (h₂ : Algebra.IsStandardSmooth _ _)
    exact ⟨P.dimension, P.isStandardSmoothOfRelativeDimension rfl⟩

  have hη := bot_mem_of_isOpen (hopen _ V₂.isOpen) ⟨x, hxV₂, rfl⟩
  obtain ⟨y, hyV₂, hy⟩ := hη
  have hιpt : f.base y = (specGenericFibreInclusion R K).base ⟨⊥, Ideal.isPrime_bot⟩ := by
    rw [hy]
    apply PrimeSpectrum.ext
    simp only [specGenericFibreInclusion_eq]
    exact (Ideal.comap_bot_of_injective (algebraMap R K) (IsFractionRing.injective R K)).symm
  obtain ⟨y', hy'1, -⟩ := Scheme.Pullback.exists_preimage_pullback (f := f)
    (g := specGenericFibreInclusion R K) y ⟨⊥, Ideal.isPrime_bot⟩ hιpt

  obtain ⟨U₃, hU₃, V₃, hV₃, hy'V₃, e₃, h₃⟩ :=
    ho.exists_isStandardSmoothOfRelativeDimension y'
  set o := pullback.fst f (specGenericFibreInclusion R K) with hodef
  haveI : IsOpenImmersion o := by rw [hodef]; infer_instance
  have hW : IsAffineOpen (o ''ᵁ V₃) := hV₃.image_of_isOpenImmersion o
  have hyW : y ∈ o ''ᵁ V₃ := ⟨y', hy'V₃, hy'1⟩
  have eW : o ''ᵁ V₃ ≤ f ⁻¹ᵁ U₃ := by
    rintro _ ⟨v, hv, rfl⟩
    exact e₃ hv
  have h₃' : (f.appLE U₃ (o ''ᵁ V₃) eW).hom.IsStandardSmoothOfRelativeDimension d := by
    have hiso := RingHom.toMorphismProperty_respectsIso_iff.mp
      (RingHom.isStandardSmoothOfRelativeDimension_respectsIso (n := d))
    have key : RingHom.toMorphismProperty (fun g => g.IsStandardSmoothOfRelativeDimension d)
        (f.appLE U₃ (o ''ᵁ V₃) eW ≫ (o.appIso V₃).hom) := by
      rw [Scheme.Hom.appIso_hom', Scheme.Hom.appLE_comp_appLE]
      exact h₃
    exact (MorphismProperty.cancel_right_of_respectsIso
      (RingHom.toMorphismProperty (fun g => g.IsStandardSmoothOfRelativeDimension d))
      (f.appLE U₃ (o ''ᵁ V₃) eW) (o.appIso V₃).hom).mp key

  obtain ⟨r, s, hys, ers, hd⟩ := exists_basicOpen_le_appLE_of_appLE_of_isAffine (hPa d) (hPl d) y
    ⟨U₂, hU₂⟩ ⟨U₃, hU₃⟩ ⟨V₂, hV₂⟩ ⟨o ''ᵁ V₃, hW⟩ hyV₂ hyW eW h₃' (e₂ hyV₂)
  have hm' : (f.appLE (Scheme.basicOpen _ r) (Y.basicOpen s) ers).hom.IsStandardSmoothOfRelativeDimension m :=
    appLE_basicOpen_of_appLE (hPa m) (hPl m) f ⟨U₂, hU₂⟩ ⟨V₂, hV₂⟩ e₂ hm r s ers

  haveI : Nontrivial Γ(Y, Y.basicOpen s) := (Y.presheaf.germ (Y.basicOpen s) y hys).hom.domain_nontrivial
  have hmd : m = d := by
    letI alg := (f.appLE (Scheme.basicOpen _ r) (Y.basicOpen s) ers).hom.toAlgebra
    have h1 := @Algebra.IsStandardSmoothOfRelativeDimension.rank_kaehlerDifferential _ _ _ _ alg _ m hm'
    have h2 := @Algebra.IsStandardSmoothOfRelativeDimension.rank_kaehlerDifferential _ _ _ _ alg _ d hd
    exact_mod_cast h1.symm.trans h2
  exact ⟨U₂, hU₂, V₂, hV₂, hxV₂, e₂, hmd ▸ hm⟩
