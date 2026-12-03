import Mathlib.Algebra.Azumaya.Basic
import Mathlib.Algebra.Lie.OfAssociative
import Mathlib.Algebra.Module.StablyFree.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Modules.Sheaf
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.FiberedCategory.BasedCategory
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Quiver.ReflQuiver
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.Ideal.Quotient.HasFiniteQuotients
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleModule.WedderburnArtin
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.TotallySplit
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
import Mathlib.Algebra.Azumaya.Defs
import Mathlib.Algebra.Category.ModuleCat.Sheaf.Abelian
import Mathlib.Algebra.Category.ModuleCat.Sheaf.Colimits
import Mathlib.Algebra.Category.ModuleCat.Sheaf.PullbackContinuous
import Mathlib.Algebra.Central.End
import Mathlib.Algebra.Central.TensorProduct
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
import Mathlib.Algebra.Lie.Submodule
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Polynomial.Bivariate
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.AlgebraicGeometry.Modules.Presheaf
import Mathlib.AlgebraicGeometry.Morphisms.Proper
import Mathlib.AlgebraicGeometry.Morphisms.Smooth
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Bicategory.Adjunction.Cat
import Mathlib.CategoryTheory.Bicategory.Functor.LocallyDiscrete
import Mathlib.CategoryTheory.FiberedCategory.HomLift
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Monoidal.Skeleton
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.LinearAlgebra.LinearDisjoint
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.MeasureTheory.Measure.FiniteMeasure
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Interval.Basic
import Mathlib.RepresentationTheory.Homological.GroupCohomology.Basic
import Mathlib.RepresentationTheory.Invariants
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Flat.Rank
import Mathlib.RingTheory.Ideal.AssociatedPrime.Finiteness
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleModule.Isotypic
import Mathlib.RingTheory.SimpleRing.Congr
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.SimpleRing.Matrix
import Mathlib.RingTheory.UniqueFactorizationDomain.ClassGroup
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
namespace P2MW.S_AlgebraicCurve_TwoChartIntegralModel_isNoetherianRing_stalk_and_essFiniteType_and_isDomain_and_injective

set_option autoImplicit false

universe u

open CategoryTheory AlgebraicGeometry AlgebraicCurve AlgebraicCurve.TwoChartIntegralModel

namespace StalkProps

variable {R : Type u} [CommRing R] [IsDomain R] [IsNoetherianRing R] {F : Type u} [Field F] [Algebra R F]

set_option maxHeartbeats 3200000 in
theorem chart (hinj : Function.Injective (algebraMap R F)) (j : F) [Fact (j ≠ 0)]
    (C : Subalgebra R F) (hFT : Algebra.FiniteType R ↥C)
    (ι : Spec (CommRingCat.of ↥C) ⟶ AlgebraicCurve.TwoChartIntegralModel R F j) [IsOpenImmersion ι]
    (hι : ι ≫ toBase R F j = Spec.map (CommRingCat.ofHom (algebraMap R ↥C)))
    (y : ↥(Spec (CommRingCat.of ↥C)))
    [Algebra R ((AlgebraicCurve.TwoChartIntegralModel R F j).presheaf.stalk (ι.base y))]
    (halg : ∀ r : R, algebraMap R ((AlgebraicCurve.TwoChartIntegralModel R F j).presheaf.stalk (ι.base y)) r =
      (((AlgebraicCurve.TwoChartIntegralModel R F j).presheaf.germ ⊤ (ι.base y) trivial).hom
        (((toBase R F j).appTop).hom ((Scheme.ΓSpecIso (CommRingCat.of R)).inv.hom r)))) :
    IsNoetherianRing ((AlgebraicCurve.TwoChartIntegralModel R F j).presheaf.stalk (ι.base y)) ∧
    Algebra.EssFiniteType R ((AlgebraicCurve.TwoChartIntegralModel R F j).presheaf.stalk (ι.base y)) ∧
    IsDomain ((AlgebraicCurve.TwoChartIntegralModel R F j).presheaf.stalk (ι.base y)) ∧
    Function.Injective (algebraMap R ((AlgebraicCurve.TwoChartIntegralModel R F j).presheaf.stalk (ι.base y))) := by
  classical
  haveI : IsIso (ι.stalkMap y) := (IsOpenImmersion.iff_isIso_stalkMap.mp inferInstance).2 y
  let Loc := Localization.AtPrime y.asIdeal
  let eS : (AlgebraicCurve.TwoChartIntegralModel R F j).presheaf.stalk (ι.base y) ≅ CommRingCat.of Loc := asIso (ι.stalkMap y) ≪≫ Spec.stalkIso (CommRingCat.of ↥C) y
  let rS : ((AlgebraicCurve.TwoChartIntegralModel R F j).presheaf.stalk (ι.base y) : Type u) ≃+* Loc := eS.commRingCatIsoToRingEquiv

  have key : ∀ r : R, rS (algebraMap R _ r) = algebraMap ↥C Loc (algebraMap R ↥C r) := by
    intro r
    rw [halg r]
    change (Spec.stalkIso (CommRingCat.of ↥C) y).hom (ι.stalkMap y ((AlgebraicCurve.TwoChartIntegralModel R F j).presheaf.germ ⊤ (ι.base y) trivial
      ((toBase R F j).appTop ((Scheme.ΓSpecIso (CommRingCat.of R)).inv r)))) = _
    erw [Scheme.Hom.germ_stalkMap_apply ι ⊤ y trivial]
    have s1 : ι.app ⊤ ((toBase R F j).appTop ((Scheme.ΓSpecIso (CommRingCat.of R)).inv r)) =
        (Scheme.ΓSpecIso (CommRingCat.of ↥C)).inv (algebraMap R ↥C r) := by
      have h1 : ι.app ⊤ ((toBase R F j).appTop ((Scheme.ΓSpecIso (CommRingCat.of R)).inv r)) =
          (ι ≫ toBase R F j).appTop ((Scheme.ΓSpecIso (CommRingCat.of R)).inv r) := by
        rw [Scheme.Hom.comp_appTop]; rfl
      rw [h1, hι]
      have h2 := Scheme.ΓSpecIso_inv_naturality (CommRingCat.ofHom (algebraMap R ↥C))
      have h3 := congrArg (fun g : CommRingCat.of R ⟶ Γ(Spec (CommRingCat.of ↥C), ⊤) => g.hom r) h2
      simp only [CommRingCat.hom_comp, RingHom.comp_apply] at h3
      exact h3.symm
    erw [s1]
    have s2 := congrArg (fun g : Γ(Spec (CommRingCat.of ↥C), ⊤) ⟶ CommRingCat.of Loc =>
      g.hom ((Scheme.ΓSpecIso (CommRingCat.of ↥C)).inv (algebraMap R ↥C r))) (Spec.germ_stalkMapIso_hom y)
    simp only [CommRingCat.comp_apply] at s2
    erw [s2]
    simp
    rfl

  haveI : IsNoetherianRing ↥C := Algebra.FiniteType.isNoetherianRing R ↥C
  haveI : IsNoetherianRing Loc := IsLocalization.isNoetherianRing y.asIdeal.primeCompl Loc inferInstance
  haveI : Algebra.EssFiniteType ↥C Loc := Algebra.EssFiniteType.of_isLocalization Loc y.asIdeal.primeCompl
  haveI : Algebra.EssFiniteType R Loc := Algebra.EssFiniteType.comp R ↥C Loc
  haveI : IsDomain Loc := IsLocalization.isDomain_localization y.asIdeal.primeCompl_le_nonZeroDivisors
  have hinjC : Function.Injective (algebraMap R ↥C) := by
    intro a b hab
    apply hinj
    have := congrArg (fun c : ↥C => (c : F)) hab
    simpa using this
  have hinjLoc : Function.Injective (algebraMap R Loc) := by
    rw [IsScalarTower.algebraMap_eq R ↥C Loc]
    exact (IsLocalization.injective Loc y.asIdeal.primeCompl_le_nonZeroDivisors).comp hinjC

  let eA : ((AlgebraicCurve.TwoChartIntegralModel R F j).presheaf.stalk (ι.base y) : Type u) ≃ₐ[R] Loc := AlgEquiv.ofRingEquiv (f := rS) key
  refine ⟨isNoetherianRing_of_ringEquiv Loc rS.symm, ?_, MulEquiv.isDomain Loc rS.toMulEquiv, ?_⟩
  · exact (Algebra.EssFiniteType.iff_of_algEquiv eA).mpr inferInstance
  · intro a b hab
    apply hinjLoc
    have := congrArg rS hab
    rwa [key, key] at this

end StalkProps

theorem solution
    (R : Type u) [CommRing R] [IsDomain R] [IsNoetherianRing R] (F : Type u) [Field F] [Algebra R F]
    (hinj : Function.Injective (algebraMap R F)) (j : F) [Fact (j ≠ 0)]
    (hFT : Algebra.FiniteType R ↥(chartAlgFin R F j)) (hFT' : Algebra.FiniteType R ↥(chartAlgInf R F j))
    (z : ↥(AlgebraicCurve.TwoChartIntegralModel R F j))

    [Algebra R ((AlgebraicCurve.TwoChartIntegralModel R F j).presheaf.stalk z)]
    (halg : ∀ r : R, algebraMap R ((AlgebraicCurve.TwoChartIntegralModel R F j).presheaf.stalk z) r =
      (((AlgebraicCurve.TwoChartIntegralModel R F j).presheaf.germ ⊤ z trivial).hom
        (((toBase R F j).appTop).hom ((Scheme.ΓSpecIso (CommRingCat.of R)).inv.hom r)))) :
    IsNoetherianRing ((AlgebraicCurve.TwoChartIntegralModel R F j).presheaf.stalk z) ∧
    Algebra.EssFiniteType R ((AlgebraicCurve.TwoChartIntegralModel R F j).presheaf.stalk z) ∧
    IsDomain ((AlgebraicCurve.TwoChartIntegralModel R F j).presheaf.stalk z) ∧
    Function.Injective (algebraMap R ((AlgebraicCurve.TwoChartIntegralModel R F j).presheaf.stalk z)) := by
  rcases mem_range_ιFin_or_mem_range_ιInf R F j z with ⟨y, rfl⟩ | ⟨y, rfl⟩
  · exact StalkProps.chart hinj j (chartAlgFin R F j) hFT (ιFin R F j) (ιFin_toBase R F j) y halg
  · exact StalkProps.chart hinj j (chartAlgInf R F j) hFT' (ιInf R F j) (ιInf_toBase R F j) y halg
