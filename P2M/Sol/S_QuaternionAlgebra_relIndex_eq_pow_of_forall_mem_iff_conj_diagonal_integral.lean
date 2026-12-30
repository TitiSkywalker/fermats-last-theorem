module
import Batteries.Data.ByteArray
import Batteries.Recycling.RBTree.Basic
import Batteries.Tactic.OpenPrivate
import Mathlib.Algebra.AddConstMap.Equiv
import Mathlib.Algebra.AffineMonoid.Basic
import Mathlib.Algebra.Azumaya.Defs
import Mathlib.Algebra.Category.CommHopfAlgCat
import Mathlib.Algebra.Category.FGModuleCat.EssentiallySmall
import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.Category.ModuleCat.FilteredColimits
import Mathlib.Algebra.Category.ModuleCat.Localization
import Mathlib.Algebra.Category.ModuleCat.Presheaf.Monoidal
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.Colimit.Ring
import Mathlib.Algebra.Group.Equiv.Finite
import Mathlib.Algebra.Group.Submonoid.Saturation
import Mathlib.Algebra.Homology.DerivedCategory.Ext.Linear
import Mathlib.Algebra.Homology.ShortComplex.Linear
import Mathlib.Algebra.Lie.Free
import Mathlib.Algebra.Lie.SemiDirect
import Mathlib.Algebra.Lie.Weights.Basic
import Mathlib.Algebra.LieRinehartAlgebra.Subalgebra
import Mathlib.Algebra.Module.Presentation.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Positive.Field
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Order.Ring.Ordering.Defs
import Mathlib.Algebra.Order.Ring.StandardPart
import Mathlib.Algebra.Order.UpperLower
import Mathlib.Algebra.PresentedMonoid.Basic
import Mathlib.Algebra.QuadraticAlgebra.Basic
import Mathlib.Algebra.Quandle
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Algebra.Ring.IsFormallyReal
import Mathlib.Algebra.Ring.WithZero
import Mathlib.Algebra.RingQuot
import Mathlib.Algebra.SkewMonoidAlgebra.Basic
import Mathlib.Algebra.Star.Subsemiring
import Mathlib.Algebra.Symmetrized
import Mathlib.Algebra.Tropical.Basic
import Mathlib.AlgebraicGeometry.EllipticCurve.Jacobian.Point
import Mathlib.AlgebraicGeometry.EllipticCurve.Projective.Point
import Mathlib.AlgebraicGeometry.ProjectiveSpectrum.StructureSheaf
import Mathlib.AlgebraicGeometry.ValuativeCriterion
import Mathlib.AlgebraicTopology.SimplicialComplex.Basic
import Mathlib.AlgebraicTopology.SimplicialObject.Split
import Mathlib.AlgebraicTopology.SimplicialSet.NerveCodiscrete
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.AperiodicOrder.Delone.Basic
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.CStarAlgebra.Multiplier
import Mathlib.Analysis.Complex.UnitDisc.Basic
import Mathlib.Analysis.Convex.Cone.Basic
import Mathlib.Analysis.Distribution.SchwartzSpace.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.Fourier.FiniteAbelian.Orthogonality
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.LocallyConvex.WeakOperatorTopology
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.Normed.Lp.lpSpace
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.Analysis.VonNeumannAlgebra.Basic
import Mathlib.CategoryTheory.Bicategory.LocallyDiscrete
import Mathlib.CategoryTheory.Groupoid.Subgroupoid
import Mathlib.CategoryTheory.Idempotents.Karoubi
import Mathlib.CategoryTheory.Limits.FintypeCat
import Mathlib.CategoryTheory.Limits.Shapes.FiniteMultiequalizer
import Mathlib.CategoryTheory.Limits.Shapes.Reflexive
import Mathlib.CategoryTheory.Limits.Shapes.WideEqualizers
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Preadditive.Comma
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.CategoryTheory.Sites.NonabelianCohomology.H1
import Mathlib.CategoryTheory.WithTerminal.FinCategory
import Mathlib.Combinatorics.Additive.VerySmallDoubling
import Mathlib.Combinatorics.Configuration
import Mathlib.Combinatorics.Derangements.Finite
import Mathlib.Combinatorics.Digraph.Basic
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Enumerative.IncidenceAlgebra
import Mathlib.Combinatorics.SimpleGraph.Coloring.EdgeLabeling
import Mathlib.Combinatorics.SimpleGraph.Connectivity.Finite
import Mathlib.Combinatorics.SimpleGraph.Ends.Defs
import Mathlib.Combinatorics.SimpleGraph.Prod
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.Tiling.Tile
import Mathlib.Combinatorics.Young.YoungDiagram
import Mathlib.Computability.ContextFreeGrammar
import Mathlib.Computability.Reduce
import Mathlib.Computability.RegularExpressions
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Computability.TuringMachine.ToPartrec
import Mathlib.Data.BitVec
import Mathlib.Data.DFinsupp.FiniteInfinite
import Mathlib.Data.FP.Basic
import Mathlib.Data.FinEnum
import Mathlib.Data.Finmap
import Mathlib.Data.Fintype.WithTopBot
import Mathlib.Data.Holor
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Num.ZNum
import Mathlib.Data.Ordmap.Ordset
import Mathlib.Data.PNat.Factors
import Mathlib.Data.Set.Finite.Monad
import Mathlib.Data.TwoPointing
import Mathlib.Data.WSeq.Basic
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.FieldTheory.Minpoly.ConjRootClass
import Mathlib.FieldTheory.PerfectClosure
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Euclidean.Circumcenter
import Mathlib.Geometry.Manifold.Algebra.LeftInvariantDerivation
import Mathlib.Geometry.Manifold.Sheaf.Smooth
import Mathlib.Geometry.Manifold.VectorBundle.ContMDiffSection
import Mathlib.GroupTheory.Abelianization.Finite
import Mathlib.GroupTheory.Coprod.Basic
import Mathlib.GroupTheory.CoprodI
import Mathlib.GroupTheory.DivisibleHull
import Mathlib.GroupTheory.FiniteIndexNormalSubgroup
import Mathlib.GroupTheory.FreeGroup.Reduce
import Mathlib.GroupTheory.IsPerfect
import Mathlib.GroupTheory.MonoidLocalization.GrothendieckGroup
import Mathlib.GroupTheory.RegularWreathProduct
import Mathlib.GroupTheory.SemidirectProduct
import Mathlib.GroupTheory.SpecificGroups.Quaternion
import Mathlib.InformationTheory.Hamming
import Mathlib.Lean.Thunk
public import Mathlib.LinearAlgebra.CliffordAlgebra.Equivs
import Mathlib.LinearAlgebra.ExteriorAlgebra.OfAlternating
import Mathlib.LinearAlgebra.FreeProduct.Basic
import Mathlib.LinearAlgebra.Matrix.FixedDetMatrices
import Mathlib.LinearAlgebra.Matrix.WithConv
import Mathlib.LinearAlgebra.Projectivization.Subspace
import Mathlib.LinearAlgebra.RootSystem.RootPairingCat
import Mathlib.LinearAlgebra.SymmetricAlgebra.Basic
import Mathlib.LinearAlgebra.SymplecticGroup
import Mathlib.LinearAlgebra.TensorPower.Symmetric
import Mathlib.LinearAlgebra.TensorProduct.Graded.Internal
import Mathlib.MeasureTheory.Measure.FiniteMeasure
import Mathlib.MeasureTheory.Measure.MeasuredSets
import Mathlib.MeasureTheory.VectorMeasure.Basic
import Mathlib.ModelTheory.Algebra.Ring.Basic
import Mathlib.ModelTheory.Arithmetic.Presburger.Basic
import Mathlib.ModelTheory.Graph
import Mathlib.ModelTheory.Order
import Mathlib.ModelTheory.Types
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.ClassNumber.FunctionField
import Mathlib.NumberTheory.Dioph
import Mathlib.NumberTheory.DirichletCharacter.Orthogonality
import Mathlib.NumberTheory.HeckeRing.Defs
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.ModularForms.Basic
import Mathlib.NumberTheory.NumberField.CMField
import Mathlib.NumberTheory.NumberField.ClassNumber
import Mathlib.NumberTheory.Padics.HeightOneSpectrum
import Mathlib.NumberTheory.Padics.Measure.Basic
import Mathlib.NumberTheory.Padics.RingHoms
import Mathlib.NumberTheory.Pell
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.NumberTheory.Zsqrtd.GaussianInt
import Mathlib.Order.Booleanisation
import Mathlib.Order.Category.FinBoolAlg
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.PFilter
import Mathlib.Order.Partition.Basic
import Mathlib.Order.Sublocale
import Mathlib.Order.SuccPred.Tree
import Mathlib.Order.Types.Arithmetic
import Mathlib.Probability.Kernel.Defs
import Mathlib.RepresentationTheory.Coinvariants
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.DedekindDomain.Instances
import Mathlib.RingTheory.DividedPowers.SubDPIdeal
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.FormalGroup.Basic
import Mathlib.RingTheory.GradedAlgebra.Homogeneous.Subsemiring
import Mathlib.RingTheory.GradedAlgebra.TensorProduct
import Mathlib.RingTheory.HahnSeries.Summable
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.GroupLike
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.MvPolynomial
import Mathlib.RingTheory.MvPolynomial.IrreducibleQuadratic
import Mathlib.RingTheory.MvPowerSeries.Inverse
import Mathlib.RingTheory.NormalClosure
import Mathlib.RingTheory.Perfectoid.BDeRham
import Mathlib.RingTheory.PiTensorProduct
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.Polynomial.UniversalFactorizationRing
import Mathlib.RingTheory.PolynomialLaw.Basic
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.Spectrum.Prime.ConstructibleSet
import Mathlib.RingTheory.TotallySplit
import Mathlib.SetTheory.Descriptive.Tree
import Mathlib.SetTheory.Lists
import Mathlib.SetTheory.Ordinal.Notation
import Mathlib.SetTheory.ZFC.Class
import Mathlib.Tactic.ComputeAsymptotics.Multiseries.Defs
import Mathlib.Tactic.ITauto
import Mathlib.Tactic.Linarith.NNRealPreprocessor
import Mathlib.Tactic.NormNum.Irrational
import Mathlib.Tactic.NormNum.IsCoprime
import Mathlib.Tactic.NormNum.IsSquare
import Mathlib.Tactic.NormNum.LegendreSymbol
import Mathlib.Tactic.NormNum.ModEq
import Mathlib.Tactic.NormNum.NatLog
import Mathlib.Tactic.NormNum.NatSqrt
import Mathlib.Tactic.NormNum.Ordinal
import Mathlib.Tactic.NormNum.Parity
import Mathlib.Tactic.NormNum.RealSqrt
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.PontryaginDual
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.CWComplex.Classical.Basic
import Mathlib.Topology.Category.FinTopCat
import Mathlib.Topology.Category.Profinite.Nobeling.Span
import Mathlib.Topology.Category.TopCat.Monoidal
import Mathlib.Topology.ContinuousMap.CompactlySupported
import Mathlib.Topology.LocallyFinsupp
import Mathlib.Topology.Sets.Order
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
public import Definitions.Def_Submodule_LocalBox
import Definitions.Def_QuaternionAlgebra_Order_FiniteIdele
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
import Lean.Elab.Tactic.Do.LetElim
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
import Lean.Util.Profiler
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
namespace P2MW.S_QuaternionAlgebra_relIndex_eq_pow_of_forall_mem_iff_conj_diagonal_integral

set_option autoImplicit false

open scoped TensorProduct Quaternion
open IsDedekindDomain NumberField

namespace L1LocalIndexDiag

section IntModel

variable (v : HeightOneSpectrum (𝓞 ℚ))

noncomputable def intMatrixEmb :
    Matrix (Fin 2) (Fin 2) (v.adicCompletionIntegers ℚ) →+* Matrix (Fin 2) (Fin 2) (v.adicCompletion ℚ) :=
  (algebraMap (v.adicCompletionIntegers ℚ) (v.adicCompletion ℚ)).mapMatrix

theorem intMatrixEmb_apply (A : Matrix (Fin 2) (Fin 2) (v.adicCompletionIntegers ℚ)) (i j : Fin 2) :
    intMatrixEmb v A i j = ((A i j : v.adicCompletionIntegers ℚ) : v.adicCompletion ℚ) := rfl

theorem intMatrixEmb_injective : Function.Injective (intMatrixEmb v) := by
  intro A B hAB
  apply Matrix.ext
  intro i j
  have hij := congrFun (congrFun hAB i) j
  rw [intMatrixEmb_apply, intMatrixEmb_apply] at hij
  exact Subtype.ext hij

theorem exists_intMatrixEmb_eq_iff (M : Matrix (Fin 2) (Fin 2) (v.adicCompletion ℚ)) :
    (∃ A, intMatrixEmb v A = M) ↔ ∀ i j, M i j ∈ v.adicCompletionIntegers ℚ := by
  constructor
  · rintro ⟨A, rfl⟩ i j
    exact (A i j).2
  · intro hM
    refine ⟨Matrix.of fun i j => ⟨M i j, hM i j⟩, ?_⟩
    ext i j; rfl

theorem integral_mul {M N : Matrix (Fin 2) (Fin 2) (v.adicCompletion ℚ)}
    (hM : ∀ i j, M i j ∈ v.adicCompletionIntegers ℚ) (hN : ∀ i j, N i j ∈ v.adicCompletionIntegers ℚ) :
    ∀ i j, (M * N) i j ∈ v.adicCompletionIntegers ℚ := by
  obtain ⟨A, rfl⟩ := (exists_intMatrixEmb_eq_iff v M).mpr hM
  obtain ⟨B, rfl⟩ := (exists_intMatrixEmb_eq_iff v N).mpr hN
  rw [← map_mul]
  exact (exists_intMatrixEmb_eq_iff v _).mp ⟨A * B, rfl⟩

end IntModel

section Index

variable (v : HeightOneSpectrum (𝓞 ℚ))

def dvdEntrySubgroup (c : v.adicCompletionIntegers ℚ) : AddSubgroup (Matrix (Fin 2) (Fin 2) (v.adicCompletionIntegers ℚ)) where
  carrier := {X | c ∣ X 1 0}
  zero_mem' := by simp
  add_mem' {X Y} hX hY := by
    simp only [Set.mem_setOf_eq, Matrix.add_apply] at *
    exact dvd_add hX hY
  neg_mem' {X} hX := by
    simp only [Set.mem_setOf_eq, Matrix.neg_apply] at *
    exact (dvd_neg).mpr hX

theorem mem_dvdEntrySubgroup {c : v.adicCompletionIntegers ℚ} {X : Matrix (Fin 2) (Fin 2) (v.adicCompletionIntegers ℚ)} :
    X ∈ dvdEntrySubgroup v c ↔ c ∣ X 1 0 := Iff.rfl

theorem index_dvdEntrySubgroup_pow {ℓ : ℕ} (hℓ : ℓ.Prime) (hv : ((ℓ : ℕ) : 𝓞 ℚ) ∈ v.asIdeal) (n : ℕ) :
    (dvdEntrySubgroup v (((ℓ : ℕ) : v.adicCompletionIntegers ℚ) ^ n)).index = ℓ ^ n := by
  classical

  haveI : Fact (Nat.Prime (Rat.HeightOneSpectrum.primesEquiv v : ℕ)) := ⟨(Rat.HeightOneSpectrum.primesEquiv v).2⟩
  have hpℓ : ((Rat.HeightOneSpectrum.primesEquiv v : Nat.Primes) : ℕ) = ℓ := by
    show Rat.HeightOneSpectrum.natGenerator v = ℓ
    have hdvd : Rat.HeightOneSpectrum.natGenerator v ∣ ℓ := by
      rw [Rat.HeightOneSpectrum.natGenerator_dvd_iff]
      have := Ideal.mem_map_of_mem (Rat.IsIntegralClosure.intEquiv (𝓞 ℚ)) hv
      rwa [map_natCast] at this
    exact (Nat.prime_dvd_prime_iff_eq (Rat.HeightOneSpectrum.prime_natGenerator v) hℓ).mp hdvd
  subst hpℓ
  set p : ℕ := (Rat.HeightOneSpectrum.primesEquiv v : ℕ) with hp
  let e : v.adicCompletionIntegers ℚ ≃+* ℤ_[p] :=
    (Rat.HeightOneSpectrum.adicCompletionIntegers.padicIntEquiv v).toAlgEquiv.toRingEquiv
  let e' : v.adicCompletionIntegers ℚ →+* ℤ_[p] := e
  have he' : ∀ x, e' x = e x := fun x => rfl

  let π₁₀ : Matrix (Fin 2) (Fin 2) (v.adicCompletionIntegers ℚ) →+ v.adicCompletionIntegers ℚ :=
    { toFun := fun X => X 1 0
      map_zero' := rfl
      map_add' := fun X Y => rfl }
  let g : Matrix (Fin 2) (Fin 2) (v.adicCompletionIntegers ℚ) →+ ZMod (p ^ n) :=
    ((PadicInt.toZModPow n).toAddMonoidHom.comp e'.toAddMonoidHom).comp π₁₀
  have hg : ∀ X, g X = PadicInt.toZModPow n (e' (X 1 0)) := fun X => rfl
  have hsurj : Function.Surjective g := by
    intro z
    obtain ⟨y, rfl⟩ := ZMod.ringHom_surjective (PadicInt.toZModPow n) z
    refine ⟨Matrix.of fun i j => if i = 1 ∧ j = 0 then e.symm y else 0, ?_⟩
    rw [hg, Matrix.of_apply, if_pos ⟨rfl, rfl⟩, he', RingEquiv.apply_symm_apply]
  have hpcast : ((p : ℕ) : ℤ_[p]) = e' ((p : ℕ) : v.adicCompletionIntegers ℚ) := by
    rw [map_natCast]
  have hker : g.ker = dvdEntrySubgroup v (((p : ℕ) : v.adicCompletionIntegers ℚ) ^ n) := by
    ext X
    rw [AddMonoidHom.mem_ker, mem_dvdEntrySubgroup, hg, ← RingHom.mem_ker, PadicInt.ker_toZModPow,
      Ideal.mem_span_singleton, hpcast, ← map_pow, he', he']
    exact map_dvd_iff e
  rw [← hker, AddSubgroup.index_ker, AddMonoidHom.range_eq_top.mpr hsurj, AddSubgroup.card_top, Nat.card_zmod]

end Index

end L1LocalIndexDiag

open scoped Quaternion TensorProduct NumberField Pointwise in
open QuaternionAlgebra IsDedekindDomain NumberField L1LocalIndexDiag in
theorem solution
    {a b : ℚ} (hab : a ≠ 0 ∧ b ≠ 0) (v : HeightOneSpectrum (𝓞 ℚ)) {ℓ : ℕ} (hℓ : ℓ.Prime) (hv : ((ℓ : ℕ) : 𝓞 ℚ) ∈ v.asIdeal)
    (φ : ℍ[ℚ, a, b] ⊗[ℚ] v.adicCompletion ℚ ≃+* Matrix (Fin 2) (Fin 2) (v.adicCompletion ℚ))
    (hφ : ∀ r : v.adicCompletion ℚ,
      φ ((1 : ℍ[ℚ, a, b]) ⊗ₜ[ℚ] r) = r • (1 : Matrix (Fin 2) (Fin 2) (v.adicCompletion ℚ)))
    (A : AddSubgroup (ℍ[ℚ, a, b] ⊗[ℚ] v.adicCompletion ℚ))
    (hA : ∀ z : ℍ[ℚ, a, b] ⊗[ℚ] v.adicCompletion ℚ, z ∈ A ↔ ∀ i j, φ z i j ∈ v.adicCompletionIntegers ℚ)
    (k : GL (Fin 2) (v.adicCompletion ℚ))
    (hk : ∀ i j, (k : Matrix (Fin 2) (Fin 2) (v.adicCompletion ℚ)) i j ∈ v.adicCompletionIntegers ℚ)
    (hki : ∀ i j, ((k⁻¹ : GL (Fin 2) (v.adicCompletion ℚ)) : Matrix (Fin 2) (Fin 2) (v.adicCompletion ℚ)) i j ∈
      v.adicCompletionIntegers ℚ)
    (n : ℕ) (B : AddSubgroup (ℍ[ℚ, a, b] ⊗[ℚ] v.adicCompletion ℚ))
    (hB : ∀ z : ℍ[ℚ, a, b] ⊗[ℚ] v.adicCompletion ℚ, z ∈ B ↔
      (∀ i j, φ z i j ∈ v.adicCompletionIntegers ℚ) ∧
        ∀ i j, (Matrix.diagonal ![(1 : v.adicCompletion ℚ), (((ℓ : ℕ) : v.adicCompletion ℚ) ^ n)⁻¹] *
          ((k⁻¹ : GL (Fin 2) (v.adicCompletion ℚ)) : Matrix (Fin 2) (Fin 2) (v.adicCompletion ℚ)) * φ z *
          (k : Matrix (Fin 2) (Fin 2) (v.adicCompletion ℚ)) *
          Matrix.diagonal ![(1 : v.adicCompletion ℚ), ((ℓ : ℕ) : v.adicCompletion ℚ) ^ n]) i j ∈ v.adicCompletionIntegers ℚ) :
    B.relIndex A = ℓ ^ n := by
  classical

  set kM : Matrix (Fin 2) (Fin 2) (v.adicCompletion ℚ) := (k : Matrix (Fin 2) (Fin 2) (v.adicCompletion ℚ)) with hkM
  set kiM : Matrix (Fin 2) (Fin 2) (v.adicCompletion ℚ) :=
    ((k⁻¹ : GL (Fin 2) (v.adicCompletion ℚ)) : Matrix (Fin 2) (Fin 2) (v.adicCompletion ℚ)) with hkiM
  have hkk : kM * kiM = 1 := by rw [hkM, hkiM]; exact Units.mul_inv k
  have hkk' : kiM * kM = 1 := by rw [hkM, hkiM]; exact Units.inv_mul k
  set Dinv : Matrix (Fin 2) (Fin 2) (v.adicCompletion ℚ) :=
    Matrix.diagonal ![(1 : v.adicCompletion ℚ), (((ℓ : ℕ) : v.adicCompletion ℚ) ^ n)⁻¹] with hDinv
  set D : Matrix (Fin 2) (Fin 2) (v.adicCompletion ℚ) :=
    Matrix.diagonal ![(1 : v.adicCompletion ℚ), ((ℓ : ℕ) : v.adicCompletion ℚ) ^ n] with hD
  have hℓK : ((ℓ : ℕ) : v.adicCompletion ℚ) ≠ 0 := by
    rw [← map_natCast (algebraMap ℚ (v.adicCompletion ℚ)) ℓ]
    exact (map_ne_zero _).mpr (Nat.cast_ne_zero.mpr hℓ.ne_zero)
  have hℓnK : (((ℓ : ℕ) : v.adicCompletion ℚ) ^ n) ≠ 0 := pow_ne_zero _ hℓK
  have hℓO : ((ℓ : ℕ) : v.adicCompletion ℚ) ∈ v.adicCompletionIntegers ℚ := natCast_mem _ ℓ
  have hℓnO : (((ℓ : ℕ) : v.adicCompletion ℚ) ^ n) ∈ v.adicCompletionIntegers ℚ := pow_mem hℓO n

  let ψ : ℍ[ℚ, a, b] ⊗[ℚ] v.adicCompletion ℚ →+ Matrix (Fin 2) (Fin 2) (v.adicCompletion ℚ) :=
    (AddMonoidHom.mulRight kM).comp ((AddMonoidHom.mulLeft kiM).comp φ.toAddMonoidHom)
  have hψ : ∀ z, ψ z = kiM * φ z * kM := fun z => rfl
  have hψinj : Function.Injective ψ := by
    intro z w hzw
    rw [hψ, hψ] at hzw
    have : kM * (kiM * φ z * kM) * kiM = kM * (kiM * φ w * kM) * kiM := by rw [hzw]
    simp only [mul_assoc, hkk] at this
    rw [mul_one, mul_one, ← mul_assoc, ← mul_assoc, hkk, one_mul, one_mul] at this
    exact φ.injective this

  set L : AddSubgroup (Matrix (Fin 2) (Fin 2) (v.adicCompletion ℚ)) :=
    (⊤ : AddSubgroup (Matrix (Fin 2) (Fin 2) (v.adicCompletionIntegers ℚ))).map (intMatrixEmb v).toAddMonoidHom with hLdef
  have hL : ∀ M, M ∈ L ↔ ∀ i j, M i j ∈ v.adicCompletionIntegers ℚ := by
    intro M
    rw [← exists_intMatrixEmb_eq_iff, hLdef, AddSubgroup.mem_map]
    constructor
    · rintro ⟨A, -, rfl⟩; exact ⟨A, rfl⟩
    · rintro ⟨A, rfl⟩; exact ⟨A, trivial, rfl⟩

  have hAL : A.map ψ = L := by
    ext M
    rw [AddSubgroup.mem_map, hL]
    constructor
    · rintro ⟨z, hz, rfl⟩
      rw [hψ]
      exact integral_mul v (integral_mul v hki ((hA z).mp hz)) hk
    · intro hM
      refine ⟨φ.symm (kM * M * kiM), (hA _).mpr ?_, ?_⟩
      · rw [RingEquiv.apply_symm_apply]
        exact integral_mul v (integral_mul v hk hM) hki
      · rw [hψ, RingEquiv.apply_symm_apply]
        simp only [mul_assoc]
        rw [hkk', mul_one, ← mul_assoc, hkk', one_mul]

  have hdiag : ∀ (M : Matrix (Fin 2) (Fin 2) (v.adicCompletion ℚ)) (i j : Fin 2),
      (Dinv * M * D) i j = (![(1 : v.adicCompletion ℚ), (((ℓ : ℕ) : v.adicCompletion ℚ) ^ n)⁻¹] i) * M i j *
        (![(1 : v.adicCompletion ℚ), ((ℓ : ℕ) : v.adicCompletion ℚ) ^ n] j) := by
    intro M i j
    rw [hDinv, hD, Matrix.mul_diagonal, Matrix.diagonal_mul]
  have hcond : ∀ X : Matrix (Fin 2) (Fin 2) (v.adicCompletionIntegers ℚ),
      (∀ i j, (Dinv * intMatrixEmb v X * D) i j ∈ v.adicCompletionIntegers ℚ) ↔
        (((ℓ : ℕ) : v.adicCompletionIntegers ℚ) ^ n) ∣ X 1 0 := by
    intro X
    have hent : ∀ i j, intMatrixEmb v X i j = ((X i j : v.adicCompletionIntegers ℚ) : v.adicCompletion ℚ) :=
      fun i j => rfl
    constructor
    · intro h
      have h10 := h 1 0
      rw [hdiag, hent] at h10
      simp only [Matrix.cons_val_one, Matrix.head_cons, Matrix.cons_val_zero, mul_one] at h10
      refine ⟨⟨_, h10⟩, Subtype.ext ?_⟩
      have e1 : ((((((ℓ : ℕ) : v.adicCompletionIntegers ℚ) ^ n) * ⟨_, h10⟩ : v.adicCompletionIntegers ℚ)) :
          v.adicCompletion ℚ) = (((ℓ : ℕ) : v.adicCompletion ℚ) ^ n) *
            ((((ℓ : ℕ) : v.adicCompletion ℚ) ^ n)⁻¹ * ((X 1 0 : v.adicCompletionIntegers ℚ) : v.adicCompletion ℚ)) := by
        push_cast
        rfl
      rw [e1, ← mul_assoc, mul_inv_cancel₀ hℓnK, one_mul]
    · rintro ⟨T, hT⟩ i j
      rw [hdiag, hent]
      have hX10 : ((X 1 0 : v.adicCompletionIntegers ℚ) : v.adicCompletion ℚ) =
          (((ℓ : ℕ) : v.adicCompletion ℚ) ^ n) * ((T : v.adicCompletionIntegers ℚ) : v.adicCompletion ℚ) := by
        have h' := congrArg (fun z : v.adicCompletionIntegers ℚ => (z : v.adicCompletion ℚ)) hT
        push_cast at h'
        exact h'
      fin_cases i <;> fin_cases j
      · simp only [Fin.zero_eta, Matrix.cons_val_zero, one_mul, mul_one]
        exact (X 0 0).2
      · simp only [Fin.zero_eta, Fin.isValue, Fin.mk_one, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_fin_one, one_mul]
        exact mul_mem (X 0 1).2 hℓnO
      · simp only [Fin.mk_one, Fin.isValue, Fin.zero_eta, Matrix.cons_val_one, Matrix.cons_val_zero,
          Matrix.cons_val_fin_one, mul_one]
        rw [hX10, ← mul_assoc, inv_mul_cancel₀ hℓnK, one_mul]
        exact T.2
      · simp only [Fin.mk_one, Fin.isValue, Matrix.cons_val_one, Matrix.head_cons, Matrix.cons_val_zero]
        rw [mul_comm, ← mul_assoc, mul_inv_cancel₀ hℓnK, one_mul]
        exact (X 1 1).2

  have hBE : B.map ψ = (dvdEntrySubgroup v (((ℓ : ℕ) : v.adicCompletionIntegers ℚ) ^ n)).map
      (intMatrixEmb v).toAddMonoidHom := by
    ext M
    rw [AddSubgroup.mem_map, AddSubgroup.mem_map]
    constructor
    · rintro ⟨z, hz, rfl⟩
      obtain ⟨hz1, hz2⟩ := (hB z).mp hz
      have hint : ∀ i j, ψ z i j ∈ v.adicCompletionIntegers ℚ := by
        rw [hψ]; exact integral_mul v (integral_mul v hki hz1) hk
      obtain ⟨X, hX⟩ := (exists_intMatrixEmb_eq_iff v _).mpr hint
      refine ⟨X, (mem_dvdEntrySubgroup v).mpr ((hcond X).mp ?_), hX⟩
      intro i j
      rw [hX, hψ]
      have := hz2 i j
      rwa [show Dinv * kiM * φ z * kM * D = Dinv * (kiM * φ z * kM) * D from by simp only [mul_assoc]] at this
    · rintro ⟨X, hX, rfl⟩
      rw [mem_dvdEntrySubgroup] at hX
      have hM : ∀ i j, intMatrixEmb v X i j ∈ v.adicCompletionIntegers ℚ := fun i j => (X i j).2
      refine ⟨φ.symm (kM * intMatrixEmb v X * kiM), (hB _).mpr ⟨?_, ?_⟩, ?_⟩
      · rw [RingEquiv.apply_symm_apply]
        exact integral_mul v (integral_mul v hk hM) hki
      · intro i j
        rw [RingEquiv.apply_symm_apply,
          show Dinv * kiM * (kM * intMatrixEmb v X * kiM) * kM * D = Dinv * intMatrixEmb v X * D from by
            simp only [mul_assoc]
            rw [← mul_assoc kiM kM D, hkk', one_mul, ← mul_assoc kiM kM, hkk', one_mul]]
        exact (hcond X).mpr hX i j
      · show ψ (φ.symm (kM * intMatrixEmb v X * kiM)) = intMatrixEmb v X
        rw [hψ, RingEquiv.apply_symm_apply]
        simp only [mul_assoc]
        rw [hkk', mul_one, ← mul_assoc, hkk', one_mul]

  rw [← AddSubgroup.relIndex_map_map_of_injective B A hψinj, hAL, hBE, hLdef,
    AddSubgroup.relIndex_map_map_of_injective _ _ (intMatrixEmb_injective v), AddSubgroup.relIndex_top_right]
  exact index_dvdEntrySubgroup_pow v hℓ hv n
