import Mathlib.Algebra.Ring.IsFormallyReal
import Mathlib.CategoryTheory.MarkovCategory.Positive
import Mathlib
import Definitions.Def_ModularCurve_TwoChartModel
import Definitions.Def_ModularCurve_X1
import Definitions.Def_AlgebraicGeometry_NeronModelPropertyBundleCarrier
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
namespace P2MW.S_ModularCurve_XOneP_exists_schemeHomOver_comp_eq_sectionBaseChange_or_of_isClosedImmersion_pair_specialFibre_twoChartModel_x1_mul

set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry NeronModelInfra AlgebraicGeometry.SmoothProperCurve

namespace SecSideE96

open AlgebraicGeometry

theorem ker_le_ker_of_range_subset {T X Z : Scheme} (i : Z ⟶ X) (g : T ⟶ X) [IsReduced T]
    (h : Set.range g.base ⊆ Set.range i.base) : i.ker ≤ g.ker := by
  have h1 : g.ker = (Scheme.IdealSheafData.vanishingIdeal ⊤).map g := by
    rw [Scheme.IdealSheafData.vanishingIdeal_top, Scheme.nilradical_eq_bot,
      Scheme.IdealSheafData.map_bot]
  rw [h1, Scheme.IdealSheafData.map_vanishingIdeal,
    ← Scheme.IdealSheafData.le_support_iff_le_vanishingIdeal, TopologicalSpace.Closeds.closure_le]
  rintro _ ⟨t, -, rfl⟩
  exact i.range_subset_ker_support (h ⟨t, rfl⟩)

end SecSideE96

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
    {C₁ C₂ : Scheme.{0}} (c₁ : C₁ ⟶ Spec (CommRingCat.of k)) (c₂ : C₂ ⟶ Spec (CommRingCat.of k))
    [IsProper c₁] [SmoothOfRelativeDimension 1 c₁] [GeometricallyIntegral c₁]
    [IsProper c₂] [SmoothOfRelativeDimension 1 c₂] [GeometricallyIntegral c₂]
    (i₁ : SchemeHomOver c₁ (baseChange A (ModularCurve.TwoChart.modelTo A (↥K) j) k))
    (i₂ : SchemeHomOver c₂ (baseChange A (ModularCurve.TwoChart.modelTo A (↥K) j) k))
    [IsClosedImmersion i₁.1] [IsClosedImmersion i₂.1]
    (hcover : ∀ z : ↥(pullback (ModularCurve.TwoChart.modelTo A (↥K) j) (specMap A k)), z ∈ Set.range i₁.1.base ∨ z ∈ Set.range i₂.1.base)
    (ε : SchemeHomOver (𝟙 (Spec (CommRingCat.of A))) (ModularCurve.TwoChart.modelTo A (↥K) j)) :
    (∃ ε₁ : SchemeHomOver (𝟙 (Spec (CommRingCat.of k))) c₁, ε₁.1 ≫ i₁.1 = (sectionBaseChange k ε).1) ∨
    (∃ ε₂ : SchemeHomOver (𝟙 (Spec (CommRingCat.of k))) c₂, ε₂.1 ≫ i₂.1 = (sectionBaseChange k ε).1) := by
  set εk := sectionBaseChange k ε with hεk
  set z₀ : ↥(pullback (ModularCurve.TwoChart.modelTo A (↥K) j) (specMap A k)) :=
    εk.1.base (IsLocalRing.closedPoint k) with hz₀
  have hpt : ∀ t, εk.1.base t = z₀ := fun t => by
    rw [hz₀, Subsingleton.elim t (IsLocalRing.closedPoint k)]
  have hsub : ∀ {C : Scheme.{0}} (i : C ⟶ pullback (ModularCurve.TwoChart.modelTo A (↥K) j) (specMap A k)),
      z₀ ∈ Set.range i.base → Set.range εk.1.base ⊆ Set.range i.base := by
    intro C i hz
    rintro _ ⟨t, rfl⟩
    rw [hpt t]
    exact hz
  rcases hcover z₀ with h1 | h2
  · left
    have H := SecSideE96.ker_le_ker_of_range_subset i₁.1 εk.1 (hsub i₁.1 h1)
    refine ⟨⟨IsClosedImmersion.lift i₁.1 εk.1 H, ?_⟩, IsClosedImmersion.lift_fac _ _ _⟩
    have hc : i₁.1 ≫ baseChange A (ModularCurve.TwoChart.modelTo A (↥K) j) k = c₁ := i₁.2
    calc IsClosedImmersion.lift i₁.1 εk.1 H ≫ c₁
        = IsClosedImmersion.lift i₁.1 εk.1 H ≫
            (i₁.1 ≫ baseChange A (ModularCurve.TwoChart.modelTo A (↥K) j) k) := by rw [hc]
      _ = εk.1 ≫ baseChange A (ModularCurve.TwoChart.modelTo A (↥K) j) k := by
            rw [← Category.assoc, IsClosedImmersion.lift_fac]
      _ = 𝟙 _ := εk.2
  · right
    have H := SecSideE96.ker_le_ker_of_range_subset i₂.1 εk.1 (hsub i₂.1 h2)
    refine ⟨⟨IsClosedImmersion.lift i₂.1 εk.1 H, ?_⟩, IsClosedImmersion.lift_fac _ _ _⟩
    have hc : i₂.1 ≫ baseChange A (ModularCurve.TwoChart.modelTo A (↥K) j) k = c₂ := i₂.2
    calc IsClosedImmersion.lift i₂.1 εk.1 H ≫ c₂
        = IsClosedImmersion.lift i₂.1 εk.1 H ≫
            (i₂.1 ≫ baseChange A (ModularCurve.TwoChart.modelTo A (↥K) j) k) := by rw [hc]
      _ = εk.1 ≫ baseChange A (ModularCurve.TwoChart.modelTo A (↥K) j) k := by
            rw [← Category.assoc, IsClosedImmersion.lift_fac]
      _ = 𝟙 _ := εk.2
