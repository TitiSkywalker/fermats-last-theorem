module
import Batteries.Data.ByteArray
import Batteries.Recycling.RBTree.Basic
import Batteries.Tactic.OpenPrivate
import Mathlib.Algebra.AddConstMap.Equiv
import Mathlib.Algebra.Category.AlgCat.Limits
import Mathlib.Algebra.Category.BoolRing
import Mathlib.Algebra.Category.FGModuleCat.EssentiallySmall
import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.Category.HopfAlgCat.Basic
import Mathlib.Algebra.Category.ModuleCat.Presheaf.ColimitFunctor
import Mathlib.Algebra.Category.ModuleCat.Presheaf.Monoidal
import Mathlib.Algebra.Category.ModuleCat.Presheaf.Submodule
import Mathlib.Algebra.Category.MonCat.Colimits
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.Colimit.Ring
import Mathlib.Algebra.Group.Equiv.Finite
import Mathlib.Algebra.Group.Submonoid.Saturation
import Mathlib.Algebra.Homology.HomotopyCategory.HomComplexCohomology
import Mathlib.Algebra.Homology.LocalCohomology
import Mathlib.Algebra.Homology.SpectralObject.Basic
import Mathlib.Algebra.Homology.SpectralSequence.Basic
import Mathlib.Algebra.Lie.Free
import Mathlib.Algebra.Lie.SemiDirect
import Mathlib.Algebra.Lie.Weights.Basic
import Mathlib.Algebra.LieRinehartAlgebra.Subalgebra
import Mathlib.Algebra.Module.Presentation.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Order.Ring.Ordering.Defs
import Mathlib.Algebra.Order.Ring.StandardPart
import Mathlib.Algebra.Order.UpperLower
import Mathlib.Algebra.PresentedMonoid.Basic
import Mathlib.Algebra.QuadraticAlgebra.Defs
import Mathlib.Algebra.Quandle
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Algebra.Ring.WithZero
import Mathlib.Algebra.RingQuot
import Mathlib.Algebra.SkewPolynomial.Basic
import Mathlib.Algebra.Star.Subsemiring
import Mathlib.Algebra.Symmetrized
import Mathlib.Algebra.Tropical.Basic
import Mathlib.AlgebraicGeometry.EllipticCurve.Jacobian.Point
import Mathlib.AlgebraicGeometry.EllipticCurve.Projective.Point
import Mathlib.AlgebraicGeometry.Group.Affine
import Mathlib.AlgebraicGeometry.Modules.Sheaf
import Mathlib.AlgebraicGeometry.Sites.SmallAffineZariski
import Mathlib.AlgebraicGeometry.ValuativeCriterion
import Mathlib.AlgebraicTopology.Quasicategory.TwoTruncated
import Mathlib.AlgebraicTopology.SimplexCategory.GeneratorsRelations.Basic
import Mathlib.AlgebraicTopology.SimplexCategory.SemiSimplexCategory
import Mathlib.AlgebraicTopology.SimplicialComplex.Basic
import Mathlib.AlgebraicTopology.SimplicialNerve
import Mathlib.AlgebraicTopology.SimplicialObject.Split
import Mathlib.AlgebraicTopology.SimplicialSet.HomotopyCat
import Mathlib.AlgebraicTopology.SimplicialSet.NerveCodiscrete
import Mathlib.AlgebraicTopology.SimplicialSet.NonDegenerateSimplicesSubcomplex
import Mathlib.Analysis.AperiodicOrder.Delone.Basic
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.CStarAlgebra.Multiplier
import Mathlib.Analysis.Convex.Body
import Mathlib.Analysis.Convex.Cone.Basic
import Mathlib.Analysis.Distribution.SchwartzSpace.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.LocallyConvex.WeakOperatorTopology
import Mathlib.Analysis.Normed.Field.UnitBall
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.Normed.Lp.lpSpace
import Mathlib.Analysis.Normed.Module.MStructure
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.Analysis.VonNeumannAlgebra.Basic
import Mathlib.CategoryTheory.Abelian.FreydMitchell
import Mathlib.CategoryTheory.Abelian.Pseudoelements
import Mathlib.CategoryTheory.Action.Continuous
import Mathlib.CategoryTheory.Bicategory.CatEnriched
import Mathlib.CategoryTheory.Bicategory.End
import Mathlib.CategoryTheory.Bicategory.Free
import Mathlib.CategoryTheory.Bicategory.Grothendieck
import Mathlib.CategoryTheory.Bicategory.InducedBicategory
import Mathlib.CategoryTheory.Bicategory.LocallyGroupoid
import Mathlib.CategoryTheory.Bicategory.Opposites
import Mathlib.CategoryTheory.Bicategory.Span.Basic
import Mathlib.CategoryTheory.Category.Cat.Limit
import Mathlib.CategoryTheory.Category.Factorisation
import Mathlib.CategoryTheory.Category.PartialFun
import Mathlib.CategoryTheory.Category.RelCat
import Mathlib.CategoryTheory.Category.TwoP
import Mathlib.CategoryTheory.Dialectica.Basic
import Mathlib.CategoryTheory.DifferentialObject
import Mathlib.CategoryTheory.Endofunctor.Algebra
import Mathlib.CategoryTheory.FiberedCategory.BasedCategory
import Mathlib.CategoryTheory.FiberedCategory.HasFibers
import Mathlib.CategoryTheory.Galois.Prorepresentability
import Mathlib.CategoryTheory.Groupoid.FreeGroupoid
import Mathlib.CategoryTheory.Groupoid.Grpd.Basic
import Mathlib.CategoryTheory.Groupoid.Subgroupoid
import Mathlib.CategoryTheory.Idempotents.Karoubi
import Mathlib.CategoryTheory.Join.Basic
import Mathlib.CategoryTheory.Limits.FormalCoproducts.Basic
import Mathlib.CategoryTheory.Limits.Shapes.Pullback.Categorical.Basic
import Mathlib.CategoryTheory.Limits.Shapes.Reflexive
import Mathlib.CategoryTheory.Localization.Monoidal.Basic
import Mathlib.CategoryTheory.Localization.Resolution
import Mathlib.CategoryTheory.MarkovCategory.Positive
import Mathlib.CategoryTheory.Monoidal.Bimod
import Mathlib.CategoryTheory.Monoidal.CommComon_
import Mathlib.CategoryTheory.Monoidal.DayConvolution.DayFunctor
import Mathlib.CategoryTheory.Monoidal.Free.Basic
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Mod
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.FreydCategory.RightFreyd
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.CategoryTheory.Presentable.ColimitPresentation
import Mathlib.CategoryTheory.Presentable.Directed
import Mathlib.CategoryTheory.Shift.Twist
import Mathlib.CategoryTheory.Sigma.Basic
import Mathlib.CategoryTheory.Sites.Descent.DescentDataAsCoalgebra
import Mathlib.CategoryTheory.Sites.Descent.DescentDataPrime
import Mathlib.CategoryTheory.Sites.NonabelianCohomology.H1
import Mathlib.CategoryTheory.Sites.Point.Category
import Mathlib.CategoryTheory.SmallRepresentatives
import Mathlib.CategoryTheory.Square
import Mathlib.CategoryTheory.Subfunctor.SubmonoidFunctor
import Mathlib.CategoryTheory.Subterminal
import Mathlib.CategoryTheory.Sums.Basic
import Mathlib.CategoryTheory.Triangulated.SpectralObject
import Mathlib.CategoryTheory.Widesubcategory
import Mathlib.Combinatorics.Colex
import Mathlib.Combinatorics.Configuration
import Mathlib.Combinatorics.Digraph.Basic
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Enumerative.IncidenceAlgebra
import Mathlib.Combinatorics.Graph.Subgraph
import Mathlib.Combinatorics.Matroid.Minor.Order
import Mathlib.Combinatorics.Quiver.Schreier
import Mathlib.Combinatorics.SimpleGraph.Ends.Defs
import Mathlib.Combinatorics.SimpleGraph.Finsubgraph
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.Tiling.Tile
import Mathlib.Combinatorics.Young.YoungDiagram
import Mathlib.Computability.ContextFreeGrammar
import Mathlib.Computability.EpsilonNFA
import Mathlib.Computability.Reduce
import Mathlib.Computability.RegularExpressions
import Mathlib.Computability.TuringDegree
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Computability.TuringMachine.ToPartrec
import Mathlib.Data.BitVec
import Mathlib.Data.FinEnum
import Mathlib.Data.Finmap
import Mathlib.Data.Finsupp.Pointwise
import Mathlib.Data.Holor
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Num.ZNum
import Mathlib.Data.Ordmap.Ordset
import Mathlib.Data.PEquiv
import Mathlib.Data.PSigma.Order
import Mathlib.Data.Semiquot
import Mathlib.Data.Set.PowersetCard
import Mathlib.Data.Sigma.Order
import Mathlib.Data.WSeq.Basic
import Mathlib.Dynamics.Circle.RotationNumber.TranslationNumber
import Mathlib.FieldTheory.Finite.Extension
import Mathlib.FieldTheory.IntermediateField.ExtendRight
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.FieldTheory.Minpoly.ConjRootClass
import Mathlib.FieldTheory.PerfectClosure
import Mathlib.FieldTheory.PurelyInseparable.AdjoinPthRoots
import Mathlib.FieldTheory.RatFunc.Valuation
import Mathlib.Geometry.Diffeology.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Euclidean.Sphere.Basic
import Mathlib.Geometry.Manifold.Instances.Icc
import Mathlib.Geometry.Manifold.Sheaf.Smooth
import Mathlib.Geometry.Manifold.VectorBundle.ContMDiffSection
import Mathlib.GroupTheory.DivisibleHull
import Mathlib.GroupTheory.FiniteIndexNormalSubgroup
import Mathlib.GroupTheory.FreeGroup.NielsenSchreier
import Mathlib.GroupTheory.FreeGroup.Reduce
import Mathlib.GroupTheory.MonoidLocalization.GrothendieckGroup
import Mathlib.GroupTheory.MonoidLocalization.Order
import Mathlib.GroupTheory.PushoutI
import Mathlib.GroupTheory.RegularWreathProduct
import Mathlib.GroupTheory.SpecificGroups.Quaternion
import Mathlib.InformationTheory.Hamming
import Mathlib.Lean.Thunk
import Mathlib.LinearAlgebra.BilinearForm.Isometry
import Mathlib.LinearAlgebra.CliffordAlgebra.Equivs
import Mathlib.LinearAlgebra.FreeProduct.Basic
import Mathlib.LinearAlgebra.Matrix.WithConv
import Mathlib.LinearAlgebra.Projectivization.Subspace
import Mathlib.LinearAlgebra.QuadraticForm.QuadraticModuleCat
import Mathlib.LinearAlgebra.RootSystem.RootPairingCat
import Mathlib.LinearAlgebra.SymmetricAlgebra.Basic
import Mathlib.LinearAlgebra.TensorPower.Symmetric
import Mathlib.LinearAlgebra.TensorProduct.Graded.Internal
import Mathlib.MeasureTheory.Category.MeasCat
import Mathlib.MeasureTheory.Measure.FiniteMeasure
import Mathlib.MeasureTheory.Measure.MeasuredSets
import Mathlib.ModelTheory.Algebra.Ring.Basic
import Mathlib.ModelTheory.Arithmetic.Presburger.Basic
import Mathlib.ModelTheory.Graph
import Mathlib.ModelTheory.Order
import Mathlib.ModelTheory.Types
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Dioph
import Mathlib.NumberTheory.HeckeRing.Defs
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.ModularForms.Basic
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.Padics.Measure.Basic
import Mathlib.NumberTheory.RamificationInertia.Basic
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.NumberTheory.Zsqrtd.GaussianInt
import Mathlib.Order.Booleanisation
import Mathlib.Order.Category.CompleteLat
import Mathlib.Order.Category.FinBoolAlg
import Mathlib.Order.Category.OmegaCompletePartialOrder
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.Concept
import Mathlib.Order.Heyting.Regular
import Mathlib.Order.Interval.Lex
import Mathlib.Order.NonemptyFiniteChains
import Mathlib.Order.Partition.Basic
import Mathlib.Order.Sublocale
import Mathlib.Order.SuccPred.Tree
import Mathlib.Order.Types.Arithmetic
import Mathlib.Probability.Kernel.Category.SFinKer
import Mathlib.Probability.Process.Filtration
import Mathlib.RepresentationTheory.Coinvariants
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.Bialgebra.GroupLike
import Mathlib.RingTheory.DedekindDomain.Instances
import Mathlib.RingTheory.DividedPowers.SubDPIdeal
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.FilteredAlgebra.Basic
import Mathlib.RingTheory.FormalGroup.Basic
import Mathlib.RingTheory.GradedAlgebra.Homogeneous.Subsemiring
import Mathlib.RingTheory.GradedAlgebra.TensorProduct
import Mathlib.RingTheory.HahnSeries.Lex
import Mathlib.RingTheory.IdealFilter.Topology
import Mathlib.RingTheory.LaurentSeries
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.NormalClosure
import Mathlib.RingTheory.Perfectoid.BDeRham
import Mathlib.RingTheory.PiTensorProduct
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.Polynomial.UniversalFactorizationRing
import Mathlib.RingTheory.PolynomialLaw.Basic
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.Valuation.AlgebraInstances
import Mathlib.RingTheory.Valuation.Extension
import Mathlib.RingTheory.WittVector.Isocrystal
import Mathlib.SetTheory.Descriptive.Tree
import Mathlib.SetTheory.Lists
import Mathlib.SetTheory.Ordinal.Notation
import Mathlib.SetTheory.ZFC.Class
public import Mathlib.Tactic.ComputeAsymptotics.Multiseries.Basic
import Mathlib.Tactic.ITauto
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
import Mathlib.Topology.CWComplex.Classical.Basic
import Mathlib.Topology.Category.Born
import Mathlib.Topology.Category.CompactlyGenerated
import Mathlib.Topology.Category.Compactum
import Mathlib.Topology.Category.FinTopCat
import Mathlib.Topology.Category.LightProfinite.Basic
import Mathlib.Topology.Category.Locale
import Mathlib.Topology.Category.Sequential
import Mathlib.Topology.Category.UniformSpace
import Mathlib.Topology.ContinuousMap.CompactlySupported
import Mathlib.Topology.Convenient.Category
import Mathlib.Topology.LocallyConstant.Algebra
import Mathlib.Topology.LocallyFinsupp
import Mathlib.Topology.MetricSpace.BundledFun
import Mathlib.Topology.Order.Category.AlexDisc
import Mathlib.Topology.Order.Hom.Basic
import Mathlib.Topology.Order.LawsonTopology
import Mathlib.Topology.Sets.Order
import Mathlib.Topology.ShrinkingLemma
import Mathlib.Topology.UniformSpace.CompareReals
import Mathlib.Topology.WithTopology
import Std.Async.Process
import Std.Async.Signal
import Std.Async.System
import Std.Http.Data.Chunk
import Std.Http.Data.Method
import Std.Sync.Broadcast
import Std.Sync.Channel
import Mathlib
import Definitions.Def_WeierstrassCurve_ProjModel
public import Definitions.Def_WeierstrassCurve_ProjModel_GroupLawVocabulary
import Lean.Compiler.LCNF.Main
import Lean.Compiler.LCNF.PassManager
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
import Lean.Linter.EnvLinter.Frontend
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
import Lean.Linter.EnvLinter.Basic
import Lean.Linter.MissingDocs
import Lean.Meta.CheckTactic
import Lean.Meta.Tactic
import Lean.Meta.Tactic.Cbv.CbvSimproc
import Lean.Server.CodeActions.Attr
import Aesop.Tree.Data
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_WeierstrassProjModel_projModelCR_sections_twoChart

set_option autoImplicit false

universe u

open AlgebraicGeometry CategoryTheory CategoryTheory.Limits NeronModelInfra WeierstrassProjModel HomogeneousLocalization HomogeneousIdealQuotientGrading

attribute [local instance] MvPolynomial.gradedAlgebra

namespace K1bAlphaAux

open MvPolynomial TopologicalSpace

section Cover

variable {R : Type u} [CommRing R] (V : WeierstrassCurve.Projective R)

theorem polynomial_add_X0_cube :
    V.polynomial + X 0 ^ 3 = X 2 * (X 1 ^ 2 + C V.a₁ * X 0 * X 1 + C V.a₃ * X 1 * X 2
      - C V.a₂ * X 0 ^ 2 - C V.a₄ * X 0 * X 2 - C V.a₆ * X 2 ^ 2) := by
  rw [WeierstrassCurve.Projective.polynomial]
  ring

theorem not_mem_and_mem (x : Proj (projModelGradingCR V)) :
    ¬ (Ideal.Quotient.mk (projModelHomogeneousIdealCR V).toIdeal (X 1 : MvPolynomial (Fin 3) R)
          ∈ x.asHomogeneousIdeal ∧
       Ideal.Quotient.mk (projModelHomogeneousIdealCR V).toIdeal (X 2 : MvPolynomial (Fin 3) R)
          ∈ x.asHomogeneousIdeal) := by
  rintro ⟨h1, h2⟩
  have hpoly : Ideal.Quotient.mk (projModelHomogeneousIdealCR V).toIdeal V.polynomial = 0 :=
    Ideal.Quotient.eq_zero_iff_mem.mpr (Ideal.subset_span (Set.mem_singleton _))
  have hid := congrArg (Ideal.Quotient.mk (projModelHomogeneousIdealCR V).toIdeal) (polynomial_add_X0_cube V)
  rw [map_add, map_mul, map_pow, hpoly, zero_add] at hid
  have h0 : Ideal.Quotient.mk (projModelHomogeneousIdealCR V).toIdeal (X 0 : MvPolynomial (Fin 3) R)
      ∈ x.asHomogeneousIdeal.toIdeal := by
    apply x.isPrime.mem_of_pow_mem 3
    rw [hid]
    exact Ideal.mul_mem_right _ _ h2
  have hspan : Ideal.span (Set.range fun i : Fin 3 ↦
      Ideal.Quotient.mk (projModelHomogeneousIdealCR V).toIdeal (X i : MvPolynomial (Fin 3) R))
        ≤ x.asHomogeneousIdeal.toIdeal := by
    rw [Ideal.span_le]
    rintro _ ⟨i, rfl⟩
    fin_cases i
    · exact h0
    · exact h1
    · exact h2
  exact x.not_irrelevant_le fun z hz ↦ hspan (kw_pbac_irrelevant_le_span_mk_X_CR R V hz)

theorem top_le_sup :
    (⊤ : Opens (Proj (projModelGradingCR V))) ≤
      Proj.basicOpen (projModelGradingCR V)
          (Ideal.Quotient.mk (projModelHomogeneousIdealCR V).toIdeal (X 1 : MvPolynomial (Fin 3) R)) ⊔
        Proj.basicOpen (projModelGradingCR V)
          (Ideal.Quotient.mk (projModelHomogeneousIdealCR V).toIdeal (X 2 : MvPolynomial (Fin 3) R)) := by
  intro x _
  rw [Opens.mem_sup, Proj.mem_basicOpen, Proj.mem_basicOpen]
  by_cases h1 : Ideal.Quotient.mk (projModelHomogeneousIdealCR V).toIdeal (X 1 : MvPolynomial (Fin 3) R)
      ∈ x.asHomogeneousIdeal
  · exact Or.inr fun h2 => not_mem_and_mem V x ⟨h1, h2⟩
  · exact Or.inl h1

end Cover

end K1bAlphaAux

namespace K1bAlphaAux

open TopologicalSpace

theorem map_homOfLE_comp {X : Scheme.{u}} (U V W : X.Opens) (h₁ : U ≤ V) (h₂ : V ≤ W) (h₃ : U ≤ W)
    (s : Γ(X, W)) :
    X.presheaf.map (homOfLE h₃).op s =
      X.presheaf.map (homOfLE h₁).op (X.presheaf.map (homOfLE h₂).op s) := by
  rw [← CommRingCat.comp_apply, ← Functor.map_comp, ← op_comp, homOfLE_comp]

theorem read_const {A : Type u} {σ : Type*} [CommRing A] [SetLike σ A] [AddSubgroupClass σ A]
    (𝒜 : ℕ → σ) [GradedRing 𝒜] {m : ℕ} (hm : 0 < m) (k : A) (hk : k ∈ 𝒜 m) (r : 𝒜 0) :
    (Proj.basicOpenIsoAway 𝒜 k hk hm).inv
      ((Proj 𝒜).presheaf.map (homOfLE (le_top : Proj.basicOpen 𝒜 k ≤ ⊤)).op
        ((Proj.toSpecZero 𝒜).appTop ((Scheme.ΓSpecIso (CommRingCat.of (𝒜 0))).inv r))) =
    fromZeroRingHom 𝒜 (Submonoid.powers k) r := by

  have H0 := congrArg Scheme.Hom.appTop (Proj.awayι_toSpecZero 𝒜 k hk hm)
  rw [Scheme.Hom.comp_appTop, Proj.awayι, Scheme.Hom.comp_appTop] at H0
  have H1 := ConcreteCategory.congr_hom H0 ((Scheme.ΓSpecIso (CommRingCat.of (𝒜 0))).inv r)
  have H2 := ConcreteCategory.congr_hom
    (Scheme.ΓSpecIso_inv_naturality (CommRingCat.ofHom (fromZeroRingHom 𝒜 (Submonoid.powers k)))) r
  rw [CommRingCat.comp_apply, CommRingCat.comp_apply] at H2
  rw [CommRingCat.comp_apply, CommRingCat.comp_apply, ← H2] at H1

  have hcancel : ∀ y, (Proj.basicOpenIsoSpec 𝒜 k hk hm).hom.appTop
      ((Proj.basicOpenIsoSpec 𝒜 k hk hm).inv.appTop y) = y := by
    intro y
    rw [← CommRingCat.comp_apply, ← Scheme.Hom.comp_appTop, Iso.hom_inv_id, Scheme.Hom.id_appTop,
      CommRingCat.id_apply]
  have H3 := congrArg (Proj.basicOpenIsoSpec 𝒜 k hk hm).hom.appTop H1
  rw [hcancel] at H3
  rw [Proj.basicOpenIsoSpec_hom,
    show (Proj.basicOpenToSpec 𝒜 k).appTop = (Proj.basicOpenToSpec 𝒜 k).app ⊤ from rfl,
    Proj.basicOpenToSpec_app_top, CommRingCat.comp_apply, CommRingCat.comp_apply, Iso.inv_hom_id_apply] at H3

  have H4 := congrArg (Proj.basicOpen 𝒜 k).topIso.hom H3
  rw [Iso.inv_hom_id_apply] at H4
  have H5 : ∀ t, (Proj.basicOpen 𝒜 k).topIso.hom ((Proj.basicOpen 𝒜 k).ι.appTop t) =
      (Proj 𝒜).presheaf.map (homOfLE (le_top : Proj.basicOpen 𝒜 k ≤ ⊤)).op t := by
    intro t
    rw [Scheme.Opens.topIso_hom, Scheme.Opens.ι_appTop]
    erw [← CommRingCat.comp_apply, ← Functor.map_comp]
  rw [H5] at H4
  rw [H4, ← Proj.basicOpenIsoAway_hom 𝒜 k hk hm, Iso.hom_inv_id_apply]
  rfl

theorem twoChart {A : Type u} {σ : Type*} [CommRing A] [SetLike σ A] [AddSubgroupClass σ A]
    (𝒜 : ℕ → σ) [GradedRing 𝒜] {m : ℕ} (hm : 0 < m) (f g : A) (hf : f ∈ 𝒜 m) (hg : g ∈ 𝒜 m)
    (hcov : (⊤ : (Proj 𝒜).Opens) ≤ Proj.basicOpen 𝒜 f ⊔ Proj.basicOpen 𝒜 g) :
    let ρf : Γ(Proj 𝒜, ⊤) ⟶ CommRingCat.of (Away 𝒜 f) :=
      (Proj 𝒜).presheaf.map (homOfLE le_top).op ≫ (Proj.basicOpenIsoAway 𝒜 f hf hm).inv
    let ρg : Γ(Proj 𝒜, ⊤) ⟶ CommRingCat.of (Away 𝒜 g) :=
      (Proj 𝒜).presheaf.map (homOfLE le_top).op ≫ (Proj.basicOpenIsoAway 𝒜 g hg hm).inv
    (∀ s t : Γ(Proj 𝒜, ⊤), ρf s = ρf t → ρg s = ρg t → s = t) ∧
    (∀ (a : Away 𝒜 f) (b : Away 𝒜 g),
      awayMap 𝒜 hg (rfl : f * g = f * g) a = awayMap 𝒜 hf (mul_comm f g) b →
      ∃ s : Γ(Proj 𝒜, ⊤), ρf s = a ∧ ρg s = b) ∧
    (∀ s : Γ(Proj 𝒜, ⊤), awayMap 𝒜 hg (rfl : f * g = f * g) (ρf s) = awayMap 𝒜 hf (mul_comm f g) (ρg s)) ∧
    (∀ r : 𝒜 0,
      ρf ((Proj.toSpecZero 𝒜).appTop ((Scheme.ΓSpecIso (CommRingCat.of (𝒜 0))).inv r)) =
        fromZeroRingHom 𝒜 (Submonoid.powers f) r ∧
      ρg ((Proj.toSpecZero 𝒜).appTop ((Scheme.ΓSpecIso (CommRingCat.of (𝒜 0))).inv r)) =
        fromZeroRingHom 𝒜 (Submonoid.powers g) r) := by
  intro ρf ρg
  classical
  have hfg : f * g ∈ 𝒜 (m + m) := SetLike.mul_mem_graded hf hg
  have h2 : 0 < m + m := Nat.add_pos_left hm m
  have hle₁ : Proj.basicOpen 𝒜 (f * g) ≤ Proj.basicOpen 𝒜 f := Proj.basicOpen_mono _ _ _ ⟨_, rfl⟩
  have hle₂ : Proj.basicOpen 𝒜 (f * g) ≤ Proj.basicOpen 𝒜 g := Proj.basicOpen_mono _ _ _ ⟨_, mul_comm f g⟩
  have h12 : Proj.basicOpen 𝒜 (f * g) = Proj.basicOpen 𝒜 f ⊓ Proj.basicOpen 𝒜 g := Proj.basicOpen_mul _ _ _

  have keyf : ∀ a : Away 𝒜 f,
      (Proj 𝒜).presheaf.map (homOfLE hle₁).op ((Proj.basicOpenIsoAway 𝒜 f hf hm).hom a) =
        (Proj.basicOpenIsoAway 𝒜 (f * g) hfg h2).hom (awayMap 𝒜 hg (rfl : f * g = f * g) a) := by
    intro a
    have := ConcreteCategory.congr_hom (Proj.awayMap_awayToSection 𝒜 hg (rfl : f * g = f * g)) a
    rw [Proj.basicOpenIsoAway_hom, Proj.basicOpenIsoAway_hom]
    rw [CommRingCat.comp_apply, CommRingCat.comp_apply] at this
    exact this.symm
  have keyg : ∀ b : Away 𝒜 g,
      (Proj 𝒜).presheaf.map (homOfLE hle₂).op ((Proj.basicOpenIsoAway 𝒜 g hg hm).hom b) =
        (Proj.basicOpenIsoAway 𝒜 (f * g) hfg h2).hom (awayMap 𝒜 hf (mul_comm f g) b) := by
    intro b
    have := ConcreteCategory.congr_hom (Proj.awayMap_awayToSection 𝒜 hf (mul_comm f g)) b
    rw [Proj.basicOpenIsoAway_hom, Proj.basicOpenIsoAway_hom]
    rw [CommRingCat.comp_apply, CommRingCat.comp_apply] at this
    exact this.symm
  have hρf : ∀ s, ρf s = (Proj.basicOpenIsoAway 𝒜 f hf hm).inv
      ((Proj 𝒜).presheaf.map (homOfLE (le_top : Proj.basicOpen 𝒜 f ≤ ⊤)).op s) := fun s => rfl
  have hρg : ∀ s, ρg s = (Proj.basicOpenIsoAway 𝒜 g hg hm).inv
      ((Proj 𝒜).presheaf.map (homOfLE (le_top : Proj.basicOpen 𝒜 g ≤ ⊤)).op s) := fun s => rfl
  have hiii : ∀ s : Γ(Proj 𝒜, ⊤),
      awayMap 𝒜 hg (rfl : f * g = f * g) (ρf s) = awayMap 𝒜 hf (mul_comm f g) (ρg s) := by
    intro s
    apply (ConcreteCategory.bijective_of_isIso (Proj.basicOpenIsoAway 𝒜 (f * g) hfg h2).hom).1
    rw [← keyf, ← keyg, hρf, hρg, Iso.inv_hom_id_apply, Iso.inv_hom_id_apply,
      ← map_homOfLE_comp _ _ _ hle₁ le_top le_top, ← map_homOfLE_comp _ _ _ hle₂ le_top le_top]
  refine ⟨?_, ?_, hiii, ?_⟩
  ·
    intro s t hsf hsg
    rw [hρf, hρf] at hsf
    rw [hρg, hρg] at hsg
    have hsf' := congrArg (Proj.basicOpenIsoAway 𝒜 f hf hm).hom hsf
    have hsg' := congrArg (Proj.basicOpenIsoAway 𝒜 g hg hm).hom hsg
    simp only [Iso.inv_hom_id_apply] at hsf' hsg'
    exact (Proj 𝒜).sheaf.eq_of_locally_eq₂ (homOfLE (le_top : Proj.basicOpen 𝒜 f ≤ ⊤))
      (homOfLE (le_top : Proj.basicOpen 𝒜 g ≤ ⊤)) hcov s t hsf' hsg'
  ·
    intro a b hab
    have hcompat : (Proj 𝒜).presheaf.map
          (homOfLE (inf_le_left : Proj.basicOpen 𝒜 f ⊓ Proj.basicOpen 𝒜 g ≤ _)).op
          ((Proj.basicOpenIsoAway 𝒜 f hf hm).hom a) =
        (Proj 𝒜).presheaf.map
          (homOfLE (inf_le_right : Proj.basicOpen 𝒜 f ⊓ Proj.basicOpen 𝒜 g ≤ _)).op
          ((Proj.basicOpenIsoAway 𝒜 g hg hm).hom b) := by
      rw [map_homOfLE_comp _ (Proj.basicOpen 𝒜 (f * g)) _ h12.ge hle₁ inf_le_left,
        map_homOfLE_comp _ (Proj.basicOpen 𝒜 (f * g)) _ h12.ge hle₂ inf_le_right, keyf, keyg, hab]
    obtain ⟨s', hs'1, hs'2⟩ : ∃ s' : Γ(Proj 𝒜, Proj.basicOpen 𝒜 f ⊔ Proj.basicOpen 𝒜 g),
        (Proj 𝒜).presheaf.map (homOfLE le_sup_left).op s' = (Proj.basicOpenIsoAway 𝒜 f hf hm).hom a ∧
        (Proj 𝒜).presheaf.map (homOfLE le_sup_right).op s' = (Proj.basicOpenIsoAway 𝒜 g hg hm).hom b :=
      ⟨((Proj 𝒜).sheaf.objSupIsoProdEqLocus (Proj.basicOpen 𝒜 f) (Proj.basicOpen 𝒜 g)).inv ⟨(_, _), hcompat⟩,
        TopCat.Sheaf.objSupIsoProdEqLocus_inv_fst _ _ _ _,
        TopCat.Sheaf.objSupIsoProdEqLocus_inv_snd _ _ _ _⟩
    refine ⟨(Proj 𝒜).presheaf.map (homOfLE hcov).op s', ?_, ?_⟩
    · rw [hρf, ← map_homOfLE_comp _ _ _ le_top hcov le_sup_left s', hs'1]
      exact (Proj.basicOpenIsoAway 𝒜 f hf hm).hom_inv_id_apply a
    · rw [hρg, ← map_homOfLE_comp _ _ _ le_top hcov le_sup_right s', hs'2]
      exact (Proj.basicOpenIsoAway 𝒜 g hg hm).hom_inv_id_apply b
  ·
    intro r
    exact ⟨read_const 𝒜 hm f hf r, read_const 𝒜 hm g hg r⟩

end K1bAlphaAux

theorem solution
    {R : Type u} [CommRing R] (V : WeierstrassCurve.Projective R) :
    let 𝒜 := projModelGradingCR V
    let Y : ProjModelRingCR V := Ideal.Quotient.mk _ (MvPolynomial.X 1)
    let Z : ProjModelRingCR V := Ideal.Quotient.mk _ (MvPolynomial.X 2)
    let hY : Y ∈ 𝒜 1 :=
      mk_mem_quotGradingSubmodule _ _ ((MvPolynomial.mem_homogeneousSubmodule _ _).mpr (MvPolynomial.isHomogeneous_X R 1))
    let hZ : Z ∈ 𝒜 1 :=
      mk_mem_quotGradingSubmodule _ _ ((MvPolynomial.mem_homogeneousSubmodule _ _).mpr (MvPolynomial.isHomogeneous_X R 2))
    let ρY : Γ(Proj 𝒜, ⊤) ⟶ CommRingCat.of (Away 𝒜 Y) :=
      (Proj 𝒜).presheaf.map (homOfLE le_top).op ≫ (Proj.basicOpenIsoAway 𝒜 Y hY one_pos).inv
    let ρZ : Γ(Proj 𝒜, ⊤) ⟶ CommRingCat.of (Away 𝒜 Z) :=
      (Proj 𝒜).presheaf.map (homOfLE le_top).op ≫ (Proj.basicOpenIsoAway 𝒜 Z hZ one_pos).inv
    (∀ s t : Γ(Proj 𝒜, ⊤), ρY s = ρY t → ρZ s = ρZ t → s = t) ∧
    (∀ (a : Away 𝒜 Y) (b : Away 𝒜 Z),
      awayMap 𝒜 hZ (rfl : Y * Z = Y * Z) a = awayMap 𝒜 hY (mul_comm Y Z) b →
      ∃ s : Γ(Proj 𝒜, ⊤), ρY s = a ∧ ρZ s = b) ∧
    (∀ s : Γ(Proj 𝒜, ⊤), awayMap 𝒜 hZ (rfl : Y * Z = Y * Z) (ρY s) = awayMap 𝒜 hY (mul_comm Y Z) (ρZ s)) ∧
    (∀ r : 𝒜 0,
      ρY ((Proj.toSpecZero 𝒜).appTop ((Scheme.ΓSpecIso (CommRingCat.of (𝒜 0))).inv r)) =
        fromZeroRingHom 𝒜 (Submonoid.powers Y) r ∧
      ρZ ((Proj.toSpecZero 𝒜).appTop ((Scheme.ΓSpecIso (CommRingCat.of (𝒜 0))).inv r)) =
        fromZeroRingHom 𝒜 (Submonoid.powers Z) r) := by
  intro 𝒜 Y Z hY hZ ρY ρZ
  exact K1bAlphaAux.twoChart 𝒜 one_pos Y Z hY hZ (K1bAlphaAux.top_le_sup V)
