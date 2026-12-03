import Mathlib.Algebra.Ring.IsFormallyReal
import Mathlib.ModelTheory.Graph
import Mathlib
import Definitions.Def_AlgebraicCurve_CurveModel
import Definitions.Def_AlgebraicCurve_RatFuncPlaces
import Definitions.Def_AlgebraicGeometry_NeronModelPropertyBundleCarrier
import Definitions.Def_AlgebraicGeometry_RelativePicardFunctor
import Definitions.Def_AlgebraicGeometry_RelPicardPullback
import Definitions.Def_AlgebraicGeometry_TwoGluedProjectiveLinesNodeUnitModule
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
namespace P2MW.S_AlgebraicGeometry_TwoGluedProjectiveLines_pointAt_comp_eq_pointAt_comp

set_option autoImplicit false

universe u

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry AlgebraicGeometry.RelPicard AlgebraicCurve NeronModelInfra AlgebraicGeometry.TwoGluedProjectiveLines TopologicalSpace

namespace TwoGluedLinesNodePtsAux

theorem ker_eq_vanishingIdeal_closure_range {T Y : Scheme.{u}} [IsReduced T] (f : T ⟶ Y) :
    f.ker = Scheme.IdealSheafData.vanishingIdeal (Closeds.closure (Set.range f.base)) := by
  rw [← Scheme.IdealSheafData.map_bot, ← Scheme.nilradical_eq_bot (X := T),
    ← Scheme.IdealSheafData.vanishingIdeal_top, Scheme.IdealSheafData.map_vanishingIdeal]
  congr 1
  ext1
  simp only [Closeds.coe_closure, Closeds.coe_top, Set.image_univ]

theorem ker_le_ker_of_range_subset {T Z Y : Scheme.{u}} [IsReduced T] (i : Z ⟶ Y) [IsClosedImmersion i]
    (f : T ⟶ Y) (hf : Set.range f.base ⊆ Set.range i.base) : i.ker ≤ f.ker := by
  rw [ker_eq_vanishingIdeal_closure_range f]
  refine le_trans ?_ (Scheme.IdealSheafData.vanishingIdeal_antimono
    (T := ⟨Set.range i.base, i.isClosedEmbedding.isClosed_range⟩) ?_)
  ·
    rw [← Scheme.IdealSheafData.le_support_iff_le_vanishingIdeal]
    exact i.range_subset_ker_support
  · change closure (Set.range f.base) ⊆ Set.range i.base
    exact closure_minimal hf i.isClosedEmbedding.isClosed_range

end TwoGluedLinesNodePtsAux

open TwoGluedLinesNodePtsAux in
theorem solution
    (κ : Type u) [Field κ] [IsAlgClosed κ]
    {X : Scheme.{u}} (x : X ⟶ Spec (.of κ))
    (M₁ M₂ : CurveModel κ (RatFunc κ)) (i₁ : M₁.C ⟶ X) (i₂ : M₂.C ⟶ X) [IsClosedImmersion i₁]
    (hi₁ : i₁ ≫ x = M₁.toBase) (hi₂ : i₂ ≫ x = M₂.toBase) (c d : κ)
    (h : i₁.base (M₁.placeEquiv.symm (RationalFunctionField.placeOfPoint κ c)).1 =
      i₂.base (M₂.placeEquiv.symm (RationalFunctionField.placeOfPoint κ d)).1) :
    (pointAt M₁ c).1 ≫ i₁ = (pointAt M₂ d).1 ≫ i₂ := by

  set pα := pointAt M₁ c with hpα
  set pβ := pointAt M₂ d with hpβ
  have hαpt : pα.1.base (IsLocalRing.closedPoint κ) =
      (M₁.placeEquiv.symm (RationalFunctionField.placeOfPoint κ c)).1 := by
    change ((pointEquivClosedPoint M₁.toBase) pα).1 = _
    rw [hpα, pointAt, CurveModel.pointEquivPlace, Equiv.symm_trans_apply, Equiv.apply_symm_apply]
  have hβpt : pβ.1.base (IsLocalRing.closedPoint κ) =
      (M₂.placeEquiv.symm (RationalFunctionField.placeOfPoint κ d)).1 := by
    change ((pointEquivClosedPoint M₂.toBase) pβ).1 = _
    rw [hpβ, pointAt, CurveModel.pointEquivPlace, Equiv.symm_trans_apply, Equiv.apply_symm_apply]

  let g : Spec (.of κ) ⟶ X := pβ.1 ≫ i₂
  have hg_range : Set.range g.base ⊆ Set.range i₁.base := by
    rintro _ ⟨t, rfl⟩
    obtain rfl : t = IsLocalRing.closedPoint κ := Subsingleton.elim _ _
    refine ⟨(M₁.placeEquiv.symm (RationalFunctionField.placeOfPoint κ c)).1, ?_⟩
    change _ = i₂.base (pβ.1.base (IsLocalRing.closedPoint κ))
    rw [hβpt, h]
  let q : Spec (.of κ) ⟶ M₁.C := IsClosedImmersion.lift i₁ g (ker_le_ker_of_range_subset i₁ g hg_range)
  have hq : q ≫ i₁ = g := IsClosedImmersion.lift_fac _ _ _

  have hq_base : q ≫ M₁.toBase = 𝟙 _ := by
    rw [← hi₁, ← Category.assoc, hq]
    change (pβ.1 ≫ i₂) ≫ x = 𝟙 _
    rw [Category.assoc, hi₂, pβ.2]
  have hq_pt : q.base (IsLocalRing.closedPoint κ) = pα.1.base (IsLocalRing.closedPoint κ) := by
    apply i₁.isClosedEmbedding.injective
    change (q ≫ i₁).base _ = _
    rw [hq, hαpt, h]
    change i₂.base (pβ.1.base (IsLocalRing.closedPoint κ)) = _
    rw [hβpt]
  have hqα : q = pα.1 := ext_of_apply_closedPoint_eq M₁.toBase hq_base pα.2 hq_pt
  rw [← hqα, hq]
