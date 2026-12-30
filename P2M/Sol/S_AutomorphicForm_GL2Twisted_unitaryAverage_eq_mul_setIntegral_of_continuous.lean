module
import Mathlib.Algebra.AddConstMap.Equiv
import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.Category.MonCat.Colimits
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Archimedean.Class
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Positive.Field
import Mathlib.Algebra.PresentedMonoid.Basic
import Mathlib.Algebra.QuadraticAlgebra.Basic
import Mathlib.Algebra.Quandle
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Symmetrized
import Mathlib.Algebra.Tropical.Basic
import Mathlib.AlgebraicGeometry.EllipticCurve.VariableChange
import Mathlib.AlgebraicGeometry.ProjectiveSpectrum.Topology
import Mathlib.AlgebraicGeometry.Sites.SmallAffineZariski
import Mathlib.AlgebraicTopology.SimplicialSet.NonDegenerateSimplices
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.CStarAlgebra.Multiplier
import Mathlib.Analysis.Complex.UnitDisc.Basic
import Mathlib.Analysis.Complex.UpperHalfPlane.Measure
import Mathlib.Analysis.Distribution.SchwartzSpace.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.ExteriorPower
public import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.InnerProductSpace.TensorProduct
import Mathlib.Analysis.LocallyConvex.WeakOperatorTopology
import Mathlib.Analysis.Normed.Affine.ContinuousAffineMap
import Mathlib.Analysis.Normed.Algebra.TrivSqZeroExt
import Mathlib.Analysis.Normed.Lp.lpSpace
import Mathlib.Analysis.Normed.Module.PiTensorProduct.ProjectiveSeminorm
import Mathlib.Analysis.Quaternion
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Countable
import Mathlib.CategoryTheory.Galois.Topology
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Monoidal.Skeleton
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.CategoryTheory.Sites.NonabelianCohomology.H1
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Computability.Primrec.Basic
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.PSigma.Order
import Mathlib.Data.Sigma.Order
import Mathlib.Dynamics.Circle.RotationNumber.TranslationNumber
import Mathlib.FieldTheory.AbsoluteGaloisGroup
import Mathlib.FieldTheory.PerfectClosure
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Manifold.Algebra.SmoothFunctions
import Mathlib.Geometry.Manifold.Bordism
import Mathlib.Geometry.Manifold.Immersion
import Mathlib.Geometry.Manifold.Instances.Real
import Mathlib.Geometry.Manifold.Submersion
import Mathlib.GroupTheory.IsPerfect
import Mathlib.GroupTheory.MonoidLocalization.GrothendieckGroup
import Mathlib.GroupTheory.PushoutI
import Mathlib.GroupTheory.RegularWreathProduct
import Mathlib.GroupTheory.SemidirectProduct
import Mathlib.InformationTheory.Hamming
import Mathlib.LinearAlgebra.Matrix.WithConv
import Mathlib.LinearAlgebra.RootSystem.Hom
import Mathlib.LinearAlgebra.SpecialLinearGroup
import Mathlib.LinearAlgebra.SymplecticGroup
import Mathlib.LinearAlgebra.TensorProduct.Graded.Internal
import Mathlib.MeasureTheory.Category.MeasCat
import Mathlib.MeasureTheory.Constructions.UnitInterval
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.ModelTheory.Topology.Types
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LocalField.Basic
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.NumberField.AdeleRing
import Mathlib.NumberTheory.NumberField.CMField
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.NumberTheory.Zsqrtd.Basic
import Mathlib.Order.Booleanisation
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.CountableDenseLinearOrder
import Mathlib.Order.Grade
import Mathlib.Order.Interval.Lex
import Mathlib.Order.Quotient
import Mathlib.Order.Shrink
import Mathlib.Order.Types.Arithmetic
import Mathlib.Probability.Kernel.IonescuTulcea.Traj
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.GradedAlgebra.AlgHom
import Mathlib.RingTheory.HopfAlgebra.Convolution
import Mathlib.RingTheory.HopfAlgebra.GroupLike
import Mathlib.RingTheory.IdealFilter.Topology
import Mathlib.RingTheory.LaurentSeries
import Mathlib.RingTheory.PiTensorProduct
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.Spectrum.Maximal.Topology
import Mathlib.RingTheory.WittVector.IsPoly
import Mathlib.SetTheory.Ordinal.Notation
import Mathlib.SetTheory.Ordinal.Topology
import Mathlib.SetTheory.ZFC.PSet
import Mathlib.Tactic.ENatToNat
import Mathlib.Tactic.Linarith.NNRealPreprocessor
import Mathlib.Tactic.Monotonicity.Lemmas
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
import Mathlib.Topology.Algebra.Constructions.DomMulAct
import Mathlib.Topology.Algebra.Group.Matrix
import Mathlib.Topology.Algebra.Localization
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Nonarchimedean.TotallyDisconnected
import Mathlib.Topology.Algebra.PontryaginDual
import Mathlib.Topology.Category.Compactum
import Mathlib.Topology.Category.FinTopCat
import Mathlib.Topology.Category.TopCat.Monoidal
import Mathlib.Topology.Compactification.OnePoint.Basic
import Mathlib.Topology.Convenient.Category
import Mathlib.Topology.Convenient.HomSpace
import Mathlib.Topology.DiscreteQuotient
import Mathlib.Topology.ExtremallyDisconnected
import Mathlib.Topology.Filter
import Mathlib.Topology.Instances.ENat
import Mathlib.Topology.Instances.ZMod
import Mathlib.Topology.List
import Mathlib.Topology.LocallyConstant.Algebra
import Mathlib.Topology.MetricSpace.Snowflaking
import Mathlib.Topology.MetricSpace.Ultra.TotallySeparated
import Mathlib.Topology.Order.Category.FrameAdjunction
import Mathlib.Topology.Order.Completion
import Mathlib.Topology.Order.Hom.Basic
import Mathlib.Topology.Order.LawsonTopology
import Mathlib.Topology.Order.Priestley
import Mathlib.Topology.Separation.AlexandrovDiscrete
import Mathlib.Topology.Separation.Lemmas
import Mathlib.Topology.Sheaves.EtaleSpace
import Mathlib.Topology.Specialization
import Mathlib.Topology.VectorBundle.ContinuousAlternatingMap
import Mathlib.Topology.VectorBundle.Hom
import Mathlib.Topology.WithTopology
import Std.Time.DateTime.Timestamp
import Batteries.Control.Nondet.Basic
import Lean.Meta.Tactic.Rewrite
import Mathlib.Algebra.AddConstMap.Basic
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Group.PNatPowAssoc
import Mathlib.Algebra.Jordan.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.QuadraticAlgebra.Defs
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Star.LinearMap
import Mathlib.AlgebraicGeometry.EllipticCurve.Weierstrass
import Mathlib.AlgebraicGeometry.RelativeGluing
import Mathlib.AlgebraicTopology.SimplicialSet.Degenerate
import Mathlib.AlgebraicTopology.SimplicialSet.Simplices
import Mathlib.AlgebraicTopology.SimplicialSet.SubcomplexOp
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Complex.UpperHalfPlane.Manifold
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.Distribution.TemperateGrowth
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Group.ZeroAtInfty
import Mathlib.Analysis.Normed.Module.Ball.Action
import Mathlib.Analysis.Normed.Module.Shrink
import Mathlib.Analysis.SpecialFunctions.Complex.Circle
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.Category.Bipointed
import Mathlib.CategoryTheory.Galois.Prorepresentability
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Monad.Types
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Preadditive.SingleObj
import Mathlib.CategoryTheory.Sites.DenseSubsite.InducedTopology
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Combinatorics.SimpleGraph.Walk.Counting
import Mathlib.Computability.TuringMachine.StackTuringMachine
import Mathlib.Data.Finite.Perm
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Matrix.DMatrix
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Data.Ordering.Lemmas
import Mathlib.Data.Setoid.Partition
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.Geometry.Manifold.Algebra.SMul
import Mathlib.Geometry.Manifold.IsManifold.InteriorBoundary
import Mathlib.Geometry.Manifold.LocalSourceTargetProperty
import Mathlib.GroupTheory.Coprod.Basic
import Mathlib.GroupTheory.CoprodI
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.ExteriorPower.Basis
import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.FinTwo
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.LinearAlgebra.RootSystem.Basic
import Mathlib.LinearAlgebra.TensorProduct.Graded.External
import Mathlib.MeasureTheory.Constructions.ProjectiveFamilyContent
import Mathlib.MeasureTheory.Function.FactorsThrough
import Mathlib.MeasureTheory.Measure.FiniteMeasure
import Mathlib.MeasureTheory.OuterMeasure.OfAddContent
import Mathlib.ModelTheory.Types
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.Cyclotomic.Embeddings
import Mathlib.NumberTheory.NumberField.InfiniteAdeleRing
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.NumberField.Units.Regulator
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Completion
import Mathlib.Order.Filter.ListTraverse
import Mathlib.Order.Interval.Basic
import Mathlib.Order.SemiconjSup
import Mathlib.Order.Types.Defs
import Mathlib.Probability.Kernel.CondDistrib
import Mathlib.Probability.Kernel.IonescuTulcea.PartialTraj
import Mathlib.Probability.Kernel.SetIntegral
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RingTheory.Bialgebra.Convolution
import Mathlib.RingTheory.Bialgebra.GroupLike
import Mathlib.RingTheory.Binomial
import Mathlib.RingTheory.DedekindDomain.FiniteAdeleRing
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.GradedAlgebra.RingHom
import Mathlib.RingTheory.HahnSeries.PowerSeries
import Mathlib.RingTheory.HahnSeries.Summable
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.IdealFilter.Basic
import Mathlib.RingTheory.PowerSeries.Inverse
import Mathlib.RingTheory.PowerSeries.Trunc
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.Valuation.DiscreteValuativeRel
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.SetTheory.Ordinal.Principal
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.Polynomial.Core
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.Group.CompactOpen
import Mathlib.Topology.Algebra.Group.TopologicalAbelianization
import Mathlib.Topology.Algebra.Module.Compact
import Mathlib.Topology.Algebra.Module.TransferInstance
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Algebra.Valued.LocallyCompact
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Baire.LocallyCompactRegular
import Mathlib.Topology.Category.Locale
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Connected.Separation
import Mathlib.Topology.Convenient.ContinuousMapGeneratedBy
import Mathlib.Topology.EMetricSpace.Paracompact
import Mathlib.Topology.Instances.TrivSqZeroExt
import Mathlib.Topology.Order.IsNormal
import Mathlib.Topology.Order.ScottTopology
import Mathlib.Topology.Order.SuccPred
import Mathlib.Topology.Separation.CompletelyRegular
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Std.Time.DateTime.WallTime
public import Definitions.Def_AutomorphicForm_GL2TwistedOrbitalTransforms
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
namespace P2MW.S_AutomorphicForm_GL2Twisted_unitaryAverage_eq_mul_setIntegral_of_continuous

set_option autoImplicit false
set_option linter.unusedSectionVars false
set_option linter.unusedVariables false
set_option linter.unusedSimpArgs false
open MeasureTheory TopologicalSpace Topology
open AutomorphicForm.GL2Twisted

noncomputable section

namespace P2mUAvg

theorem continuousOn_matrixInv :
    ContinuousOn (fun A : Matrix (Fin 2) (Fin 2) ℂ => A⁻¹) {A | IsUnit A} := by
  have h : (fun A : Matrix (Fin 2) (Fin 2) ℂ => A⁻¹) = fun A => (A.det)⁻¹ • A.adjugate := by
    funext A
    rw [Matrix.inv_def, Ring.inverse_eq_inv']
  rw [h]
  refine ContinuousOn.fun_smul ?_ (Continuous.matrix_adjugate continuous_id).continuousOn
  exact (Continuous.matrix_det continuous_id).continuousOn.inv₀ fun A hA =>
    ((Matrix.isUnit_iff_isUnit_det A).mp hA).ne_zero

theorem isEmbedding_glVal : IsEmbedding (Units.val : GL (Fin 2) ℂ → Matrix (Fin 2) (Fin 2) ℂ) :=
  Units.isEmbedding_val_mk' continuousOn_matrixInv fun u => (Matrix.coe_units_inv u).symm

theorem coe_unitaryElt (ψ η ξ₁ ξ₂ : ℝ) :
    ((unitaryElt ψ η ξ₁ ξ₂ : GL (Fin 2) ℂ) : Matrix (Fin 2) (Fin 2) ℂ) =
      !![Complex.exp (ψ * Complex.I) * (Real.cos η * Complex.exp (ξ₁ * Complex.I)),
          Complex.exp (ψ * Complex.I) * (Real.sin η * Complex.exp (ξ₂ * Complex.I));
        Complex.exp (ψ * Complex.I) * (-(Real.sin η * Complex.exp (-(ξ₂ * Complex.I)))),
          Complex.exp (ψ * Complex.I) * (Real.cos η * Complex.exp (-(ξ₁ * Complex.I)))] :=
  rfl

def kk (r : (ℝ × ℝ) × (ℝ × ℝ)) : GL (Fin 2) ℂ := unitaryElt r.1.1 r.1.2 r.2.1 r.2.2

theorem continuous_kk : Continuous kk := by
  rw [isEmbedding_glVal.continuous_iff]
  have h : (Units.val ∘ kk) = fun r : (ℝ × ℝ) × (ℝ × ℝ) =>
        !![Complex.exp (r.1.1 * Complex.I) * (Real.cos r.1.2 * Complex.exp (r.2.1 * Complex.I)),
            Complex.exp (r.1.1 * Complex.I) * (Real.sin r.1.2 * Complex.exp (r.2.2 * Complex.I));
          Complex.exp (r.1.1 * Complex.I) * (-(Real.sin r.1.2 * Complex.exp (-(r.2.2 * Complex.I)))),
            Complex.exp (r.1.1 * Complex.I) * (Real.cos r.1.2 * Complex.exp (-(r.2.1 * Complex.I)))] := by
    funext r
    exact coe_unitaryElt _ _ _ _
  rw [h]
  refine continuous_matrix fun i j => ?_
  fin_cases i <;> fin_cases j <;> simp <;> fun_prop

theorem unitaryElt_add_pi (ψ η ξ₁ ξ₂ : ℝ) :
    unitaryElt (ψ + Real.pi) η ξ₁ ξ₂ = unitaryElt ψ η (ξ₁ + Real.pi) (ξ₂ + Real.pi) := by
  have hpi : Complex.exp (Real.pi * Complex.I) = -1 := by
    rw [Complex.exp_mul_I]; simp
  have hnpi : Complex.exp (-(Real.pi * Complex.I)) = -1 := by
    rw [show -(↑Real.pi * Complex.I) = (-Real.pi : ℝ) * Complex.I by push_cast; ring, Complex.exp_mul_I]
    simp [Complex.sin_neg]
  have e1 : Complex.exp (((ψ + Real.pi : ℝ) : ℂ) * Complex.I) = -Complex.exp (ψ * Complex.I) := by
    rw [Complex.ofReal_add, add_mul, Complex.exp_add, hpi, mul_neg_one]
  have e2 : ∀ ξ : ℝ, Complex.exp (((ξ + Real.pi : ℝ) : ℂ) * Complex.I) = -Complex.exp (ξ * Complex.I) := by
    intro ξ; rw [Complex.ofReal_add, add_mul, Complex.exp_add, hpi, mul_neg_one]
  have e3 : ∀ ξ : ℝ, Complex.exp (-(((ξ + Real.pi : ℝ) : ℂ) * Complex.I)) = -Complex.exp (-(ξ * Complex.I)) := by
    intro ξ; rw [Complex.ofReal_add, add_mul, neg_add, Complex.exp_add, hnpi, mul_neg_one]
  apply Matrix.GeneralLinearGroup.ext
  intro i j
  rw [coe_unitaryElt, coe_unitaryElt, e1, e2, e2, e3, e3]
  fin_cases i <;> fin_cases j <;> simp

theorem exp_add_two_pi_mul_I (ξ : ℝ) :
    Complex.exp (((ξ + 2 * Real.pi : ℝ) : ℂ) * Complex.I) = Complex.exp (ξ * Complex.I) := by
  rw [Complex.ofReal_add, add_mul, Complex.exp_add]
  have : Complex.exp (((2 * Real.pi : ℝ) : ℂ) * Complex.I) = 1 := by
    rw [show (((2 * Real.pi : ℝ) : ℂ) * Complex.I) = 2 * Real.pi * Complex.I by push_cast; ring]
    exact Complex.exp_two_pi_mul_I
  rw [this, mul_one]

theorem exp_neg_add_two_pi_mul_I (ξ : ℝ) :
    Complex.exp (-(((ξ + 2 * Real.pi : ℝ) : ℂ) * Complex.I)) = Complex.exp (-(ξ * Complex.I)) := by
  rw [Complex.ofReal_add, add_mul, neg_add, Complex.exp_add]
  have : Complex.exp (-(((2 * Real.pi : ℝ) : ℂ) * Complex.I)) = 1 := by
    rw [show (-(((2 * Real.pi : ℝ) : ℂ) * Complex.I)) = ((-1 : ℤ) : ℂ) * (2 * Real.pi * Complex.I) by
      push_cast; ring]
    exact Complex.exp_int_mul_two_pi_mul_I (-1)
  rw [this, mul_one]

theorem unitaryElt_periodic_ξ₁ (ψ η ξ₁ ξ₂ : ℝ) :
    unitaryElt ψ η (ξ₁ + 2 * Real.pi) ξ₂ = unitaryElt ψ η ξ₁ ξ₂ := by
  apply Matrix.GeneralLinearGroup.ext
  intro i j
  rw [coe_unitaryElt, coe_unitaryElt, exp_add_two_pi_mul_I, exp_neg_add_two_pi_mul_I]

theorem unitaryElt_periodic_ξ₂ (ψ η ξ₁ ξ₂ : ℝ) :
    unitaryElt ψ η ξ₁ (ξ₂ + 2 * Real.pi) = unitaryElt ψ η ξ₁ ξ₂ := by
  apply Matrix.GeneralLinearGroup.ext
  intro i j
  rw [coe_unitaryElt, coe_unitaryElt, exp_add_two_pi_mul_I, exp_neg_add_two_pi_mul_I]

def hh (F : GL (Fin 2) ℂ → ℂ) (r : (ℝ × ℝ) × (ℝ × ℝ)) : ℂ :=
  ((Real.sin r.1.2 : ℂ) * (Real.cos r.1.2 : ℂ)) * F (kk r)

theorem continuous_hh {F : GL (Fin 2) ℂ → ℂ} (hF : Continuous F) : Continuous (hh F) := by
  unfold hh
  refine Continuous.mul ?_ (hF.comp continuous_kk)
  exact (Complex.continuous_ofReal.comp (Real.continuous_sin.comp (continuous_snd.comp continuous_fst))).mul
    (Complex.continuous_ofReal.comp (Real.continuous_cos.comp (continuous_snd.comp continuous_fst)))

def BOX (L : ℝ) : Set ((ℝ × ℝ) × (ℝ × ℝ)) :=
  (Set.Ioo 0 L ×ˢ Set.Ioo 0 (Real.pi / 2)) ×ˢ (Set.Ioo 0 (2 * Real.pi) ×ˢ Set.Ioo 0 (2 * Real.pi))

theorem setIntegral_Ioo_eq_intervalIntegral {a b : ℝ} (hab : a ≤ b) (g : ℝ → ℂ) :
    ∫ x in Set.Ioo a b, g x = ∫ x in a..b, g x := by
  rw [intervalIntegral.integral_of_le hab, integral_Ioc_eq_integral_Ioo]

theorem integrableOn_Ioo_prod {g : ℝ × ℝ → ℂ} (hg : Continuous g) (a b c d : ℝ) :
    IntegrableOn g (Set.Ioo a b ×ˢ Set.Ioo c d) volume :=
  (hg.continuousOn.integrableOn_compact ((isCompact_Icc (a := a) (b := b)).prod (isCompact_Icc (a := c) (b := d)))).mono_set
    (Set.prod_mono Set.Ioo_subset_Icc_self Set.Ioo_subset_Icc_self)

theorem setIntegral_Ioo_prod {g : ℝ × ℝ → ℂ} (hg : Continuous g) {a b c d : ℝ} (hab : a ≤ b) (hcd : c ≤ d) :
    ∫ z in Set.Ioo a b ×ˢ Set.Ioo c d, g z = ∫ x in a..b, ∫ y in c..d, g (x, y) := by
  have hint : Integrable g ((volume.restrict (Set.Ioo a b)).prod (volume.restrict (Set.Ioo c d))) := by
    rw [Measure.prod_restrict, ← Measure.volume_eq_prod]
    exact integrableOn_Ioo_prod hg a b c d
  rw [Measure.volume_eq_prod, ← Measure.prod_restrict, integral_prod g hint,
    setIntegral_Ioo_eq_intervalIntegral hab]
  refine intervalIntegral.integral_congr fun x _ => ?_
  exact setIntegral_Ioo_eq_intervalIntegral hcd _

theorem setIntegral_BOX_eq (h : (ℝ × ℝ) × (ℝ × ℝ) → ℂ) (hc : Continuous h) (L : ℝ) (hL : 0 ≤ L) :
    ∫ r in BOX L, h r =
      ∫ ψ in (0 : ℝ)..L, ∫ η in (0 : ℝ)..(Real.pi / 2), ∫ ξ₁ in (0 : ℝ)..(2 * Real.pi), ∫ ξ₂ in (0 : ℝ)..(2 * Real.pi),
        h ((ψ, η), (ξ₁, ξ₂)) := by
  have hπ2 : (0 : ℝ) ≤ Real.pi / 2 := by positivity
  have h2π : (0 : ℝ) ≤ 2 * Real.pi := by positivity

  have hK : IsCompact ((Set.Icc 0 L ×ˢ Set.Icc 0 (Real.pi / 2)) ×ˢ (Set.Icc 0 (2 * Real.pi) ×ˢ Set.Icc 0 (2 * Real.pi)) :
      Set ((ℝ × ℝ) × (ℝ × ℝ))) :=
    (isCompact_Icc.prod isCompact_Icc).prod (isCompact_Icc.prod isCompact_Icc)
  have hint0 : IntegrableOn h (BOX L) volume :=
    (hc.continuousOn.integrableOn_compact hK).mono_set (Set.prod_mono
      (Set.prod_mono Set.Ioo_subset_Icc_self Set.Ioo_subset_Icc_self)
      (Set.prod_mono Set.Ioo_subset_Icc_self Set.Ioo_subset_Icc_self))
  have hint : Integrable h ((volume.restrict (Set.Ioo 0 L ×ˢ Set.Ioo 0 (Real.pi / 2))).prod
      (volume.restrict (Set.Ioo 0 (2 * Real.pi) ×ˢ Set.Ioo 0 (2 * Real.pi)))) := by
    rw [Measure.prod_restrict, ← Measure.volume_eq_prod]
    exact hint0

  have step1 : ∫ r in BOX L, h r =
      ∫ pe in Set.Ioo 0 L ×ˢ Set.Ioo 0 (Real.pi / 2),
        ∫ xe in Set.Ioo 0 (2 * Real.pi) ×ˢ Set.Ioo 0 (2 * Real.pi), h (pe, xe) := by
    unfold BOX
    rw [Measure.volume_eq_prod, ← Measure.prod_restrict, integral_prod h hint]

  have step2 : ∀ pe : ℝ × ℝ, ∫ xe in Set.Ioo 0 (2 * Real.pi) ×ˢ Set.Ioo 0 (2 * Real.pi), h (pe, xe) =
      ∫ ξ₁ in (0 : ℝ)..(2 * Real.pi), ∫ ξ₂ in (0 : ℝ)..(2 * Real.pi), h (pe, (ξ₁, ξ₂)) := fun pe =>
    setIntegral_Ioo_prod (hc.comp (Continuous.prodMk continuous_const continuous_id)) h2π h2π

  have hKc : Continuous fun pe : ℝ × ℝ =>
      ∫ ξ₁ in (0 : ℝ)..(2 * Real.pi), ∫ ξ₂ in (0 : ℝ)..(2 * Real.pi), h (pe, (ξ₁, ξ₂)) := by
    have h3 : Continuous fun q : (ℝ × ℝ) × ℝ => ∫ ξ₂ in (0 : ℝ)..(2 * Real.pi), h (q.1, (q.2, ξ₂)) := by
      refine intervalIntegral.continuous_parametric_intervalIntegral_of_continuous' ?_ _ _
      exact hc.comp (by fun_prop)
    refine intervalIntegral.continuous_parametric_intervalIntegral_of_continuous' ?_ _ _
    exact h3.comp (by fun_prop)
  rw [step1]
  simp_rw [step2]
  exact setIntegral_Ioo_prod hKc hL hπ2

def n₁ (F : GL (Fin 2) ℂ → ℂ) (ψ : ℝ) : ℂ :=
  ∫ η in (0 : ℝ)..(Real.pi / 2), ∫ ξ₁ in (0 : ℝ)..(2 * Real.pi), ∫ ξ₂ in (0 : ℝ)..(2 * Real.pi),
    hh F ((ψ, η), (ξ₁, ξ₂))

theorem continuous_n₁ {F : GL (Fin 2) ℂ → ℂ} (hF : Continuous F) : Continuous (n₁ F) := by
  have hc := continuous_hh hF
  have h3 : Continuous fun q : (ℝ × ℝ) × ℝ => ∫ ξ₂ in (0 : ℝ)..(2 * Real.pi), hh F (q.1, (q.2, ξ₂)) := by
    refine intervalIntegral.continuous_parametric_intervalIntegral_of_continuous' ?_ _ _
    exact hc.comp (by fun_prop)
  have h2 : Continuous fun pe : ℝ × ℝ =>
      ∫ ξ₁ in (0 : ℝ)..(2 * Real.pi), ∫ ξ₂ in (0 : ℝ)..(2 * Real.pi), hh F (pe, (ξ₁, ξ₂)) := by
    refine intervalIntegral.continuous_parametric_intervalIntegral_of_continuous' ?_ _ _
    exact h3.comp (by fun_prop)
  unfold n₁
  refine intervalIntegral.continuous_parametric_intervalIntegral_of_continuous' ?_ _ _
  exact h2.comp (by fun_prop)

theorem n₁_add_pi {F : GL (Fin 2) ℂ → ℂ} (ψ : ℝ) : n₁ F (ψ + Real.pi) = n₁ F ψ := by
  unfold n₁
  refine intervalIntegral.integral_congr fun η _ => ?_

  have hξ₁ : ∀ ξ₂ : ℝ, (∫ ξ₁ in (0 : ℝ)..(2 * Real.pi), hh F ((ψ + Real.pi, η), (ξ₁, ξ₂))) =
      ∫ ξ₁ in (0 : ℝ)..(2 * Real.pi), hh F ((ψ, η), (ξ₁, ξ₂ + Real.pi)) := by
    intro ξ₂
    have hper : Function.Periodic (fun ξ₁ => hh F ((ψ, η), (ξ₁, ξ₂ + Real.pi))) (2 * Real.pi) := fun ξ₁ => by
      simp only [hh, kk, unitaryElt_periodic_ξ₁]
    have h1 : (fun ξ₁ => hh F ((ψ + Real.pi, η), (ξ₁, ξ₂))) = fun ξ₁ => hh F ((ψ, η), (ξ₁ + Real.pi, ξ₂ + Real.pi)) := by
      funext ξ₁; simp only [hh, kk, unitaryElt_add_pi]
    rw [h1, intervalIntegral.integral_comp_add_right (fun ξ₁ => hh F ((ψ, η), (ξ₁, ξ₂ + Real.pi))) Real.pi,
      zero_add]
    have := hper.intervalIntegral_add_eq Real.pi 0
    rw [zero_add, show Real.pi + 2 * Real.pi = 2 * Real.pi + Real.pi by ring] at this
    exact this

  have hswap : (∫ ξ₁ in (0 : ℝ)..(2 * Real.pi), ∫ ξ₂ in (0 : ℝ)..(2 * Real.pi), hh F ((ψ + Real.pi, η), (ξ₁, ξ₂))) =
      ∫ ξ₁ in (0 : ℝ)..(2 * Real.pi), ∫ ξ₂ in (0 : ℝ)..(2 * Real.pi), hh F ((ψ, η), (ξ₁ + Real.pi, ξ₂ + Real.pi)) := by
    refine intervalIntegral.integral_congr fun ξ₁ _ => ?_
    refine intervalIntegral.integral_congr fun ξ₂ _ => ?_
    simp only [hh, kk, unitaryElt_add_pi]
  rw [hswap]
  have hξ₂ : ∀ ξ₁ : ℝ, (∫ ξ₂ in (0 : ℝ)..(2 * Real.pi), hh F ((ψ, η), (ξ₁ + Real.pi, ξ₂ + Real.pi))) =
      ∫ ξ₂ in (0 : ℝ)..(2 * Real.pi), hh F ((ψ, η), (ξ₁ + Real.pi, ξ₂)) := by
    intro ξ₁
    have hper : Function.Periodic (fun ξ₂ => hh F ((ψ, η), (ξ₁ + Real.pi, ξ₂))) (2 * Real.pi) := fun ξ₂ => by
      simp only [hh, kk, unitaryElt_periodic_ξ₂]
    rw [intervalIntegral.integral_comp_add_right (fun ξ₂ => hh F ((ψ, η), (ξ₁ + Real.pi, ξ₂))) Real.pi, zero_add]
    have := hper.intervalIntegral_add_eq Real.pi 0
    rw [zero_add, show Real.pi + 2 * Real.pi = 2 * Real.pi + Real.pi by ring] at this
    exact this
  simp_rw [hξ₂]

  have hper1 : Function.Periodic (fun ξ₁ => ∫ ξ₂ in (0 : ℝ)..(2 * Real.pi), hh F ((ψ, η), (ξ₁, ξ₂))) (2 * Real.pi) :=
    fun ξ₁ => by simp only [hh, kk, unitaryElt_periodic_ξ₁]
  rw [intervalIntegral.integral_comp_add_right (fun ξ₁ => ∫ ξ₂ in (0 : ℝ)..(2 * Real.pi), hh F ((ψ, η), (ξ₁, ξ₂)))
    Real.pi, zero_add]
  have := hper1.intervalIntegral_add_eq Real.pi 0
  rw [zero_add, show Real.pi + 2 * Real.pi = 2 * Real.pi + Real.pi by ring] at this
  exact this

theorem integral_zero_two_pi_eq_two_mul (G : ℝ → ℂ) (hG : ∀ θ, G (θ + Real.pi) = G θ)
    (hint : IntegrableOn G (Set.Ioc (0 : ℝ) (2 * Real.pi))) :
    ∫ θ in (0 : ℝ)..(2 * Real.pi), G θ = 2 * ∫ θ in (0 : ℝ)..Real.pi, G θ := by
  have h2π : (0 : ℝ) ≤ 2 * Real.pi := by positivity
  have hπ : (0 : ℝ) ≤ Real.pi := Real.pi_pos.le
  have hπ2 : Real.pi ≤ 2 * Real.pi := by linarith [Real.pi_pos]
  have h1 : IntervalIntegrable G volume 0 (2 * Real.pi) :=
    (intervalIntegrable_iff_integrableOn_Ioc_of_le h2π).2 hint
  have hA : IntervalIntegrable G volume 0 Real.pi :=
    h1.mono_set (by rw [Set.uIcc_of_le hπ, Set.uIcc_of_le h2π]; exact Set.Icc_subset_Icc le_rfl hπ2)
  have hB : IntervalIntegrable G volume Real.pi (2 * Real.pi) :=
    h1.mono_set (by rw [Set.uIcc_of_le hπ2, Set.uIcc_of_le h2π]; exact Set.Icc_subset_Icc hπ le_rfl)
  have hshift : ∫ θ in Real.pi..(2 * Real.pi), G θ = ∫ θ in (0 : ℝ)..Real.pi, G θ := by
    have h := intervalIntegral.integral_comp_add_right (a := 0) (b := Real.pi) G Real.pi
    simp only [hG, zero_add] at h
    rw [h, two_mul]
  rw [← intervalIntegral.integral_add_adjacent_intervals hA hB, hshift, two_mul]

theorem main (F : GL (Fin 2) ℂ → ℂ) (hF : Continuous F) :
    unitaryAverage F = (1 / (2 * Real.pi ^ 3) : ℂ) *
      ∫ r in (Set.Ioo 0 Real.pi ×ˢ Set.Ioo 0 (Real.pi / 2)) ×ˢ (Set.Ioo 0 (2 * Real.pi) ×ˢ Set.Ioo 0 (2 * Real.pi)),
        (Real.sin r.1.2 * Real.cos r.1.2 : ℂ) * F (unitaryElt r.1.1 r.1.2 r.2.1 r.2.2) := by
  have hbox : (∫ r in (Set.Ioo 0 Real.pi ×ˢ Set.Ioo 0 (Real.pi / 2)) ×ˢ (Set.Ioo 0 (2 * Real.pi) ×ˢ Set.Ioo 0 (2 * Real.pi)),
        (Real.sin r.1.2 * Real.cos r.1.2 : ℂ) * F (unitaryElt r.1.1 r.1.2 r.2.1 r.2.2)) =
      ∫ ψ in (0 : ℝ)..Real.pi, n₁ F ψ := setIntegral_BOX_eq (hh F) (continuous_hh hF) Real.pi Real.pi_pos.le
  have hbig : unitaryAverage F = (1 / (4 * Real.pi ^ 3) : ℂ) * ∫ ψ in (0 : ℝ)..(2 * Real.pi), n₁ F ψ := rfl
  have hdouble : ∫ ψ in (0 : ℝ)..(2 * Real.pi), n₁ F ψ = 2 * ∫ ψ in (0 : ℝ)..Real.pi, n₁ F ψ :=
    integral_zero_two_pi_eq_two_mul (n₁ F) n₁_add_pi
      (((continuous_n₁ hF).continuousOn.integrableOn_compact isCompact_Icc).mono_set Set.Ioc_subset_Icc_self)
  rw [hbig, hdouble, hbox]
  have hπ : (Real.pi : ℂ) ≠ 0 := Complex.ofReal_ne_zero.2 Real.pi_ne_zero
  field_simp
  ring

end P2mUAvg

end

open AutomorphicForm.GL2Twisted in
theorem solution (F : GL (Fin 2) ℂ → ℂ) (hF : Continuous F) :
    unitaryAverage F = (1 / (2 * Real.pi ^ 3) : ℂ) *
      ∫ r in (Set.Ioo 0 Real.pi ×ˢ Set.Ioo 0 (Real.pi / 2)) ×ˢ (Set.Ioo 0 (2 * Real.pi) ×ˢ Set.Ioo 0 (2 * Real.pi)),
        (Real.sin r.1.2 * Real.cos r.1.2 : ℂ) * F (unitaryElt r.1.1 r.1.2 r.2.1 r.2.2) :=
  P2mUAvg.main F hF
