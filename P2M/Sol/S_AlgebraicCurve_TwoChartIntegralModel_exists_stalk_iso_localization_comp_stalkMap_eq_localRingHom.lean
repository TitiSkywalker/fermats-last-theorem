import Mathlib.Algebra.Lie.OfAssociative
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.Classes
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.SpecialFunctions.Bernstein
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Action.Concrete
import Mathlib.CategoryTheory.FiberedCategory.BasedCategory
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Quiver.ReflQuiver
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Nat.Choose.Multinomial
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.Nilpotent
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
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
import Mathlib.Topology.Category.Compactum
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Submodule
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.Morphisms.Proper
import Mathlib.AlgebraicGeometry.Morphisms.Smooth
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.FiberedCategory.HomLift
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Monad.Types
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
import Mathlib.Data.List.ToFinsupp
import Mathlib.Data.Nat.Factorial.DoubleFactorial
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
import Mathlib.RingTheory.Bialgebra.Basic
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Polynomial.Bernstein
import Mathlib.RingTheory.Radical.Basic
import Mathlib.Topology.Algebra.NonUnitalStarAlgebra
import Mathlib.Topology.Algebra.StarSubalgebra
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.ContinuousMap.Polynomial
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
namespace P2MW.S_AlgebraicCurve_TwoChartIntegralModel_exists_stalk_iso_localization_comp_stalkMap_eq_localRingHom

set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry
open AlgebraicCurve AlgebraicCurve.TwoChartIntegralModel

universe u

theorem solution
    (R : Type u) [CommRing R] (F : Type u) [Field F] [Algebra R F] (j : F) [Fact (j ≠ 0)]
    (F₁ : Type u) [Field F₁] [Algebra R F₁] (j₁ : F₁) [Fact (j₁ ≠ 0)]
    (ιF : ↥(chartAlgFin R F₁ j₁) →ₐ[R] ↥(chartAlgFin R F j))
    (m : AlgebraicCurve.TwoChartIntegralModel R F j ⟶ AlgebraicCurve.TwoChartIntegralModel R F₁ j₁)
    (hmF : Spec.map (CommRingCat.ofHom ιF.toRingHom) ≫ ιFin R F₁ j₁ = ιFin R F j ≫ m)
    (y : ↥(XFin R F j)) :
    ∃ (e : (AlgebraicCurve.TwoChartIntegralModel R F j).presheaf.stalk ((ιFin R F j).base y) ≅
          CommRingCat.of (Localization.AtPrime y.asIdeal))
      (e₁ : (AlgebraicCurve.TwoChartIntegralModel R F₁ j₁).presheaf.stalk (m.base ((ιFin R F j).base y)) ≅
          CommRingCat.of (Localization.AtPrime (y.asIdeal.comap ιF.toRingHom))),
      (∀ r : R, e.hom.hom
          ((((AlgebraicCurve.TwoChartIntegralModel R F j).presheaf.germ ⊤ ((ιFin R F j).base y) trivial).hom
            (((toBase R F j).appTop).hom ((Scheme.ΓSpecIso (CommRingCat.of R)).inv.hom r)))) =
        algebraMap R (Localization.AtPrime y.asIdeal) r) ∧
      (∀ r : R, e₁.hom.hom
          ((((AlgebraicCurve.TwoChartIntegralModel R F₁ j₁).presheaf.germ ⊤ (m.base ((ιFin R F j).base y)) trivial).hom
            (((toBase R F₁ j₁).appTop).hom ((Scheme.ΓSpecIso (CommRingCat.of R)).inv.hom r)))) =
        algebraMap R (Localization.AtPrime (y.asIdeal.comap ιF.toRingHom)) r) ∧
      e₁.hom ≫ CommRingCat.ofHom
          (Localization.localRingHom (y.asIdeal.comap ιF.toRingHom) y.asIdeal ιF.toRingHom rfl) =
        m.stalkMap ((ιFin R F j).base y) ≫ e.hom := by

  let y₁ : ↥(XFin R F₁ j₁) := PrimeSpectrum.comap ιF.toRingHom y
  have hpt : (ιFin R F₁ j₁).base y₁ = m.base ((ιFin R F j).base y) := by
    have h := congrArg (fun f => f.base y) hmF
    exact ((Scheme.Hom.comp_apply _ _ y).symm.trans h).trans (Scheme.Hom.comp_apply _ _ y)

  let e : (AlgebraicCurve.TwoChartIntegralModel R F j).presheaf.stalk ((ιFin R F j).base y) ≅ CommRingCat.of (Localization.AtPrime y.asIdeal) :=
    asIso ((ιFin R F j).stalkMap y) ≪≫ Spec.stalkIso (CommRingCat.of ↥(chartAlgFin R F j)) y
  have he : e.hom = (ιFin R F j).stalkMap y ≫ (Spec.stalkIso (CommRingCat.of ↥(chartAlgFin R F j)) y).hom := rfl
  let c : (AlgebraicCurve.TwoChartIntegralModel R F₁ j₁).presheaf.stalk (m.base ((ιFin R F j).base y)) ≅ (AlgebraicCurve.TwoChartIntegralModel R F₁ j₁).presheaf.stalk ((ιFin R F₁ j₁).base y₁) :=
    (AlgebraicCurve.TwoChartIntegralModel R F₁ j₁).presheaf.stalkCongr (.of_eq hpt.symm)
  let e₁ : (AlgebraicCurve.TwoChartIntegralModel R F₁ j₁).presheaf.stalk (m.base ((ιFin R F j).base y)) ≅ CommRingCat.of (Localization.AtPrime y₁.asIdeal) :=
    c ≪≫ asIso ((ιFin R F₁ j₁).stalkMap y₁) ≪≫ Spec.stalkIso (CommRingCat.of ↥(chartAlgFin R F₁ j₁)) y₁
  have he₁ : e₁.hom = c.hom ≫ (ιFin R F₁ j₁).stalkMap y₁ ≫ (Spec.stalkIso (CommRingCat.of ↥(chartAlgFin R F₁ j₁)) y₁).hom := rfl
  have hc : c.hom = (AlgebraicCurve.TwoChartIntegralModel R F₁ j₁).presheaf.stalkSpecializes (specializes_of_eq hpt) := rfl

  have key1 : (Scheme.ΓSpecIso (CommRingCat.of R)).inv ≫ (toBase R F j).app ⊤ ≫
      (AlgebraicCurve.TwoChartIntegralModel R F j).presheaf.germ ⊤ ((ιFin R F j).base y) trivial ≫ e.hom =
      CommRingCat.ofHom (algebraMap R (Localization.AtPrime y.asIdeal)) := by
    rw [he]
    erw [Scheme.Hom.germ_stalkMap_assoc (ιFin R F j) ⊤ y trivial]
    have h2 : (toBase R F j).app ⊤ ≫ (ιFin R F j).app ⊤ =
        (Spec.map (CommRingCat.ofHom (algebraMap R ↥(chartAlgFin R F j)))).app ⊤ := by
      rw [← ιFin_toBase]; rfl
    erw [reassoc_of% h2]
    erw [← Scheme.ΓSpecIso_inv_naturality_assoc]
    show CommRingCat.ofHom (algebraMap R ↥(chartAlgFin R F j)) ≫ (Scheme.ΓSpecIso (CommRingCat.of ↥(chartAlgFin R F j))).inv ≫
      (Spec (CommRingCat.of ↥(chartAlgFin R F j))).presheaf.germ ⊤ y trivial ≫ (Spec.stalkIso (CommRingCat.of ↥(chartAlgFin R F j)) y).hom = _
    rw [Spec.germ_stalkMapIso_hom, Iso.inv_hom_id_assoc, ← CommRingCat.ofHom_comp,
      ← IsScalarTower.algebraMap_eq R ↥(chartAlgFin R F j) (Localization.AtPrime y.asIdeal)]

  have key2 : (Scheme.ΓSpecIso (CommRingCat.of R)).inv ≫ (toBase R F₁ j₁).app ⊤ ≫
      (AlgebraicCurve.TwoChartIntegralModel R F₁ j₁).presheaf.germ ⊤ (m.base ((ιFin R F j).base y)) trivial ≫ e₁.hom =
      CommRingCat.ofHom (algebraMap R (Localization.AtPrime y₁.asIdeal)) := by
    rw [he₁, hc]
    erw [TopCat.Presheaf.germ_stalkSpecializes_assoc]
    erw [Scheme.Hom.germ_stalkMap_assoc (ιFin R F₁ j₁) ⊤ y₁ trivial]
    have h2 : (toBase R F₁ j₁).app ⊤ ≫ (ιFin R F₁ j₁).app ⊤ =
        (Spec.map (CommRingCat.ofHom (algebraMap R ↥(chartAlgFin R F₁ j₁)))).app ⊤ := by
      rw [← ιFin_toBase]; rfl
    erw [reassoc_of% h2]
    erw [← Scheme.ΓSpecIso_inv_naturality_assoc]
    show CommRingCat.ofHom (algebraMap R ↥(chartAlgFin R F₁ j₁)) ≫ (Scheme.ΓSpecIso (CommRingCat.of ↥(chartAlgFin R F₁ j₁))).inv ≫
      (Spec (CommRingCat.of ↥(chartAlgFin R F₁ j₁))).presheaf.germ ⊤ y₁ trivial ≫ (Spec.stalkIso (CommRingCat.of ↥(chartAlgFin R F₁ j₁)) y₁).hom = _
    rw [Spec.germ_stalkMapIso_hom, Iso.inv_hom_id_assoc, ← CommRingCat.ofHom_comp,
      ← IsScalarTower.algebraMap_eq R ↥(chartAlgFin R F₁ j₁) (Localization.AtPrime y₁.asIdeal)]

  have h3 : m.stalkMap ((ιFin R F j).base y) ≫ (ιFin R F j).stalkMap y =
      c.hom ≫ (ιFin R F₁ j₁).stalkMap y₁ ≫ (Spec.map (CommRingCat.ofHom ιF.toRingHom)).stalkMap y := by
    have hA := Scheme.Hom.stalkMap_comp (ιFin R F j) m y
    have hB := Scheme.Hom.stalkMap_congr_hom _ _ hmF.symm y
    have hC := Scheme.Hom.stalkMap_comp (Spec.map (CommRingCat.ofHom ιF.toRingHom)) (ιFin R F₁ j₁) y
    erw [← hA, hB, hC]
    rfl
  have key3 : e₁.hom ≫ CommRingCat.ofHom
      (Localization.localRingHom (y.asIdeal.comap ιF.toRingHom) y.asIdeal ιF.toRingHom rfl) =
      m.stalkMap ((ιFin R F j).base y) ≫ e.hom := by
    rw [he, he₁, reassoc_of% h3]
    erw [← Scheme.localRingHom_comp_stalkIso (CommRingCat.ofHom ιF.toRingHom) y]
    simp only [Category.assoc, Iso.inv_hom_id, Category.comp_id]
    rfl
  refine ⟨e, e₁, fun r => ?_, fun r => ?_, key3⟩
  · have h := congrArg (fun f => f.hom r) key1
    simp only [CommRingCat.hom_comp, RingHom.comp_apply, CommRingCat.hom_ofHom] at h
    exact h
  · have h := congrArg (fun f => f.hom r) key2
    simp only [CommRingCat.hom_comp, RingHom.comp_apply, CommRingCat.hom_ofHom] at h
    exact h
