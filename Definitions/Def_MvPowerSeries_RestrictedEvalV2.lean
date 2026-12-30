module
import Batteries.Data.NameSet
import Batteries.Recycling.RBTree.Basic
import Mathlib.Algebra.Category.AlgCat.Limits
import Mathlib.Algebra.Category.ModuleCat.Presheaf.Monoidal
import Mathlib.Algebra.Colimit.Ring
import Mathlib.Algebra.Group.Submonoid.Saturation
import Mathlib.Algebra.Lie.UniversalEnveloping
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.StandardPart
import Mathlib.Algebra.Order.UpperLower
import Mathlib.Algebra.QuadraticAlgebra.Defs
import Mathlib.Algebra.Quandle
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Algebra.Ring.WithZero
import Mathlib.Algebra.RingQuot
import Mathlib.Algebra.SkewMonoidAlgebra.Basic
import Mathlib.Algebra.Symmetrized
import Mathlib.Algebra.Tropical.Basic
import Mathlib.AlgebraicGeometry.EllipticCurve.Affine.Point
import Mathlib.AlgebraicGeometry.FunctionField
import Mathlib.AlgebraicGeometry.Group.Affine
import Mathlib.AlgebraicGeometry.ProjectiveSpectrum.StructureSheaf
import Mathlib.AlgebraicGeometry.ValuativeCriterion
import Mathlib.AlgebraicTopology.SimplicialComplex.Basic
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.AperiodicOrder.Delone.Basic
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.Multiplier
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Convex.Body
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.LocallyConvex.WeakOperatorTopology
import Mathlib.Analysis.Normed.Field.UnitBall
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.Normed.Lp.lpSpace
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Groupoid.Subgroupoid
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Monoidal.Skeleton
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Subobject.Lattice
import Mathlib.Combinatorics.Configuration
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Enumerative.IncidenceAlgebra
import Mathlib.Combinatorics.Quiver.Subquiver
import Mathlib.Combinatorics.SimpleGraph.Finsubgraph
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Combinatorics.Tiling.Tile
import Mathlib.Computability.Language
import Mathlib.Computability.PartrecCode
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.FinEnum
import Mathlib.Data.Finmap
import Mathlib.Data.Finsupp.Pointwise
import Mathlib.Data.Holor
import Mathlib.Data.Matrix.DMatrix
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Num.ZNum
import Mathlib.Data.Ordmap.Ordset
import Mathlib.Data.PNat.Factors
import Mathlib.Data.Semiquot
import Mathlib.Data.UInt
import Mathlib.Data.WSeq.Basic
import Mathlib.FieldTheory.Finite.Extension
import Mathlib.FieldTheory.IntermediateField.ExtendRight
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.FieldTheory.PerfectClosure
import Mathlib.FieldTheory.PurelyInseparable.AdjoinPthRoots
import Mathlib.FieldTheory.RatFunc.Valuation
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Euclidean.Sphere.Basic
import Mathlib.Geometry.Manifold.DerivationBundle
import Mathlib.Geometry.Manifold.Sheaf.Smooth
import Mathlib.GroupTheory.IsPerfect
import Mathlib.InformationTheory.Hamming
import Mathlib.LinearAlgebra.CliffordAlgebra.Equivs
import Mathlib.LinearAlgebra.FreeProduct.Basic
import Mathlib.LinearAlgebra.Matrix.WithConv
import Mathlib.LinearAlgebra.SymmetricAlgebra.Basic
import Mathlib.LinearAlgebra.TensorPower.Symmetric
import Mathlib.LinearAlgebra.TensorProduct.Graded.Internal
import Mathlib.MeasureTheory.Measure.FiniteMeasure
import Mathlib.ModelTheory.ElementarySubstructures
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Dioph
import Mathlib.NumberTheory.HeckeRing.Defs
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
public import Mathlib.NumberTheory.NumberField.AdeleRing
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.Padics.PadicIntegers
import Mathlib.NumberTheory.RamificationInertia.Basic
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.NumberTheory.Zsqrtd.GaussianInt
import Mathlib.Order.Booleanisation
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.CompleteSublattice
import Mathlib.Order.Heyting.Regular
import Mathlib.Order.Nucleus
import Mathlib.Order.Shrink
import Mathlib.Order.Types.Arithmetic
import Mathlib.Probability.Kernel.Defs
import Mathlib.Probability.Process.Filtration
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.Bialgebra.GroupLike
import Mathlib.RingTheory.DedekindDomain.Instances
import Mathlib.RingTheory.DividedPowers.SubDPIdeal
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Extension.Presentation.Core
public import Mathlib.RingTheory.FormalGroup.Basic
import Mathlib.RingTheory.GradedAlgebra.TensorProduct
public import Mathlib.RingTheory.LaurentSeries
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.MvPolynomial.IrreducibleQuadratic
import Mathlib.RingTheory.NormalClosure
import Mathlib.RingTheory.Perfectoid.BDeRham
import Mathlib.RingTheory.PiTensorProduct
import Mathlib.RingTheory.Polynomial.UniversalFactorizationRing
import Mathlib.RingTheory.PolynomialLaw.Basic
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.Valuation.AlgebraInstances
import Mathlib.RingTheory.Valuation.Extension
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
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Category.TopCat.Monoidal
import Mathlib.Topology.ContinuousMap.CompactlySupported
import Mathlib.Topology.LocallyConstant.Algebra
import Mathlib.Topology.LocallyFinsupp
import Mathlib.Topology.Sets.Order
import Mathlib.Topology.UniformSpace.CompareReals
import Std.Data.ExtHashSet.Basic
import Std.Data.ExtTreeSet.Basic
import Std.Data.TreeSet.Raw.Basic
import Std.Http.Data.Headers
import Std.Sat.AIG.Basic
import Std.Sat.CNF.Basic
import Std.Tactic.BVDecide.Normalize.Prop
import Std.Time.DateTime.Timestamp
import Batteries.Control.Nondet.Basic
import Mathlib.Algebra.Category.CommHopfAlgCat
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Closed
import Mathlib.Algebra.Category.ModuleCat.Presheaf.Colimits
import Mathlib.Algebra.DualNumber
import Mathlib.Algebra.Group.Action.Pointwise.Set.Finite
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Jordan.Basic
import Mathlib.Algebra.MvPolynomial.NoZeroDivisors
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Ring.Archimedean
import Mathlib.Algebra.QuaternionBasis
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.Algebra.Ring.Subring.Order
import Mathlib.Algebra.Star.LinearMap
import Mathlib.AlgebraicGeometry.EllipticCurve.Affine.Formula
import Mathlib.AlgebraicGeometry.Morphisms.Immersion
import Mathlib.AlgebraicGeometry.Morphisms.Proper
import Mathlib.AlgebraicGeometry.ProjectiveSpectrum.Topology
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Order
import Mathlib.Analysis.CStarAlgebra.Module.Constructions
import Mathlib.Analysis.CStarAlgebra.SpecialFunctions.PosPart
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Convex.StrictConvexBetween
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Affine.Convex
import Mathlib.Analysis.Normed.Field.Dense
import Mathlib.Analysis.Normed.Group.BallSphere
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.Groupoid.Basic
import Mathlib.CategoryTheory.Groupoid.VertexGroup
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Subobject.FactorThru
import Mathlib.CategoryTheory.Subobject.WellPowered
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.Hall.Basic
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Computability.Partrec
import Mathlib.Computability.TuringMachine.StackTuringMachine
import Mathlib.Data.BitVec
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.List.AList
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Data.Ordering.Lemmas
import Mathlib.Data.Ordmap.Invariants
import Mathlib.Data.Seq.Basic
import Mathlib.Data.Vector3
import Mathlib.FieldTheory.RatFunc.Degree
import Mathlib.Geometry.Euclidean.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.Geometry.Manifold.Algebra.SmoothFunctions
import Mathlib.Geometry.Manifold.Sheaf.Basic
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Commensurable
import Mathlib.GroupTheory.DoubleCoset
import Mathlib.GroupTheory.Nilpotent
import Mathlib.LinearAlgebra.CliffordAlgebra.Star
import Mathlib.LinearAlgebra.FreeModule.Norm
import Mathlib.LinearAlgebra.Projectivization.Constructions
import Mathlib.LinearAlgebra.QuadraticForm.Prod
import Mathlib.LinearAlgebra.TensorAlgebra.ToTensorPower
import Mathlib.LinearAlgebra.TensorProduct.Decomposition
import Mathlib.LinearAlgebra.TensorProduct.Graded.External
import Mathlib.MeasureTheory.Constructions.Cylinders
import Mathlib.MeasureTheory.Function.ConditionalExpectation.Real
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.MeasureTheory.MeasurableSpace.PreorderRestrict
import Mathlib.MeasureTheory.Measure.HasOuterApproxClosed
import Mathlib.ModelTheory.Definability
import Mathlib.ModelTheory.ElementaryMaps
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
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Quotient
import Mathlib.Order.Types.Defs
import Mathlib.Order.UpperLower.Relative
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RingTheory.Binomial
import Mathlib.RingTheory.ClassGroup.Basic
import Mathlib.RingTheory.Coalgebra.GroupLike
import Mathlib.RingTheory.DedekindDomain.FiniteAdeleRing
import Mathlib.RingTheory.DedekindDomain.PID
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.DividedPowers.DPMorphism
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.FreeCommRing
import Mathlib.RingTheory.GradedAlgebra.AlgHom
import Mathlib.RingTheory.GradedAlgebra.HomogeneousLocalization
import Mathlib.RingTheory.HahnSeries.PowerSeries
import Mathlib.RingTheory.HahnSeries.Summable
import Mathlib.RingTheory.Perfectoid.FontaineTheta
import Mathlib.RingTheory.Polynomial.IsIntegral
import Mathlib.RingTheory.Polynomial.Resultant.Basic
import Mathlib.RingTheory.PowerSeries.Inverse
import Mathlib.RingTheory.PowerSeries.Substitution
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.RingHom.Injective
import Mathlib.RingTheory.Smooth.StandardSmoothCotangent
import Mathlib.RingTheory.TensorProduct.DirectLimitFG
import Mathlib.RingTheory.Valuation.LocalSubring
import Mathlib.SetTheory.Ordinal.Principal
import Mathlib.SetTheory.ZFC.Ordinal
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.ComputeAsymptotics.Multiseries.Corecursion
import Mathlib.Tactic.ComputeAsymptotics.Multiseries.Majorized
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.Polynomial.Core
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.Order.Support
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.MetricSpace.Cover
import Mathlib.Topology.Separation.Connected
import Mathlib.Topology.TietzeExtension
import Mathlib.Topology.UniformSpace.AbsoluteValue
import Std.Data.ExtHashMap.Basic
import Std.Data.ExtTreeMap.Basic
import Std.Data.HashSet
import Std.Http.Data.Headers.Basic
import Std.Sat.CNF.Literal
import Std.Time.DateTime.WallTime
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open MvPowerSeries

namespace MvPowerSeries.Restricted

universe u v w

variable {𝓞 : Type u} [CommRing 𝓞] {σ : Type v}

def Tendsto0 (p : ℕ) (S : MvPowerSeries σ 𝓞) : Prop :=
  ∀ N : ℕ, ∀ᶠ m in Filter.cofinite, coeff m S ∈ Ideal.span {(p : 𝓞) ^ N}

namespace Tendsto0

variable {p : ℕ} {S T : MvPowerSeries σ 𝓞}

theorem finite_setOf (hS : Tendsto0 p S) (N : ℕ) :
    {m : σ →₀ ℕ | coeff m S ∉ Ideal.span {(p : 𝓞) ^ N}}.Finite :=
  Filter.eventually_cofinite.1 (hS N)

noncomputable def bad (hS : Tendsto0 p S) (N : ℕ) : Finset (σ →₀ ℕ) :=
  (hS.finite_setOf N).toFinset

theorem mem_bad_iff (hS : Tendsto0 p S) (N : ℕ) (m : σ →₀ ℕ) :
    m ∈ hS.bad N ↔ coeff m S ∉ Ideal.span {(p : 𝓞) ^ N} := by
  simp [bad]

theorem coeff_mem_of_not_mem_bad (hS : Tendsto0 p S) {N : ℕ} {m : σ →₀ ℕ} (hm : m ∉ hS.bad N) :
    coeff m S ∈ Ideal.span {(p : 𝓞) ^ N} := by
  by_contra h
  exact hm ((hS.mem_bad_iff N m).2 h)

theorem span_pow_le_span_pow {R : Type*} [CommRing R] (a : R) {M N : ℕ} (h : M ≤ N) :
    Ideal.span {a ^ N} ≤ Ideal.span {a ^ M} :=
  Ideal.span_singleton_le_span_singleton.2 (pow_dvd_pow a h)

theorem bad_mono (hS : Tendsto0 p S) {M N : ℕ} (h : M ≤ N) : hS.bad M ⊆ hS.bad N := by
  intro m hm
  rw [mem_bad_iff] at hm ⊢
  exact fun h' => hm (span_pow_le_span_pow (p : 𝓞) h h')

theorem of_forall_eventually_eq_zero {S : MvPowerSeries σ 𝓞}
    (h : ∀ᶠ m in Filter.cofinite, coeff m S = 0) : Tendsto0 p S := by
  intro N
  filter_upwards [h] with m hm
  rw [hm]
  exact Ideal.zero_mem _

theorem coe (P : MvPolynomial σ 𝓞) : Tendsto0 p (P : MvPowerSeries σ 𝓞) := by
  apply of_forall_eventually_eq_zero
  rw [Filter.eventually_cofinite]
  refine (P.support.finite_toSet).subset ?_
  intro m hm
  by_contra h'
  apply hm
  rw [MvPolynomial.coeff_coe]
  exact MvPolynomial.notMem_support_iff.1 h'

theorem one : Tendsto0 p (1 : MvPowerSeries σ 𝓞) := by
  have h := coe (p := p) (σ := σ) (𝓞 := 𝓞) 1
  rwa [MvPolynomial.coe_one] at h

theorem add (hS : Tendsto0 p S) (hT : Tendsto0 p T) : Tendsto0 p (S + T) := by
  intro N
  filter_upwards [hS N, hT N] with m hmS hmT
  rw [map_add]
  exact Ideal.add_mem _ hmS hmT

theorem neg (hS : Tendsto0 p S) : Tendsto0 p (-S) := by
  intro N
  filter_upwards [hS N] with m hm
  rw [map_neg]
  exact (Ideal.neg_mem_iff _).2 hm

theorem sub (hS : Tendsto0 p S) (hT : Tendsto0 p T) : Tendsto0 p (S - T) := by
  rw [sub_eq_add_neg]; exact hS.add hT.neg

theorem smul (hS : Tendsto0 p S) (c : 𝓞) : Tendsto0 p (c • S) := by
  intro N
  filter_upwards [hS N] with m hm
  rw [map_smul, smul_eq_mul]
  exact Ideal.mul_mem_left _ c hm

theorem exists_degree [Finite σ] (hS : Tendsto0 p S) (N : ℕ) :
    ∃ K : ℕ, ∀ m : σ →₀ ℕ, K ≤ m.degree → coeff m S ∈ Ideal.span {(p : 𝓞) ^ N} := by
  classical
  refine ⟨(hS.bad N).sup (fun m => m.degree) + 1, fun m hm => ?_⟩
  apply hS.coeff_mem_of_not_mem_bad
  intro hbad
  have := Finset.le_sup (f := fun m : σ →₀ ℕ => m.degree) hbad
  omega

theorem of_degree [Finite σ] {S : MvPowerSeries σ 𝓞}
    (h : ∀ N : ℕ, ∃ K : ℕ, ∀ m : σ →₀ ℕ, K ≤ m.degree → coeff m S ∈ Ideal.span {(p : 𝓞) ^ N}) :
    Tendsto0 p S := by
  classical
  intro N
  obtain ⟨K, hK⟩ := h N
  rw [Filter.eventually_cofinite]
  refine Set.Finite.subset (Finsupp.finite_of_degree_le (σ := σ) (n := K)) ?_
  intro m hm
  by_contra h'
  simp only [Set.mem_setOf_eq, not_le] at h'
  exact hm (hK m h'.le)

theorem mul [Finite σ] (hS : Tendsto0 p S) (hT : Tendsto0 p T) : Tendsto0 p (S * T) := by
  classical
  apply of_degree
  intro N
  obtain ⟨K, hK⟩ := hS.exists_degree N
  obtain ⟨K', hK'⟩ := hT.exists_degree N
  refine ⟨K + K', fun e he => ?_⟩
  rw [coeff_mul]
  refine Ideal.sum_mem _ fun x hx => ?_
  rw [Finset.HasAntidiagonal.mem_antidiagonal] at hx
  have hdeg : x.1.degree + x.2.degree = e.degree := by rw [← map_add, hx]
  by_cases h1 : K ≤ x.1.degree
  · exact Ideal.mul_mem_right _ _ (hK _ h1)
  · have h2 : K' ≤ x.2.degree := by omega
    exact Ideal.mul_mem_left _ _ (hK' _ h2)

theorem pow [Finite σ] (hS : Tendsto0 p S) : ∀ n : ℕ, Tendsto0 p (S ^ n)
  | 0 => by rw [pow_zero]; exact one
  | n + 1 => by rw [pow_succ]; exact (pow hS n).mul hS

theorem prod [Finite σ] {ι : Type*} (s : Finset ι) (f : ι → MvPowerSeries σ 𝓞)
    (hf : ∀ i ∈ s, Tendsto0 p (f i)) : Tendsto0 p (∏ i ∈ s, f i) := by
  classical
  induction s using Finset.induction_on with
  | empty => rw [Finset.prod_empty]; exact one
  | insert a s ha ih =>
    rw [Finset.prod_insert ha]
    exact (hf a (Finset.mem_insert_self a s)).mul (ih fun i hi => hf i (Finset.mem_insert_of_mem hi))

end Tendsto0

theorem tendsto0_X (p : ℕ) (s : σ) : Tendsto0 p (X s : MvPowerSeries σ 𝓞) := by
  have h := Tendsto0.coe (p := p) (MvPolynomial.X s : MvPolynomial σ 𝓞)
  rwa [MvPolynomial.coe_X] at h

section Eval

variable (p : ℕ) {Y : Type w} [CommRing Y] [Algebra 𝓞 Y]

abbrev Cplt (Y : Type w) [CommRing Y] : Prop := IsAdicComplete (Ideal.span {(p : Y)}) Y

def monom (x : σ → Y) (m : σ →₀ ℕ) : Y := m.prod fun s e => x s ^ e

noncomputable def psum (x : σ → Y) (T : Finset (σ →₀ ℕ)) (S : MvPowerSeries σ 𝓞) : Y :=
  ∑ m ∈ T, algebraMap 𝓞 Y (coeff m S) * monom x m

theorem algebraMap_mem_span_pow {N : ℕ} {c : 𝓞} (hc : c ∈ Ideal.span {(p : 𝓞) ^ N}) :
    algebraMap 𝓞 Y c ∈ Ideal.span {(p : Y) ^ N} := by
  rw [Ideal.mem_span_singleton] at hc ⊢
  obtain ⟨d, rfl⟩ := hc
  refine ⟨algebraMap 𝓞 Y d, ?_⟩
  rw [map_mul, map_pow, map_natCast]

theorem psum_sub_psum_mem {S : MvPowerSeries σ 𝓞} (hS : Tendsto0 p S) (x : σ → Y) {N : ℕ}
    {T T' : Finset (σ →₀ ℕ)} (hT : hS.bad N ⊆ T) (hT' : hS.bad N ⊆ T') :
    psum x T S - psum x T' S ∈ Ideal.span {(p : Y) ^ N} := by
  classical
  have key : ∀ (A B : Finset (σ →₀ ℕ)), hS.bad N ⊆ B →
      psum x A S - psum x (A ∩ B) S ∈ Ideal.span {(p : Y) ^ N} := by
    intro A B hB
    rw [psum, psum, ← Finset.sum_sdiff (Finset.inter_subset_left (s₁ := A) (s₂ := B)), add_sub_cancel_right]
    refine Ideal.sum_mem _ fun m hm => ?_
    rw [Finset.mem_sdiff, Finset.mem_inter, not_and] at hm
    have hmB : m ∉ hS.bad N := fun h => hm.2 hm.1 (hB h)
    exact Ideal.mul_mem_right _ _ (algebraMap_mem_span_pow p (hS.coeff_mem_of_not_mem_bad hmB))
  have h1 := key T T' hT'
  have h2 := key T' T hT
  rw [Finset.inter_comm] at h2
  have := Ideal.sub_mem _ h1 h2
  rwa [sub_sub_sub_cancel_right] at this

theorem smodEq_iff_sub_mem (N : ℕ) (a b : Y) :
    a ≡ b [SMOD (Ideal.span {(p : Y)}) ^ N • (⊤ : Submodule Y Y)] ↔ a - b ∈ Ideal.span {(p : Y) ^ N} := by
  rw [SModEq.sub_mem, Ideal.span_singleton_pow, smul_eq_mul, Ideal.mul_top]

theorem eq_of_forall_sub_mem (hY : Cplt p Y) {a b : Y}
    (h : ∀ N : ℕ, a - b ∈ Ideal.span {(p : Y) ^ N}) : a = b := by
  rw [← sub_eq_zero]
  refine IsHausdorff.haus hY.toIsHausdorff (a - b) fun N => ?_
  rw [smodEq_iff_sub_mem, sub_zero]
  exact h N

theorem exists_limit (hY : Cplt p Y) {S : MvPowerSeries σ 𝓞}
    (hS : Tendsto0 p S) (x : σ → Y) :
    ∃ L : Y, ∀ N : ℕ, L - psum x (hS.bad N) S ∈ Ideal.span {(p : Y) ^ N} := by
  have hprec := IsPrecomplete.prec hY.toIsPrecomplete (f := fun N => psum x (hS.bad N) S) ?_
  · obtain ⟨L, hL⟩ := hprec
    refine ⟨L, fun N => ?_⟩
    have h := (smodEq_iff_sub_mem p N _ _).1 (hL N)
    rw [← Ideal.neg_mem_iff, neg_sub] at h
    exact h
  · intro M N hMN
    rw [smodEq_iff_sub_mem]
    exact psum_sub_psum_mem p hS x subset_rfl (hS.bad_mono hMN)

open Classical in

noncomputable def evalT (hY : Cplt p Y) (x : σ → Y) (S : MvPowerSeries σ 𝓞) : Y :=
  if hS : Tendsto0 p S then Classical.choose (exists_limit p hY hS x) else 0

variable (hY : Cplt p Y)
include hY

theorem evalT_sub_psum_bad_mem {S : MvPowerSeries σ 𝓞} (hS : Tendsto0 p S) (x : σ → Y) (N : ℕ) :
    evalT p hY x S - psum x (hS.bad N) S ∈ Ideal.span {(p : Y) ^ N} := by
  rw [evalT, dif_pos hS]
  exact Classical.choose_spec (exists_limit p hY hS x) N

theorem evalT_sub_psum_mem {S : MvPowerSeries σ 𝓞} (hS : Tendsto0 p S) (x : σ → Y) {N : ℕ}
    {T : Finset (σ →₀ ℕ)} (hT : hS.bad N ⊆ T) :
    evalT p hY x S - psum x T S ∈ Ideal.span {(p : Y) ^ N} := by
  have h1 := evalT_sub_psum_bad_mem p hY hS x N
  have h2 := psum_sub_psum_mem p hS x subset_rfl hT
  have := Ideal.add_mem _ h1 h2
  rwa [sub_add_sub_cancel] at this

theorem evalT_mem_of_forall_coeff_mem {S : MvPowerSeries σ 𝓞} (hS : Tendsto0 p S) (x : σ → Y) {N : ℕ}
    (h : ∀ m, coeff m S ∈ Ideal.span {(p : 𝓞) ^ N}) : evalT p hY x S ∈ Ideal.span {(p : Y) ^ N} := by
  have hbad : hS.bad N = ∅ := by
    ext m
    simp only [Finset.notMem_empty, iff_false]
    rw [hS.mem_bad_iff]
    exact fun hm => hm (h m)
  have := evalT_sub_psum_bad_mem p hY hS x N
  rwa [hbad, psum, Finset.sum_empty, sub_zero] at this

theorem evalT_congr_of_forall_sub_mem {S : MvPowerSeries σ 𝓞} (hS : Tendsto0 p S) (x : σ → Y) {a : Y}
    (h : ∀ N : ℕ, ∃ T : Finset (σ →₀ ℕ), hS.bad N ⊆ T ∧ a - psum x T S ∈ Ideal.span {(p : Y) ^ N}) :
    evalT p hY x S = a := by
  refine eq_of_forall_sub_mem p hY fun N => ?_
  obtain ⟨T, hT, ha⟩ := h N
  have := Ideal.sub_mem _ (evalT_sub_psum_mem p hY hS x hT) ha
  rwa [sub_sub_sub_cancel_right] at this

theorem evalT_coe (x : σ → Y) (P : MvPolynomial σ 𝓞) :
    evalT p hY x (P : MvPowerSeries σ 𝓞) = MvPolynomial.aeval x P := by
  classical
  apply evalT_congr_of_forall_sub_mem p hY (Tendsto0.coe P) x
  intro N
  refine ⟨(Tendsto0.coe (p := p) P).bad N ∪ P.support, Finset.subset_union_left, ?_⟩
  have : psum x ((Tendsto0.coe (p := p) P).bad N ∪ P.support) (P : MvPowerSeries σ 𝓞) =
      MvPolynomial.aeval x P := by
    rw [psum, MvPolynomial.aeval_def, MvPolynomial.eval₂_eq, ← Finset.sum_subset Finset.subset_union_right]
    · refine Finset.sum_congr rfl fun m _ => ?_
      rw [MvPolynomial.coeff_coe, monom, Finsupp.prod]
    · intro m _ hm
      rw [MvPolynomial.coeff_coe, MvPolynomial.notMem_support_iff.1 hm, map_zero, zero_mul]
  rw [this, sub_self]
  exact Ideal.zero_mem _

theorem evalT_add {S T : MvPowerSeries σ 𝓞} (hS : Tendsto0 p S) (hT : Tendsto0 p T) (x : σ → Y) :
    evalT p hY x (S + T) = evalT p hY x S + evalT p hY x T := by
  classical
  apply evalT_congr_of_forall_sub_mem p hY (hS.add hT) x
  intro N
  refine ⟨(hS.add hT).bad N ∪ (hS.bad N ∪ hT.bad N), Finset.subset_union_left, ?_⟩
  set U := (hS.add hT).bad N ∪ (hS.bad N ∪ hT.bad N)
  have hU : psum x U (S + T) = psum x U S + psum x U T := by
    simp only [psum, map_add, add_mul, Finset.sum_add_distrib]
  rw [hU, add_sub_add_comm]
  exact Ideal.add_mem _
    (evalT_sub_psum_mem p hY hS x (Finset.subset_union_left.trans Finset.subset_union_right))
    (evalT_sub_psum_mem p hY hT x (Finset.subset_union_right.trans Finset.subset_union_right))

theorem evalT_smul {S : MvPowerSeries σ 𝓞} (hS : Tendsto0 p S) (c : 𝓞) (x : σ → Y) :
    evalT p hY x (c • S) = algebraMap 𝓞 Y c * evalT p hY x S := by
  classical
  apply evalT_congr_of_forall_sub_mem p hY (hS.smul c) x
  intro N
  refine ⟨(hS.smul c).bad N ∪ hS.bad N, Finset.subset_union_left, ?_⟩
  have hU : psum x ((hS.smul c).bad N ∪ hS.bad N) (c • S) =
      algebraMap 𝓞 Y c * psum x ((hS.smul c).bad N ∪ hS.bad N) S := by
    simp only [psum, map_smul, smul_eq_mul, map_mul, Finset.mul_sum, mul_assoc]
  rw [hU, ← mul_sub]
  exact Ideal.mul_mem_left _ _ (evalT_sub_psum_mem p hY hS x Finset.subset_union_right)

theorem evalT_one (x : σ → Y) : evalT p hY x (1 : MvPowerSeries σ 𝓞) = 1 := by
  have h := evalT_coe p hY x (1 : MvPolynomial σ 𝓞)
  rwa [MvPolynomial.coe_one, map_one] at h

theorem evalT_X (x : σ → Y) (s : σ) : evalT p hY x (X s : MvPowerSeries σ 𝓞) = x s := by
  have h := evalT_coe p hY x (MvPolynomial.X s : MvPolynomial σ 𝓞)
  rwa [MvPolynomial.coe_X, MvPolynomial.aeval_X] at h

noncomputable def badPart {S : MvPowerSeries σ 𝓞} (hS : Tendsto0 p S) (N : ℕ) : MvPolynomial σ 𝓞 :=
  ∑ m ∈ hS.bad N, MvPolynomial.monomial m (coeff m S)

omit hY in
theorem coeff_badPart [DecidableEq σ] {S : MvPowerSeries σ 𝓞} (hS : Tendsto0 p S) (N : ℕ) (m : σ →₀ ℕ) :
    MvPolynomial.coeff m (badPart p hS N) = if m ∈ hS.bad N then coeff m S else 0 := by
  classical
  rw [badPart, MvPolynomial.coeff_sum]
  simp only [MvPolynomial.coeff_monomial]
  rw [Finset.sum_ite_eq']

omit hY in

theorem coeff_sub_badPart_mem {S : MvPowerSeries σ 𝓞} (hS : Tendsto0 p S) (N : ℕ) (m : σ →₀ ℕ) :
    coeff m (S - (badPart p hS N : MvPowerSeries σ 𝓞)) ∈ Ideal.span {(p : 𝓞) ^ N} := by
  classical
  rw [map_sub, MvPolynomial.coeff_coe, coeff_badPart]
  split_ifs with h
  · rw [sub_self]; exact Ideal.zero_mem _
  · rw [sub_zero]; exact hS.coeff_mem_of_not_mem_bad h

omit hY in
theorem coeff_mul_mem_of_forall_left {I : Ideal 𝓞} {S : MvPowerSeries σ 𝓞} (h : ∀ m, coeff m S ∈ I)
    (T : MvPowerSeries σ 𝓞) (e : σ →₀ ℕ) : coeff e (S * T) ∈ I := by
  classical
  rw [coeff_mul]
  exact Ideal.sum_mem _ fun x _ => Ideal.mul_mem_right _ _ (h x.1)

omit hY in
theorem coeff_mul_mem_of_forall_right {I : Ideal 𝓞} (S : MvPowerSeries σ 𝓞) {T : MvPowerSeries σ 𝓞}
    (h : ∀ m, coeff m T ∈ I) (e : σ →₀ ℕ) : coeff e (S * T) ∈ I := by
  rw [mul_comm]; exact coeff_mul_mem_of_forall_left h S e

theorem evalT_sub_aeval_badPart_mem {S : MvPowerSeries σ 𝓞} (hS : Tendsto0 p S) (x : σ → Y) (N : ℕ) :
    evalT p hY x S - MvPolynomial.aeval x (badPart p hS N) ∈ Ideal.span {(p : Y) ^ N} := by
  classical
  have hdec : S = (badPart p hS N : MvPowerSeries σ 𝓞) + (S - (badPart p hS N : MvPowerSeries σ 𝓞)) := by
    ring
  have h1 : evalT p hY x S = evalT p hY x (badPart p hS N : MvPowerSeries σ 𝓞) +
      evalT p hY x (S - (badPart p hS N : MvPowerSeries σ 𝓞)) := by
    conv_lhs => rw [hdec]
    exact evalT_add p hY (Tendsto0.coe _) (hS.sub (Tendsto0.coe _)) x
  rw [h1, evalT_coe, add_sub_cancel_left]
  exact evalT_mem_of_forall_coeff_mem p hY (hS.sub (Tendsto0.coe _)) x (coeff_sub_badPart_mem p hS N)

theorem evalT_mul [Finite σ] {S T : MvPowerSeries σ 𝓞} (hS : Tendsto0 p S) (hT : Tendsto0 p T)
    (x : σ → Y) : evalT p hY x (S * T) = evalT p hY x S * evalT p hY x T := by
  classical
  refine eq_of_forall_sub_mem p hY fun N => ?_
  set PS := badPart p hS N
  set PT := badPart p hT N
  set S' := S - (PS : MvPowerSeries σ 𝓞)
  set T' := T - (PT : MvPowerSeries σ 𝓞)
  have hS' : Tendsto0 p S' := hS.sub (Tendsto0.coe _)
  have hT' : Tendsto0 p T' := hT.sub (Tendsto0.coe _)
  have hcS' : ∀ m, coeff m S' ∈ Ideal.span {(p : 𝓞) ^ N} := coeff_sub_badPart_mem p hS N
  have hcT' : ∀ m, coeff m T' ∈ Ideal.span {(p : 𝓞) ^ N} := coeff_sub_badPart_mem p hT N
  have hdec : S * T = ((PS * PT : MvPolynomial σ 𝓞) : MvPowerSeries σ 𝓞) +
      ((PS : MvPowerSeries σ 𝓞) * T' + S' * T) := by
    simp only [S', T', MvPolynomial.coe_mul]; ring
  have hR : Tendsto0 p ((PS : MvPowerSeries σ 𝓞) * T' + S' * T) :=
    ((Tendsto0.coe _).mul hT').add (hS'.mul hT)
  have hcR : ∀ m, coeff m ((PS : MvPowerSeries σ 𝓞) * T' + S' * T) ∈ Ideal.span {(p : 𝓞) ^ N} := by
    intro m
    rw [map_add]
    exact Ideal.add_mem _ (coeff_mul_mem_of_forall_right _ hcT' m) (coeff_mul_mem_of_forall_left hcS' _ m)
  have h1 : evalT p hY x (S * T) = MvPolynomial.aeval x PS * MvPolynomial.aeval x PT +
      evalT p hY x ((PS : MvPowerSeries σ 𝓞) * T' + S' * T) := by
    rw [hdec, evalT_add p hY (Tendsto0.coe _) hR, evalT_coe, map_mul]
  have h2 := evalT_mem_of_forall_coeff_mem p hY hR x hcR
  have h3 := evalT_sub_aeval_badPart_mem p hY hS x N
  have h4 := evalT_sub_aeval_badPart_mem p hY hT x N

  have h5 : evalT p hY x S * evalT p hY x T - MvPolynomial.aeval x PS * MvPolynomial.aeval x PT ∈
      Ideal.span {(p : Y) ^ N} := by
    have : evalT p hY x S * evalT p hY x T - MvPolynomial.aeval x PS * MvPolynomial.aeval x PT =
        (evalT p hY x S - MvPolynomial.aeval x PS) * evalT p hY x T +
          MvPolynomial.aeval x PS * (evalT p hY x T - MvPolynomial.aeval x PT) := by ring
    rw [this]
    exact Ideal.add_mem _ (Ideal.mul_mem_right _ _ h3) (Ideal.mul_mem_left _ _ h4)
  rw [h1]
  have : MvPolynomial.aeval x PS * MvPolynomial.aeval x PT +
      evalT p hY x ((PS : MvPowerSeries σ 𝓞) * T' + S' * T) - evalT p hY x S * evalT p hY x T =
      evalT p hY x ((PS : MvPowerSeries σ 𝓞) * T' + S' * T) -
        (evalT p hY x S * evalT p hY x T - MvPolynomial.aeval x PS * MvPolynomial.aeval x PT) := by ring
  rw [this]
  exact Ideal.sub_mem _ h2 h5

omit hY in
theorem tendsto0_aeval [Finite σ] {τ : Type*} (a : τ → MvPowerSeries σ 𝓞) (ha : ∀ i, Tendsto0 p (a i))
    (P : MvPolynomial τ 𝓞) : Tendsto0 p (MvPolynomial.aeval a P) := by
  classical
  induction P using MvPolynomial.induction_on with
  | C c =>
    rw [MvPolynomial.aeval_C, Algebra.algebraMap_eq_smul_one]
    exact Tendsto0.one.smul c
  | add P Q hP hQ => rw [map_add]; exact hP.add hQ
  | mul_X P i hP => rw [map_mul, MvPolynomial.aeval_X]; exact hP.mul (ha i)

theorem evalT_aeval [Finite σ] {τ : Type*} (a : τ → MvPowerSeries σ 𝓞) (ha : ∀ i, Tendsto0 p (a i))
    (x : σ → Y) (P : MvPolynomial τ 𝓞) :
    evalT p hY x (MvPolynomial.aeval a P) = MvPolynomial.aeval (fun i => evalT p hY x (a i)) P := by
  classical
  induction P using MvPolynomial.induction_on with
  | C c =>
    rw [MvPolynomial.aeval_C, MvPolynomial.aeval_C, Algebra.algebraMap_eq_smul_one,
      evalT_smul p hY Tendsto0.one, evalT_one, mul_one]
  | add P Q hP hQ =>
    rw [map_add, map_add, evalT_add p hY (tendsto0_aeval p a ha P) (tendsto0_aeval p a ha Q), hP, hQ]
  | mul_X P i hP =>
    rw [map_mul, MvPolynomial.aeval_X, map_mul, MvPolynomial.aeval_X,
      evalT_mul p hY (tendsto0_aeval p a ha P) (ha i), hP]

omit hY in

theorem tendsto0_subst [Finite σ] {τ : Type*} [Finite τ] {a : τ → MvPowerSeries σ 𝓞}
    (ha0 : ∀ i, constantCoeff (a i) = 0) (ha : ∀ i, Tendsto0 p (a i))
    {S : MvPowerSeries τ 𝓞} (hS : Tendsto0 p S) : Tendsto0 p (subst a S) := by
  classical
  have has : HasSubst a := hasSubst_of_constantCoeff_zero ha0
  intro N

  have hmon : ∀ d : τ →₀ ℕ, Tendsto0 p (d.prod fun s e => a s ^ e) := by
    intro d
    exact Tendsto0.prod _ _ fun s _ => (ha s).pow _
  rw [Filter.eventually_cofinite]
  refine Set.Finite.subset ((hS.bad N).finite_toSet.biUnion fun d _ => (hmon d).finite_setOf N) ?_
  intro e he
  simp only [Set.mem_setOf_eq] at he
  by_contra hcon
  apply he
  rw [coeff_subst has S e, finsum_eq_sum _ (coeff_subst_finite has S e)]
  refine Ideal.sum_mem _ fun d hd => ?_
  by_cases hbad : d ∈ hS.bad N
  · have : coeff e (d.prod fun s e => a s ^ e) ∈ Ideal.span {(p : 𝓞) ^ N} := by
      by_contra h'
      exact hcon (Set.mem_biUnion (Finset.mem_coe.2 hbad) h')
    rw [smul_eq_mul]
    exact Ideal.mul_mem_left _ _ this
  · rw [smul_eq_mul]
    exact Ideal.mul_mem_right _ _ (hS.coeff_mem_of_not_mem_bad hbad)

omit hY in
theorem coeff_subst_mem_of_forall {τ : Type*} {a : τ → MvPowerSeries σ 𝓞} (has : HasSubst a)
    {I : Ideal 𝓞} {S : MvPowerSeries τ 𝓞} (h : ∀ d, coeff d S ∈ I) (e : σ →₀ ℕ) :
    coeff e (subst a S) ∈ I := by
  classical
  rw [coeff_subst has S e, finsum_eq_sum _ (coeff_subst_finite has S e)]
  refine Ideal.sum_mem _ fun d _ => ?_
  rw [smul_eq_mul]
  exact Ideal.mul_mem_right _ _ (h d)

theorem evalT_subst [Finite σ] {τ : Type*} [Finite τ] {a : τ → MvPowerSeries σ 𝓞}
    (ha0 : ∀ i, constantCoeff (a i) = 0) (ha : ∀ i, Tendsto0 p (a i))
    {S : MvPowerSeries τ 𝓞} (hS : Tendsto0 p S) (x : σ → Y) :
    evalT p hY x (subst a S) = evalT p hY (fun i => evalT p hY x (a i)) S := by
  classical
  have has : HasSubst a := hasSubst_of_constantCoeff_zero ha0
  refine eq_of_forall_sub_mem p hY fun N => ?_
  set P := badPart p hS N
  set S' := S - (P : MvPowerSeries τ 𝓞)
  have hS' : Tendsto0 p S' := hS.sub (Tendsto0.coe _)
  have hdec : S = (P : MvPowerSeries τ 𝓞) + S' := by simp only [S']; ring
  have hsub : subst a S = MvPolynomial.aeval a P + subst a S' := by
    conv_lhs => rw [hdec]
    rw [subst_add has, subst_coe]
  have hS'sub : Tendsto0 p (subst a S') := tendsto0_subst p ha0 ha hS'
  have h1 : evalT p hY x (subst a S) = MvPolynomial.aeval (fun i => evalT p hY x (a i)) P +
      evalT p hY x (subst a S') := by
    rw [hsub, evalT_add p hY (tendsto0_aeval p a ha P) hS'sub, evalT_aeval p hY a ha]
  have h2 : evalT p hY x (subst a S') ∈ Ideal.span {(p : Y) ^ N} :=
    evalT_mem_of_forall_coeff_mem p hY hS'sub x
      (coeff_subst_mem_of_forall has (coeff_sub_badPart_mem p hS N))
  have h3 := evalT_sub_aeval_badPart_mem p hY hS (fun i => evalT p hY x (a i)) N
  rw [h1]
  have : MvPolynomial.aeval (fun i => evalT p hY x (a i)) P + evalT p hY x (subst a S') -
      evalT p hY (fun i => evalT p hY x (a i)) S =
      evalT p hY x (subst a S') - (evalT p hY (fun i => evalT p hY x (a i)) S -
        MvPolynomial.aeval (fun i => evalT p hY x (a i)) P) := by ring
  rw [this]
  exact Ideal.sub_mem _ h2 h3

end Eval

end MvPowerSeries.Restricted
