module
import Batteries.Recycling.RBTree.Basic
import Mathlib.Algebra.AddConstMap.Equiv
import Mathlib.Algebra.Category.AlgCat.Limits
import Mathlib.Algebra.Category.BoolRing
import Mathlib.Algebra.Category.CommHopfAlgCat
import Mathlib.Algebra.Category.FGModuleCat.EssentiallySmall
import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.Category.HopfAlgCat.Basic
import Mathlib.Algebra.Category.ModuleCat.ExteriorPower
import Mathlib.Algebra.Category.ModuleCat.Presheaf.ColimitFunctor
import Mathlib.Algebra.Category.ModuleCat.Presheaf.Monoidal
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.Colimit.Ring
import Mathlib.Algebra.Group.Submonoid.Saturation
import Mathlib.Algebra.Homology.DerivedCategory.Ext.Linear
import Mathlib.Algebra.Homology.LocalCohomology
import Mathlib.Algebra.Homology.ShortComplex.Linear
import Mathlib.Algebra.Homology.SpectralObject.Basic
import Mathlib.Algebra.Homology.SpectralSequence.Basic
import Mathlib.Algebra.Lie.Free
import Mathlib.Algebra.Lie.SemiDirect
import Mathlib.Algebra.Lie.Weights.Basic
import Mathlib.Algebra.LieRinehartAlgebra.Subalgebra
import Mathlib.Algebra.Module.GradedModule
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
import Mathlib.Algebra.SkewMonoidAlgebra.Basic
import Mathlib.Algebra.Star.Subsemiring
import Mathlib.Algebra.Symmetrized
import Mathlib.Algebra.Tropical.Basic
import Mathlib.AlgebraicGeometry.EllipticCurve.Jacobian.Point
import Mathlib.AlgebraicGeometry.EllipticCurve.Projective.Point
import Mathlib.AlgebraicGeometry.Modules.Tilde
import Mathlib.AlgebraicGeometry.ProjectiveSpectrum.StructureSheaf
import Mathlib.AlgebraicGeometry.RelativeGluing
public import Mathlib.AlgebraicGeometry.Sites.AffineEtale
import Mathlib.AlgebraicGeometry.Sites.Proetale
import Mathlib.AlgebraicGeometry.ValuativeCriterion
import Mathlib.AlgebraicTopology.EilenbergSteenrod
import Mathlib.AlgebraicTopology.Quasicategory.TwoTruncated
import Mathlib.AlgebraicTopology.SimplexCategory.GeneratorsRelations.Basic
import Mathlib.AlgebraicTopology.SimplexCategory.SemiSimplexCategory
import Mathlib.AlgebraicTopology.SimplicialComplex.Basic
import Mathlib.AlgebraicTopology.SimplicialNerve
import Mathlib.AlgebraicTopology.SimplicialObject.Split
import Mathlib.AlgebraicTopology.SimplicialSet.HomotopyCat
import Mathlib.Analysis.AperiodicOrder.Delone.Basic
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.CStarAlgebra.Multiplier
import Mathlib.Analysis.Complex.UnitDisc.Basic
import Mathlib.Analysis.Convex.Body
import Mathlib.Analysis.Convex.Cone.Basic
import Mathlib.Analysis.Distribution.SchwartzSpace.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.InnerProductSpace.TensorProduct
import Mathlib.Analysis.InnerProductSpace.l2Space
import Mathlib.Analysis.LocallyConvex.WeakOperatorTopology
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.Normed.Module.MStructure
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.Analysis.VonNeumannAlgebra.Basic
import Mathlib.CategoryTheory.Abelian.Pseudoelements
import Mathlib.CategoryTheory.Action
import Mathlib.CategoryTheory.Action.Continuous
import Mathlib.CategoryTheory.Bicategory.CatEnriched
import Mathlib.CategoryTheory.Bicategory.End
import Mathlib.CategoryTheory.Bicategory.Free
import Mathlib.CategoryTheory.Bicategory.Grothendieck
import Mathlib.CategoryTheory.Bicategory.InducedBicategory
import Mathlib.CategoryTheory.Bicategory.Opposites
import Mathlib.CategoryTheory.Bicategory.Span.Basic
import Mathlib.CategoryTheory.Category.Cat.Limit
import Mathlib.CategoryTheory.Category.Factorisation
import Mathlib.CategoryTheory.Category.PartialFun
import Mathlib.CategoryTheory.Category.RelCat
import Mathlib.CategoryTheory.Category.TwoP
import Mathlib.CategoryTheory.CodiscreteCategory
import Mathlib.CategoryTheory.Dialectica.Basic
import Mathlib.CategoryTheory.DifferentialObject
import Mathlib.CategoryTheory.Endofunctor.Algebra
import Mathlib.CategoryTheory.FiberedCategory.BasedCategory
import Mathlib.CategoryTheory.FiberedCategory.HasFibers
import Mathlib.CategoryTheory.Galois.Prorepresentability
import Mathlib.CategoryTheory.Groupoid.FreeGroupoid
import Mathlib.CategoryTheory.Groupoid.Subgroupoid
import Mathlib.CategoryTheory.Join.Basic
import Mathlib.CategoryTheory.Limits.FormalCoproducts.Basic
import Mathlib.CategoryTheory.Limits.Indization.Category
import Mathlib.CategoryTheory.Limits.Shapes.Pullback.Categorical.Basic
import Mathlib.CategoryTheory.Limits.Shapes.Reflexive
import Mathlib.CategoryTheory.Localization.Monoidal.Basic
import Mathlib.CategoryTheory.Localization.Resolution
import Mathlib.CategoryTheory.Monoidal.Bimod
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.CommComon_
import Mathlib.CategoryTheory.Monoidal.DayConvolution.DayFunctor
import Mathlib.CategoryTheory.Monoidal.Free.Basic
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Mod
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Preadditive.FreydCategory.RightFreyd
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.CategoryTheory.Presentable.ColimitPresentation
import Mathlib.CategoryTheory.Shift.Opposite
import Mathlib.CategoryTheory.Shift.Pullback
import Mathlib.CategoryTheory.Shift.Twist
import Mathlib.CategoryTheory.Sigma.Basic
import Mathlib.CategoryTheory.Sites.Descent.DescentDataAsCoalgebra
import Mathlib.CategoryTheory.Sites.Descent.DescentDataPrime
import Mathlib.CategoryTheory.Sites.Point.Category
import Mathlib.CategoryTheory.SmallRepresentatives
import Mathlib.CategoryTheory.Square
import Mathlib.CategoryTheory.Subterminal
import Mathlib.CategoryTheory.Sums.Basic
import Mathlib.CategoryTheory.Triangulated.SpectralObject
import Mathlib.CategoryTheory.Widesubcategory
import Mathlib.Combinatorics.Configuration
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Enumerative.IncidenceAlgebra
import Mathlib.Combinatorics.Quiver.Subquiver
import Mathlib.Combinatorics.SimpleGraph.Ends.Defs
import Mathlib.Combinatorics.SimpleGraph.Finsubgraph
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.Tiling.Tile
import Mathlib.Combinatorics.Young.SemistandardTableau
import Mathlib.Computability.EpsilonNFA
import Mathlib.Computability.PartrecCode
import Mathlib.Computability.RegularExpressions
import Mathlib.Data.BitVec
import Mathlib.Data.FinEnum
import Mathlib.Data.Finmap
import Mathlib.Data.Finsupp.Pointwise
import Mathlib.Data.Holor
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Num.ZNum
import Mathlib.Data.Ordmap.Ordset
import Mathlib.Data.PEquiv
import Mathlib.Data.PNat.Factors
import Mathlib.Data.Semiquot
import Mathlib.Data.Set.FiniteExhaustion
import Mathlib.Data.WSeq.Basic
import Mathlib.Dynamics.Circle.RotationNumber.TranslationNumber
import Mathlib.FieldTheory.Minpoly.ConjRootClass
import Mathlib.FieldTheory.PerfectClosure
import Mathlib.Geometry.Convex.ConvexSpace.AffineMap
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Euclidean.Sphere.Basic
import Mathlib.Geometry.Manifold.Algebra.LeftInvariantDerivation
import Mathlib.Geometry.Manifold.Instances.Real
import Mathlib.Geometry.Manifold.PartitionOfUnity
import Mathlib.Geometry.Manifold.Sheaf.Smooth
import Mathlib.GroupTheory.Coprod.Basic
import Mathlib.GroupTheory.DivisibleHull
import Mathlib.GroupTheory.FiniteIndexNormalSubgroup
import Mathlib.GroupTheory.FreeGroup.IsFreeGroup
import Mathlib.GroupTheory.GroupExtension.Defs
import Mathlib.GroupTheory.Nilpotent
import Mathlib.GroupTheory.Perm.Centralizer
import Mathlib.InformationTheory.Hamming
import Mathlib.LinearAlgebra.BilinearForm.Isometry
import Mathlib.LinearAlgebra.CliffordAlgebra.Equivs
import Mathlib.LinearAlgebra.FreeModule.ModN
import Mathlib.LinearAlgebra.FreeProduct.Basic
import Mathlib.LinearAlgebra.Matrix.WithConv
import Mathlib.LinearAlgebra.Projectivization.Subspace
import Mathlib.LinearAlgebra.QuadraticForm.QuadraticModuleCat
import Mathlib.LinearAlgebra.RootSystem.RootPairingCat
import Mathlib.LinearAlgebra.SymmetricAlgebra.Basic
import Mathlib.LinearAlgebra.TensorPower.Symmetric
import Mathlib.LinearAlgebra.TensorProduct.Graded.Internal
import Mathlib.MeasureTheory.Category.MeasCat
import Mathlib.MeasureTheory.Measure.AddContent
import Mathlib.MeasureTheory.Measure.MeasuredSets
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.ModelTheory.Algebra.Ring.Basic
import Mathlib.ModelTheory.Arithmetic.Presburger.Basic
import Mathlib.ModelTheory.Types
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Dioph
import Mathlib.NumberTheory.HeckeRing.Defs
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.ModularForms.Basic
import Mathlib.NumberTheory.NumberField.AdeleRing
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.Padics.Measure.Basic
import Mathlib.NumberTheory.Padics.PadicIntegers
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.NumberTheory.Zsqrtd.GaussianInt
import Mathlib.Order.Booleanisation
import Mathlib.Order.Category.CompleteLat
import Mathlib.Order.Category.FinBoolAlg
import Mathlib.Order.Category.OmegaCompletePartialOrder
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.Heyting.Regular
import Mathlib.Order.PFilter
import Mathlib.Order.Partition.Basic
import Mathlib.Order.Shrink
import Mathlib.Order.Sublocale
import Mathlib.Order.SuccPred.Tree
import Mathlib.Order.Types.Arithmetic
import Mathlib.Probability.Kernel.Category.SFinKer
import Mathlib.Probability.ProbabilityMassFunction.Basic
import Mathlib.Probability.Process.Filtration
import Mathlib.RepresentationTheory.Coinvariants
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.Bialgebra.GroupLike
import Mathlib.RingTheory.DividedPowers.SubDPIdeal
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.FormalGroup.Basic
import Mathlib.RingTheory.GradedAlgebra.Homogeneous.Subsemiring
import Mathlib.RingTheory.GradedAlgebra.TensorProduct
import Mathlib.RingTheory.HahnSeries.Binomial
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.MvPolynomial
import Mathlib.RingTheory.MvPolynomial.IrreducibleQuadratic
import Mathlib.RingTheory.NormalClosure
import Mathlib.RingTheory.PiTensorProduct
import Mathlib.RingTheory.Polynomial.UniversalFactorizationRing
import Mathlib.RingTheory.PolynomialLaw.Basic
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.WittVector.Isocrystal
import Mathlib.SetTheory.Descriptive.Tree
import Mathlib.SetTheory.Lists
import Mathlib.SetTheory.Ordinal.Notation
import Mathlib.SetTheory.ZFC.Class
import Mathlib.Tactic.ComputeAsymptotics.Multiseries.Basic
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
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.PontryaginDual
import Mathlib.Topology.Algebra.Valued.ValuativeRel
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
import Mathlib.Topology.Hom.Open
import Mathlib.Topology.Homotopy.HomotopyGroup
import Mathlib.Topology.LocallyConstant.Algebra
import Mathlib.Topology.LocallyFinsupp
import Mathlib.Topology.MetricSpace.BundledFun
import Mathlib.Topology.Order.Category.AlexDisc
import Mathlib.Topology.Order.Hom.Esakia
import Mathlib.Topology.Sets.Order
import Mathlib.Topology.UniformSpace.CompareReals
import Std.Data.ExtHashSet.Basic
import Std.Data.ExtTreeSet.Basic
import Std.Http.Data.Headers
import Std.Time.DateTime.Timestamp
import Mathlib
public import Definitions.Def_CerednikDrinfeld_ModuliPackageDeformation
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
namespace P2MW.S_RingHom_Flat_of_pullbackRing_of_isPushout_of_surjective_of_isNilpotent

set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits CerednikDrinfeld.SpecialFormal.ModuliPackage
open scoped TensorProduct

namespace B26F

theorem half {P B' B'' B : Type} [CommRing P] [CommRing B'] [CommRing B''] [CommRing B]
    [Algebra P B'] [Algebra P B''] [Algebra B' B] [Algebra B'' B]
    (hlift : ∀ (b' : B') (b'' : B''), algebraMap B' B b' = algebraMap B'' B b'' → ∃ x : P, algebraMap P B' x = b' ∧ algebraMap P B'' x = b'')
    {M' M'' MB N : Type} [AddCommGroup M'] [AddCommGroup M''] [AddCommGroup MB] [AddCommGroup N]
    [Module B' M'] [Module P M'] [IsScalarTower P B' M']
    [Module B'' M''] [Module P M''] [IsScalarTower P B'' M'']
    [Module B MB] [Module B' MB] [IsScalarTower B' B MB] [Module B'' MB] [IsScalarTower B'' B MB]
    [Module P N]
    (g' : M' →ₗ[B'] MB) (g'' : M'' →ₗ[B''] MB)
    (hg's : Function.Surjective g') (hg''s : Function.Surjective g'')
    (hg''k : LinearMap.ker g'' = (RingHom.ker (algebraMap B'' B)) • ⊤)
    (k' : N →ₗ[P] M') (k'' : N →ₗ[P] M'')
    (hk : ∀ n : N, g' (k' n) = g'' (k'' n))
    (hkinj : ∀ n : N, k' n = 0 → k'' n = 0 → n = 0)
    (hklift : ∀ (m' : M') (m'' : M''), g' m' = g'' m'' → ∃ n : N, k' n = m' ∧ k'' n = m'') :
    Function.Surjective k' ∧ LinearMap.ker k' = (RingHom.ker (algebraMap P B')) • ⊤ := by
  constructor
  · intro m'
    obtain ⟨m'', hm''⟩ := hg''s (g' m')
    obtain ⟨n, hn, _⟩ := hklift m' m'' hm''.symm
    exact ⟨n, hn⟩
  apply le_antisymm
  · intro n hn
    rw [LinearMap.mem_ker] at hn
    have hy : k'' n ∈ (RingHom.ker (algebraMap B'' B)) • (⊤ : Submodule B'' M'') := by
      rw [← hg''k, LinearMap.mem_ker, ← hk, hn, map_zero]

    have key : ∀ y ∈ (RingHom.ker (algebraMap B'' B)) • (⊤ : Submodule B'' M''),
        ∃ n₁ : N, k' n₁ = 0 ∧ k'' n₁ = y ∧ n₁ ∈ (RingHom.ker (algebraMap P B')) • (⊤ : Submodule P N) := by
      intro y hy
      refine Submodule.smul_induction_on hy ?_ ?_
      · intro j hj m'' _
        obtain ⟨m', hm'⟩ := hg's (g'' m'')
        obtain ⟨n₀, h₀', h₀''⟩ := hklift m' m'' hm'
        obtain ⟨x, hx', hx''⟩ := hlift 0 j (by rw [map_zero]; exact (RingHom.mem_ker.1 hj).symm)
        refine ⟨x • n₀, ?_, ?_, ?_⟩
        · rw [map_smul, ← algebraMap_smul B' x, hx', zero_smul]
        · rw [map_smul, ← algebraMap_smul B'' x, hx'', h₀'']
        · exact Submodule.smul_mem_smul (RingHom.mem_ker.2 hx') Submodule.mem_top
      · rintro y₁ y₂ ⟨n₁, a₁, b₁, c₁⟩ ⟨n₂, a₂, b₂, c₂⟩
        exact ⟨n₁ + n₂, by rw [map_add, a₁, a₂, add_zero], by rw [map_add, b₁, b₂], Submodule.add_mem _ c₁ c₂⟩
    obtain ⟨n₁, a₁, b₁, c₁⟩ := key _ hy
    have : n = n₁ := by
      have := hkinj (n - n₁) (by rw [map_sub, hn, a₁, sub_zero]) (by rw [map_sub, b₁, sub_self])
      exact sub_eq_zero.1 this
    rw [this]; exact c₁
  · refine Submodule.smul_le.2 fun x hx n _ => ?_
    rw [LinearMap.mem_ker, map_smul, ← algebraMap_smul B' x, RingHom.mem_ker.1 hx, zero_smul]

theorem lTensor_injective_of_ker_eq_smul_top {P : Type} [CommRing P] {W N M : Type}
    [AddCommGroup W] [AddCommGroup N] [AddCommGroup M] [Module P W] [Module P N] [Module P M]
    (J : Ideal P) (hW : ∀ j ∈ J, ∀ w : W, j • w = 0)
    (k : N →ₗ[P] M) (hk : Function.Surjective k) (hker : LinearMap.ker k = J • ⊤) :
    Function.Injective (LinearMap.lTensor W k) := by
  have hex : Function.Exact (J • (⊤ : Submodule P N)).subtype k := by
    intro n
    rw [← LinearMap.mem_ker, hker]
    constructor
    · intro h; exact ⟨⟨n, h⟩, rfl⟩
    · rintro ⟨y, rfl⟩; exact y.2
  have hT := lTensor_exact W hex hk
  rw [← LinearMap.ker_eq_bot, LinearMap.ker_eq_bot']
  intro x hx
  obtain ⟨y, rfl⟩ := (hT x).1 hx

  induction y using TensorProduct.induction_on with
  | zero => simp
  | add a b ha hb =>
    rw [map_add] at hx ⊢
    have ha0 : LinearMap.lTensor W k (LinearMap.lTensor W (J • (⊤ : Submodule P N)).subtype a) = 0 := by
      rw [← LinearMap.comp_apply, ← LinearMap.lTensor_comp, hex.linearMap_comp_eq_zero, LinearMap.lTensor_zero,
        LinearMap.zero_apply]
    have hb0 : LinearMap.lTensor W k (LinearMap.lTensor W (J • (⊤ : Submodule P N)).subtype b) = 0 := by
      rw [← LinearMap.comp_apply, ← LinearMap.lTensor_comp, hex.linearMap_comp_eq_zero, LinearMap.lTensor_zero,
        LinearMap.zero_apply]
    rw [ha ha0, hb hb0, add_zero]
  | tmul w y =>
    rw [LinearMap.lTensor_tmul, Submodule.subtype_apply]
    obtain ⟨y, hy⟩ := y
    refine Submodule.smul_induction_on (p := fun y => w ⊗ₜ[P] y = 0) hy ?_ ?_
    · intro j hj n _
      rw [← TensorProduct.smul_tmul, hW j hj, TensorProduct.zero_tmul]
    · intro a b ha hb
      rw [TensorProduct.tmul_add, ha, hb, add_zero]

section main

variable {P B' B'' B : Type} [CommRing P] [CommRing B'] [CommRing B''] [CommRing B]
    [Algebra P B'] [Algebra P B''] [Algebra B' B] [Algebra B'' B]
    (hinj : ∀ x : P, algebraMap P B' x = 0 → algebraMap P B'' x = 0 → x = 0)
    (hlift : ∀ (b' : B') (b'' : B''), algebraMap B' B b' = algebraMap B'' B b'' → ∃ x : P, algebraMap P B' x = b' ∧ algebraMap P B'' x = b'')
    (hs' : Function.Surjective (algebraMap B' B)) (hs'' : Function.Surjective (algebraMap B'' B))
    {M' M'' MB N : Type} [AddCommGroup M'] [AddCommGroup M''] [AddCommGroup MB] [AddCommGroup N]
    [Module B' M'] [Module P M'] [IsScalarTower P B' M']
    [Module B'' M''] [Module P M''] [IsScalarTower P B'' M'']
    [Module B MB] [Module B' MB] [IsScalarTower B' B MB] [Module B'' MB] [IsScalarTower B'' B MB]
    [Module P N]
    (g' : M' →ₗ[B'] MB) (g'' : M'' →ₗ[B''] MB)
    (k' : N →ₗ[P] M') (k'' : N →ₗ[P] M'')

theorem inj_aux {S : Type} [CommRing S] [Algebra P S] (hsurj : Function.Surjective (algebraMap P S))
    {M : Type} [AddCommGroup M] [Module S M] [Module P M] [IsScalarTower P S M] [Module.Flat S M]
    (k : N →ₗ[P] M) (hk : Function.Surjective k) (hker : LinearMap.ker k = (RingHom.ker (algebraMap P S)) • ⊤)
    (K : Submodule P P) (hK : ∀ x ∈ K, algebraMap P S x = 0 → x = 0)
    (z : ↥K ⊗[P] N)
    (hz : k (TensorProduct.lid P N (LinearMap.rTensor N K.subtype z)) = 0) : z = 0 := by

  let KS : Ideal S := Ideal.map (algebraMap P S) (K : Ideal P)
  have hKS : ∀ x : ↥K, algebraMap P S x ∈ KS := fun x => Ideal.mem_map_of_mem _ x.2
  let gK : ↥K →ₗ[P] ↥KS :=
    { toFun := fun x => ⟨algebraMap P S x, hKS x⟩
      map_add' := fun a b => Subtype.ext (by simp)
      map_smul' := fun c a => Subtype.ext (by simp [Algebra.smul_def]) }
  have hgK : Function.Bijective gK := by
    constructor
    · intro a b h
      have h' : algebraMap P S (a - b : P) = 0 := by
        have := congrArg Subtype.val h
        simp only [gK] at this
        change algebraMap P S a = algebraMap P S b at this
        rw [map_sub, this, sub_self]
      exact Subtype.ext (sub_eq_zero.1 (hK _ (K.sub_mem a.2 b.2) h'))
    · rintro ⟨s, hs⟩
      rw [Ideal.mem_map_iff_of_surjective _ hsurj] at hs
      obtain ⟨x, hx, rfl⟩ := hs
      exact ⟨⟨x, hx⟩, rfl⟩
  let eK : ↥K ≃ₗ[P] ↥KS := LinearEquiv.ofBijective gK hgK

  haveI : TensorProduct.CompatibleSMul P S (↥KS) M := TensorProduct.CompatibleSMul.of_algebraMap_surjective _ _ hsurj

  have i1 : Function.Injective (LinearMap.lTensor (↥KS) k) :=
    lTensor_injective_of_ker_eq_smul_top (RingHom.ker (algebraMap P S)) (fun j hj w => by
      apply Subtype.ext
      show j • (w : S) = 0
      rw [Algebra.smul_def, RingHom.mem_ker.1 hj, zero_mul]) k hk hker
  have i2 : Function.Injective ((TensorProduct.equivOfCompatibleSMul P S S (↥KS) M).symm) :=
    (TensorProduct.equivOfCompatibleSMul P S S (↥KS) M).symm.injective
  have i3 : Function.Injective (LinearMap.rTensor M KS.subtype) :=
    Module.Flat.rTensor_preserves_injective_linearMap _ KS.injective_subtype
  have i4 : Function.Injective (TensorProduct.lid S M) := (TensorProduct.lid S M).injective
  have i0 : Function.Injective (LinearMap.rTensor N eK.toLinearMap) := (LinearEquiv.rTensor N eK).injective

  have hcomp : ∀ z : ↥K ⊗[P] N,
      TensorProduct.lid S M (LinearMap.rTensor M KS.subtype ((TensorProduct.equivOfCompatibleSMul P S S (↥KS) M).symm
        (LinearMap.lTensor (↥KS) k (LinearMap.rTensor N eK.toLinearMap z)))) =
      k (TensorProduct.lid P N (LinearMap.rTensor N K.subtype z)) := by
    intro z
    induction z using TensorProduct.induction_on with
    | zero => simp
    | add a b ha hb => simp only [map_add, ha, hb]
    | tmul x n =>
      rw [LinearMap.rTensor_tmul, LinearMap.lTensor_tmul, LinearMap.rTensor_tmul, Submodule.subtype_apply,
        TensorProduct.lid_tmul, map_smul]
      show TensorProduct.lid S M (LinearMap.rTensor M KS.subtype
        ((TensorProduct.equivOfCompatibleSMul P S S (↥KS) M).symm ((gK x) ⊗ₜ[P] k n))) = (x : P) • k n
      have : (TensorProduct.equivOfCompatibleSMul P S S (↥KS) M).symm ((gK x) ⊗ₜ[P] k n) = (gK x) ⊗ₜ[S] k n := rfl
      rw [this, LinearMap.rTensor_tmul, Submodule.subtype_apply, TensorProduct.lid_tmul]
      show algebraMap P S x • k n = (x : P) • k n
      rw [algebraMap_smul]
  apply i0; apply i1; apply i2; apply i3; apply i4
  rw [map_zero, map_zero, map_zero, map_zero, map_zero, hcomp, hz]

end main

end B26F

theorem B26F.flat_patch
    {P B' B'' B : Type} [CommRing P] [CommRing B'] [CommRing B''] [CommRing B]
    [Algebra P B'] [Algebra P B''] [Algebra B' B] [Algebra B'' B]
    (hsq : ∀ x : P, algebraMap B' B (algebraMap P B' x) = algebraMap B'' B (algebraMap P B'' x))
    (hinj : ∀ x : P, algebraMap P B' x = 0 → algebraMap P B'' x = 0 → x = 0)
    (hlift : ∀ (b' : B') (b'' : B''), algebraMap B' B b' = algebraMap B'' B b'' → ∃ x : P, algebraMap P B' x = b' ∧ algebraMap P B'' x = b'')
    (hs' : Function.Surjective (algebraMap B' B)) (hs'' : Function.Surjective (algebraMap B'' B))
    (hn' : IsNilpotent (RingHom.ker (algebraMap B' B))) (hn'' : IsNilpotent (RingHom.ker (algebraMap B'' B)))
    {M' M'' MB N : Type} [AddCommGroup M'] [AddCommGroup M''] [AddCommGroup MB] [AddCommGroup N]
    [Module B' M'] [Module P M'] [IsScalarTower P B' M']
    [Module B'' M''] [Module P M''] [IsScalarTower P B'' M'']
    [Module B MB] [Module B' MB] [IsScalarTower B' B MB] [Module B'' MB] [IsScalarTower B'' B MB]
    [Module P N]
    (g' : M' →ₗ[B'] MB) (g'' : M'' →ₗ[B''] MB)
    (hg's : Function.Surjective g') (hg''s : Function.Surjective g'')
    (hg'k : LinearMap.ker g' = (RingHom.ker (algebraMap B' B)) • ⊤)
    (hg''k : LinearMap.ker g'' = (RingHom.ker (algebraMap B'' B)) • ⊤)
    (k' : N →ₗ[P] M') (k'' : N →ₗ[P] M'')
    (hk : ∀ n : N, g' (k' n) = g'' (k'' n))
    (hkinj : ∀ n : N, k' n = 0 → k'' n = 0 → n = 0)
    (hklift : ∀ (m' : M') (m'' : M''), g' m' = g'' m'' → ∃ n : N, k' n = m' ∧ k'' n = m'')
    [Module.Flat B' M'] [Module.Flat B'' M''] :
    Module.Flat P N := by
  obtain ⟨hk's, hk'k⟩ := B26F.half hlift g' g'' hg's hg''s hg''k k' k'' hk hkinj hklift
  obtain ⟨hk''s, hk''k⟩ := B26F.half (fun b'' b' h => by obtain ⟨x, h1, h2⟩ := hlift b' b'' h.symm; exact ⟨x, h2, h1⟩)
    g'' g' hg''s hg's hg'k k'' k' (fun n => (hk n).symm) (fun n h1 h2 => hkinj n h2 h1)
    (fun m'' m' h => by obtain ⟨n, h1, h2⟩ := hklift m' m'' h.symm; exact ⟨n, h2, h1⟩)
  have hp' : Function.Surjective (algebraMap P B') := by
    intro b'; obtain ⟨b'', h⟩ := hs'' (algebraMap B' B b'); obtain ⟨x, hx, _⟩ := hlift b' b'' h.symm; exact ⟨x, hx⟩
  have hp'' : Function.Surjective (algebraMap P B'') := by
    intro b''; obtain ⟨b', h⟩ := hs' (algebraMap B'' B b''); obtain ⟨x, _, hx⟩ := hlift b' b'' h; exact ⟨x, hx⟩
  rw [Module.Flat.iff_rTensor_injective']
  intro I

  let J' : Submodule P P := RingHom.ker (algebraMap P B')
  let K : Submodule P P := I ⊓ J'
  let IB : Ideal B' := Ideal.map (algebraMap P B') I
  let gI : ↥I →ₗ[P] ↥IB :=
    { toFun := fun x => ⟨algebraMap P B' x, Ideal.mem_map_of_mem _ x.2⟩
      map_add' := fun a b => Subtype.ext (by simp)
      map_smul' := fun c a => Subtype.ext (by simp [Algebra.smul_def]) }
  have hgI : Function.Surjective gI := by
    rintro ⟨s, hs⟩
    rw [Ideal.mem_map_iff_of_surjective _ hp'] at hs
    obtain ⟨x, hx, rfl⟩ := hs
    exact ⟨⟨x, hx⟩, rfl⟩
  have hex : Function.Exact (Submodule.inclusion (inf_le_left : K ≤ I)) gI := by
    intro x
    constructor
    · intro hx
      have hx' : algebraMap P B' (x : P) = 0 := congrArg Subtype.val hx
      exact ⟨⟨x, x.2, hx'⟩, rfl⟩
    · rintro ⟨y, rfl⟩
      exact Subtype.ext y.2.2
  have hT := rTensor_exact N hex hgI

  rw [← LinearMap.ker_eq_bot, LinearMap.ker_eq_bot']
  intro x hx
  have hxN : TensorProduct.lid P N (LinearMap.rTensor N I.subtype x) = 0 := by rw [hx, map_zero]
  have hIB : LinearMap.rTensor N gI x = 0 := by

    haveI : TensorProduct.CompatibleSMul P B' (↥IB) M' := TensorProduct.CompatibleSMul.of_algebraMap_surjective _ _ hp'
    have i1 : Function.Injective (LinearMap.lTensor (↥IB) k') :=
      B26F.lTensor_injective_of_ker_eq_smul_top (RingHom.ker (algebraMap P B')) (fun j hj w => by
        apply Subtype.ext
        show j • (w : B') = 0
        rw [Algebra.smul_def, RingHom.mem_ker.1 hj, zero_mul]) k' hk's hk'k
    have i3 : Function.Injective (LinearMap.rTensor M' IB.subtype) :=
      Module.Flat.rTensor_preserves_injective_linearMap _ IB.injective_subtype
    have hcomp : ∀ y : ↥I ⊗[P] N,
        TensorProduct.lid B' M' (LinearMap.rTensor M' IB.subtype ((TensorProduct.equivOfCompatibleSMul P B' B' (↥IB) M').symm
          (LinearMap.lTensor (↥IB) k' (LinearMap.rTensor N gI y)))) =
        k' (TensorProduct.lid P N (LinearMap.rTensor N I.subtype y)) := by
      intro y
      induction y using TensorProduct.induction_on with
      | zero => simp
      | add a b ha hb => simp only [map_add, ha, hb]
      | tmul i n =>
        rw [LinearMap.rTensor_tmul, LinearMap.lTensor_tmul, LinearMap.rTensor_tmul, Submodule.subtype_apply,
          TensorProduct.lid_tmul, map_smul]
        have : (TensorProduct.equivOfCompatibleSMul P B' B' (↥IB) M').symm ((gI i) ⊗ₜ[P] k' n) = (gI i) ⊗ₜ[B'] k' n := rfl
        rw [this, LinearMap.rTensor_tmul, Submodule.subtype_apply, TensorProduct.lid_tmul]
        show algebraMap P B' i • k' n = (i : P) • k' n
        rw [algebraMap_smul]
    apply i1; apply (TensorProduct.equivOfCompatibleSMul P B' B' (↥IB) M').symm.injective; apply i3
    apply (TensorProduct.lid B' M').injective
    rw [map_zero, map_zero, map_zero, map_zero, hcomp, hxN, map_zero]
  obtain ⟨z, rfl⟩ := (hT x).1 hIB

  have hzero := B26F.inj_aux (N := N) hp'' k'' hk''s hk''k K
    (fun y hy h0 => hinj y hy.2 h0) z
    (by
      have : LinearMap.rTensor N K.subtype z = LinearMap.rTensor N I.subtype (LinearMap.rTensor N (Submodule.inclusion inf_le_left) z) := by
        rw [← LinearMap.comp_apply, ← LinearMap.rTensor_comp]; rfl
      rw [this, hxN, map_zero])
  rw [hzero, map_zero]

namespace B26F

theorem surjective_and_ker_of_isPushout_of_surjective {B B' A' A₀ : Type} [CommRing B] [CommRing B'] [CommRing A'] [CommRing A₀]
    (φ : B' →+* B) (a : B' →+* A') (a₀ : B →+* A₀) (g : A' →+* A₀)
    (H : IsPushout (CommRingCat.ofHom φ) (CommRingCat.ofHom a) (CommRingCat.ofHom a₀) (CommRingCat.ofHom g))
    (hφ : Function.Surjective φ) :
    Function.Surjective g ∧ RingHom.ker g = Ideal.map a (RingHom.ker φ) := by
  have hw : ∀ b', g (a b') = a₀ (φ b') := fun b' => by
    have := H.w
    have h2 := congrArg (fun k => (CommRingCat.Hom.hom k) b') this
    simp only [CommRingCat.hom_comp, CommRingCat.hom_ofHom] at h2
    exact h2.symm
  let J : Ideal A' := Ideal.map a (RingHom.ker φ)

  let q : A' →+* A' ⧸ J := Ideal.Quotient.mk J
  have hker_le : RingHom.ker φ ≤ RingHom.ker (q.comp a) := by
    intro x hx
    rw [RingHom.mem_ker, RingHom.comp_apply, Ideal.Quotient.eq_zero_iff_mem]
    exact Ideal.mem_map_of_mem _ hx
  let lft : B' ⧸ RingHom.ker φ →+* A' ⧸ J := Ideal.Quotient.lift (RingHom.ker φ) (q.comp a) fun x hx => hker_le hx
  let r : B →+* A' ⧸ J := lft.comp (RingHom.quotientKerEquivOfSurjective hφ).symm.toRingHom
  have hr : ∀ b', r (φ b') = q (a b') := by
    intro b'
    have he : (RingHom.quotientKerEquivOfSurjective hφ).symm (φ b') = Ideal.Quotient.mk _ b' := by
      apply (RingHom.quotientKerEquivOfSurjective hφ).injective
      rw [RingEquiv.apply_symm_apply]; rfl
    show lft ((RingHom.quotientKerEquivOfSurjective hφ).symm (φ b')) = _
    rw [he]
    exact Ideal.Quotient.lift_mk _ _ _

  let d : A₀ →+* A' ⧸ J := CommRingCat.Hom.hom (H.desc (CommRingCat.ofHom r) (CommRingCat.ofHom q) (by
    ext b'; simp only [CommRingCat.hom_ofHom, RingHom.comp_apply]; exact hr b'))
  have hdg : ∀ m, d (g m) = q m := by
    intro m
    have := H.inr_desc (CommRingCat.ofHom r) (CommRingCat.ofHom q) (by
      ext b'; simp only [CommRingCat.hom_ofHom, RingHom.comp_apply]; exact hr b')
    have h2 := congrArg (fun k => (CommRingCat.Hom.hom k) m) this
    simp only [CommRingCat.hom_comp, CommRingCat.hom_ofHom] at h2
    exact h2
  have hJg : ∀ x ∈ J, g x = 0 := by
    intro x hx
    induction hx using Submodule.span_induction with
    | mem x hx =>
      obtain ⟨j, hj, rfl⟩ := hx
      rw [hw, RingHom.mem_ker.1 hj, map_zero]
    | zero => exact map_zero g
    | add x y _ _ hx hy => rw [map_add, hx, hy, add_zero]
    | smul c x _ hx => rw [smul_eq_mul, map_mul, hx, mul_zero]
  let u : A' ⧸ J →+* A₀ := Ideal.Quotient.lift J g hJg
  have hud : ∀ y, d (u y) = y := by
    intro y
    obtain ⟨m, rfl⟩ := Ideal.Quotient.mk_surjective y
    rw [Ideal.Quotient.lift_mk]; exact hdg m
  constructor
  ·
    have hdu : ∀ z, u (d z) = z := by
      intro z
      have key : (CommRingCat.ofHom (u.comp d)) = 𝟙 (CommRingCat.of A₀) := by
        apply H.hom_ext
        · ext b
          obtain ⟨b', rfl⟩ := hφ b
          simp only [CommRingCat.hom_comp, CommRingCat.hom_ofHom, RingHom.comp_apply, CommRingCat.hom_id, RingHom.id_apply]
          rw [← hw, hdg, Ideal.Quotient.lift_mk]
        · ext m
          simp only [CommRingCat.hom_comp, CommRingCat.hom_ofHom, RingHom.comp_apply, CommRingCat.hom_id, RingHom.id_apply]
          rw [hdg, Ideal.Quotient.lift_mk]
      have h2 := congrArg (fun k => (CommRingCat.Hom.hom k) z) key
      simp only [CommRingCat.hom_ofHom, RingHom.comp_apply, CommRingCat.hom_id, RingHom.id_apply] at h2
      exact h2
    intro z
    obtain ⟨m, hm⟩ := Ideal.Quotient.mk_surjective (d z)
    refine ⟨m, ?_⟩
    rw [← hdu z, ← hm, Ideal.Quotient.lift_mk]
  · ext x
    rw [RingHom.mem_ker]
    constructor
    · intro hx
      have := hdg x
      rw [hx, map_zero] at this
      exact Ideal.Quotient.eq_zero_iff_mem.1 this.symm
    · exact hJg x

end B26F

theorem solution
    {B B' B'' : Type} [CommRing B] [CommRing B'] [CommRing B'']
    (φ' : B' →+* B) (φ'' : B'' →+* B)
    (hφ's : Function.Surjective φ') (hφ''s : Function.Surjective φ'')
    (hφ'n : IsNilpotent (RingHom.ker φ')) (hφ''n : IsNilpotent (RingHom.ker φ''))
    {A' A'' A₀ : Type} [CommRing A'] [CommRing A''] [CommRing A₀]
    (a' : B' →+* A') (a'' : B'' →+* A'') (a₀ : B →+* A₀) (g' : A' →+* A₀) (g'' : A'' →+* A₀)
    (H' : IsPushout (CommRingCat.ofHom φ') (CommRingCat.ofHom a') (CommRingCat.ofHom a₀) (CommRingCat.ofHom g'))
    (H'' : IsPushout (CommRingCat.ofHom φ'') (CommRingCat.ofHom a'') (CommRingCat.ofHom a₀) (CommRingCat.ofHom g''))
    (hfl' : a'.Flat) (hfl'' : a''.Flat)
    (a : pullbackRing φ' φ'' →+* pullbackRing g' g'')
    (ha' : (pullbackFst g' g'').comp a = a'.comp (pullbackFst φ' φ''))
    (ha'' : (pullbackSnd g' g'').comp a = a''.comp (pullbackSnd φ' φ'')) :
    a.Flat := by
  obtain ⟨hg's, hg'k⟩ := B26F.surjective_and_ker_of_isPushout_of_surjective φ' a' a₀ g' H' hφ's
  obtain ⟨hg''s, hg''k⟩ := B26F.surjective_and_ker_of_isPushout_of_surjective φ'' a'' a₀ g'' H'' hφ''s
  have hw' : ∀ b', g' (a' b') = a₀ (φ' b') := fun b' => by
    have h2 := congrArg (fun k => (CommRingCat.Hom.hom k) b') H'.w
    simp only [CommRingCat.hom_ofHom, RingHom.comp_apply] at h2
    exact h2.symm
  have hw'' : ∀ b'', g'' (a'' b'') = a₀ (φ'' b'') := fun b'' => by
    have h2 := congrArg (fun k => (CommRingCat.Hom.hom k) b'') H''.w
    simp only [CommRingCat.hom_ofHom, RingHom.comp_apply] at h2
    exact h2.symm

  letI i1 : Algebra (pullbackRing φ' φ'') B' := (pullbackFst φ' φ'').toAlgebra
  letI i2 : Algebra (pullbackRing φ' φ'') B'' := (pullbackSnd φ' φ'').toAlgebra
  letI i3 : Algebra B' B := φ'.toAlgebra
  letI i4 : Algebra B'' B := φ''.toAlgebra
  letI i5 : Algebra B' A' := a'.toAlgebra
  letI i6 : Algebra B'' A'' := a''.toAlgebra
  letI i7 : Algebra (pullbackRing φ' φ'') A' := (a'.comp (pullbackFst φ' φ'')).toAlgebra
  letI i8 : Algebra (pullbackRing φ' φ'') A'' := (a''.comp (pullbackSnd φ' φ'')).toAlgebra
  haveI : IsScalarTower (pullbackRing φ' φ'') B' A' := IsScalarTower.of_algebraMap_eq fun _ => rfl
  haveI : IsScalarTower (pullbackRing φ' φ'') B'' A'' := IsScalarTower.of_algebraMap_eq fun _ => rfl
  letI i9 : Algebra B A₀ := a₀.toAlgebra
  letI i10 : Algebra B' A₀ := (a₀.comp φ').toAlgebra
  letI i11 : Algebra B'' A₀ := (a₀.comp φ'').toAlgebra
  haveI : IsScalarTower B' B A₀ := IsScalarTower.of_algebraMap_eq fun _ => rfl
  haveI : IsScalarTower B'' B A₀ := IsScalarTower.of_algebraMap_eq fun _ => rfl
  letI i12 : Algebra (pullbackRing φ' φ'') (pullbackRing g' g'') := a.toAlgebra
  haveI hF' : Module.Flat B' A' := hfl'
  haveI hF'' : Module.Flat B'' A'' := hfl''

  let G' : A' →ₗ[B'] A₀ :=
    { toFun := g', map_add' := fun x y => map_add g' x y
      map_smul' := fun c x => by
        show g' (a' c * x) = (a₀ (φ' c)) * g' x
        rw [map_mul, hw'] }
  let G'' : A'' →ₗ[B''] A₀ :=
    { toFun := g'', map_add' := fun x y => map_add g'' x y
      map_smul' := fun c x => by
        show g'' (a'' c * x) = (a₀ (φ'' c)) * g'' x
        rw [map_mul, hw''] }
  have ha1 : ∀ x, (a x).1.1 = a' x.1.1 := fun x => by
    have := congrArg (fun f => f x) ha'; exact this
  have ha2 : ∀ x, (a x).1.2 = a'' x.1.2 := fun x => by
    have := congrArg (fun f => f x) ha''; exact this
  let K' : ↥(pullbackRing g' g'') →ₗ[pullbackRing φ' φ''] A' :=
    { toFun := fun n => n.1.1, map_add' := fun x y => rfl
      map_smul' := fun c n => by
        show (a c * n).1.1 = a' c.1.1 * n.1.1
        rw [← ha1]; rfl }
  let K'' : ↥(pullbackRing g' g'') →ₗ[pullbackRing φ' φ''] A'' :=
    { toFun := fun n => n.1.2, map_add' := fun x y => rfl
      map_smul' := fun c n => by
        show (a c * n).1.2 = a'' c.1.2 * n.1.2
        rw [← ha2]; rfl }
  have hker' : LinearMap.ker G' = (RingHom.ker (algebraMap B' B)) • (⊤ : Submodule B' A') := by
    rw [Ideal.smul_top_eq_map]
    ext x
    show g' x = 0 ↔ x ∈ Ideal.map (algebraMap B' A') (RingHom.ker φ')
    rw [← RingHom.mem_ker, hg'k]; rfl
  have hker'' : LinearMap.ker G'' = (RingHom.ker (algebraMap B'' B)) • (⊤ : Submodule B'' A'') := by
    rw [Ideal.smul_top_eq_map]
    ext x
    show g'' x = 0 ↔ x ∈ Ideal.map (algebraMap B'' A'') (RingHom.ker φ'')
    rw [← RingHom.mem_ker, hg''k]; rfl
  exact B26F.flat_patch
    (hsq := fun x => x.2) (hinj := fun x h1 h2 => Subtype.ext (Prod.ext h1 h2))
    (hlift := fun b' b'' h => ⟨⟨(b', b''), h⟩, rfl, rfl⟩) hφ's hφ''s hφ'n hφ''n
    G' G'' hg's hg''s hker' hker'' K' K'' (fun n => n.2) (fun n h1 h2 => Subtype.ext (Prod.ext h1 h2))
    (fun m' m'' h => ⟨⟨(m', m''), h⟩, rfl, rfl⟩)
