module
import Mathlib.Algebra.Category.AlgCat.Limits
import Mathlib.Algebra.Category.CommHopfAlgCat
import Mathlib.Algebra.Category.FGModuleCat.EssentiallySmall
import Mathlib.Algebra.Category.ModuleCat.FilteredColimits
import Mathlib.Algebra.Category.ModuleCat.Presheaf.ColimitFunctor
import Mathlib.Algebra.Category.ModuleCat.Presheaf.Monoidal
import Mathlib.Algebra.Colimit.Ring
import Mathlib.Algebra.Homology.DerivedCategory.Ext.Linear
import Mathlib.Algebra.Homology.ShortComplex.Linear
import Mathlib.Algebra.Lie.Free
import Mathlib.Algebra.Lie.Quotient
import Mathlib.Algebra.Lie.SemiDirect
import Mathlib.Algebra.Module.GradedModule
import Mathlib.Algebra.Module.Presentation.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.StandardPart
import Mathlib.Algebra.Order.UpperLower
import Mathlib.Algebra.QuadraticAlgebra.Defs
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Algebra.Ring.WithZero
import Mathlib.Algebra.RingQuot
import Mathlib.Algebra.SkewMonoidAlgebra.Basic
import Mathlib.Algebra.Star.Subsemiring
import Mathlib.Algebra.Symmetrized
import Mathlib.Algebra.Tropical.Basic
import Mathlib.AlgebraicGeometry.Modules.Tilde
import Mathlib.AlgebraicGeometry.ProjectiveSpectrum.StructureSheaf
import Mathlib.AlgebraicGeometry.ValuativeCriterion
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.CStarAlgebra.Multiplier
import Mathlib.Analysis.Convex.Body
import Mathlib.Analysis.Distribution.SchwartzSpace.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.LocallyConvex.WeakOperatorTopology
import Mathlib.Analysis.Normed.Lp.lpSpace
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.SmallObject.Construction
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Enumerative.IncidenceAlgebra
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Computability.Language
import Mathlib.Data.BitVec
import Mathlib.Data.Finsupp.Pointwise
import Mathlib.Data.Holor
import Mathlib.Data.Matrix.DMatrix
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Num.ZNum
import Mathlib.Data.PNat.Factors
import Mathlib.FieldTheory.PerfectClosure
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Manifold.Algebra.LeftInvariantDerivation
import Mathlib.Geometry.Manifold.Sheaf.Smooth
import Mathlib.Geometry.Manifold.VectorBundle.ContMDiffSection
import Mathlib.GroupTheory.DivisibleHull
import Mathlib.InformationTheory.Hamming
import Mathlib.LinearAlgebra.CliffordAlgebra.Equivs
import Mathlib.LinearAlgebra.ExteriorAlgebra.OfAlternating
import Mathlib.LinearAlgebra.FreeModule.ModN
import Mathlib.LinearAlgebra.FreeProduct.Basic
import Mathlib.LinearAlgebra.Matrix.WithConv
import Mathlib.LinearAlgebra.RootSystem.RootPairingCat
import Mathlib.LinearAlgebra.SymmetricAlgebra.Basic
import Mathlib.LinearAlgebra.TensorPower.Symmetric
import Mathlib.LinearAlgebra.TensorProduct.Graded.Internal
import Mathlib.MeasureTheory.Measure.FiniteMeasure
import Mathlib.MeasureTheory.VectorMeasure.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Dioph
import Mathlib.NumberTheory.HeckeRing.Defs
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.ModularForms.Basic
public import Mathlib.NumberTheory.NumberField.AdeleRing
import Mathlib.NumberTheory.Padics.Measure.Basic
import Mathlib.NumberTheory.Padics.PadicIntegers
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.NumberTheory.Zsqrtd.GaussianInt
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.Types.Arithmetic
import Mathlib.Probability.Kernel.Defs
import Mathlib.RepresentationTheory.Coinvariants
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Extension.Presentation.Core
import Mathlib.RingTheory.FormalGroup.Basic
import Mathlib.RingTheory.GradedAlgebra.TensorProduct
import Mathlib.RingTheory.HahnSeries.Summable
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.MvPolynomial
import Mathlib.RingTheory.MvPolynomial.IrreducibleQuadratic
import Mathlib.RingTheory.NormalClosure
import Mathlib.RingTheory.Perfectoid.BDeRham
import Mathlib.RingTheory.PiTensorProduct
import Mathlib.RingTheory.Polynomial.UniversalFactorizationRing
import Mathlib.RingTheory.PolynomialLaw.Basic
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.WittVector.Isocrystal
import Mathlib.SetTheory.Ordinal.Notation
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
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Category.TopCat.Monoidal
import Mathlib.Topology.ContinuousMap.CompactlySupported
import Mathlib.Topology.LocallyConstant.Algebra
import Mathlib.Topology.LocallyFinsupp
import Mathlib.Topology.UniformSpace.CompareReals
import Std.Time.DateTime.Timestamp
import Batteries.Control.Nondet.Basic
import Lean.Meta.Tactic.Rewrite
import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.FGModuleCat.Basic
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.Category.ModuleCat.Localization
import Mathlib.Algebra.Category.ModuleCat.Sheaf.Quasicoherent
import Mathlib.Algebra.DualNumber
import Mathlib.Algebra.FreeNonUnitalNonAssocAlgebra
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Homology.DerivedCategory.Ext.Basic
import Mathlib.Algebra.Homology.DerivedCategory.Linear
import Mathlib.Algebra.Jordan.Basic
import Mathlib.Algebra.Lie.Derivation.Basic
import Mathlib.Algebra.Lie.Extension
import Mathlib.Algebra.Lie.UniversalEnveloping
import Mathlib.Algebra.Module.LocalizedModule.Away
import Mathlib.Algebra.MvPolynomial.NoZeroDivisors
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Module.Archimedean
import Mathlib.Algebra.Order.Monoid.PNat
import Mathlib.Algebra.Order.Ring.Archimedean
import Mathlib.Algebra.Polynomial.Bivariate
import Mathlib.Algebra.QuaternionBasis
import Mathlib.Algebra.Ring.Subring.Order
import Mathlib.Algebra.Star.LinearMap
import Mathlib.Algebra.Star.NonUnitalSubsemiring
import Mathlib.AlgebraicGeometry.Modules.Sheaf
import Mathlib.AlgebraicGeometry.Morphisms.Immersion
import Mathlib.AlgebraicGeometry.Morphisms.Proper
import Mathlib.AlgebraicGeometry.ProjectiveSpectrum.Topology
import Mathlib.AlgebraicTopology.RelativeCellComplex.AttachCells
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.Module.Constructions
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.FDeriv.Star
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Complex.UpperHalfPlane.Manifold
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.Distribution.TemperateGrowth
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Group.ZeroAtInfty
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Filtered.FinallySmall
import Mathlib.CategoryTheory.Monoidal.Limits.Colimits
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Data.Num.Lemmas
import Mathlib.Data.Ordering.Lemmas
import Mathlib.Data.PFun
import Mathlib.Data.Vector3
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.Geometry.Manifold.DerivationBundle
import Mathlib.Geometry.Manifold.Sheaf.Basic
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.DoubleCoset
import Mathlib.LinearAlgebra.CliffordAlgebra.Fold
import Mathlib.LinearAlgebra.CliffordAlgebra.Star
import Mathlib.LinearAlgebra.ExteriorAlgebra.Basic
import Mathlib.LinearAlgebra.QuadraticForm.Prod
import Mathlib.LinearAlgebra.RootSystem.Hom
import Mathlib.LinearAlgebra.TensorAlgebra.ToTensorPower
import Mathlib.LinearAlgebra.TensorProduct.Decomposition
import Mathlib.LinearAlgebra.TensorProduct.Graded.External
import Mathlib.MeasureTheory.Function.L2Space
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.MeasureTheory.Measure.HasOuterApproxClosed
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.ModularForms.BoundedAtCusp
import Mathlib.NumberTheory.ModularForms.SlashInvariantForms
import Mathlib.NumberTheory.NumberField.InfiniteAdeleRing
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Padics.PadicNumbers
import Mathlib.NumberTheory.PellMatiyasevic
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Quotient
import Mathlib.Order.Types.Defs
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RepresentationTheory.Rep.Res
import Mathlib.RingTheory.DedekindDomain.FiniteAdeleRing
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.FreeCommRing
import Mathlib.RingTheory.GradedAlgebra.AlgHom
import Mathlib.RingTheory.GradedAlgebra.HomogeneousLocalization
import Mathlib.RingTheory.HahnSeries.Multiplication
import Mathlib.RingTheory.HopfAlgebra.Convolution
import Mathlib.RingTheory.HopfAlgebra.TensorProduct
import Mathlib.RingTheory.Perfectoid.FontaineTheta
import Mathlib.RingTheory.Polynomial.IsIntegral
import Mathlib.RingTheory.PowerSeries.Substitution
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.RingHom.Injective
import Mathlib.RingTheory.Smooth.StandardSmoothCotangent
import Mathlib.RingTheory.TensorProduct.DirectLimitFG
import Mathlib.RingTheory.Valuation.LocalSubring
import Mathlib.RingTheory.WittVector.FrobeniusFractionField
import Mathlib.SetTheory.Ordinal.Principal
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.LinearMapCompletion
import Mathlib.Topology.Algebra.Order.Support
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Mathlib.Topology.TietzeExtension
import Mathlib.Topology.UniformSpace.AbsoluteValue
import Mathlib.Topology.UniformSpace.ProdApproximation
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Std.Time.DateTime.WallTime
public import Definitions.Def_AlgebraicGeometry_TwoChartCech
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
namespace P2MW.S_Module_Flat_flat_ker_and_bijective_kerBaseChangeHom_of_forall_ker_le_range

set_option autoImplicit false

universe u

open TensorProduct

namespace C1Body

open Function

section purity

variable {R : Type u} [CommRing R]
  {Z P Q : Type u} [AddCommGroup Z] [Module R Z] [AddCommGroup P] [Module R P] [AddCommGroup Q] [Module R Q]

theorem lTensor_injective_of_presentation (ι : Z →ₗ[R] P) (δ : P →ₗ[R] Q)
    (hι : Injective ι) (hex : Exact ι δ) (hδ : Surjective δ) [Module.Flat R Q]
    (K F N : Type u) [AddCommGroup K] [Module R K] [AddCommGroup F] [Module R F] [Module.Flat R F]
    [AddCommGroup N] [Module R N] (κ : K →ₗ[R] F) (τ : F →ₗ[R] N) (hκ : Injective κ)
    (hκτ : Exact κ τ) (hτ : Surjective τ) :
    Injective (ι.lTensor N) := by
  have hf : Exact (ι.lTensor K) (δ.lTensor K) := lTensor_exact K hex hδ
  have hg : Exact (ι.lTensor F) (δ.lTensor F) := lTensor_exact F hex hδ
  have hf₂ : Surjective (δ.lTensor K) := LinearMap.lTensor_surjective K hδ
  have hg₁ : Injective (ι.lTensor F) := Module.Flat.lTensor_preserves_injective_linearMap ι hι
  have h₁ : (ι.lTensor F).comp (κ.rTensor Z) = (κ.rTensor P).comp (ι.lTensor K) :=
    TensorProduct.ext' fun _ _ => rfl
  have h₂ : (δ.lTensor F).comp (κ.rTensor P) = (κ.rTensor Q).comp (δ.lTensor K) :=
    TensorProduct.ext' fun _ _ => rfl
  have hi₃ : Injective (κ.rTensor Q) := Module.Flat.rTensor_preserves_injective_linearMap κ hκ
  have hπ₁ : Exact (κ.rTensor Z) (τ.rTensor Z) := rTensor_exact Z hκτ hτ
  have hπ₂ : Exact (κ.rTensor P) (τ.rTensor P) := rTensor_exact P hκτ hτ
  have hπ₁s : Surjective (τ.rTensor Z) := LinearMap.rTensor_surjective Z hτ
  have hG : (ι.lTensor N).comp (τ.rTensor Z) = (τ.rTensor P).comp (ι.lTensor F) :=
    TensorProduct.ext' fun _ _ => rfl
  have hι₃ : Exact (LinearMap.ker (κ.rTensor Q)).subtype (κ.rTensor Q) := LinearMap.exact_subtype_ker_map _
  have hE : Exact (SnakeLemma.δ' (κ.rTensor Z) (κ.rTensor P) (κ.rTensor Q) (ι.lTensor K) (δ.lTensor K) hf
      (ι.lTensor F) (δ.lTensor F) hg h₁ h₂ (LinearMap.ker (κ.rTensor Q)).subtype hι₃
      (τ.rTensor Z) hπ₁ hf₂ hg₁) (ι.lTensor N) :=
    SnakeLemma.exact_δ'_left (κ.rTensor Z) (κ.rTensor P) (κ.rTensor Q) (ι.lTensor K) (δ.lTensor K) hf
      (ι.lTensor F) (δ.lTensor F) hg h₁ h₂ (LinearMap.ker (κ.rTensor Q)).subtype hι₃
      (τ.rTensor Z) hπ₁ (τ.rTensor P) hπ₂ hf₂ hg₁ (ι.lTensor N) hG hπ₁s
  refine (injective_iff_map_eq_zero _).mpr fun x hx => ?_
  obtain ⟨k, hk⟩ := (hE x).mp hx
  have hk0 : k = 0 := by
    apply Subtype.ext
    have h0 : (κ.rTensor Q) k.1 = 0 := k.2
    exact hi₃ (h0.trans (map_zero _).symm)
  rw [← hk, hk0, map_zero]

theorem lTensor_injective_of_flat_right (ι : Z →ₗ[R] P) (δ : P →ₗ[R] Q)
    (hι : Injective ι) (hex : Exact ι δ) (hδ : Surjective δ) [Module.Flat R Q]
    (N : Type u) [AddCommGroup N] [Module R N] :
    Injective (ι.lTensor N) := by
  classical
  have hτ : Surjective (Finsupp.linearCombination R (id : N → N)) :=
    Finsupp.linearCombination_surjective R surjective_id
  have hκτ : Exact (LinearMap.ker (Finsupp.linearCombination R (id : N → N))).subtype
      (Finsupp.linearCombination R (id : N → N)) := LinearMap.exact_subtype_ker_map _
  exact lTensor_injective_of_presentation ι δ hι hex hδ
    (↥(LinearMap.ker (Finsupp.linearCombination R (id : N → N)))) (N →₀ R) N
    (LinearMap.ker (Finsupp.linearCombination R (id : N → N))).subtype
    (Finsupp.linearCombination R (id : N → N)) Subtype.val_injective hκτ hτ

end purity

section complex

variable {R : Type u} [CommRing R]
  (C : ℕ → Type u) [∀ i, AddCommGroup (C i)] [∀ i, Module R (C i)]
  (d : ∀ i, C i →ₗ[R] C (i + 1)) (hdd : ∀ i, d (i + 1) ∘ₗ d i = 0)

abbrev Z (i : ℕ) : Submodule R (C i) := LinearMap.ker (d i)

def δ (i : ℕ) : C i →ₗ[R] Z C d (i + 1) :=
  (d i).codRestrict _ (fun c => by
    show d (i + 1) (d i c) = 0
    rw [← LinearMap.comp_apply, hdd]; rfl)

theorem subtype_comp_δ (i : ℕ) : (Z C d (i + 1)).subtype ∘ₗ δ C d hdd i = d i :=
  LinearMap.subtype_comp_codRestrict _ _ _

theorem exact_subtype_δ (i : ℕ) : Exact (Z C d i).subtype (δ C d hdd i) := by
  rw [LinearMap.exact_iff, δ, LinearMap.ker_codRestrict, Submodule.range_subtype]

theorem δ_surjective (i : ℕ) (hex : LinearMap.ker (d (i + 1)) ≤ LinearMap.range (d i)) :
    Surjective (δ C d hdd i) := by
  intro z
  obtain ⟨c, hc⟩ := hex z.2
  exact ⟨c, Subtype.ext hc⟩

def Inv (i : ℕ) : Prop :=
  Module.Flat R (Z C d i) ∧
    ∀ (N : Type u) [AddCommGroup N] [Module R N], Injective ((Z C d i).subtype.lTensor N)

theorem inv_of_subsingleton [∀ i, Module.Flat R (C i)] (i : ℕ) (h : Subsingleton (C i)) :
    Inv C d i := by
  haveI : Subsingleton (Z C d i) := ⟨fun a b => Subtype.ext (Subsingleton.elim _ _)⟩
  refine ⟨Module.Flat.of_linearEquiv (LinearEquiv.ofSubsingleton (Z C d i) (C i)), fun N _ _ => ?_⟩
  have hz : ∀ w : N ⊗[R] Z C d i, w = 0 := fun w => by
    induction w with
    | zero => rfl
    | tmul a z => rw [Subsingleton.elim z 0, tmul_zero]
    | add a b ha hb => rw [ha, hb, add_zero]
  intro x y _
  rw [hz x, hz y]

include hdd in
theorem step [∀ i, Module.Flat R (C i)] (i : ℕ)
    (hex : LinearMap.ker (d (i + 1)) ≤ LinearMap.range (d i)) (h : Inv C d (i + 1)) :
    Inv C d i := by
  haveI : Module.Flat R (Z C d (i + 1)) := h.1
  have hδ := δ_surjective C d hdd i hex
  have hexact := exact_subtype_δ C d hdd i
  have pure : ∀ (N : Type u) [AddCommGroup N] [Module R N],
      Injective ((Z C d i).subtype.lTensor N) := fun N _ _ =>
    lTensor_injective_of_flat_right _ _ Subtype.val_injective hexact hδ N
  refine ⟨?_, pure⟩
  refine (Module.Flat.iff_rTensor_preserves_injective_linearMap').mpr ?_
  intro N N' _ _ _ _ f hf
  have hcomp : ((Z C d i).subtype.lTensor N') ∘ₗ (f.rTensor (Z C d i)) =
      (f.rTensor (C i)) ∘ₗ ((Z C d i).subtype.lTensor N) :=
    TensorProduct.ext' fun _ _ => rfl
  have hinj : Injective (((Z C d i).subtype.lTensor N') ∘ (f.rTensor (Z C d i))) := by
    rw [← LinearMap.coe_comp, hcomp, LinearMap.coe_comp]
    exact (Module.Flat.rTensor_preserves_injective_linearMap f hf).comp (pure N)
  exact hinj.of_comp

include hdd in
theorem inv_all [∀ i, Module.Flat R (C i)] (n : ℕ) (hbd : ∀ i, n ≤ i → Subsingleton (C i))
    (hex : ∀ i : ℕ, LinearMap.ker (d (i + 1)) ≤ LinearMap.range (d i)) (i : ℕ) : Inv C d i := by
  suffices H : ∀ t i, n ≤ i + t → Inv C d i from H n i (Nat.le_add_left n i)
  intro t
  induction t with
  | zero => intro i hi; exact inv_of_subsingleton C d i (hbd i (by omega))
  | succ t ih =>
    intro i hi
    by_cases hni : n ≤ i
    · exact inv_of_subsingleton C d i (hbd i hni)
    · exact step C d hdd i (hex i) (ih (i + 1) (by omega))

include hdd in
theorem range_lTensor_subtype_eq [∀ i, Module.Flat R (C i)] (n : ℕ) (hbd : ∀ i, n ≤ i → Subsingleton (C i))
    (hex : ∀ i : ℕ, LinearMap.ker (d (i + 1)) ≤ LinearMap.range (d i)) (i : ℕ)
    (N : Type u) [AddCommGroup N] [Module R N] :
    LinearMap.range ((Z C d i).subtype.lTensor N) = LinearMap.ker ((d i).lTensor N) := by
  have hδ := δ_surjective C d hdd i (hex i)
  have hexact := exact_subtype_δ C d hdd i
  have h1 : LinearMap.ker ((δ C d hdd i).lTensor N) = LinearMap.range ((Z C d i).subtype.lTensor N) :=
    (LinearMap.exact_iff.mp (lTensor_exact N hexact hδ))
  have h2 : (d i).lTensor N = ((Z C d (i + 1)).subtype.lTensor N) ∘ₗ ((δ C d hdd i).lTensor N) := by
    rw [← LinearMap.lTensor_comp, subtype_comp_δ]
  rw [← h1, h2, LinearMap.ker_comp_of_ker_eq_bot]
  exact LinearMap.ker_eq_bot.mpr ((inv_all C d hdd n hbd hex (i + 1)).2 N)

end complex

end C1Body

open C1Body in
theorem solution
    {R : Type u} [CommRing R]
    (C : ℕ → Type u) [∀ i, AddCommGroup (C i)] [∀ i, Module R (C i)] [∀ i, Module.Flat R (C i)]
    (d : ∀ i, C i →ₗ[R] C (i + 1)) (hdd : ∀ i, d (i + 1) ∘ₗ d i = 0)
    (n : ℕ) (hbd : ∀ i, n ≤ i → Subsingleton (C i))
    (hex : ∀ i : ℕ, LinearMap.ker (d (i + 1)) ≤ LinearMap.range (d i)) :
    Module.Flat R (LinearMap.ker (d 0)) ∧
      (∀ (A : Type u) [CommRing A] [Algebra R A],
        Function.Bijective (TwoChartCech.kerBaseChangeHom (d 0) A)) ∧
      ∀ (A : Type u) [CommRing A] [Algebra R A] (i : ℕ),
        LinearMap.ker ((d (i + 1)).baseChange A) ≤ LinearMap.range ((d i).baseChange A) := by
  have hinv := inv_all C d hdd n hbd hex
  have hbc : ∀ {M M' : Type u} [AddCommGroup M] [Module R M] [AddCommGroup M'] [Module R M']
      (f : M →ₗ[R] M') (A : Type u) [CommRing A] [Algebra R A] (z : A ⊗[R] M),
      f.baseChange A z = f.lTensor A z := fun f A _ _ z =>
    congrFun (LinearMap.baseChange_eq_ltensor (A := A) (f := f)) z
  refine ⟨(hinv 0).1, fun A _ _ => ⟨?_, ?_⟩, fun A _ _ i => ?_⟩
  · refine (injective_iff_map_eq_zero _).mpr fun x hx => ?_
    have hx' : ((LinearMap.ker (d 0)).subtype.baseChange A) x = 0 := by
      rw [← TwoChartCech.kerBaseChangeHom_apply_coe, hx]; rfl
    rw [hbc] at hx'
    exact (hinv 0).2 A (hx'.trans (map_zero _).symm)
  · intro y
    have hy : (y : A ⊗[R] C 0) ∈ LinearMap.ker ((d 0).lTensor A) := by
      rw [LinearMap.mem_ker, ← hbc]; exact y.2
    rw [← range_lTensor_subtype_eq C d hdd n hbd hex 0 A] at hy
    obtain ⟨x, hx⟩ := hy
    refine ⟨x, Subtype.ext ?_⟩
    rw [TwoChartCech.kerBaseChangeHom_apply_coe, hbc, hx]
  · intro y hy
    have hy' : y ∈ LinearMap.ker ((d (i + 1)).lTensor A) := by
      rw [LinearMap.mem_ker, ← hbc]; exact hy
    rw [← range_lTensor_subtype_eq C d hdd n hbd hex (i + 1) A] at hy'
    obtain ⟨x, rfl⟩ := hy'
    obtain ⟨w, rfl⟩ := LinearMap.lTensor_surjective A (δ_surjective C d hdd i (hex i)) x
    refine ⟨w, ?_⟩
    rw [hbc, ← LinearMap.comp_apply, ← LinearMap.lTensor_comp, subtype_comp_δ]
