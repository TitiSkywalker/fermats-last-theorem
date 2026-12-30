module
import Batteries.Recycling.RBTree.Basic
import Mathlib.Algebra.AddConstMap.Equiv
import Mathlib.Algebra.Category.CommHopfAlgCat
import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.Category.ModuleCat.Presheaf.Monoidal
import Mathlib.Algebra.Colimit.Ring
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Positive.Field
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Order.Ring.StandardPart
import Mathlib.Algebra.QuadraticAlgebra.Basic
import Mathlib.Algebra.Quandle
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Algebra.RingQuot
import Mathlib.Algebra.SkewMonoidAlgebra.Basic
import Mathlib.Algebra.Symmetrized
import Mathlib.Algebra.Tropical.Basic
import Mathlib.AlgebraicGeometry.EllipticCurve.VariableChange
import Mathlib.AlgebraicGeometry.ProjectiveSpectrum.StructureSheaf
import Mathlib.AlgebraicGeometry.ValuativeCriterion
import Mathlib.AlgebraicTopology.Quasicategory.TwoTruncated
import Mathlib.AlgebraicTopology.SimplexCategory.GeneratorsRelations.Basic
import Mathlib.AlgebraicTopology.SimplicialNerve
import Mathlib.Analysis.AperiodicOrder.Delone.Basic
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Field.UnitBall
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Bicategory.Adjunction.Adj
import Mathlib.CategoryTheory.Bicategory.CatEnriched
import Mathlib.CategoryTheory.Bicategory.Free
import Mathlib.CategoryTheory.Bicategory.Grothendieck
import Mathlib.CategoryTheory.Bicategory.InducedBicategory
import Mathlib.CategoryTheory.Bicategory.LocallyGroupoid
import Mathlib.CategoryTheory.Category.Factorisation
import Mathlib.CategoryTheory.Category.KleisliCat
import Mathlib.CategoryTheory.Endofunctor.Algebra
import Mathlib.CategoryTheory.FiberedCategory.BasedCategory
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Sigma.Basic
import Mathlib.CategoryTheory.Sites.Descent.DescentDataPrime
import Mathlib.CategoryTheory.Sites.NonabelianCohomology.H1
import Mathlib.Combinatorics.Configuration
import Mathlib.Combinatorics.Enumerative.DyckWord
public import Mathlib.Combinatorics.Quiver.ReflQuiver
import Mathlib.Combinatorics.Quiver.Schreier
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Combinatorics.Tiling.Tile
import Mathlib.Computability.Language
import Mathlib.Computability.PartrecCode
import Mathlib.Data.BitVec
import Mathlib.Data.FinEnum
import Mathlib.Data.Finmap
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Num.ZNum
import Mathlib.Data.Ordmap.Ordset
import Mathlib.Data.Semiquot
import Mathlib.Data.WSeq.Basic
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.FieldTheory.PerfectClosure
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Euclidean.Sphere.Basic
import Mathlib.Geometry.Manifold.DerivationBundle
import Mathlib.Geometry.Manifold.Sheaf.LocallyRingedSpace
import Mathlib.GroupTheory.Coprod.Basic
import Mathlib.GroupTheory.CoprodI
import Mathlib.GroupTheory.FreeGroup.NielsenSchreier
import Mathlib.GroupTheory.IsPerfect
import Mathlib.GroupTheory.MonoidLocalization.GrothendieckGroup
import Mathlib.GroupTheory.RegularWreathProduct
import Mathlib.LinearAlgebra.CliffordAlgebra.Equivs
import Mathlib.LinearAlgebra.Matrix.WithConv
import Mathlib.LinearAlgebra.SpecialLinearGroup
import Mathlib.LinearAlgebra.SymmetricAlgebra.Basic
import Mathlib.LinearAlgebra.SymplecticGroup
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Dioph
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.NumberField.AdeleRing
import Mathlib.NumberTheory.Padics.PadicIntegers
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.NumberTheory.Zsqrtd.GaussianInt
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.Types.Arithmetic
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.GradedAlgebra.TensorProduct
import Mathlib.RingTheory.HahnSeries.Multiplication
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.GroupLike
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.MvPowerSeries.Inverse
import Mathlib.RingTheory.NormalClosure
import Mathlib.RingTheory.Perfectoid.BDeRham
import Mathlib.RingTheory.PiTensorProduct
import Mathlib.RingTheory.Polynomial.UniversalFactorizationRing
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.SetTheory.Lists
import Mathlib.SetTheory.Ordinal.Notation
import Mathlib.SetTheory.ZFC.Class
import Mathlib.Tactic.ComputeAsymptotics.Multiseries.Defs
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
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Category.TopCat.Monoidal
import Mathlib.Topology.LocallyConstant.Algebra
import Mathlib.Topology.UniformSpace.CompareReals
import Std.Data.ExtHashSet.Basic
import Std.Data.ExtTreeSet.Basic
import Std.Http.Data.Headers
import Std.Time.DateTime.Timestamp
import Batteries.Control.Nondet.Basic
import Lean.Meta.Tactic.Rewrite
import Mathlib.Algebra.AddConstMap.Basic
import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Closed
import Mathlib.Algebra.Category.ModuleCat.Presheaf.Colimits
import Mathlib.Algebra.DualNumber
import Mathlib.Algebra.Group.Action.Pointwise.Set.Finite
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Jordan.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Order.Ring.Archimedean
import Mathlib.Algebra.Polynomial.Bivariate
import Mathlib.Algebra.QuadraticAlgebra.Defs
import Mathlib.Algebra.QuaternionBasis
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.Algebra.Ring.Subring.Order
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.Algebra.Star.LinearMap
import Mathlib.AlgebraicGeometry.AlgClosed.Basic
import Mathlib.AlgebraicGeometry.EllipticCurve.Weierstrass
import Mathlib.AlgebraicGeometry.Morphisms.Proper
import Mathlib.AlgebraicGeometry.Morphisms.Smooth
import Mathlib.AlgebraicGeometry.ProjectiveSpectrum.Topology
import Mathlib.AlgebraicTopology.SimplicialCategory.Basic
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Order
import Mathlib.Analysis.CStarAlgebra.SpecialFunctions.PosPart
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Convex.StrictConvexBetween
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Affine.Convex
import Mathlib.Analysis.Normed.Group.BallSphere
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.Bicategory.Adjunction.Mate
import Mathlib.CategoryTheory.Bicategory.NaturalTransformation.Pseudo
import Mathlib.CategoryTheory.Category.Bipointed
import Mathlib.CategoryTheory.Core
import Mathlib.CategoryTheory.FiberedCategory.HomLift
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Limits.Shapes.Pullback.ChosenPullback
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Cat
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Sites.Descent.DescentData
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.Hall.Basic
import Mathlib.Combinatorics.Quiver.Arborescence
import Mathlib.Combinatorics.Quiver.ConnectedComponent
import Mathlib.Combinatorics.Quiver.Covering
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Computability.Partrec
import Mathlib.Data.Finite.Perm
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Finset.MulAntidiagonal
import Mathlib.Data.Finset.SMulAntidiagonal
import Mathlib.Data.List.AList
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Data.Num.Lemmas
import Mathlib.Data.Ordering.Lemmas
import Mathlib.Data.Ordmap.Invariants
import Mathlib.Data.Seq.Basic
import Mathlib.Data.Vector3
import Mathlib.Geometry.Euclidean.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.Geometry.Manifold.Sheaf.Smooth
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.FreeGroup.IsFreeGroup
import Mathlib.GroupTheory.Nilpotent
import Mathlib.LinearAlgebra.CliffordAlgebra.Star
import Mathlib.LinearAlgebra.PiTensorProduct.Basic
import Mathlib.LinearAlgebra.Projectivization.Constructions
import Mathlib.LinearAlgebra.QuadraticForm.Prod
import Mathlib.LinearAlgebra.TensorProduct.Decomposition
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.InfiniteAdeleRing
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Padics.PadicNumbers
import Mathlib.NumberTheory.PellMatiyasevic
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.Order.Quotient
import Mathlib.Order.Types.Defs
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RingTheory.Bialgebra.GroupLike
import Mathlib.RingTheory.DedekindDomain.FiniteAdeleRing
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.FreeCommRing
import Mathlib.RingTheory.GradedAlgebra.AlgHom
import Mathlib.RingTheory.GradedAlgebra.HomogeneousLocalization
import Mathlib.RingTheory.HahnSeries.Addition
import Mathlib.RingTheory.HopfAlgebra.Convolution
import Mathlib.RingTheory.HopfAlgebra.TensorProduct
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.MvPowerSeries.NoZeroDivisors
import Mathlib.RingTheory.Perfectoid.FontaineTheta
import Mathlib.RingTheory.Polynomial.IsIntegral
import Mathlib.RingTheory.Polynomial.Resultant.Basic
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.RingHom.Injective
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.Valuation.Discrete.IsDiscreteValuationRing
import Mathlib.RingTheory.Valuation.LocalSubring
import Mathlib.SetTheory.Ordinal.Principal
import Mathlib.SetTheory.ZFC.Ordinal
import Mathlib.Tactic.ComputeAsymptotics.Multiseries.Corecursion
import Mathlib.Tactic.ComputeAsymptotics.Multiseries.Majorized
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.MetricSpace.Cover
import Mathlib.Topology.Separation.Connected
import Mathlib.Topology.UniformSpace.AbsoluteValue
import Std.Data.ExtHashMap.Basic
import Std.Data.ExtTreeMap.Basic
import Std.Data.TreeSet.AdditionalOperations
import Std.Http.Data.Headers.Basic
import Std.Internal.Do
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Std.Time.DateTime.WallTime
public import Definitions.Def_AlgebraicCurve_TwoChartIntegralModel
public import Definitions.Def_AlgebraicCurve_CurveModel
import Lean.Compiler.LCNF.Main
import Lean.Elab.AssertExists
import Lean.Elab.BinderPredicates
import Lean.Elab.BuiltinCommand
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
import Lean.Elab.BuiltinTerm
import Lean.Elab.CheckTactic
import Lean.Elab.Command.WithWeakNamespace
import Lean.Elab.ConfigEval.Builtins
import Lean.Elab.Declaration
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
import Lean.Elab.Tactic.Calc
import Lean.Elab.Tactic.Cbv
import Lean.Elab.Tactic.CbvSimproc
import Lean.Elab.Tactic.Classical
import Lean.Elab.Tactic.Congr
import Lean.Elab.Tactic.Conv.Cbv
import Lean.Elab.Tactic.Conv.Change
import Lean.Elab.Tactic.Conv.Congr
import Lean.Elab.Tactic.Conv.Delta
import Lean.Elab.Tactic.Conv.Lets
import Lean.Elab.Tactic.Conv.Pattern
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
import Lean.Elab.Tactic.Ext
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
import Lean.Elab.Tactic.Omega.Frontend
import Lean.Elab.Tactic.RCases
import Lean.Elab.Tactic.Repeat
import Lean.Elab.Tactic.Rewrites
import Lean.Elab.Tactic.Rfl
import Lean.Elab.Tactic.Show
import Lean.Elab.Tactic.ShowTerm
import Lean.Elab.Tactic.SimpArith
import Lean.Elab.Tactic.Simpa
import Lean.Elab.Tactic.Simproc
import Lean.Elab.Tactic.SolveByElim
import Lean.Elab.Tactic.Symm
import Lean.Elab.Time
import Lean.Compiler.LCNF.CompilerM
import Lean.Elab.BuiltinDo.Basic
import Lean.Elab.BuiltinDo.Forward
import Lean.Elab.Calc
import Lean.Elab.MutualDef
import Lean.Elab.MutualInductive
import Lean.Elab.Notation
import Lean.Elab.StructInstHint
import Lean.Elab.Tactic.BVDecide.BVCheck
import Lean.Elab.Tactic.Change
import Lean.Elab.Tactic.Conv.Simp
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
import Lean.Elab.Tactic.Induction
import Lean.Elab.Tactic.Lets
import Lean.Elab.Tactic.Omega.Core
import Lean.Elab.Tactic.Unfold
import Lean.Linter.MissingDocs
import Lean.Meta.CheckTactic
import Lean.Meta.Tactic
import Lean.Meta.Tactic.Cbv.CbvSimproc
import Lean.Server.CodeActions.Attr
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_AlgebraicCurve_CurveModel_pointEquivPlace_eq_of_forall_sub_algebraMap_mem_nonunits_of_twoChartIntegralModel

set_option autoImplicit false

open CategoryTheory AlgebraicGeometry AlgebraicCurve

universe u v

noncomputable section
open CategoryTheory CategoryTheory.Limits AlgebraicGeometry AlgebraicCurve IsLocalRing
namespace K6card

section TwoChart

open AlgebraicCurve.TwoChartIntegralModel

variable (R : Type u) [CommRing R] (F : Type u) [Field F] [Algebra R F] (j : F) [Fact (j ≠ 0)]

theorem span_overlap_aux {X Y Z : Scheme.{u}} (f : X ⟶ Y) (g : X ⟶ Z) (y : Y) (z : Z)
    (k : WalkingSpan) (fi : k ⟶ WalkingSpan.left) (fj : k ⟶ WalkingSpan.right)
    (w : (span f g).obj k) (h₁ : (span f g).map fi w = y) (h₂ : (span f g).map fj w = z) :
    ∃ x : X, f.base x = y ∧ g.base x = z := by
  match k, fi, fj, w, h₁, h₂ with
  | none, WidePushoutShape.Hom.init _, WidePushoutShape.Hom.init _, w, h₁, h₂ => exact ⟨w, h₁, h₂⟩

theorem ιFin_eq_ιInf_iff (x₀ : XFin R F j) (xi : XInf R F j) :
    (ιFin R F j).base x₀ = (ιInf R F j).base xi ↔
      ∃ w : XMid R F j, (fFin R F j).base w = x₀ ∧ (fInf R F j).base w = xi := by
  constructor
  · intro h
    obtain ⟨k, fi, fj, w, h₁, h₂⟩ :=
      (Scheme.IsLocallyDirected.ι_eq_ι_iff (F := span (fFin R F j) (fInf R F j))
        (i := WalkingSpan.left) (j := WalkingSpan.right) (xi := x₀) (xj := xi)).mp h
    exact span_overlap_aux _ _ _ _ k fi fj w h₁ h₂
  · rintro ⟨w, rfl, rfl⟩
    change (fFin R F j ≫ ιFin R F j).base w = (fInf R F j ≫ ιInf R F j).base w
    rw [glue_condition]

theorem range_fInf : Set.range (fInf R F j).base =
    ((PrimeSpectrum.basicOpen (jInvChartInf R F j) :
        TopologicalSpace.Opens (PrimeSpectrum (chartAlgInf R F j))) :
      Set (PrimeSpectrum (chartAlgInf R F j))) := by
  letI := (inclInf R F j).toRingHom.toAlgebra
  haveI := isLocalization_away_inclInf R F j
  exact PrimeSpectrum.localization_away_comap_range (chartAlgMid R F j) (jInvChartInf R F j)

theorem range_fFin : Set.range (fFin R F j).base =
    ((PrimeSpectrum.basicOpen (jChartFin R F j) :
        TopologicalSpace.Opens (PrimeSpectrum (chartAlgFin R F j))) :
      Set (PrimeSpectrum (chartAlgFin R F j))) := by
  letI := (inclFin R F j).toRingHom.toAlgebra
  haveI := isLocalization_away_inclFin R F j
  exact PrimeSpectrum.localization_away_comap_range (chartAlgMid R F j) (jChartFin R F j)

theorem ιInf_mem_range_ιFin_iff (xi : XInf R F j) :
    (ιInf R F j).base xi ∈ Set.range (ιFin R F j).base ↔ jInvChartInf R F j ∉ xi.asIdeal := by
  rw [← PrimeSpectrum.mem_basicOpen, ← SetLike.mem_coe, ← range_fInf, Set.mem_range]
  constructor
  · rintro ⟨x₀, h⟩
    obtain ⟨w, -, hw⟩ := (ιFin_eq_ιInf_iff R F j x₀ xi).mp h
    exact ⟨w, hw⟩
  · rintro ⟨w, rfl⟩
    exact ⟨(fFin R F j).base w, (ιFin_eq_ιInf_iff R F j _ _).mpr ⟨w, rfl, rfl⟩⟩

theorem ιFin_mem_range_ιInf_iff (x₀ : XFin R F j) :
    (ιFin R F j).base x₀ ∈ Set.range (ιInf R F j).base ↔ jChartFin R F j ∉ x₀.asIdeal := by
  rw [← PrimeSpectrum.mem_basicOpen, ← SetLike.mem_coe, ← range_fFin, Set.mem_range]
  constructor
  · rintro ⟨xi, h⟩
    obtain ⟨w, hw, -⟩ := (ιFin_eq_ιInf_iff R F j x₀ xi).mp h.symm
    exact ⟨w, hw⟩
  · rintro ⟨w, rfl⟩
    exact ⟨(fInf R F j).base w, ((ιFin_eq_ιInf_iff R F j _ _).mpr ⟨w, rfl, rfl⟩).symm⟩

variable {R F j}

theorem exists_eq_specMap_comp_ιFin {O : Type u} [CommRing O] [IsLocalRing O]
    (g : Spec (CommRingCat.of O) ⟶ AlgebraicCurve.TwoChartIntegralModel R F j)
    (h : g.base (closedPoint O) ∈ Set.range (ιFin R F j).base) :
    ∃ β : chartAlgFin R F j →+* O, g = Spec.map (CommRingCat.ofHom β) ≫ ιFin R F j := by
  have hmem : g.base (closedPoint O) ∈ (ιFin R F j).opensRange := h
  have htop := Scheme.preimage_eq_top_of_closedPoint_mem g hmem
  have hrange : Set.range g.base ⊆ Set.range (ιFin R F j).base := by
    rintro _ ⟨s, rfl⟩
    have : s ∈ g ⁻¹ᵁ (ιFin R F j).opensRange := by rw [htop]; trivial
    exact this
  refine ⟨(Spec.preimage (IsOpenImmersion.lift (ιFin R F j) g hrange)).hom, ?_⟩
  rw [CommRingCat.ofHom_hom, Spec.map_preimage, IsOpenImmersion.lift_fac]

theorem exists_eq_specMap_comp_ιInf {O : Type u} [CommRing O] [IsLocalRing O]
    (g : Spec (CommRingCat.of O) ⟶ AlgebraicCurve.TwoChartIntegralModel R F j)
    (h : g.base (closedPoint O) ∈ Set.range (ιInf R F j).base) :
    ∃ β : chartAlgInf R F j →+* O, g = Spec.map (CommRingCat.ofHom β) ≫ ιInf R F j := by
  have hmem : g.base (closedPoint O) ∈ (ιInf R F j).opensRange := h
  have htop := Scheme.preimage_eq_top_of_closedPoint_mem g hmem
  have hrange : Set.range g.base ⊆ Set.range (ιInf R F j).base := by
    rintro _ ⟨s, rfl⟩
    have : s ∈ g ⁻¹ᵁ (ιInf R F j).opensRange := by rw [htop]; trivial
    exact this
  refine ⟨(Spec.preimage (IsOpenImmersion.lift (ιInf R F j) g hrange)).hom, ?_⟩
  rw [CommRingCat.ofHom_hom, Spec.map_preimage, IsOpenImmersion.lift_fac]

theorem exists_chart_factorisation_fin {O : Type u} [CommRing O] [IsLocalRing O]
    (g : Spec (CommRingCat.of O) ⟶ AlgebraicCurve.TwoChartIntegralModel R F j) :
    (∃ β : chartAlgFin R F j →+* O, g = Spec.map (CommRingCat.ofHom β) ≫ ιFin R F j) ∨
      (∃ β : chartAlgInf R F j →+* O, g = Spec.map (CommRingCat.ofHom β) ≫ ιInf R F j ∧
        β (jInvChartInf R F j) ∈ maximalIdeal O) := by
  by_cases h : g.base (closedPoint O) ∈ Set.range (ιFin R F j).base
  · exact Or.inl (exists_eq_specMap_comp_ιFin g h)
  · obtain ⟨β, hβ⟩ := exists_eq_specMap_comp_ιInf g
      ((mem_range_ιFin_or_mem_range_ιInf R F j _).resolve_left h)
    refine Or.inr ⟨β, hβ, ?_⟩
    by_contra hnot
    apply h
    rw [hβ, Scheme.Hom.comp_base, TopCat.comp_app]
    refine (ιInf_mem_range_ιFin_iff R F j _).mpr ?_
    rw [Spec.map_apply]
    exact hnot

theorem exists_chart_factorisation_inf {O : Type u} [CommRing O] [IsLocalRing O]
    (g : Spec (CommRingCat.of O) ⟶ AlgebraicCurve.TwoChartIntegralModel R F j) :
    (∃ β : chartAlgInf R F j →+* O, g = Spec.map (CommRingCat.ofHom β) ≫ ιInf R F j) ∨
      (∃ β : chartAlgFin R F j →+* O, g = Spec.map (CommRingCat.ofHom β) ≫ ιFin R F j ∧
        β (jChartFin R F j) ∈ maximalIdeal O) := by
  by_cases h : g.base (closedPoint O) ∈ Set.range (ιInf R F j).base
  · exact Or.inl (exists_eq_specMap_comp_ιInf g h)
  · obtain ⟨β, hβ⟩ := exists_eq_specMap_comp_ιFin g
      ((mem_range_ιFin_or_mem_range_ιInf R F j _).resolve_right h)
    refine Or.inr ⟨β, hβ, ?_⟩
    by_contra hnot
    apply h
    rw [hβ, Scheme.Hom.comp_base, TopCat.comp_app]
    refine (ιFin_mem_range_ιInf_iff R F j _).mpr ?_
    rw [Spec.map_apply]
    exact hnot

end TwoChart

section Valuation

variable {K F : Type*} [Field K] [Field F] [Algebra K F]

theorem mem_of_mem_nonunits {O : ValuationSubring F} {x : F} (hx : x ∈ O.nonunits) : x ∈ O :=
  O.nonunits_subset hx

theorem sub_mem_nonunits {O : ValuationSubring F} {x y : F} (hx : x ∈ O.nonunits)
    (hy : y ∈ O.nonunits) : x - y ∈ O.nonunits := by
  rw [ValuationSubring.mem_nonunits_iff_exists_mem_maximalIdeal] at hx hy ⊢
  obtain ⟨hx, hx'⟩ := hx
  obtain ⟨hy, hy'⟩ := hy
  exact ⟨sub_mem hx hy, Ideal.sub_mem _ hx' hy'⟩

theorem false_of_mem_of_inv_mem_nonunits {O : ValuationSubring F} {u : F} (hu0 : u ≠ 0)
    (hu : u ∈ O) (hui : u⁻¹ ∈ O.nonunits) : False := by
  rw [ValuationSubring.mem_nonunits_iff_exists_mem_maximalIdeal] at hui
  obtain ⟨hui, hm⟩ := hui
  have hunit : IsUnit (⟨u⁻¹, hui⟩ : O) :=
    IsUnit.of_mul_eq_one ⟨u, hu⟩ (Subtype.ext (inv_mul_cancel₀ hu0))
  exact (IsLocalRing.mem_maximalIdeal _ |>.mp hm) hunit

theorem eq_zero_of_algebraMap_mem_nonunits (P : Place K F) {c : K}
    (hc : algebraMap K F c ∈ P.toValuationSubring.nonunits) : c = 0 := by
  by_contra h0
  refine false_of_mem_of_inv_mem_nonunits (O := P.toValuationSubring)
    (u := algebraMap K F c⁻¹) ?_ (P.algebraMap_mem' _) ?_
  · rw [map_inv₀]; exact inv_ne_zero ((map_ne_zero _).mpr h0)
  · rwa [map_inv₀, inv_inv]

theorem const_eq_of_sub_mem_nonunits (P : Place K F) {f : F} {c d : K}
    (hc : f - algebraMap K F c ∈ P.toValuationSubring.nonunits)
    (hd : f - algebraMap K F d ∈ P.toValuationSubring.nonunits) : c = d := by
  have h := sub_mem_nonunits hd hc
  rw [sub_sub_sub_cancel_left, ← map_sub] at h
  exact (sub_eq_zero.mp (eq_zero_of_algebraMap_mem_nonunits P h))

theorem mem_of_sub_algebraMap_mem_nonunits (P : Place K F) {f : F} {c : K}
    (hc : f - algebraMap K F c ∈ P.toValuationSubring.nonunits) : f ∈ P.toValuationSubring := by
  have h := add_mem (mem_of_mem_nonunits hc) (P.algebraMap_mem' c)
  rwa [sub_add_cancel] at h

end Valuation

section POC

open AlgebraicCurve.TwoChartIntegralModel

variable {R F₀ : Type u} [CommRing R] [Field F₀] [Algebra R F₀] (j : F₀) [Fact (j ≠ 0)]
  {K : Type u} [Field K] [IsAlgClosed K] {F : Type v} [Field F] [Algebra K F]
  (N : CurveModel K F) (h : N.C ⟶ AlgebraicCurve.TwoChartIntegralModel R F₀ j)
  (hinj : ∀ y y' : {q : Spec (CommRingCat.of K) ⟶ N.C // q ≫ N.toBase = 𝟙 _}, y.1 ≫ h = y'.1 ≫ h → y = y')
  (πF : ↥(chartAlgFin R F₀ j) →+* F) (πI : ↥(chartAlgInf R F₀ j) →+* F)
  (hπj : πI (jInvChartInf R F₀ j) * πF (jChartFin R F₀ j) = 1)
  (hcenF : ∀ (y : {q : Spec (CommRingCat.of K) ⟶ N.C // q ≫ N.toBase = 𝟙 _}) (β : ↥(chartAlgFin R F₀ j) →+* K),
    y.1 ≫ h = Spec.map (CommRingCat.ofHom β) ≫ ιFin R F₀ j →
    ∀ b, πF b - algebraMap K F (β b) ∈ (N.pointEquivPlace y).toValuationSubring.nonunits)
  (hcenI : ∀ (y : {q : Spec (CommRingCat.of K) ⟶ N.C // q ≫ N.toBase = 𝟙 _}) (β : ↥(chartAlgInf R F₀ j) →+* K),
    y.1 ≫ h = Spec.map (CommRingCat.ofHom β) ≫ ιInf R F₀ j →
    ∀ b, πI b - algebraMap K F (β b) ∈ (N.pointEquivPlace y).toValuationSubring.nonunits)

include hinj hπj hcenF hcenI

theorem pointEquivPlace_eq_of_centre_fin
    (w : Place K F) (β : ↥(chartAlgFin R F₀ j) →+* K)
    (hw : ∀ b, πF b - algebraMap K F (β b) ∈ w.toValuationSubring.nonunits)
    (y : {q : Spec (CommRingCat.of K) ⟶ N.C // q ≫ N.toBase = 𝟙 _})
    (hy : y.1 ≫ h = Spec.map (CommRingCat.ofHom β) ≫ ιFin R F₀ j) :
    N.pointEquivPlace y = w := by
  have hπF0 : πF (jChartFin R F₀ j) ≠ 0 := right_ne_zero_of_mul_eq_one hπj
  have hπI_eq : πI (jInvChartInf R F₀ j) = (πF (jChartFin R F₀ j))⁻¹ := eq_inv_of_mul_eq_one_left hπj
  have hκ0 : ∀ c : K, c ∈ maximalIdeal K → c = 0 := fun c hc => by
    by_contra hne
    exact ((IsLocalRing.mem_maximalIdeal _).mp hc) (isUnit_iff_ne_zero.mpr hne)
  obtain ⟨y', hy'⟩ := N.pointEquivPlace.surjective w
  rw [← hy']
  congr 1
  rcases exists_chart_factorisation_fin (y'.1 ≫ h) with ⟨β'', hβ''⟩ | ⟨β'', hβ'', hβ''j⟩
  · have hQ' := hcenF y' β'' hβ''
    rw [hy'] at hQ'
    have hββ : β'' = β := RingHom.ext fun b => const_eq_of_sub_mem_nonunits w (hQ' b) (hw b)
    exact hinj y y' (by rw [hy, hβ'', hββ])
  · exfalso
    have hQ' := hcenI y' β'' hβ'' (jInvChartInf R F₀ j)
    rw [hy', hκ0 _ hβ''j, map_zero, sub_zero, hπI_eq] at hQ'
    exact false_of_mem_of_inv_mem_nonunits hπF0 (mem_of_sub_algebraMap_mem_nonunits w (hw _)) hQ'

theorem pointEquivPlace_eq_of_centre_inf
    (w : Place K F) (β : ↥(chartAlgInf R F₀ j) →+* K)
    (hw : ∀ b, πI b - algebraMap K F (β b) ∈ w.toValuationSubring.nonunits)
    (y : {q : Spec (CommRingCat.of K) ⟶ N.C // q ≫ N.toBase = 𝟙 _})
    (hy : y.1 ≫ h = Spec.map (CommRingCat.ofHom β) ≫ ιInf R F₀ j) :
    N.pointEquivPlace y = w := by
  have hπI0 : πI (jInvChartInf R F₀ j) ≠ 0 := left_ne_zero_of_mul_eq_one hπj
  have hπF_eq : πF (jChartFin R F₀ j) = (πI (jInvChartInf R F₀ j))⁻¹ := eq_inv_of_mul_eq_one_right hπj
  have hκ0 : ∀ c : K, c ∈ maximalIdeal K → c = 0 := fun c hc => by
    by_contra hne
    exact ((IsLocalRing.mem_maximalIdeal _).mp hc) (isUnit_iff_ne_zero.mpr hne)
  obtain ⟨y', hy'⟩ := N.pointEquivPlace.surjective w
  rw [← hy']
  congr 1
  rcases exists_chart_factorisation_inf (y'.1 ≫ h) with ⟨β'', hβ''⟩ | ⟨β'', hβ'', hβ''j⟩
  · have hQ' := hcenI y' β'' hβ''
    rw [hy'] at hQ'
    have hββ : β'' = β := RingHom.ext fun b => const_eq_of_sub_mem_nonunits w (hQ' b) (hw b)
    exact hinj y y' (by rw [hy, hβ'', hββ])
  · exfalso
    have hQ' := hcenF y' β'' hβ'' (jChartFin R F₀ j)
    rw [hy', hκ0 _ hβ''j, map_zero, sub_zero, hπF_eq] at hQ'
    exact false_of_mem_of_inv_mem_nonunits hπI0 (mem_of_sub_algebraMap_mem_nonunits w (hw _)) hQ'

end POC

end K6card
end

open CategoryTheory AlgebraicGeometry AlgebraicCurve in
theorem solution
    {R F₀ : Type u} [CommRing R] [Field F₀] [Algebra R F₀] (j : F₀) [Fact (j ≠ 0)]
    {K : Type u} [Field K] [IsAlgClosed K] {F : Type v} [Field F] [Algebra K F]
    (N : AlgebraicCurve.CurveModel K F) (h : N.C ⟶ AlgebraicCurve.TwoChartIntegralModel R F₀ j)
    (hinj : ∀ y y' : {q : Spec (CommRingCat.of K) ⟶ N.C // q ≫ N.toBase = 𝟙 _}, y.1 ≫ h = y'.1 ≫ h → y = y')
    (πF : ↥(AlgebraicCurve.TwoChartIntegralModel.chartAlgFin R F₀ j) →+* F) (πI : ↥(AlgebraicCurve.TwoChartIntegralModel.chartAlgInf R F₀ j) →+* F)
    (hπj : πI (AlgebraicCurve.TwoChartIntegralModel.jInvChartInf R F₀ j) * πF (AlgebraicCurve.TwoChartIntegralModel.jChartFin R F₀ j) = 1)
    (hcenF : ∀ (y : {q : Spec (CommRingCat.of K) ⟶ N.C // q ≫ N.toBase = 𝟙 _}) (β : ↥(AlgebraicCurve.TwoChartIntegralModel.chartAlgFin R F₀ j) →+* K),
      y.1 ≫ h = Spec.map (CommRingCat.ofHom β) ≫ AlgebraicCurve.TwoChartIntegralModel.ιFin R F₀ j →
      ∀ b, πF b - algebraMap K F (β b) ∈ (N.pointEquivPlace y).toValuationSubring.nonunits)
    (hcenI : ∀ (y : {q : Spec (CommRingCat.of K) ⟶ N.C // q ≫ N.toBase = 𝟙 _}) (β : ↥(AlgebraicCurve.TwoChartIntegralModel.chartAlgInf R F₀ j) →+* K),
      y.1 ≫ h = Spec.map (CommRingCat.ofHom β) ≫ AlgebraicCurve.TwoChartIntegralModel.ιInf R F₀ j →
      ∀ b, πI b - algebraMap K F (β b) ∈ (N.pointEquivPlace y).toValuationSubring.nonunits) :
    (∀ (w : AlgebraicCurve.Place K F) (β : ↥(AlgebraicCurve.TwoChartIntegralModel.chartAlgFin R F₀ j) →+* K),
        (∀ b, πF b - algebraMap K F (β b) ∈ w.toValuationSubring.nonunits) →
        ∀ y : {q : Spec (CommRingCat.of K) ⟶ N.C // q ≫ N.toBase = 𝟙 _}, y.1 ≫ h = Spec.map (CommRingCat.ofHom β) ≫ AlgebraicCurve.TwoChartIntegralModel.ιFin R F₀ j → N.pointEquivPlace y = w) ∧
    (∀ (w : AlgebraicCurve.Place K F) (β : ↥(AlgebraicCurve.TwoChartIntegralModel.chartAlgInf R F₀ j) →+* K),
        (∀ b, πI b - algebraMap K F (β b) ∈ w.toValuationSubring.nonunits) →
        ∀ y : {q : Spec (CommRingCat.of K) ⟶ N.C // q ≫ N.toBase = 𝟙 _}, y.1 ≫ h = Spec.map (CommRingCat.ofHom β) ≫ AlgebraicCurve.TwoChartIntegralModel.ιInf R F₀ j → N.pointEquivPlace y = w) :=
  ⟨fun w β hw y hy => K6card.pointEquivPlace_eq_of_centre_fin j N h hinj πF πI hπj hcenF hcenI w β hw y hy,
    fun w β hw y hy => K6card.pointEquivPlace_eq_of_centre_inf j N h hinj πF πI hπj hcenF hcenI w β hw y hy⟩
