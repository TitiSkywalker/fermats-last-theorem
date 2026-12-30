module
public import Definitions.Def_CerednikDrinfeld_CosetGraphAtPrime
import Batteries.Recycling.RBTree.Basic
public import Definitions.Def_QuaternionAlgebra_Order
import Mathlib.Algebra.AddConstMap.Equiv
import Mathlib.Algebra.AffineMonoid.Basic
import Mathlib.Algebra.Azumaya.Defs
import Mathlib.Algebra.Category.AlgCat.Limits
import Mathlib.Algebra.Category.FGModuleCat.EssentiallySmall
import Mathlib.Algebra.Category.ModuleCat.ExteriorPower
import Mathlib.Algebra.Category.ModuleCat.FilteredColimits
import Mathlib.Algebra.Category.ModuleCat.Presheaf.ColimitFunctor
import Mathlib.Algebra.Category.ModuleCat.Presheaf.Monoidal
import Mathlib.Algebra.Category.MonCat.Colimits
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.Colimit.Ring
import Mathlib.Algebra.Field.Shrink
import Mathlib.Algebra.Field.ULift
import Mathlib.Algebra.Group.Action.Option
import Mathlib.Algebra.Group.Action.Sigma
import Mathlib.Algebra.Group.Action.Sum
import Mathlib.Algebra.Group.Submonoid.Saturation
import Mathlib.Algebra.GroupWithZero.Shrink
import Mathlib.Algebra.Homology.DerivedCategory.Ext.Linear
import Mathlib.Algebra.Homology.ShortComplex.Linear
import Mathlib.Algebra.Lie.Free
import Mathlib.Algebra.Lie.SemiDirect
import Mathlib.Algebra.Lie.Weights.Basic
import Mathlib.Algebra.LieRinehartAlgebra.Subalgebra
import Mathlib.Algebra.Module.GradedModule
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Positive.Field
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Order.Ring.Ordering.Defs
import Mathlib.Algebra.Order.Ring.StandardPart
import Mathlib.Algebra.Order.UpperLower
import Mathlib.Algebra.PresentedMonoid.Basic
import Mathlib.Algebra.QuadraticAlgebra.Basic
import Mathlib.Algebra.Quandle
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.WithZero
import Mathlib.Algebra.RingQuot
import Mathlib.Algebra.SkewMonoidAlgebra.Basic
import Mathlib.Algebra.Star.CentroidHom
import Mathlib.Algebra.Symmetrized
import Mathlib.Algebra.Tropical.Basic
import Mathlib.AlgebraicGeometry.EllipticCurve.Jacobian.Point
import Mathlib.AlgebraicGeometry.EllipticCurve.Projective.Point
import Mathlib.AlgebraicGeometry.FunctionField
import Mathlib.AlgebraicGeometry.Group.Affine
import Mathlib.AlgebraicGeometry.Modules.Tilde
import Mathlib.AlgebraicGeometry.ProjectiveSpectrum.StructureSheaf
import Mathlib.AlgebraicGeometry.ValuativeCriterion
import Mathlib.AlgebraicTopology.SimplicialComplex.Basic
import Mathlib.Analysis.AperiodicOrder.Delone.Basic
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.CStarAlgebra.Multiplier
import Mathlib.Analysis.CStarAlgebra.lpSpace
import Mathlib.Analysis.Complex.UnitDisc.Basic
import Mathlib.Analysis.Convex.Body
import Mathlib.Analysis.Convex.Cone.Basic
import Mathlib.Analysis.Distribution.SchwartzSpace.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.ExteriorPower
import Mathlib.Analysis.InnerProductSpace.LinearPMap
import Mathlib.Analysis.InnerProductSpace.MulOpposite
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.InnerProductSpace.TensorProduct
import Mathlib.Analysis.InnerProductSpace.l2Space
import Mathlib.Analysis.LocallyConvex.WeakOperatorTopology
import Mathlib.Analysis.Normed.Affine.ContinuousAffineMap
import Mathlib.Analysis.Normed.Algebra.TrivSqZeroExt
import Mathlib.Analysis.Normed.Field.Instances
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.Normed.Module.MStructure
import Mathlib.Analysis.Normed.Module.PiTensorProduct.ProjectiveSeminorm
import Mathlib.Analysis.Quaternion
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.Analysis.VonNeumannAlgebra.Basic
import Mathlib.CategoryTheory.Abelian.Pseudoelements
import Mathlib.CategoryTheory.Category.Bipointed
import Mathlib.CategoryTheory.DifferentialObject
import Mathlib.CategoryTheory.Groupoid.Subgroupoid
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Preadditive.Comma
import Mathlib.CategoryTheory.Sites.NonabelianCohomology.H1
import Mathlib.Combinatorics.Configuration
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Enumerative.IncidenceAlgebra
import Mathlib.Combinatorics.SimpleGraph.Ends.Defs
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Combinatorics.Tiling.Tile
import Mathlib.Combinatorics.Young.SemistandardTableau
import Mathlib.Computability.EpsilonNFA
import Mathlib.Computability.PartrecCode
import Mathlib.Computability.RegularExpressions
import Mathlib.Data.BitVec
import Mathlib.Data.Finmap
import Mathlib.Data.Finsupp.Pointwise
import Mathlib.Data.Holor
import Mathlib.Data.Matrix.DMatrix
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Num.ZNum
import Mathlib.Data.Ordmap.Ordset
import Mathlib.Data.PEquiv
import Mathlib.Data.PNat.Factors
import Mathlib.Data.Semiquot
import Mathlib.Data.Set.FiniteExhaustion
import Mathlib.Data.WSeq.Basic
import Mathlib.Dynamics.Circle.RotationNumber.TranslationNumber
import Mathlib.FieldTheory.Finite.Extension
import Mathlib.FieldTheory.IntermediateField.ExtendRight
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.FieldTheory.Minpoly.ConjRootClass
import Mathlib.FieldTheory.PerfectClosure
import Mathlib.FieldTheory.PurelyInseparable.AdjoinPthRoots
import Mathlib.Geometry.Convex.ConvexSpace.AffineMap
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Euclidean.Sphere.Basic
import Mathlib.Geometry.Manifold.Algebra.LeftInvariantDerivation
import Mathlib.Geometry.Manifold.Instances.Icc
import Mathlib.Geometry.Manifold.PartitionOfUnity
import Mathlib.Geometry.Manifold.Sheaf.Smooth
import Mathlib.Geometry.Manifold.Submersion
import Mathlib.GroupTheory.DivisibleHull
import Mathlib.GroupTheory.FiniteIndexNormalSubgroup
import Mathlib.GroupTheory.GroupExtension.Defs
import Mathlib.GroupTheory.IsPerfect
import Mathlib.GroupTheory.MonoidLocalization.GrothendieckGroup
import Mathlib.GroupTheory.Perm.Centralizer
import Mathlib.GroupTheory.PushoutI
import Mathlib.GroupTheory.RegularWreathProduct
import Mathlib.InformationTheory.Hamming
import Mathlib.LinearAlgebra.BilinearForm.Isometry
import Mathlib.LinearAlgebra.CliffordAlgebra.SpinGroup
import Mathlib.LinearAlgebra.FreeModule.ModN
import Mathlib.LinearAlgebra.FreeProduct.Basic
import Mathlib.LinearAlgebra.Matrix.WithConv
import Mathlib.LinearAlgebra.Projectivization.Subspace
import Mathlib.LinearAlgebra.RootSystem.RootPairingCat
import Mathlib.LinearAlgebra.SymmetricAlgebra.Basic
import Mathlib.LinearAlgebra.SymplecticGroup
import Mathlib.LinearAlgebra.TensorPower.Symmetric
import Mathlib.LinearAlgebra.TensorProduct.Graded.Internal
import Mathlib.MeasureTheory.Category.MeasCat
import Mathlib.MeasureTheory.Measure.AddContent
import Mathlib.MeasureTheory.Measure.MeasuredSets
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.MeasureTheory.VectorMeasure.Decomposition.Jordan
import Mathlib.ModelTheory.Algebra.Ring.Basic
import Mathlib.ModelTheory.Arithmetic.Presburger.Basic
import Mathlib.ModelTheory.Types
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Dioph
import Mathlib.NumberTheory.FunctionField
import Mathlib.NumberTheory.HeckeRing.Defs
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LocalField.Basic
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.ModularForms.Basic
import Mathlib.NumberTheory.Padics.Complex
public import Mathlib.NumberTheory.Padics.HeightOneSpectrum
import Mathlib.NumberTheory.Padics.Measure.Basic
import Mathlib.NumberTheory.RamificationInertia.Basic
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.NumberTheory.Zsqrtd.GaussianInt
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.Filter.FilterProduct
import Mathlib.Order.PFilter
import Mathlib.Order.Partition.Basic
import Mathlib.Order.Sublocale
import Mathlib.Order.SuccPred.Tree
import Mathlib.Order.Types.Arithmetic
import Mathlib.Probability.Kernel.Composition.Comp
import Mathlib.Probability.ProbabilityMassFunction.Basic
import Mathlib.RepresentationTheory.Coinvariants
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.DedekindDomain.Instances
import Mathlib.RingTheory.DividedPowers.SubDPIdeal
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.FormalGroup.Basic
import Mathlib.RingTheory.GradedAlgebra.Homogeneous.Subsemiring
import Mathlib.RingTheory.GradedAlgebra.TensorProduct
import Mathlib.RingTheory.HopfAlgebra.GroupLike
import Mathlib.RingTheory.Ideal.Quotient.HasFiniteQuotients
import Mathlib.RingTheory.Kaehler.TensorProduct
import Mathlib.RingTheory.LaurentSeries
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.MvPolynomial
import Mathlib.RingTheory.MvPolynomial.IrreducibleQuadratic
import Mathlib.RingTheory.NormalClosure
import Mathlib.RingTheory.Perfectoid.BDeRham
import Mathlib.RingTheory.PiTensorProduct
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.Polynomial.UniversalFactorizationRing
import Mathlib.RingTheory.PolynomialLaw.Basic
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.TotallySplit
import Mathlib.RingTheory.Valuation.AlgebraInstances
import Mathlib.RingTheory.Valuation.Extension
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
import Mathlib.Topology.Algebra.Star.LinearMap
import Mathlib.Topology.CWComplex.Classical.Basic
import Mathlib.Topology.Category.Compactum
import Mathlib.Topology.Category.TopCat.Monoidal
import Mathlib.Topology.Category.UniformSpace
import Mathlib.Topology.ContinuousMap.CompactlySupported
import Mathlib.Topology.Convenient.ContinuousMapGeneratedBy
import Mathlib.Topology.Hom.Open
import Mathlib.Topology.Homotopy.HomotopyGroup
import Mathlib.Topology.LocallyConstant.Algebra
import Mathlib.Topology.LocallyFinsupp
import Mathlib.Topology.MetricSpace.BundledFun
import Mathlib.Topology.Order.Hom.Esakia
import Mathlib.Topology.Sets.Order
import Mathlib.Topology.UniformSpace.CompareReals
import Std.Data.ExtHashSet.Basic
import Std.Data.ExtTreeSet.Basic
import Std.Http.Data.Headers
import Std.Time.DateTime.Timestamp
public import Definitions.Def_QuaternionAlgebra_ReducedNorm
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
namespace P2MW.S_CerednikDrinfeld_CosetGraph_padicValRat_nrd_eq_zero_of_mem_awayUnits

set_option autoImplicit false

noncomputable section

open scoped TensorProduct Quaternion NumberField
open IsDedekindDomain QuaternionAlgebra CerednikDrinfeld

namespace P2mKcNormUnits

section General

variable {S : Type*} [CommRing S] {c₁ c₃ : S}

theorem nrd_mul_gen (x y : ℍ[S, c₁, c₃]) : nrd (x * y) = nrd x * nrd y := by
  obtain ⟨x₀, x₁, x₂, x₃⟩ := x
  obtain ⟨y₀, y₁, y₂, y₃⟩ := y
  simp only [QuaternionAlgebra.mk_mul_mk, nrd_mk]
  ring

theorem aeval_star {O : Type*} [CommRing O] [Algebra O S] (m : ℍ[S, c₁, c₃]) (p : Polynomial O) :
    Polynomial.aeval (star m) p = star (Polynomial.aeval m p) := by
  induction p using Polynomial.induction_on' with
  | add p q hp hq => rw [map_add, map_add, hp, hq, star_add]
  | monomial n c =>
    rw [Polynomial.aeval_monomial, Polynomial.aeval_monomial, star_mul, star_pow,
      IsScalarTower.algebraMap_apply O S ℍ[S, c₁, c₃], QuaternionAlgebra.coe_algebraMap,
      QuaternionAlgebra.star_coe]
    exact QuaternionAlgebra.coe_commutes _ _

theorem isIntegral_star {O : Type*} [CommRing O] [Algebra O S] {m : ℍ[S, c₁, c₃]} (hm : IsIntegral O m) :
    IsIntegral O (star m) := by
  obtain ⟨p, hp, hpm⟩ := hm
  refine ⟨p, hp, ?_⟩
  rw [← Polynomial.aeval_def, aeval_star, Polynomial.aeval_def, hpm, star_zero]

open scoped IsMulCommutative in

theorem isIntegral_nrd_of_isIntegral {O : Type*} [CommRing O] [Algebra O S] {m : ℍ[S, c₁, c₃]}
    (hm : IsIntegral O m) : IsIntegral O (nrd m) := by
  let T : Subalgebra O ℍ[S, c₁, c₃] := Algebra.adjoin O {m, star m}
  haveI : IsMulCommutative T := by
    refine Algebra.isMulCommutative_adjoin O ?_
    intro x hx y hy
    simp only [Set.mem_insert_iff] at hx hy
    rcases hx with rfl | rfl <;> rcases hy with rfl | rfl
    · rfl
    · rw [mul_star_eq_coe_nrd, star_mul_eq_coe_nrd]
    · rw [mul_star_eq_coe_nrd, star_mul_eq_coe_nrd]
    · rfl
  have hmT : m ∈ T := Algebra.subset_adjoin (Set.mem_insert _ _)
  have hsT : star m ∈ T := Algebra.subset_adjoin (Set.mem_insert_of_mem _ rfl)
  have h1 : IsIntegral O (⟨m, hmT⟩ : T) :=
    (isIntegral_algHom_iff T.val Subtype.val_injective).mp hm
  have h2 : IsIntegral O (⟨star m, hsT⟩ : T) :=
    (isIntegral_algHom_iff T.val Subtype.val_injective).mp (isIntegral_star hm)
  have h3 : IsIntegral O ((⟨m, hmT⟩ : T) * ⟨star m, hsT⟩) := h1.mul h2
  have h4 : IsIntegral O (m * star m) := (isIntegral_algHom_iff T.val Subtype.val_injective).mpr h3
  rw [mul_star_eq_coe_nrd, ← QuaternionAlgebra.coe_algebraMap] at h4
  have h5 : IsIntegral O (IsScalarTower.toAlgHom O S ℍ[S, c₁, c₃] (nrd m)) := by
    rwa [IsScalarTower.coe_toAlgHom']
  refine (isIntegral_algHom_iff (IsScalarTower.toAlgHom O S ℍ[S, c₁, c₃]) ?_).mp h5
  intro x y h
  rw [IsScalarTower.coe_toAlgHom', QuaternionAlgebra.coe_algebraMap] at h
  exact QuaternionAlgebra.coe_injective h

end General

section Places

theorem natGenerator_eq_of_natCast_mem {p : ℕ} (hp : p.Prime) {w : HeightOneSpectrum (𝓞 ℚ)}
    (hw : ((p : ℕ) : 𝓞 ℚ) ∈ w.asIdeal) : Rat.HeightOneSpectrum.natGenerator w = p := by
  have h1 : Rat.HeightOneSpectrum.natGenerator w ∣ p := by
    rw [Rat.HeightOneSpectrum.natGenerator_dvd_iff, ← map_natCast (Rat.IsIntegralClosure.intEquiv (𝓞 ℚ)) p,
      Ideal.apply_mem_of_equiv_iff]
    exact hw
  exact (Nat.prime_dvd_prime_iff_eq (Rat.HeightOneSpectrum.prime_natGenerator w) hp).mp h1

theorem natCast_natGenerator_mem (w : HeightOneSpectrum (𝓞 ℚ)) :
    ((Rat.HeightOneSpectrum.natGenerator w : ℕ) : 𝓞 ℚ) ∈ w.asIdeal := by
  have h := (Rat.HeightOneSpectrum.natGenerator_dvd_iff w (n := Rat.HeightOneSpectrum.natGenerator w)).mp dvd_rfl
  rwa [← map_natCast (Rat.IsIntegralClosure.intEquiv (𝓞 ℚ)), Ideal.apply_mem_of_equiv_iff] at h

theorem eq_of_natCast_mem_asIdeal {r : ℕ} (hr : r.Prime) {u v : HeightOneSpectrum (𝓞 ℚ)}
    (hu : ((r : ℕ) : 𝓞 ℚ) ∈ u.asIdeal) (hv : ((r : ℕ) : 𝓞 ℚ) ∈ v.asIdeal) : u = v := by
  apply (Rat.HeightOneSpectrum.primesEquiv (R := 𝓞 ℚ)).injective
  exact Subtype.ext ((natGenerator_eq_of_natCast_mem hr hu).trans (natGenerator_eq_of_natCast_mem hr hv).symm)

def placeOf (p : ℕ) (hp : p.Prime) : HeightOneSpectrum (𝓞 ℚ) :=
  (Rat.HeightOneSpectrum.primesEquiv (R := 𝓞 ℚ)).symm ⟨p, hp⟩

theorem natGenerator_placeOf (p : ℕ) (hp : p.Prime) : Rat.HeightOneSpectrum.natGenerator (placeOf p hp) = p :=
  congrArg Subtype.val ((Rat.HeightOneSpectrum.primesEquiv (R := 𝓞 ℚ)).apply_symm_apply ⟨p, hp⟩)

theorem v_algebraMap_eq_one_iff (w : HeightOneSpectrum (𝓞 ℚ)) {x : ℚ} (hx : x ≠ 0) :
    Valued.v (algebraMap ℚ (w.adicCompletion ℚ) x) = 1 ↔
      padicValRat (Rat.HeightOneSpectrum.natGenerator w) x = 0 := by
  haveI : Fact (Rat.HeightOneSpectrum.natGenerator w).Prime := ⟨Rat.HeightOneSpectrum.prime_natGenerator w⟩
  have h1 : Valued.v (algebraMap ℚ (w.adicCompletion ℚ) x) = w.valuation ℚ x :=
    HeightOneSpectrum.valuedAdicCompletion_eq_valuation' w x
  rw [h1, Valuation.isEquiv_iff_val_eq_one.mp (Rat.HeightOneSpectrum.valuation_equiv_padicValuation w)]
  change (Rat.padicValuation (Rat.HeightOneSpectrum.natGenerator w)) x = 1 ↔ _
  simp only [Rat.padicValuation, Valuation.coe_mk, MonoidWithZeroHom.coe_mk, ZeroHom.coe_mk, if_neg hx]
  rw [← WithZero.exp_zero, WithZero.exp_injective.eq_iff, neg_eq_zero]

end Places

section Local

variable {a b : ℚ}

def bc (w : HeightOneSpectrum (𝓞 ℚ)) {a' b' : w.adicCompletion ℚ}
    (ha : algebraMap ℚ (w.adicCompletion ℚ) a = a') (hb : algebraMap ℚ (w.adicCompletion ℚ) b = b') :
    ℍ[ℚ, a, b] →ₐ[ℚ] ℍ[w.adicCompletion ℚ, a', b'] where
  toFun x := ⟨algebraMap ℚ _ x.re, algebraMap ℚ _ x.imI, algebraMap ℚ _ x.imJ, algebraMap ℚ _ x.imK⟩
  map_one' := by
    ext <;> simp only [QuaternionAlgebra.re_one, QuaternionAlgebra.imI_one, QuaternionAlgebra.imJ_one,
      QuaternionAlgebra.imK_one, map_one, map_zero]
  map_mul' x y := by
    obtain ⟨x₀, x₁, x₂, x₃⟩ := x
    obtain ⟨y₀, y₁, y₂, y₃⟩ := y
    ext <;> simp only [QuaternionAlgebra.mk_mul_mk, map_add, map_sub, map_mul, map_zero, ha, hb]
  map_zero' := by
    ext <;> simp only [QuaternionAlgebra.re_zero, QuaternionAlgebra.imI_zero, QuaternionAlgebra.imJ_zero,
      QuaternionAlgebra.imK_zero, map_zero]
  map_add' x y := by
    ext <;> simp only [QuaternionAlgebra.re_add, QuaternionAlgebra.imI_add, QuaternionAlgebra.imJ_add,
      QuaternionAlgebra.imK_add, map_add]
  commutes' x := by
    rw [QuaternionAlgebra.algebraMap_eq]
    ext
    · rfl
    · exact map_zero _
    · exact map_zero _
    · exact map_zero _

theorem nrd_bc (w : HeightOneSpectrum (𝓞 ℚ)) {a' b' : w.adicCompletion ℚ}
    (ha : algebraMap ℚ (w.adicCompletion ℚ) a = a') (hb : algebraMap ℚ (w.adicCompletion ℚ) b = b')
    (x : ℍ[ℚ, a, b]) :
    nrd (bc w ha hb x) = algebraMap ℚ (w.adicCompletion ℚ) (nrd x) := by
  obtain ⟨x₀, x₁, x₂, x₃⟩ := x
  simp only [bc, AlgHom.coe_mk, RingHom.coe_mk, MonoidHom.coe_mk, OneHom.coe_mk, nrd_mk, map_add, map_sub,
    map_mul, map_pow, ha, hb]

def locLift (w : HeightOneSpectrum (𝓞 ℚ)) {a' b' : w.adicCompletion ℚ}
    (ha : algebraMap ℚ (w.adicCompletion ℚ) a = a') (hb : algebraMap ℚ (w.adicCompletion ℚ) b = b') :
    CosetGraph.Loc a b w →ₐ[ℚ] ℍ[w.adicCompletion ℚ, a', b'] :=
  Algebra.TensorProduct.lift (bc w ha hb)
    (IsScalarTower.toAlgHom ℚ (w.adicCompletion ℚ) ℍ[w.adicCompletion ℚ, a', b'])
    (fun x y => (Algebra.commutes y (bc w ha hb x)).symm)

theorem locLift_tmul (w : HeightOneSpectrum (𝓞 ℚ)) {a' b' : w.adicCompletion ℚ}
    (ha : algebraMap ℚ (w.adicCompletion ℚ) a = a') (hb : algebraMap ℚ (w.adicCompletion ℚ) b = b')
    (x : ℍ[ℚ, a, b]) (c : w.adicCompletion ℚ) :
    locLift w ha hb (x ⊗ₜ[ℚ] c) = bc w ha hb x * (c : ℍ[w.adicCompletion ℚ, a', b']) := by
  rw [locLift, Algebra.TensorProduct.lift_tmul, IsScalarTower.coe_toAlgHom', QuaternionAlgebra.coe_algebraMap]

def locNorm (w : HeightOneSpectrum (𝓞 ℚ)) {a' b' : w.adicCompletion ℚ}
    (ha : algebraMap ℚ (w.adicCompletion ℚ) a = a') (hb : algebraMap ℚ (w.adicCompletion ℚ) b = b')
    (x : CosetGraph.Loc a b w) : w.adicCompletion ℚ :=
  nrd (locLift w ha hb x)

theorem locNorm_mul (w : HeightOneSpectrum (𝓞 ℚ)) {a' b' : w.adicCompletion ℚ}
    (ha : algebraMap ℚ (w.adicCompletion ℚ) a = a') (hb : algebraMap ℚ (w.adicCompletion ℚ) b = b')
    (x y : CosetGraph.Loc a b w) :
    locNorm w ha hb (x * y) = locNorm w ha hb x * locNorm w ha hb y := by
  simp only [locNorm, map_mul, nrd_mul_gen]

theorem locNorm_one (w : HeightOneSpectrum (𝓞 ℚ)) {a' b' : w.adicCompletion ℚ}
    (ha : algebraMap ℚ (w.adicCompletion ℚ) a = a') (hb : algebraMap ℚ (w.adicCompletion ℚ) b = b') :
    locNorm w ha hb (1 : CosetGraph.Loc a b w) = 1 := by
  simp only [locNorm, map_one, nrd_one]

theorem locNorm_toLoc (w : HeightOneSpectrum (𝓞 ℚ)) {a' b' : w.adicCompletion ℚ}
    (ha : algebraMap ℚ (w.adicCompletion ℚ) a = a') (hb : algebraMap ℚ (w.adicCompletion ℚ) b = b')
    (γ : (ℍ[ℚ, a, b])ˣ) :
    locNorm w ha hb ((CosetGraph.toLoc w γ : (CosetGraph.Loc a b w)ˣ) : CosetGraph.Loc a b w) =
      algebraMap ℚ (w.adicCompletion ℚ) (nrd (γ : ℍ[ℚ, a, b])) := by
  have h : ((CosetGraph.toLoc w γ : (CosetGraph.Loc a b w)ˣ) : CosetGraph.Loc a b w) =
      (γ : ℍ[ℚ, a, b]) ⊗ₜ[ℚ] (1 : w.adicCompletion ℚ) := rfl
  rw [h, locNorm, locLift_tmul, QuaternionAlgebra.coe_one, mul_one, nrd_bc]

theorem locNorm_units_mul_inv (w : HeightOneSpectrum (𝓞 ℚ)) {a' b' : w.adicCompletion ℚ}
    (ha : algebraMap ℚ (w.adicCompletion ℚ) a = a') (hb : algebraMap ℚ (w.adicCompletion ℚ) b = b')
    (u : (CosetGraph.Loc a b w)ˣ) :
    locNorm w ha hb (u : CosetGraph.Loc a b w) *
      locNorm w ha hb ((u⁻¹ : (CosetGraph.Loc a b w)ˣ) : CosetGraph.Loc a b w) = 1 := by
  rw [← locNorm_mul, Units.mul_inv, locNorm_one]

def normOneUnits (w : HeightOneSpectrum (𝓞 ℚ)) {a' b' : w.adicCompletion ℚ}
    (ha : algebraMap ℚ (w.adicCompletion ℚ) a = a') (hb : algebraMap ℚ (w.adicCompletion ℚ) b = b') :
    Subgroup (CosetGraph.Loc a b w)ˣ where
  carrier := {u | Valued.v (locNorm w ha hb (u : CosetGraph.Loc a b w)) = 1}
  one_mem' := by
    show Valued.v (locNorm w ha hb ((1 : (CosetGraph.Loc a b w)ˣ) : CosetGraph.Loc a b w)) = 1
    rw [Units.val_one, locNorm_one, map_one]
  mul_mem' := by
    intro x y hx hy
    simp only [Set.mem_setOf_eq] at hx hy ⊢
    rw [Units.val_mul, locNorm_mul, map_mul, hx, hy, one_mul]
  inv_mem' := by
    intro x hx
    simp only [Set.mem_setOf_eq] at hx ⊢
    have h := congrArg Valued.v (locNorm_units_mul_inv w ha hb x)
    rw [map_mul, map_one, hx, one_mul] at h
    exact h

theorem mem_normOneUnits_iff (w : HeightOneSpectrum (𝓞 ℚ)) {a' b' : w.adicCompletion ℚ}
    (ha : algebraMap ℚ (w.adicCompletion ℚ) a = a') (hb : algebraMap ℚ (w.adicCompletion ℚ) b = b')
    (u : (CosetGraph.Loc a b w)ˣ) :
    u ∈ normOneUnits w ha hb ↔ Valued.v (locNorm w ha hb (u : CosetGraph.Loc a b w)) = 1 :=
  Iff.rfl

def boxAlg (R : Submodule ℤ ℍ[ℚ, a, b]) (hR : QuaternionAlgebra.IsOrder R)
    (w : HeightOneSpectrum (𝓞 ℚ)) {a' b' : w.adicCompletion ℚ}
    (ha : algebraMap ℚ (w.adicCompletion ℚ) a = a') (hb : algebraMap ℚ (w.adicCompletion ℚ) b = b') :
    Subalgebra (w.adicCompletionIntegers ℚ) ℍ[w.adicCompletion ℚ, a', b'] where
  carrier := Submodule.span (w.adicCompletionIntegers ℚ) (bc w ha hb '' (R : Set ℍ[ℚ, a, b]))
  mul_mem' := by
    intro x y hx hy
    have hxy := Submodule.mul_mem_mul hx hy
    rw [Submodule.span_mul_span] at hxy
    refine Submodule.span_mono ?_ hxy
    rintro _ ⟨_, ⟨x, hx, rfl⟩, _, ⟨y, hy, rfl⟩, rfl⟩
    exact ⟨x * y, hR.mul_mem hx hy, map_mul _ _ _⟩
  one_mem' := Submodule.subset_span ⟨1, hR.one_mem, map_one _⟩
  add_mem' := fun hx hy => Submodule.add_mem _ hx hy
  zero_mem' := Submodule.zero_mem _
  algebraMap_mem' := by
    intro c
    rw [Algebra.algebraMap_eq_smul_one]
    exact Submodule.smul_mem _ _ (Submodule.subset_span ⟨1, hR.one_mem, map_one _⟩)

theorem boxAlg_toSubmodule (R : Submodule ℤ ℍ[ℚ, a, b]) (hR : QuaternionAlgebra.IsOrder R)
    (w : HeightOneSpectrum (𝓞 ℚ)) {a' b' : w.adicCompletion ℚ}
    (ha : algebraMap ℚ (w.adicCompletion ℚ) a = a') (hb : algebraMap ℚ (w.adicCompletion ℚ) b = b') :
    Subalgebra.toSubmodule (boxAlg R hR w ha hb) =
      Submodule.span (w.adicCompletionIntegers ℚ) (bc w ha hb '' (R : Set ℍ[ℚ, a, b])) :=
  rfl

theorem boxAlg_fg (R : Submodule ℤ ℍ[ℚ, a, b]) (hR : QuaternionAlgebra.IsOrder R)
    (w : HeightOneSpectrum (𝓞 ℚ)) {a' b' : w.adicCompletion ℚ}
    (ha : algebraMap ℚ (w.adicCompletion ℚ) a = a') (hb : algebraMap ℚ (w.adicCompletion ℚ) b = b') :
    (Subalgebra.toSubmodule (boxAlg R hR w ha hb)).FG := by
  obtain ⟨s, hs⟩ := hR.fg
  rw [boxAlg_toSubmodule, Submodule.fg_def]
  refine ⟨bc w ha hb '' (s : Set ℍ[ℚ, a, b]), (s.finite_toSet.image _), le_antisymm (Submodule.span_mono ?_) ?_⟩
  · rintro _ ⟨x, hx, rfl⟩
    refine ⟨x, ?_, rfl⟩
    rw [← hs]
    exact Submodule.subset_span hx
  · rw [Submodule.span_le]
    rintro _ ⟨x, hx, rfl⟩
    rw [← hs] at hx
    simp only [SetLike.mem_coe]
    induction hx using Submodule.span_induction with
    | mem z hz => exact Submodule.subset_span ⟨z, hz, rfl⟩
    | zero => rw [map_zero]; exact Submodule.zero_mem _
    | add u u' _ _ hu hu' => rw [map_add]; exact Submodule.add_mem _ hu hu'
    | smul n u _ hu =>
      rw [map_zsmul, ← Int.cast_smul_eq_zsmul (w.adicCompletionIntegers ℚ)]
      exact Submodule.smul_mem _ _ hu

set_option synthInstance.maxHeartbeats 800000 in

theorem locLift_mem_boxAlg (R : Submodule ℤ ℍ[ℚ, a, b]) (hR : QuaternionAlgebra.IsOrder R)
    (w : HeightOneSpectrum (𝓞 ℚ)) {a' b' : w.adicCompletion ℚ}
    (ha : algebraMap ℚ (w.adicCompletion ℚ) a = a') (hb : algebraMap ℚ (w.adicCompletion ℚ) b = b')
    {x : CosetGraph.Loc a b w} (hx : x ∈ Submodule.localBox R w) : locLift w ha hb x ∈ boxAlg R hR w ha hb := by
  induction hx using AddSubgroup.closure_induction with
  | mem y hy =>
    obtain ⟨z, hz, c, hc, rfl⟩ := hy
    rw [locLift_tmul]
    have h : bc w ha hb z * (c : ℍ[w.adicCompletion ℚ, a', b']) =
        ((⟨c, hc⟩ : w.adicCompletionIntegers ℚ) • bc w ha hb z : ℍ[w.adicCompletion ℚ, a', b']) := by
      rw [Algebra.smul_def, IsScalarTower.algebraMap_apply (w.adicCompletionIntegers ℚ) (w.adicCompletion ℚ),
        QuaternionAlgebra.coe_algebraMap]
      exact (QuaternionAlgebra.coe_commutes c (bc w ha hb z)).symm
    rw [h]
    exact Submodule.smul_mem _ _ (Submodule.subset_span ⟨z, hz, rfl⟩)
  | zero => rw [map_zero]; exact Subalgebra.zero_mem _
  | add u u' _ _ hu hu' => rw [map_add]; exact Subalgebra.add_mem _ hu hu'
  | neg u _ hu => rw [map_neg]; exact Subalgebra.neg_mem _ hu

theorem v_le_one_of_isIntegral (w : HeightOneSpectrum (𝓞 ℚ)) {x : w.adicCompletion ℚ}
    (hx : IsIntegral (w.adicCompletionIntegers ℚ) x) : Valued.v x ≤ 1 :=
  Valuation.Integers.mem_of_integral (Valuation.integer.integers _) hx

theorem v_locNorm_le_one (R : Submodule ℤ ℍ[ℚ, a, b]) (hR : QuaternionAlgebra.IsOrder R)
    (w : HeightOneSpectrum (𝓞 ℚ)) {a' b' : w.adicCompletion ℚ}
    (ha : algebraMap ℚ (w.adicCompletion ℚ) a = a') (hb : algebraMap ℚ (w.adicCompletion ℚ) b = b')
    {x : CosetGraph.Loc a b w} (hx : x ∈ Submodule.localBox R w) : Valued.v (locNorm w ha hb x) ≤ 1 := by
  have hint : IsIntegral (w.adicCompletionIntegers ℚ) (locLift w ha hb x) :=
    IsIntegral.of_mem_of_fg (boxAlg R hR w ha hb) (boxAlg_fg R hR w ha hb) _ (locLift_mem_boxAlg R hR w ha hb hx)
  exact v_le_one_of_isIntegral w (isIntegral_nrd_of_isIntegral hint)

theorem localBoxUnits_subset_normOneUnits (R : Submodule ℤ ℍ[ℚ, a, b]) (hR : QuaternionAlgebra.IsOrder R)
    (w : HeightOneSpectrum (𝓞 ℚ)) {a' b' : w.adicCompletion ℚ}
    (ha : algebraMap ℚ (w.adicCompletion ℚ) a = a') (hb : algebraMap ℚ (w.adicCompletion ℚ) b = b') :
    Submodule.localBoxUnits R w ⊆ (normOneUnits w ha hb : Set (CosetGraph.Loc a b w)ˣ) := by
  intro u hu
  rw [Submodule.mem_localBoxUnits_iff] at hu
  have h1 := v_locNorm_le_one R hR w ha hb hu.1
  have h2 := v_locNorm_le_one R hR w ha hb hu.2
  have h3 := congrArg Valued.v (locNorm_units_mul_inv w ha hb u)
  rw [map_mul, map_one] at h3
  show Valued.v (locNorm w ha hb (u : CosetGraph.Loc a b w)) = 1
  by_contra hne
  have hlt : Valued.v (locNorm w ha hb (u : CosetGraph.Loc a b w)) < 1 := lt_of_le_of_ne h1 hne
  have : Valued.v (locNorm w ha hb (u : CosetGraph.Loc a b w)) *
      Valued.v (locNorm w ha hb ((u⁻¹ : (CosetGraph.Loc a b w)ˣ) : CosetGraph.Loc a b w)) < 1 :=
    mul_lt_one_of_lt_of_le hlt h2
  rw [h3] at this
  exact lt_irrefl _ this

theorem closure_localBoxUnits_le (R : Submodule ℤ ℍ[ℚ, a, b]) (hR : QuaternionAlgebra.IsOrder R)
    (w : HeightOneSpectrum (𝓞 ℚ)) {a' b' : w.adicCompletion ℚ}
    (ha : algebraMap ℚ (w.adicCompletion ℚ) a = a') (hb : algebraMap ℚ (w.adicCompletion ℚ) b = b') :
    Subgroup.closure (Submodule.localBoxUnits R w) ≤ normOneUnits w ha hb :=
  (Subgroup.closure_le _).mpr (localBoxUnits_subset_normOneUnits R hR w ha hb)

end Local

section Main

variable {a b : ℚ}

theorem nrd_units_ne_zero (x : (ℍ[ℚ, a, b])ˣ) : nrd (x : ℍ[ℚ, a, b]) ≠ 0 := by
  intro h
  have h1 : nrd ((x : ℍ[ℚ, a, b]) * ((x⁻¹ : (ℍ[ℚ, a, b])ˣ) : ℍ[ℚ, a, b])) = 1 := by
    rw [Units.mul_inv, nrd_one]
  rw [nrd_mul_gen, h, zero_mul] at h1
  exact zero_ne_one h1

theorem padicValRat_nrd_eq_zero (R : Submodule ℤ ℍ[ℚ, a, b]) (hR : QuaternionAlgebra.IsOrder R)
    (r : ℕ) [Fact r.Prime] (v : HeightOneSpectrum (𝓞 ℚ)) (hv : ((r : ℕ) : 𝓞 ℚ) ∈ v.asIdeal)
    {γ : (ℍ[ℚ, a, b])ˣ} (hγ : γ ∈ CosetGraph.awayUnits R v) {p : ℕ} (hp : p.Prime) (hpr : p ≠ r) :
    padicValRat p (nrd (γ : ℍ[ℚ, a, b])) = 0 := by

  have hgen : Rat.HeightOneSpectrum.natGenerator (placeOf p hp) = p := natGenerator_placeOf p hp
  have hwv : placeOf p hp ≠ v := by
    intro h
    apply hpr
    rw [← hgen, h]
    exact natGenerator_eq_of_natCast_mem Fact.out hv
  have h1 : CosetGraph.toLoc (placeOf p hp) γ ∈ Subgroup.closure (Submodule.localBoxUnits R (placeOf p hp)) := by
    have := (Subgroup.mem_iInf.mp hγ) (placeOf p hp)
    exact Subgroup.mem_comap.mp ((Subgroup.mem_iInf.mp this) hwv)
  have h2 := (mem_normOneUnits_iff (placeOf p hp) rfl rfl _).mp (closure_localBoxUnits_le R hR (placeOf p hp) rfl rfl h1)
  rw [locNorm_toLoc, v_algebraMap_eq_one_iff (placeOf p hp) (nrd_units_ne_zero γ), hgen] at h2
  exact h2

theorem algebraMap_tmul_one (w : HeightOneSpectrum (𝓞 ℚ)) (x : ℚ) :
    (algebraMap ℚ ℍ[ℚ, a, b] x) ⊗ₜ[ℚ] (1 : w.adicCompletion ℚ) =
      (1 : ℍ[ℚ, a, b]) ⊗ₜ[ℚ] (algebraMap ℚ (w.adicCompletion ℚ) x) := by
  exact (Algebra.TensorProduct.algebraMap_apply (S := ℚ) (A := ℍ[ℚ, a, b]) (B := w.adicCompletion ℚ) x).symm.trans
    (Algebra.TensorProduct.algebraMap_apply' x)

theorem scalar_mem_awayUnits (R : Submodule ℤ ℍ[ℚ, a, b]) (hR : QuaternionAlgebra.IsOrder R)
    (r : ℕ) [Fact r.Prime] (v : HeightOneSpectrum (𝓞 ℚ)) (hv : ((r : ℕ) : 𝓞 ℚ) ∈ v.asIdeal)
    (c : ℚˣ) (hc : ∀ p : ℕ, p.Prime → p ≠ r → padicValRat p (c : ℚ) = 0) :
    Units.map (algebraMap ℚ ℍ[ℚ, a, b]).toMonoidHom c ∈ CosetGraph.awayUnits R v := by
  refine Subgroup.mem_iInf.mpr fun w => Subgroup.mem_iInf.mpr fun hwv => Subgroup.mem_comap.mpr ?_

  have hpp : (Rat.HeightOneSpectrum.natGenerator w).Prime := Rat.HeightOneSpectrum.prime_natGenerator w
  have hpr : Rat.HeightOneSpectrum.natGenerator w ≠ r := by
    intro h
    apply hwv
    have hw : ((r : ℕ) : 𝓞 ℚ) ∈ w.asIdeal := by rw [← h]; exact natCast_natGenerator_mem w
    exact eq_of_natCast_mem_asIdeal Fact.out hw hv

  have hval : ∀ y : ℚˣ, padicValRat (Rat.HeightOneSpectrum.natGenerator w) (y : ℚ) = 0 →
      algebraMap ℚ (w.adicCompletion ℚ) (y : ℚ) ∈ w.adicCompletionIntegers ℚ := by
    intro y hy
    rw [HeightOneSpectrum.mem_adicCompletionIntegers]
    exact le_of_eq ((v_algebraMap_eq_one_iff w y.ne_zero).mpr hy)
  have hc1 : padicValRat (Rat.HeightOneSpectrum.natGenerator w) (c : ℚ) = 0 := hc _ hpp hpr
  have hc2 : padicValRat (Rat.HeightOneSpectrum.natGenerator w) ((c⁻¹ : ℚˣ) : ℚ) = 0 := by
    haveI : Fact (Rat.HeightOneSpectrum.natGenerator w).Prime := ⟨hpp⟩
    rw [Units.val_inv_eq_inv_val, padicValRat.inv, hc1, neg_zero]

  have hgen : ∀ y : ℚˣ, padicValRat (Rat.HeightOneSpectrum.natGenerator w) (y : ℚ) = 0 →
      ((CosetGraph.toLoc w (Units.map (algebraMap ℚ ℍ[ℚ, a, b]).toMonoidHom y) : (CosetGraph.Loc a b w)ˣ) :
        CosetGraph.Loc a b w) ∈ (Submodule.localBox R w : Set (CosetGraph.Loc a b w)) := by
    intro y hy
    have h : ((CosetGraph.toLoc w (Units.map (algebraMap ℚ ℍ[ℚ, a, b]).toMonoidHom y) : (CosetGraph.Loc a b w)ˣ) :
        CosetGraph.Loc a b w) = (algebraMap ℚ ℍ[ℚ, a, b] (y : ℚ)) ⊗ₜ[ℚ] (1 : w.adicCompletion ℚ) := rfl
    rw [h, algebraMap_tmul_one]
    exact AddSubgroup.subset_closure ⟨1, hR.one_mem, _, hval y hy, rfl⟩
  refine Subgroup.subset_closure ⟨hgen c hc1, ?_⟩
  rw [← map_inv, ← map_inv]
  exact hgen c⁻¹ hc2

end Main

end P2mKcNormUnits

end

open scoped TensorProduct Quaternion NumberField
open IsDedekindDomain QuaternionAlgebra CerednikDrinfeld

theorem solution
    {a b : ℚ} (R : Submodule ℤ ℍ[ℚ, a, b]) (hR : QuaternionAlgebra.IsOrder R)
    (r : ℕ) [Fact r.Prime] (v : HeightOneSpectrum (𝓞 ℚ)) (hv : ((r : ℕ) : 𝓞 ℚ) ∈ v.asIdeal) :
    (∀ γ ∈ CosetGraph.awayUnits R v, ∀ p : ℕ, p.Prime → p ≠ r →
        padicValRat p (nrd ((γ : (ℍ[ℚ, a, b])ˣ) : ℍ[ℚ, a, b])) = 0) ∧
      (∀ c : ℚˣ, (∀ p : ℕ, p.Prime → p ≠ r → padicValRat p (c : ℚ) = 0) →
        Units.map (algebraMap ℚ ℍ[ℚ, a, b]).toMonoidHom c ∈ CosetGraph.awayUnits R v) :=
  ⟨fun _ hγ _ hp hpr => P2mKcNormUnits.padicValRat_nrd_eq_zero R hR r v hv hγ hp hpr,
    fun c hc => P2mKcNormUnits.scalar_mem_awayUnits R hR r v hv c hc⟩
