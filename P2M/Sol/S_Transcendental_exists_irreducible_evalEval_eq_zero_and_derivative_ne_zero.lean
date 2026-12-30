module
import Batteries.Data.NameSet
import Mathlib.Algebra.AffineMonoid.Basic
import Mathlib.Algebra.Category.AlgCat.Limits
import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Field.Shrink
import Mathlib.Algebra.Field.ULift
import Mathlib.Algebra.GCDMonoid.PUnit
import Mathlib.Algebra.Lie.UniversalEnveloping
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.QuadraticAlgebra.Basic
import Mathlib.Algebra.Quandle
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Algebra.Ring.WithZero
import Mathlib.Algebra.RingQuot
import Mathlib.Algebra.SkewMonoidAlgebra.Basic
import Mathlib.Algebra.Tropical.Basic
import Mathlib.AlgebraicGeometry.EllipticCurve.Affine.Point
import Mathlib.AlgebraicGeometry.FunctionField
import Mathlib.AlgebraicGeometry.ValuativeCriterion
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.Multiplier
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.LocallyConvex.WeakOperatorTopology
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.Normed.Lp.lpSpace
import Mathlib.Analysis.Real.Hyperreal
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Enumerative.IncidenceAlgebra
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Computability.Language
import Mathlib.Data.BitVec
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Ordmap.Ordset
import Mathlib.FieldTheory.Finite.Extension
import Mathlib.FieldTheory.IntermediateField.ExtendRight
import Mathlib.FieldTheory.PerfectClosure
import Mathlib.FieldTheory.PurelyInseparable.AdjoinPthRoots
import Mathlib.FieldTheory.RatFunc.Valuation
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Manifold.DerivationBundle
import Mathlib.GroupTheory.IsPerfect
import Mathlib.LinearAlgebra.CliffordAlgebra.Basic
import Mathlib.LinearAlgebra.FreeProduct.Basic
import Mathlib.LinearAlgebra.Matrix.WithConv
public import Mathlib.LinearAlgebra.SymmetricAlgebra.Basis
public import Mathlib.LinearAlgebra.TensorAlgebra.Basis
import Mathlib.LinearAlgebra.TensorProduct.Graded.Internal
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.ModelTheory.ElementaryMaps
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
public import Mathlib.NumberTheory.NumberField.AdeleRing
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.NumberTheory.Zsqrtd.Basic
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.Types.Arithmetic
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.AdicCompletion.Algebra
public import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Extension.Presentation.Core
import Mathlib.RingTheory.GradedAlgebra.TensorProduct
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LaurentSeries
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.NormalClosure
import Mathlib.RingTheory.Perfection
import Mathlib.RingTheory.PiTensorProduct
import Mathlib.RingTheory.Polynomial.UniversalFactorizationRing
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.Valuation.AlgebraInstances
import Mathlib.RingTheory.WittVector.IsPoly
import Mathlib.SetTheory.Ordinal.Notation
import Mathlib.SetTheory.ZFC.Basic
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
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Category.TopCat.Monoidal
import Mathlib.Topology.LocallyConstant.Algebra
import Std.Data.ExtHashSet.Basic
import Std.Data.ExtTreeSet.Basic
import Std.Http.Data.Headers
import Std.Time.DateTime.Timestamp
import Batteries.Control.Nondet.Basic
import Lean.Meta.Tactic.Rewrite
import Mathlib.Algebra.AddConstMap.Basic
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.CharP.Pi
import Mathlib.Algebra.CharP.Subring
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
import Mathlib.Algebra.Lie.OfAssociative
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Order.Ring.StandardPart
import Mathlib.Algebra.QuadraticAlgebra.Defs
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.Algebra.Star.LinearMap
import Mathlib.AlgebraicGeometry.EllipticCurve.Affine.Formula
import Mathlib.AlgebraicGeometry.Morphisms.Immersion
import Mathlib.AlgebraicGeometry.Morphisms.Proper
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Order
import Mathlib.Analysis.CStarAlgebra.Module.Constructions
import Mathlib.Analysis.CStarAlgebra.SpecialFunctions.PosPart
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Field.Dense
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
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
import Mathlib.Data.Ordering.Lemmas
import Mathlib.Data.Ordmap.Invariants
import Mathlib.FieldTheory.RatFunc.Degree
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.Geometry.Manifold.Algebra.SmoothFunctions
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.FreeAlgebra
import Mathlib.LinearAlgebra.FreeModule.Norm
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.LinearAlgebra.QuadraticForm.IsometryEquiv
import Mathlib.LinearAlgebra.SymmetricAlgebra.Basic
import Mathlib.LinearAlgebra.TensorAlgebra.ToTensorPower
import Mathlib.LinearAlgebra.TensorProduct.Decomposition
import Mathlib.LinearAlgebra.TensorProduct.Graded.External
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.MeasureTheory.Measure.FiniteMeasure
import Mathlib.ModelTheory.Substructures
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.InfiniteAdeleRing
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Padics.PadicNumbers
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Filter.FilterProduct
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Types.Defs
import Mathlib.RepresentationTheory.Homological.GroupCohomology.Basic
import Mathlib.RepresentationTheory.Invariants
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Binomial
import Mathlib.RingTheory.ClassGroup.Basic
import Mathlib.RingTheory.DedekindDomain.FiniteAdeleRing
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.GradedAlgebra.AlgHom
import Mathlib.RingTheory.HahnSeries.PowerSeries
import Mathlib.RingTheory.HahnSeries.Summable
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.MvPolynomial
import Mathlib.RingTheory.Polynomial.IsIntegral
import Mathlib.RingTheory.Polynomial.Resultant.Basic
import Mathlib.RingTheory.PowerSeries.Inverse
import Mathlib.RingTheory.PowerSeries.Trunc
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.RingHom.Injective
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.Smooth.StandardSmoothCotangent
import Mathlib.RingTheory.Valuation.LocalSubring
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.SetTheory.Ordinal.Principal
import Mathlib.SetTheory.ZFC.PSet
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.Polynomial.Core
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Std.Data.ExtHashMap.Basic
import Std.Data.ExtTreeMap.Basic
import Std.Data.TreeSet.AdditionalOperations
import Std.Http.Data.Headers.Basic
import Std.Internal.Do
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Std.Time.DateTime.WallTime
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
import all Mathlib.Algebra.AddConstMap.Equiv
import all Mathlib.Algebra.Algebra.Spectrum.Quasispectrum
import all Mathlib.Algebra.Algebra.Unitization
import all Mathlib.Algebra.DirectSum.Ring
import all Mathlib.Algebra.Expr
import all Mathlib.Algebra.FreeAlgebra
import all Mathlib.Algebra.Group.End
import all Mathlib.Algebra.Group.Hom.Defs
import all Mathlib.Algebra.Group.WithOne.Defs
import all Mathlib.Algebra.GroupWithZero.Associated
import all Mathlib.Algebra.MonoidAlgebra.Defs
import all Mathlib.Algebra.Notation.Pi.Defs
import all Mathlib.Algebra.Notation.Prod
import all Mathlib.Algebra.Opposites
import all Mathlib.Algebra.Order.Interval.Set.Instances
import all Mathlib.Algebra.Polynomial.Basic
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_Transcendental_exists_irreducible_evalEval_eq_zero_and_derivative_ne_zero

set_option autoImplicit false
set_option maxHeartbeats 800000
set_option synthInstance.maxHeartbeats 80000

open Polynomial
open scoped Polynomial.Bivariate

namespace G1

variable {K F : Type*} [Field K] [Field F] [Algebra K F]

theorem exists_ne_zero_and_aevalAeval_eq_zero {z : F} (hz : Transcendental K z)
    [Algebra.IsAlgebraic (Algebra.adjoin K {z}) F] (y : F) :
    ∃ P : K[X][Y], P ≠ 0 ∧ aevalAeval z y P = 0 := by
  obtain ⟨p, hp0, hp⟩ := Algebra.IsAlgebraic.isAlgebraic (R := Algebra.adjoin K {z}) y
  set e : K[X] ≃ₐ[K] Algebra.adjoin K {z} := Polynomial.algEquivOfTranscendental K z hz with he
  have hcoe : ∀ a : Algebra.adjoin K {z}, aeval z (e.symm a) = (a : F) := by
    intro a
    conv_rhs => rw [← e.apply_symm_apply a]
    rw [he, Polynomial.algEquivOfTranscendental_apply]
    simp
  refine ⟨Polynomial.mapAlgEquiv e.symm p, (EmbeddingLike.map_ne_zero_iff).mpr hp0, ?_⟩
  rw [aeval_def] at hp

  have key : ∀ q : (Algebra.adjoin K {z})[X],
      aevalAeval z y (Polynomial.mapAlgEquiv e.symm q) = eval₂ (algebraMap _ F) y q := by
    intro q
    induction q using Polynomial.induction_on' with
    | add p q hp hq => rw [map_add, map_add, eval₂_add, hp, hq]
    | monomial n a =>
      rw [← C_mul_X_pow_eq_monomial, eval₂_mul, eval₂_C, eval₂_X_pow]
      simp only [coe_mapAlgEquiv, map_C, map_X, map_mul, map_pow, aevalAeval_C, aevalAeval_Y]
      congr 1
      convert hcoe a using 2 <;> rfl
  rw [key, hp]

theorem exists_irreducible_aevalAeval_eq_zero_derivative_ne_zero [CharZero K]
    {z : F} (hz : Transcendental K z) [Algebra.IsAlgebraic (Algebra.adjoin K {z}) F] (y : F) :
    ∃ G : K[X][Y], Irreducible G ∧ aevalAeval z y G = 0 ∧ aevalAeval z y (derivative G) ≠ 0 := by
  classical

  have hex : ∃ n : ℕ, ∃ Q : K[X][Y], Q ≠ 0 ∧ aevalAeval z y Q = 0 ∧ Q.natDegree = n := by
    obtain ⟨P, hP0, hP⟩ := exists_ne_zero_and_aevalAeval_eq_zero hz y
    exact ⟨_, P, hP0, hP, rfl⟩
  obtain ⟨G₀, hG₀0, hG₀, hdeg⟩ := Nat.find_spec hex
  have hmin : ∀ Q : K[X][Y], Q ≠ 0 → aevalAeval z y Q = 0 → G₀.natDegree ≤ Q.natDegree := by
    intro Q hQ0 hQ
    rw [hdeg]
    exact Nat.find_min' hex ⟨Q, hQ0, hQ, rfl⟩

  have hinj : Function.Injective (aeval z : K[X] →ₐ[K] F) := transcendental_iff_injective.mp hz
  have haevalC : ∀ c : K[X], aevalAeval z y (C c) = aeval z c := fun c => aevalAeval_C z y c

  set G : K[X][Y] := G₀.primPart with hGdef
  have hGdeg : G.natDegree = G₀.natDegree := natDegree_primPart G₀
  have hc0 : G₀.content ≠ 0 := by rwa [Ne, content_eq_zero_iff]
  have hG : aevalAeval z y G = 0 := by
    have h1 : aevalAeval z y G₀ = aevalAeval z y (C G₀.content) * aevalAeval z y G := by
      rw [← map_mul, ← eq_C_content_mul_primPart]
    rw [hG₀, haevalC] at h1
    have h2 : aeval z G₀.content ≠ 0 := by
      intro h; exact hc0 (hinj (by simpa using h))
    exact (mul_eq_zero.mp h1.symm).resolve_left h2
  have hG0 : G ≠ 0 := by
    intro h; apply hG₀0
    rw [eq_C_content_mul_primPart G₀, ← hGdef, h, mul_zero]
  have hprim : G.IsPrimitive := isPrimitive_primPart G₀
  have hminG : ∀ Q : K[X][Y], Q ≠ 0 → aevalAeval z y Q = 0 → G.natDegree ≤ Q.natDegree := by
    intro Q hQ0 hQ; rw [hGdeg]; exact hmin Q hQ0 hQ

  have hpos : G.natDegree ≠ 0 := by
    intro h0
    have hGC : G = C (G.coeff 0) := eq_C_of_natDegree_eq_zero h0
    have : aeval z (G.coeff 0) = 0 := by rw [← haevalC, ← hGC, hG]
    have hc : G.coeff 0 = 0 := hinj (by simpa using this)
    exact hG0 (by rw [hGC, hc, map_zero])
  refine ⟨G, ?_, hG, ?_⟩
  ·
    refine irreducible_iff.mpr ⟨?_, ?_⟩
    · intro hu
      exact hpos (natDegree_eq_zero_of_isUnit hu)
    · intro a b hab
      have ha0 : a ≠ 0 := by rintro rfl; exact hG0 (hab)
      have hb0 : b ≠ 0 := by rintro rfl; exact hG0 (by simpa using hab)
      have hdegab : G.natDegree = a.natDegree + b.natDegree := by rw [hab, natDegree_mul ha0 hb0]
      have hzero : aevalAeval z y a = 0 ∨ aevalAeval z y b = 0 := by
        rw [← mul_eq_zero, ← map_mul, ← hab, hG]
      rcases hzero with h | h
      ·
        right
        have hb : b.natDegree = 0 := by have := hminG a ha0 h; omega
        rw [eq_C_of_natDegree_eq_zero hb]
        refine (hprim (b.coeff 0) ?_).map C
        rw [hab, eq_C_of_natDegree_eq_zero hb]
        simp
      · left
        have ha : a.natDegree = 0 := by have := hminG b hb0 h; omega
        rw [eq_C_of_natDegree_eq_zero ha]
        refine (hprim (a.coeff 0) ?_).map C
        rw [hab, eq_C_of_natDegree_eq_zero ha]
        simp
  ·
    intro hder
    have hd0 : derivative G ≠ 0 := by
      intro h
      exact hpos (natDegree_eq_zero_of_derivative_eq_zero h)
    have hlt : (derivative G).natDegree < G.natDegree := natDegree_derivative_lt hpos
    have := hminG _ hd0 hder
    omega

theorem main [CharZero K] (htr : Cardinal.lift.{0} (Algebra.trdeg K F) ≤ 1)
    {z : F} (hz : Transcendental K z) (y : F) :
    ∃ G : K[X][Y], Irreducible G ∧ aevalAeval z y G = 0 ∧ aevalAeval z y (derivative G) ≠ 0 := by
  have hind : AlgebraicIndependent K ![z] := algebraicIndependent_iff_transcendental.mpr hz
  have hb : IsTranscendenceBasis K ![z] :=
    hind.isTranscendenceBasis_of_lift_trdeg_le_of_finite (htr)
  have halg : Algebra.IsAlgebraic (Algebra.adjoin K (Set.range ![z])) F := hb.isAlgebraic
  rw [Matrix.range_cons_empty] at halg
  exact exists_irreducible_aevalAeval_eq_zero_derivative_ne_zero hz y

end G1

namespace G1

variable {K F : Type*} [Field K] [Field F] [Algebra K F]

theorem evalEval_map_mapRingHom_eq_aevalAeval (z y : F) (G : K[X][Y]) :
    (G.map (mapRingHom (algebraMap K F))).evalEval z y = aevalAeval z y G := by
  induction G using Polynomial.induction_on' with
  | add p q hp hq => simp only [Polynomial.map_add, evalEval_add, map_add, hp, hq]
  | monomial n a =>
    rw [← C_mul_X_pow_eq_monomial]
    simp only [Polynomial.map_mul, Polynomial.map_pow, Polynomial.map_C, Polynomial.map_X,
      coe_mapRingHom, evalEval_mul, evalEval_pow, evalEval_C, evalEval_X, eval_map, map_mul,
      map_pow, aevalAeval_C, aevalAeval_Y, aeval_def]

end G1

theorem G1.exists_irreducible_evalEval_eq_zero_and_derivative_ne_zero_of_trdeg_le_one
    {K F : Type*} [Field K] [Field F] [Algebra K F] [CharZero K]
    (hF : Algebra.trdeg K F ≤ 1) {z : F} (hz : Transcendental K z) (y : F) :
    ∃ G : Polynomial (Polynomial K), Irreducible G ∧
      (G.map (Polynomial.mapRingHom (algebraMap K F))).evalEval z y = 0 ∧
      ((Polynomial.derivative G).map (Polynomial.mapRingHom (algebraMap K F))).evalEval z y ≠ 0 := by
  simp_rw [G1.evalEval_map_mapRingHom_eq_aevalAeval]
  refine G1.main ?_ hz y
  simpa using hF

theorem solution
    {K F : Type*} [Field K] [Field F] [Algebra K F] [CharZero K]
    (x₀ : F) [FiniteDimensional (IntermediateField.adjoin K ({x₀} : Set F)) F]
    {z : F} (hz : Transcendental K z) (y : F) :
    ∃ G : Polynomial (Polynomial K), Irreducible G ∧
      (G.map (Polynomial.mapRingHom (algebraMap K F))).evalEval z y = 0 ∧
      ((Polynomial.derivative G).map (Polynomial.mapRingHom (algebraMap K F))).evalEval z y ≠ 0 := by
  have h1 : Algebra.IsAlgebraic (IntermediateField.adjoin K ({x₀} : Set F)) F :=
    Algebra.IsAlgebraic.of_finite _ F
  have h2 : Algebra.IsAlgebraic (Algebra.adjoin K ({x₀} : Set F)) F :=
    IntermediateField.isAlgebraic_adjoin_iff_top.mp h1
  have h3 : Algebra.trdeg K F ≤ 1 := by
    simpa using Algebra.IsAlgebraic.trdeg_le_cardinalMk K ({x₀} : Set F)
  exact G1.exists_irreducible_evalEval_eq_zero_and_derivative_ne_zero_of_trdeg_le_one h3 hz y

