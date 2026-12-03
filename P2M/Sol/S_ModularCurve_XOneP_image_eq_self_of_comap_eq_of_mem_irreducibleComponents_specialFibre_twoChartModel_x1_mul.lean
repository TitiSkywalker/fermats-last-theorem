import Mathlib
import Definitions.Def_ModularCurve_TwoChartModel
import Definitions.Def_ModularCurve_X1
import Definitions.Def_AlgebraicGeometry_SmoothProperCurveBase
import Definitions.Def_AlgebraicGeometry_RelPicardPullback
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
namespace P2MW.S_ModularCurve_XOneP_image_eq_self_of_comap_eq_of_mem_irreducibleComponents_specialFibre_twoChartModel_x1_mul

set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry AlgebraicGeometry.RelPicard AlgebraicGeometry.SmoothProperCurve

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
    (σ : ModularCurve.TwoChartModel A (↥K) j ≅ ModularCurve.TwoChartModel A (↥K) j)
    (hσ : σ.hom ≫ ModularCurve.TwoChart.modelTo A (↥K) j = ModularCurve.TwoChart.modelTo A (↥K) j)
    (ρ : ↥(ModularCurve.TwoChart.chartAlgFin A (↥K) j) →+* ↥(ModularCurve.TwoChart.chartAlgFin A (↥K) j))
    (hsq : Spec.map (CommRingCat.ofHom ρ) ≫ ModularCurve.TwoChart.ιFin A (↥K) j = ModularCurve.TwoChart.ιFin A (↥K) j ≫ σ.hom)
    (k : Type) [Field k] [IsAlgClosed k] [Algebra A k]
    (hgen : ∀ (Z : Set ↥(pullback (ModularCurve.TwoChart.modelTo A (↥K) j) (specMap A k)))
      (hZ : Z ∈ irreducibleComponents ↥(pullback (ModularCurve.TwoChart.modelTo A (↥K) j) (specMap A k))),
      hZ.1.genericPoint ∈ (pullback.fst (ModularCurve.TwoChart.modelTo A (↥K) j) (specMap A k) ⁻¹ᵁ ModularCurve.TwoChart.chartFinOpen A (↥K) j :
        (pullback (ModularCurve.TwoChart.modelTo A (↥K) j) (specMap A k)).Opens))
    (hfix : ∀ (Z : Set ↥(pullback (ModularCurve.TwoChart.modelTo A (↥K) j) (specMap A k)))
      (hZ : Z ∈ irreducibleComponents ↥(pullback (ModularCurve.TwoChart.modelTo A (↥K) j) (specMap A k))) (y : ↥(ModularCurve.TwoChart.XFin A (↥K) j)),
      (ModularCurve.TwoChart.ιFin A (↥K) j).base y = (pullback.fst (ModularCurve.TwoChart.modelTo A (↥K) j) (specMap A k)).base hZ.1.genericPoint →
        y.asIdeal.comap ρ = y.asIdeal)
    (hinj : ∀ (Z₁ Z₂ : Set ↥(pullback (ModularCurve.TwoChart.modelTo A (↥K) j) (specMap A k)))
      (hZ₁ : Z₁ ∈ irreducibleComponents ↥(pullback (ModularCurve.TwoChart.modelTo A (↥K) j) (specMap A k)))
      (hZ₂ : Z₂ ∈ irreducibleComponents ↥(pullback (ModularCurve.TwoChart.modelTo A (↥K) j) (specMap A k))) (y : ↥(ModularCurve.TwoChart.XFin A (↥K) j)),
      (ModularCurve.TwoChart.ιFin A (↥K) j).base y = (pullback.fst (ModularCurve.TwoChart.modelTo A (↥K) j) (specMap A k)).base hZ₁.1.genericPoint →
      (ModularCurve.TwoChart.ιFin A (↥K) j).base y = (pullback.fst (ModularCurve.TwoChart.modelTo A (↥K) j) (specMap A k)).base hZ₂.1.genericPoint → Z₁ = Z₂) :
    ∀ Z ∈ irreducibleComponents ↥(pullback (ModularCurve.TwoChart.modelTo A (↥K) j) (specMap A k)),
      (curveChange σ.hom hσ (specMap A k)).base '' Z = Z := by
  intro Z hZ
  have hσ' : σ.inv ≫ ModularCurve.TwoChart.modelTo A (↥K) j = ModularCurve.TwoChart.modelTo A (↥K) j := by
    rw [Iso.inv_comp_eq, hσ]
  let σs := curveChange σ.hom hσ (specMap A k)
  let τs := curveChange σ.inv hσ' (specMap A k)
  have eσ1 : σs ≫ pullback.fst _ _ = pullback.fst _ _ ≫ σ.hom := pullback.lift_fst _ _ _
  have eτ1 : τs ≫ pullback.fst _ _ = pullback.fst _ _ ≫ σ.inv := pullback.lift_fst _ _ _
  have eσ2 : σs ≫ pullback.snd _ _ = pullback.snd _ _ := curveChange_snd _ _ _
  have eτ2 : τs ≫ pullback.snd _ _ = pullback.snd _ _ := curveChange_snd _ _ _
  have hστ : σs ≫ τs = 𝟙 _ := by
    apply pullback.hom_ext
    · rw [Category.assoc, eτ1, reassoc_of% eσ1, σ.hom_inv_id, Category.comp_id, Category.id_comp]
    · rw [Category.assoc, eτ2, eσ2, Category.id_comp]
  have hτσ : τs ≫ σs = 𝟙 _ := by
    apply pullback.hom_ext
    · rw [Category.assoc, eσ1, reassoc_of% eτ1, σ.inv_hom_id, Category.comp_id, Category.id_comp]
    · rw [Category.assoc, eσ2, eτ2, Category.id_comp]
  have hl : ∀ x, τs.base (σs.base x) = x := fun x => by
    show (σs ≫ τs).base x = x
    rw [hστ]; rfl
  have hr : ∀ x, σs.base (τs.base x) = x := fun x => by
    show (τs ≫ σs).base x = x
    rw [hτσ]; rfl

  have himg : ∀ W ∈ irreducibleComponents ↥(pullback (ModularCurve.TwoChart.modelTo A (↥K) j) (specMap A k)),
      σs.base '' W ∈ irreducibleComponents ↥(pullback (ModularCurve.TwoChart.modelTo A (↥K) j) (specMap A k)) := by
    intro W hW
    refine ⟨hW.1.image _ σs.base.hom.continuous.continuousOn, ?_⟩
    intro t ht hWt
    have h1 : τs.base '' t ⊆ W := by
      apply hW.2 (ht.image _ τs.base.hom.continuous.continuousOn)
      intro w hw
      exact ⟨σs.base w, hWt ⟨w, hw, rfl⟩, hl w⟩
    intro x hx
    exact ⟨τs.base x, h1 ⟨x, hx, rfl⟩, hr x⟩

  have hZc : IsClosed Z := isClosed_of_mem_irreducibleComponents Z hZ
  have hη : IsGenericPoint hZ.1.genericPoint Z := hZ.1.isGenericPoint_genericPoint hZc
  have hZ' := himg Z hZ
  have hZ'c : IsClosed (σs.base '' Z) := isClosed_of_mem_irreducibleComponents _ hZ'
  have hη' : IsGenericPoint hZ'.1.genericPoint (σs.base '' Z) := hZ'.1.isGenericPoint_genericPoint hZ'c
  have hση : IsGenericPoint (σs.base hZ.1.genericPoint) (σs.base '' Z) := by
    have h := hη.image σs.base.hom.continuous
    rwa [hZ'c.closure_eq] at h
  have hηeq : hZ'.1.genericPoint = σs.base hZ.1.genericPoint := hη'.eq hση

  obtain ⟨y, hy⟩ : ∃ y, (ModularCurve.TwoChart.ιFin A (↥K) j).base y =
      (pullback.fst (ModularCurve.TwoChart.modelTo A (↥K) j) (specMap A k)).base hZ.1.genericPoint := hgen Z hZ
  have hfst : ∀ x, (pullback.fst (ModularCurve.TwoChart.modelTo A (↥K) j) (specMap A k)).base (σs.base x) =
      σ.hom.base ((pullback.fst (ModularCurve.TwoChart.modelTo A (↥K) j) (specMap A k)).base x) := fun x => by
    show (σs ≫ pullback.fst _ _).base x = (pullback.fst _ _ ≫ σ.hom).base x
    rw [eσ1]
  have hsqy : σ.hom.base ((ModularCurve.TwoChart.ιFin A (↥K) j).base y) =
      (ModularCurve.TwoChart.ιFin A (↥K) j).base ((Spec.map (CommRingCat.ofHom ρ)).base y) := by
    show (ModularCurve.TwoChart.ιFin A (↥K) j ≫ σ.hom).base y =
      (Spec.map (CommRingCat.ofHom ρ) ≫ ModularCurve.TwoChart.ιFin A (↥K) j).base y
    rw [hsq]
  have hyfix : (Spec.map (CommRingCat.ofHom ρ)).base y = y := by
    apply PrimeSpectrum.ext
    rw [Spec.map_base]
    show Ideal.comap ρ y.asIdeal = y.asIdeal
    exact hfix Z hZ y hy
  have hy' : (ModularCurve.TwoChart.ιFin A (↥K) j).base y =
      (pullback.fst (ModularCurve.TwoChart.modelTo A (↥K) j) (specMap A k)).base hZ'.1.genericPoint := by
    rw [hηeq, hfst, ← hy, hsqy, hyfix]
  exact (hinj Z (σs.base '' Z) hZ hZ' y hy hy').symm
