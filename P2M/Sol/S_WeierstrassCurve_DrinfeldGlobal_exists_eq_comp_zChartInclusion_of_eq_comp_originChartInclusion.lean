import Mathlib.Algebra.Category.GrpWithZero
import Mathlib
import Definitions.Def_WeierstrassCurve_ProjModel
import Definitions.Def_WeierstrassCurve_DrinfeldBasisGlobal
import Definitions.Def_WeierstrassCurve_SectionAtOrigin
import Definitions.Def_WeierstrassCurve_PointChart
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
namespace P2MW.S_WeierstrassCurve_DrinfeldGlobal_exists_eq_comp_zChartInclusion_of_eq_comp_originChartInclusion

set_option autoImplicit false

universe u

open AlgebraicGeometry CategoryTheory WeierstrassProjModel WeierstrassCurve.DrinfeldGlobal HomogeneousLocalization

attribute [local instance] MvPolynomial.gradedAlgebra

theorem solution
    {T : Type u} [CommRing T] (W : WeierstrassCurve T) {F : Type u} [Field F]
    (p : Spec (CommRingCat.of F) ⟶ projModelCR W.toProjective) (χ : OriginChartRing W →+* F)
    (hp : p = Spec.map (CommRingCat.ofHom χ) ≫ originChartι W) (hv : χ (zOverY W) ≠ 0) :
    ∃ χ' : ZChartRing W.toProjective →+* F,
      p = Spec.map (CommRingCat.ofHom χ') ≫ zChartι W.toProjective ∧
      χ' (xOverZ W.toProjective) = χ (xOverY W) / χ (zOverY W) ∧
      χ' (yOverZ W.toProjective) = 1 / χ (zOverY W) := by
  classical
  have hY : coord W.toProjective 1 ∈ projModelGradingCR W.toProjective 1 := coord_mem W.toProjective 1
  have hZ : coord W.toProjective 2 ∈ projModelGradingCR W.toProjective 1 := coord_mem W.toProjective 2
  have hX1 : coord W.toProjective 0 ∈ projModelGradingCR W.toProjective (1 • 1) := by simpa using coord_mem W.toProjective 0
  have hY1 : coord W.toProjective 1 ∈ projModelGradingCR W.toProjective (1 • 1) := by simpa using hY
  have hZ1 : coord W.toProjective 2 ∈ projModelGradingCR W.toProjective (1 • 1) := by simpa using hZ
  have hx : coord W.toProjective 1 * coord W.toProjective 2 = coord W.toProjective 1 * coord W.toProjective 2 := rfl
  have hx' : coord W.toProjective 1 * coord W.toProjective 2 = coord W.toProjective 2 * coord W.toProjective 1 :=
    mul_comm _ _
  letI alg := (awayMap (projModelGradingCR W.toProjective) hZ hx).toAlgebra
  haveI hloc := Away.isLocalization_mul hY hZ hx one_ne_zero
  have helem : Away.isLocalizationElem hY hZ = zOverY W := by
    simp only [Away.isLocalizationElem, pow_one]; rfl
  have hunit : IsUnit (χ (Away.isLocalizationElem hY hZ)) := by
    rw [helem]; exact isUnit_iff_ne_zero.mpr hv
  let χx : Away (projModelGradingCR W.toProjective) (coord W.toProjective 1 * coord W.toProjective 2) →+* F :=
    IsLocalization.Away.lift (Away.isLocalizationElem hY hZ) hunit
  have hχx : χx.comp (awayMap (projModelGradingCR W.toProjective) hZ hx) = χ :=
    IsLocalization.Away.lift_comp _ hunit
  let χ' : ZChartRing W.toProjective →+* F := χx.comp (awayMap (projModelGradingCR W.toProjective) hY hx')

  have hfracX : awayMap (projModelGradingCR W.toProjective) hY hx' (xOverZ W.toProjective) *
      awayMap (projModelGradingCR W.toProjective) hZ hx (Away.isLocalizationElem hY hZ) =
      awayMap (projModelGradingCR W.toProjective) hZ hx (xOverY W) := by
    rw [helem, xOverZ, xOverY, zOverY]
    ext
    simp only [val_mul, awayMap_mk, Away.val_mk, Localization.mk_mul, Localization.mk_eq_mk_iff,
      Localization.r_iff_exists]
    refine ⟨1, ?_⟩
    simp only [OneMemClass.coe_one, Submonoid.coe_mul, one_mul]
    ring
  have hfracY : awayMap (projModelGradingCR W.toProjective) hY hx' (yOverZ W.toProjective) *
      awayMap (projModelGradingCR W.toProjective) hZ hx (Away.isLocalizationElem hY hZ) = 1 := by
    rw [helem, yOverZ, zOverY]
    ext
    simp only [val_mul, val_one, awayMap_mk, Away.val_mk, Localization.mk_mul, ← Localization.mk_one,
      Localization.mk_eq_mk_iff, Localization.r_iff_exists]
    refine ⟨1, ?_⟩
    simp only [OneMemClass.coe_one, Submonoid.coe_mul, one_mul, mul_one]
    ring
  have e1 : χx (awayMap _ hZ hx (Away.isLocalizationElem hY hZ)) = χ (zOverY W) := by
    rw [← RingHom.comp_apply, hχx, helem]
  have e2 : χx (awayMap _ hZ hx (xOverY W)) = χ (xOverY W) := by
    rw [← RingHom.comp_apply, hχx]
  have hA : χ' (xOverZ W.toProjective) * χ (zOverY W) = χ (xOverY W) := by
    have := congrArg χx hfracX
    rw [map_mul, e1, e2] at this
    exact this
  have hB : χ' (yOverZ W.toProjective) * χ (zOverY W) = 1 := by
    have := congrArg χx hfracY
    rw [map_mul, e1, map_one] at this
    exact this
  refine ⟨χ', ?_, ?_, ?_⟩
  · rw [hp, ← hχx]
    simp only [χ', CommRingCat.ofHom_comp, Spec.map_comp, Category.assoc]
    change Spec.map (CommRingCat.ofHom χx) ≫ (Spec.map (CommRingCat.ofHom (awayMap (projModelGradingCR W.toProjective) hZ hx)) ≫
        Proj.awayι (projModelGradingCR W.toProjective) (coord W.toProjective 1) hY one_pos) =
      Spec.map (CommRingCat.ofHom χx) ≫ (Spec.map (CommRingCat.ofHom (awayMap (projModelGradingCR W.toProjective) hY hx')) ≫
        Proj.awayι (projModelGradingCR W.toProjective) (coord W.toProjective 2) hZ one_pos)
    rw [Proj.SpecMap_awayMap_awayι, Proj.SpecMap_awayMap_awayι]
  · rw [eq_div_iff hv]; exact hA
  · rw [eq_div_iff hv]; exact hB
