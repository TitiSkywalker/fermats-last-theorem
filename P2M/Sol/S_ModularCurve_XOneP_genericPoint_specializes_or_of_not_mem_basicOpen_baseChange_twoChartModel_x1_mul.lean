import Mathlib.Algebra.AffineMonoid.Basic
import Mathlib.Algebra.Azumaya.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Geometry.Manifold.Sheaf.LocallyRingedSpace
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.SimpleModule.WedderburnArtin
import Mathlib.RingTheory.TotallySplit
import Mathlib
import Definitions.Def_ModularCurve_TwoChartModel
import Definitions.Def_ModularCurve_X1
import Definitions.Def_AlgebraicGeometry_NeronModelPropertyBundleCarrier
import Definitions.Def_AlgebraicGeometry_SmoothProperCurveBase
import Definitions.Def_ModularCurve_DRModelPackageCrossingFrame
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
namespace P2MW.S_ModularCurve_XOneP_genericPoint_specializes_or_of_not_mem_basicOpen_baseChange_twoChartModel_x1_mul

set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry NeronModelInfra AlgebraicGeometry.SmoothProperCurve

theorem solution
    (p : ℕ) [Fact p.Prime] (M : ℕ) [NeZero M] (hM : 5 ≤ M) (hpM : ¬ p ∣ M)
    (L : Type) [Field L] [CharZero L] [IsCyclotomicExtension {p} ℚ L]
    (ζ : L) (hζ : IsPrimitiveRoot ζ p)
    (K : IntermediateField L (LaurentSeries L))
    (hK : K = ModularCurve.laurentBaseChange L (ModularCurve.x1FunctionField (M * p)))
    (A : Type) [CommRing A] [IsDomain A] [IsDiscreteValuationRing A] [Algebra A L] [IsFractionRing A L]
    (hAp : (p : A) ∈ IsLocalRing.maximalIdeal A) (hζA : ∃ z : A, algebraMap A L z = ζ)
    [Algebra A ↥K] [IsScalarTower A L ↥K]
    (j : ↥K) (hj : ((j : LaurentSeries L)) = ModularCurve.coeffEmb L ModularCurve.jq) [Fact (j ≠ 0)]

    (k : Type) [Field k] [IsAlgClosed k] [CharP k p] [Algebra A k]
    (C₁ C₂ : Scheme.{0}) (c₁ : C₁ ⟶ Spec (CommRingCat.of k)) (c₂ : C₂ ⟶ Spec (CommRingCat.of k))
    [IsProper c₁] [SmoothOfRelativeDimension 1 c₁] [GeometricallyIntegral c₁]
    [IsProper c₂] [SmoothOfRelativeDimension 1 c₂] [GeometricallyIntegral c₂]
    (i₁ : SchemeHomOver c₁ (baseChange A (ModularCurve.TwoChart.modelTo A (↥K) j) k)) (i₂ : SchemeHomOver c₂ (baseChange A (ModularCurve.TwoChart.modelTo A (↥K) j) k))
    [IsClosedImmersion i₁.1] [IsClosedImmersion i₂.1]
    (hcover : ∀ z : ↥(pullback (ModularCurve.TwoChart.modelTo A (↥K) j) (specMap A k)), z ∈ Set.range i₁.1.base ∨ z ∈ Set.range i₂.1.base)
    (hred : IsReduced (pullback i₁.1 i₂.1)) (n : ℕ) (hn : Nat.card ↥(pullback i₁.1 i₂.1) = n) (hn0 : 0 < n)

    (O : Type) [CommRing O] [IsDomain O] [IsDiscreteValuationRing O]
    (ρO : A →+* O) (hρO : Function.Injective ρO) (ϖ : O) (hϖ : IsLocalRing.maximalIdeal O = Ideal.span {ϖ})
    (toκ : O →+* k) (htoκ : toκ.comp ρO = algebraMap A k)

    (bc : pullback (ModularCurve.TwoChart.modelTo A (↥K) j) (specMap A k) ⟶ pullback (ModularCurve.TwoChart.modelTo A (↥K) j) (Spec.map (CommRingCat.ofHom ρO)))
    (hbc₁ : bc ≫ pullback.fst _ _ = pullback.fst _ _)
    (hbc₂ : bc ≫ pullback.snd _ _ = pullback.snd _ _ ≫ Spec.map (CommRingCat.ofHom toκ))
    [IsIntegral C₁] [IsIntegral C₂]
    (y : ↥(pullback (ModularCurve.TwoChart.modelTo A (↥K) j) (Spec.map (CommRingCat.ofHom ρO))))
    (hy : (pullback.snd (ModularCurve.TwoChart.modelTo A (↥K) j) (Spec.map (CommRingCat.ofHom ρO))).base y ∉
      (PrimeSpectrum.basicOpen ϖ : (Spec (CommRingCat.of O)).Opens)) :
    (i₁.1 ≫ bc).base (genericPoint C₁) ⤳ y ∨ (i₂.1 ≫ bc).base (genericPoint C₂) ⤳ y := by
  classical

  have hker : RingHom.ker toκ = IsLocalRing.maximalIdeal O := by
    have hpA : ((p : ℕ) : A) ≠ 0 := by
      intro h
      have h' := congrArg (algebraMap A L) h
      rw [map_natCast, map_zero] at h'
      exact (Fact.out : p.Prime).ne_zero (by exact_mod_cast h')
    have hpO : ρO ((p : ℕ) : A) ≠ 0 := fun h => hpA (hρO (by rw [h, map_zero]))
    have hmem : ρO ((p : ℕ) : A) ∈ RingHom.ker toκ := by
      rw [RingHom.mem_ker, ← RingHom.comp_apply, htoκ, map_natCast, CharP.cast_eq_zero]
    have hne : RingHom.ker toκ ≠ ⊥ := fun h => hpO (by rw [h, Ideal.mem_bot] at hmem; exact hmem)
    haveI : (RingHom.ker toκ).IsPrime := RingHom.ker_isPrime toκ
    exact IsLocalRing.eq_maximalIdeal (Ideal.IsPrime.isMaximal inferInstance hne)

  have hsk : Spec.map (CommRingCat.ofHom toκ) ≫ Spec.map (CommRingCat.ofHom ρO) = specMap A k := by
    rw [← Spec.map_comp, ← CommRingCat.ofHom_comp, htoκ]
  let g := pullback.snd (ModularCurve.TwoChart.modelTo A (↥K) j) (Spec.map (CommRingCat.ofHom ρO))

  let e := pullbackLeftPullbackSndIso (ModularCurve.TwoChart.modelTo A (↥K) j) (Spec.map (CommRingCat.ofHom ρO)) (Spec.map (CommRingCat.ofHom toκ))
  let e2 : pullback (ModularCurve.TwoChart.modelTo A (↥K) j) (Spec.map (CommRingCat.ofHom toκ) ≫ Spec.map (CommRingCat.ofHom ρO)) ≅ pullback (ModularCurve.TwoChart.modelTo A (↥K) j) (specMap A k) := pullback.congrHom rfl hsk
  let φ : pullback (ModularCurve.TwoChart.modelTo A (↥K) j) (specMap A k) ⟶ pullback g (Spec.map (CommRingCat.ofHom toκ)) := e2.inv ≫ e.inv
  have he2fst : e2.inv ≫ pullback.fst (ModularCurve.TwoChart.modelTo A (↥K) j) (Spec.map (CommRingCat.ofHom toκ) ≫ Spec.map (CommRingCat.ofHom ρO)) = pullback.fst (ModularCurve.TwoChart.modelTo A (↥K) j) (specMap A k) := by
    simp only [e2, pullback.congrHom_inv, pullback.lift_fst, Category.comp_id]
  have he2snd : e2.inv ≫ pullback.snd (ModularCurve.TwoChart.modelTo A (↥K) j) (Spec.map (CommRingCat.ofHom toκ) ≫ Spec.map (CommRingCat.ofHom ρO)) = pullback.snd (ModularCurve.TwoChart.modelTo A (↥K) j) (specMap A k) := by
    simp only [e2, pullback.congrHom_inv, pullback.lift_snd, Category.comp_id]
  have hφ : bc = φ ≫ pullback.fst g (Spec.map (CommRingCat.ofHom toκ)) := by
    apply pullback.hom_ext
    · rw [hbc₁]
      change _ = ((e2.inv ≫ e.inv) ≫ _) ≫ _
      rw [Category.assoc, Category.assoc, pullbackLeftPullbackSndIso_inv_fst, he2fst]
    · rw [hbc₂]
      change _ = ((e2.inv ≫ e.inv) ≫ _) ≫ _
      rw [Category.assoc, Category.assoc, pullbackLeftPullbackSndIso_inv_fst_snd, ← Category.assoc, he2snd]

  have hgy : g.base y = (Spec.map (CommRingCat.ofHom toκ)).base (IsLocalRing.closedPoint k) := by
    apply PrimeSpectrum.ext
    have h1 : (g.base y).asIdeal = IsLocalRing.maximalIdeal O := by
      have hϖy : ϖ ∈ (g.base y).asIdeal := by
        by_contra h
        exact hy ((PrimeSpectrum.mem_basicOpen _ _).mpr h)
      refine ((IsLocalRing.maximalIdeal.isMaximal O).eq_of_le (g.base y).2.ne_top ?_).symm
      rw [hϖ, Ideal.span_singleton_le_iff_mem]
      exact hϖy
    have h2 : ((Spec.map (CommRingCat.ofHom toκ)).base (IsLocalRing.closedPoint k)).asIdeal = IsLocalRing.maximalIdeal O := by
      change Ideal.comap toκ (IsLocalRing.closedPoint k).asIdeal = _
      rw [show (IsLocalRing.closedPoint k).asIdeal = ⊥ from Ideal.eq_bot_of_prime _, ← RingHom.ker_eq_comap_bot, hker]
    rw [h1, h2]
  obtain ⟨z, hz1, -⟩ := Scheme.Pullback.exists_preimage_pullback (f := g) (g := Spec.map (CommRingCat.ofHom toκ)) y (IsLocalRing.closedPoint k) hgy

  let y' : ↥(pullback (ModularCurve.TwoChart.modelTo A (↥K) j) (specMap A k)) := (e.hom ≫ e2.hom).base z
  have hφy' : φ.base y' = z := by
    change ((e.hom ≫ e2.hom) ≫ (e2.inv ≫ e.inv)).base z = z
    simp
  have hbcy' : bc.base y' = y := by
    rw [hφ, Scheme.Hom.comp_base, TopCat.comp_app, hφy', hz1]

  rcases hcover y' with ⟨w, hw⟩ | ⟨w, hw⟩
  · left
    have : (i₁.1 ≫ bc).base w = y := by rw [Scheme.Hom.comp_base, TopCat.comp_app, hw, hbcy']
    rw [← this]
    exact (genericPoint_specializes w).map (i₁.1 ≫ bc).base.hom.continuous
  · right
    have : (i₂.1 ≫ bc).base w = y := by rw [Scheme.Hom.comp_base, TopCat.comp_app, hw, hbcy']
    rw [← this]
    exact (genericPoint_specializes w).map (i₂.1 ≫ bc).base.hom.continuous
