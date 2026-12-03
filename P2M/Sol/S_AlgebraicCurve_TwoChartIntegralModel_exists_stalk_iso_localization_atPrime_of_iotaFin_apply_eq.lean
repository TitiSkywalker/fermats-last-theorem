import Mathlib.Algebra.Lie.OfAssociative
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Modules.Sheaf
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Action.Concrete
import Mathlib.CategoryTheory.FiberedCategory.BasedCategory
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.Nilpotent
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.Tactic.Linarith.NNRealPreprocessor
import Mathlib.Tactic.NormNum.Irrational
import Mathlib.Tactic.NormNum.IsCoprime
import Mathlib.Tactic.NormNum.IsSquare
import Mathlib.Tactic.NormNum.LegendreSymbol
import Mathlib.Tactic.NormNum.ModEq
import Mathlib.Tactic.NormNum.NatFib
import Mathlib.Tactic.NormNum.NatLog
import Mathlib.Tactic.NormNum.NatSqrt
import Mathlib.Tactic.NormNum.Ordinal
import Mathlib.Tactic.NormNum.Parity
import Mathlib.Tactic.NormNum.Prime
import Mathlib.Tactic.NormNum.RealSqrt
import Mathlib.Algebra.Category.ModuleCat.Sheaf.Abelian
import Mathlib.Algebra.Category.ModuleCat.Sheaf.Colimits
import Mathlib.Algebra.Category.ModuleCat.Sheaf.PullbackContinuous
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Submodule
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.Modules.Presheaf
import Mathlib.AlgebraicGeometry.Morphisms.Proper
import Mathlib.AlgebraicGeometry.Morphisms.Smooth
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.Bicategory.Adjunction.Cat
import Mathlib.CategoryTheory.Bicategory.Functor.LocallyDiscrete
import Mathlib.CategoryTheory.FiberedCategory.HomLift
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Commutator.Finite
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.Topology.Sheaves.Module
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Definitions.Def_AlgebraicCurve_TwoChartIntegralModel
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
namespace P2MW.S_AlgebraicCurve_TwoChartIntegralModel_exists_stalk_iso_localization_atPrime_of_iotaFin_apply_eq

set_option autoImplicit false
open CategoryTheory CategoryTheory.Limits AlgebraicGeometry Opposite TopologicalSpace
open AlgebraicCurve AlgebraicCurve.TwoChartIntegralModel

universe u

namespace K1StalkLoc

variable (R : Type u) [CommRing R] (F : Type u) [Field F] [Algebra R F] (j : F) [Fact (j ≠ 0)]

set_option quotPrecheck false in
local notation "X" => AlgebraicCurve.TwoChartIntegralModel R F j
set_option quotPrecheck false in
local notation "B" => (↥(AlgebraicCurve.TwoChartIntegralModel.chartAlgFin R F j))

theorem read_germ (y : ↥(XFin R F j)) (t : B) :
    (StructureSheaf.stalkIso B y).symm.toRingEquiv.toCommRingCatIso.hom.hom
      (((Spec (CommRingCat.of B)).presheaf.germ ⊤ y trivial).hom
        ((Scheme.ΓSpecIso (CommRingCat.of B)).inv.hom t)) =
      algebraMap B (Localization.AtPrime y.asIdeal) t :=
  (StructureSheaf.stalkIso B y).symm.commutes t

theorem germ_app_appIso_inv (y : ↥(XFin R F j)) (t : Γ(Spec (CommRingCat.of B), ⊤)) :
    ((Spec (CommRingCat.of B)).presheaf.germ ((ιFin R F j) ⁻¹ᵁ ((ιFin R F j) ''ᵁ ⊤)) y
        (show (ιFin R F j).base y ∈ (ιFin R F j) ''ᵁ ⊤ from ⟨y, trivial, rfl⟩)).hom
      (((ιFin R F j).app ((ιFin R F j) ''ᵁ ⊤)).hom ((((ιFin R F j).appIso ⊤).inv).hom t)) =
    ((Spec (CommRingCat.of B)).presheaf.germ ⊤ y trivial).hom t := by
  have e4 := CategoryTheory.ConcreteCategory.congr_hom ((ιFin R F j).appIso_inv_app ⊤) t
  rw [CategoryTheory.comp_apply] at e4
  change ((Spec (CommRingCat.of B)).presheaf.germ _ y _) (((ιFin R F j).app _) (((ιFin R F j).appIso ⊤).inv t)) =
    ((Spec (CommRingCat.of B)).presheaf.germ ⊤ y trivial) t
  rw [e4]
  exact TopCat.Presheaf.germ_res_apply (Spec (CommRingCat.of B)).presheaf _ y _ t

theorem main (z : ↥X) (y : ↥(XFin R F j)) (hy : (ιFin R F j).base y = z) :
    ∃ e : (X).presheaf.stalk z ≅ CommRingCat.of (Localization.AtPrime y.asIdeal),
      (∀ r : R, e.hom.hom
          (((X).presheaf.germ ⊤ z trivial).hom
            (((toBase R F j).appTop).hom ((Scheme.ΓSpecIso (CommRingCat.of R)).inv.hom r))) =
        algebraMap R (Localization.AtPrime y.asIdeal) r) ∧
      (∀ a : B, e.hom.hom
          ((((X).presheaf.germ ((ιFin R F j) ''ᵁ ⊤) z ⟨y, trivial, hy⟩).hom.comp
              ((((ιFin R F j).appIso ⊤).inv.hom).comp
                (Scheme.ΓSpecIso (CommRingCat.of B)).inv.hom)) a) =
        algebraMap B (Localization.AtPrime y.asIdeal) a) := by
  classical
  subst hy

  let e₂ : (X).presheaf.stalk ((ιFin R F j).base y) ≅ (Spec (CommRingCat.of B)).presheaf.stalk y :=
    asIso ((ιFin R F j).stalkMap y)
  let e₃ : (Spec (CommRingCat.of B)).presheaf.stalk y ≅ CommRingCat.of (Localization.AtPrime y.asIdeal) :=
    (StructureSheaf.stalkIso B y).symm.toRingEquiv.toCommRingCatIso

  have hmove : ∀ (U : (X).Opens) (hU : (ιFin R F j).base y ∈ U) (s : Γ(X, U)),
      e₂.hom.hom (((X).presheaf.germ U ((ιFin R F j).base y) hU).hom s) =
        ((Spec (CommRingCat.of B)).presheaf.germ ((ιFin R F j) ⁻¹ᵁ U) y hU).hom (((ιFin R F j).app U).hom s) := by
    intro U hU s
    exact Scheme.Hom.germ_stalkMap_apply (ιFin R F j) U y hU s
  refine ⟨e₂ ≪≫ e₃, ?_, ?_⟩
  · intro r
    rw [Iso.trans_hom, CommRingCat.hom_comp, RingHom.comp_apply, hmove]

    have c2 := CategoryTheory.ConcreteCategory.congr_hom
      (Scheme.Hom.comp_appTop (ιFin R F j) (toBase R F j)) ((Scheme.ΓSpecIso (CommRingCat.of R)).inv.hom r)
    rw [CategoryTheory.comp_apply] at c2
    have c3 := CategoryTheory.ConcreteCategory.congr_hom
      (Scheme.ΓSpecIso_inv_naturality (CommRingCat.ofHom (algebraMap R B))) r
    rw [CategoryTheory.comp_apply, CategoryTheory.comp_apply] at c3
    have c1 : ((ιFin R F j).app ⊤).hom (((toBase R F j).appTop).hom ((Scheme.ΓSpecIso (CommRingCat.of R)).inv.hom r)) =
        (Scheme.ΓSpecIso (CommRingCat.of B)).inv.hom (algebraMap R B r) := by
      change ((ιFin R F j).appTop) (((toBase R F j).appTop) ((Scheme.ΓSpecIso (CommRingCat.of R)).inv r)) =
        (Scheme.ΓSpecIso (CommRingCat.of B)).inv (algebraMap R B r)
      have c0 : (ιFin R F j ≫ toBase R F j).appTop =
          (Spec.map (CommRingCat.ofHom (algebraMap R B))).appTop := by
        rw [ιFin_toBase]
      rw [← c2, c0]
      exact c3.symm
    have c4 : ((Spec (CommRingCat.of B)).presheaf.germ ((ιFin R F j) ⁻¹ᵁ ⊤) y trivial).hom
          (((ιFin R F j).app ⊤).hom (((toBase R F j).appTop).hom ((Scheme.ΓSpecIso (CommRingCat.of R)).inv.hom r))) =
        ((Spec (CommRingCat.of B)).presheaf.germ ⊤ y trivial).hom
          ((Scheme.ΓSpecIso (CommRingCat.of B)).inv.hom (algebraMap R B r)) := by
      rw [c1]; rfl
    rw [c4]
    have h5 := read_germ R F j y (algebraMap R B r)
    rw [← IsScalarTower.algebraMap_apply] at h5
    exact h5
  · intro a
    rw [Iso.trans_hom, CommRingCat.hom_comp, RingHom.comp_apply, RingHom.comp_apply, RingHom.comp_apply, hmove,
      germ_app_appIso_inv R F j y]
    exact read_germ R F j y a

end K1StalkLoc

theorem solution
    (R : Type u) [CommRing R] (F : Type u) [Field F] [Algebra R F] (j : F) [Fact (j ≠ 0)]
    (z : ↥(AlgebraicCurve.TwoChartIntegralModel R F j))
    (y : ↥(AlgebraicCurve.TwoChartIntegralModel.XFin R F j))
    (hy : (AlgebraicCurve.TwoChartIntegralModel.ιFin R F j).base y = z) :
    ∃ e : (AlgebraicCurve.TwoChartIntegralModel R F j).presheaf.stalk z ≅
        CommRingCat.of (Localization.AtPrime y.asIdeal),
      (∀ r : R, e.hom.hom
          (((AlgebraicCurve.TwoChartIntegralModel R F j).presheaf.germ ⊤ z trivial).hom
            (((AlgebraicCurve.TwoChartIntegralModel.toBase R F j).appTop).hom
              ((Scheme.ΓSpecIso (CommRingCat.of R)).inv.hom r))) =
        algebraMap R (Localization.AtPrime y.asIdeal) r) ∧
      (∀ a : ↥(AlgebraicCurve.TwoChartIntegralModel.chartAlgFin R F j), e.hom.hom
          ((((AlgebraicCurve.TwoChartIntegralModel R F j).presheaf.germ
                ((AlgebraicCurve.TwoChartIntegralModel.ιFin R F j) ''ᵁ ⊤) z ⟨y, trivial, hy⟩).hom.comp
              ((((AlgebraicCurve.TwoChartIntegralModel.ιFin R F j).appIso ⊤).inv.hom).comp
                (Scheme.ΓSpecIso (CommRingCat.of
                  ↥(AlgebraicCurve.TwoChartIntegralModel.chartAlgFin R F j))).inv.hom)) a) =
        algebraMap (↥(AlgebraicCurve.TwoChartIntegralModel.chartAlgFin R F j))
          (Localization.AtPrime y.asIdeal) a) :=
  K1StalkLoc.main R F j z y hy
