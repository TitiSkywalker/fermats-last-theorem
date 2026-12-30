module
import Mathlib.Algebra.Azumaya.Defs
import Mathlib.Algebra.Category.AlgCat.Limits
import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.FGModuleCat.EssentiallySmall
import Mathlib.Algebra.Category.ModuleCat.FilteredColimits
import Mathlib.Algebra.Category.ModuleCat.Presheaf.ColimitFunctor
import Mathlib.Algebra.Category.ModuleCat.Presheaf.Submodule
import Mathlib.Algebra.Colimit.Ring
import Mathlib.Algebra.Group.Submonoid.Saturation
import Mathlib.Algebra.Homology.DerivedCategory.Ext.Linear
import Mathlib.Algebra.Homology.ShortComplex.Linear
import Mathlib.Algebra.Lie.Free
import Mathlib.Algebra.Lie.Quotient
import Mathlib.Algebra.Lie.SemiDirect
import Mathlib.Algebra.LieRinehartAlgebra.Subalgebra
import Mathlib.Algebra.Module.GradedModule
import Mathlib.Algebra.Module.Lattice
import Mathlib.Algebra.Module.Presentation.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Archimedean
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Order.Ring.Ordering.Defs
import Mathlib.Algebra.Order.UpperLower
import Mathlib.Algebra.QuadraticAlgebra.Defs
import Mathlib.Algebra.Quandle
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Algebra.Ring.WithZero
import Mathlib.Algebra.RingQuot
import Mathlib.Algebra.SkewMonoidAlgebra.Basic
import Mathlib.Algebra.Star.Subsemiring
import Mathlib.Algebra.Symmetrized
import Mathlib.Algebra.Tropical.Basic
import Mathlib.AlgebraicGeometry.EllipticCurve.Affine.Point
import Mathlib.AlgebraicGeometry.IdealSheaf.Basic
import Mathlib.AlgebraicGeometry.Modules.Tilde
import Mathlib.AlgebraicGeometry.ProjectiveSpectrum.Topology
import Mathlib.AlgebraicGeometry.Sites.SmallAffineZariski
import Mathlib.AlgebraicTopology.SimplicialComplex.Basic
import Mathlib.AlgebraicTopology.SimplicialSet.NonDegenerateSimplicesSubcomplex
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.CStarAlgebra.Multiplier
import Mathlib.Analysis.Convex.Body
import Mathlib.Analysis.Convex.Cone.Basic
import Mathlib.Analysis.Distribution.SchwartzSpace.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.LocallyConvex.WeakOperatorTopology
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.Normed.Lp.lpSpace
import Mathlib.Analysis.Normed.Module.MStructure
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.Analysis.VonNeumannAlgebra.Basic
import Mathlib.CategoryTheory.Groupoid.Subgroupoid
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Presentable.Directed
import Mathlib.CategoryTheory.Subfunctor.SubmonoidFunctor
import Mathlib.Combinatorics.Colex
import Mathlib.Combinatorics.Digraph.Basic
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Enumerative.IncidenceAlgebra
import Mathlib.Combinatorics.Graph.Subgraph
import Mathlib.Combinatorics.Matroid.Minor.Order
import Mathlib.Combinatorics.SimpleGraph.Ends.Defs
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Combinatorics.Young.YoungDiagram
import Mathlib.Computability.Language
import Mathlib.Computability.Reduce
import Mathlib.Computability.TuringDegree
import Mathlib.Data.DFinsupp.Multiset
import Mathlib.Data.FinEnum
import Mathlib.Data.Finsupp.Pointwise
import Mathlib.Data.Holor
import Mathlib.Data.Matrix.DMatrix
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.PEquiv
import Mathlib.Data.PNat.Factors
import Mathlib.Data.PSigma.Order
import Mathlib.Data.Semiquot
import Mathlib.Data.Sigma.Order
import Mathlib.Geometry.Diffeology.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Manifold.Algebra.LeftInvariantDerivation
import Mathlib.Geometry.Manifold.VectorBundle.ContMDiffSection
import Mathlib.GroupTheory.Coprod.Basic
import Mathlib.GroupTheory.DivisibleHull
import Mathlib.GroupTheory.FiniteIndexNormalSubgroup
import Mathlib.GroupTheory.IsPerfect
import Mathlib.GroupTheory.MonoidLocalization.Order
import Mathlib.InformationTheory.Hamming
import Mathlib.LinearAlgebra.ExteriorAlgebra.OfAlternating
import Mathlib.LinearAlgebra.FreeModule.ModN
import Mathlib.LinearAlgebra.FreeProduct.Basic
import Mathlib.LinearAlgebra.Matrix.WithConv
import Mathlib.LinearAlgebra.Projectivization.Subspace
import Mathlib.LinearAlgebra.RootSystem.Irreducible
import Mathlib.LinearAlgebra.RootSystem.RootPairingCat
import Mathlib.LinearAlgebra.TensorPower.Symmetric
import Mathlib.LinearAlgebra.TensorProduct.Graded.Internal
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.ModelTheory.Order
import Mathlib.ModelTheory.Types
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.HeckeRing.Defs
public import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.ModularForms.Basic
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.Padics.Measure.Basic
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.NumberTheory.Zsqrtd.Basic
import Mathlib.Order.Booleanisation
import Mathlib.Order.Category.CompleteLat
import Mathlib.Order.Category.FinBddDistLat
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.Concept
import Mathlib.Order.Heyting.Regular
import Mathlib.Order.Interval.Lex
import Mathlib.Order.NonemptyFiniteChains
import Mathlib.Order.PFilter
import Mathlib.Order.Partition.Basic
import Mathlib.Order.Shrink
import Mathlib.Order.Sublocale
import Mathlib.Order.SuccPred.Tree
import Mathlib.Probability.Kernel.Defs
import Mathlib.Probability.Process.Filtration
import Mathlib.RepresentationTheory.Coinvariants
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.DividedPowers.SubDPIdeal
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.FormalGroup.Basic
import Mathlib.RingTheory.GradedAlgebra.Homogeneous.Subsemiring
import Mathlib.RingTheory.GradedAlgebra.TensorProduct
import Mathlib.RingTheory.HahnSeries.Lex
import Mathlib.RingTheory.HahnSeries.Summable
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.Ideal.Quotient.HasFiniteQuotients
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.LocalRing.LocalSubring
import Mathlib.RingTheory.MvPolynomial
import Mathlib.RingTheory.MvPolynomial.IrreducibleQuadratic
import Mathlib.RingTheory.PiTensorProduct
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.PolynomialLaw.Basic
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
public import Mathlib.RingTheory.SimpleModule.Isotypic
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.TotallySplit
import Mathlib.RingTheory.WittVector.Isocrystal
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
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.RestrictedProduct.Basic
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.CWComplex.Classical.Basic
import Mathlib.Topology.ContinuousMap.CompactlySupported
import Mathlib.Topology.DiscreteQuotient
import Mathlib.Topology.LocallyConstant.Algebra
import Mathlib.Topology.LocallyFinsupp
import Mathlib.Topology.MetricSpace.BundledFun
import Mathlib.Topology.Order.Hom.Basic
import Mathlib.Topology.Sets.Order
import Mathlib.Topology.ShrinkingLemma
import Mathlib.Topology.Specialization
import Mathlib.Topology.WithTopology
import Std.Sat.CNF.Basic
import Batteries.Control.Nondet.Basic
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.ModuleCat.Localization
import Mathlib.Algebra.Category.ModuleCat.Sheaf.Quasicoherent
import Mathlib.Algebra.FreeNonUnitalNonAssocAlgebra
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Homology.DerivedCategory.Ext.Basic
import Mathlib.Algebra.Homology.DerivedCategory.Linear
import Mathlib.Algebra.Jordan.Basic
import Mathlib.Algebra.Lie.Derivation.Basic
import Mathlib.Algebra.Lie.Extension
import Mathlib.Algebra.Lie.UniversalEnveloping
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.Module.LocalizedModule.Away
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.NoZeroDivisors
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Order.Module.Archimedean
import Mathlib.Algebra.Order.Monoid.PNat
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.Algebra.Star.LinearMap
import Mathlib.Algebra.Star.NonUnitalSubsemiring
import Mathlib.AlgebraicGeometry.EllipticCurve.Affine.Formula
import Mathlib.AlgebraicGeometry.Modules.Sheaf
import Mathlib.AlgebraicGeometry.Morphisms.QuasiCompact
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicGeometry.RelativeGluing
import Mathlib.Analysis.CStarAlgebra.Module.Constructions
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.FDeriv.Star
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Complex.UpperHalfPlane.Manifold
import Mathlib.Analysis.Convex.Cone.Closure
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.Distribution.TemperateGrowth
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.EuclideanDist
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Field.Dense
import Mathlib.Analysis.Normed.Group.ZeroAtInfty
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.CofilteredSystem
import Mathlib.CategoryTheory.Filtered.FinallySmall
import Mathlib.CategoryTheory.Groupoid.Basic
import Mathlib.CategoryTheory.Groupoid.VertexGroup
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Monoidal.Limits.Colimits
import Mathlib.CategoryTheory.Monoidal.Skeleton
import Mathlib.CategoryTheory.MorphismProperty.HasCardinalLT
import Mathlib.CategoryTheory.ObjectProperty.HasCardinalLT
import Mathlib.CategoryTheory.Presentable.IsCardinalFiltered
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.Graph.Basic
import Mathlib.Combinatorics.Matroid.Minor.Contract
import Mathlib.Combinatorics.SimpleGraph.Connectivity.Connected
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Computability.Halting
import Mathlib.Computability.RecursiveIn
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Finset.Slice
import Mathlib.Data.Nat.BitIndices
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.Geometry.Manifold.DerivationBundle
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.DoubleCoset
import Mathlib.GroupTheory.Nilpotent
import Mathlib.LinearAlgebra.CliffordAlgebra.Fold
import Mathlib.LinearAlgebra.ExteriorAlgebra.Basic
import Mathlib.LinearAlgebra.FreeModule.Norm
import Mathlib.LinearAlgebra.LinearDisjoint
import Mathlib.LinearAlgebra.RootSystem.WeylGroup
import Mathlib.LinearAlgebra.TensorAlgebra.ToTensorPower
import Mathlib.LinearAlgebra.TensorProduct.Decomposition
import Mathlib.LinearAlgebra.TensorProduct.Graded.External
import Mathlib.MeasureTheory.Constructions.Cylinders
import Mathlib.MeasureTheory.Function.ConditionalExpectation.Real
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.MeasureTheory.MeasurableSpace.PreorderRestrict
import Mathlib.MeasureTheory.Measure.FiniteMeasure
import Mathlib.ModelTheory.Complexity
import Mathlib.ModelTheory.Fraisse
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.ModularForms.BoundedAtCusp
import Mathlib.NumberTheory.ModularForms.SlashInvariantForms
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Padics.PadicNumbers
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Category.BddDistLat
import Mathlib.Order.CompleteSublattice
import Mathlib.Order.CountableDenseLinearOrder
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Nucleus
import Mathlib.Order.UpperLower.Relative
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RepresentationTheory.Homological.GroupCohomology.Basic
import Mathlib.RepresentationTheory.Invariants
import Mathlib.RepresentationTheory.Submodule
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.DividedPowers.DPMorphism
import Mathlib.RingTheory.Etale.Field
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Flat.Rank
import Mathlib.RingTheory.FreeCommRing
import Mathlib.RingTheory.GradedAlgebra.AlgHom
import Mathlib.RingTheory.HahnSeries.Multiplication
import Mathlib.RingTheory.Ideal.AssociatedPrime.Finiteness
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.PowerSeries.Substitution
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.Smooth.Flat
import Mathlib.RingTheory.TensorProduct.DirectLimitFG
import Mathlib.RingTheory.UniqueFactorizationDomain.ClassGroup
import Mathlib.RingTheory.WittVector.FrobeniusFractionField
import Mathlib.SetTheory.ZFC.PSet
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.LinearMapCompletion
import Mathlib.Topology.Algebra.Order.Module
import Mathlib.Topology.Algebra.Order.Support
import Mathlib.Topology.Order.UpperLowerSetTopology
import Mathlib.Topology.UniformSpace.ProdApproximation
import Mathlib.Util.AliasIn
import Std.Sat.CNF.Literal
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open Module LinearMap

noncomputable section

namespace BrauerNesbitt

section ActionEndo

variable (k : Type*) [CommSemiring k]
variable (A : Type*) [Semiring A] [Algebra k A]
variable (M : Type*) [AddCommMonoid M] [Module k M] [Module A M] [IsScalarTower k A M]

def actionEndo (a : A) : M →ₗ[k] M where
  toFun x := a • x
  map_add' := smul_add a
  map_smul' c x := smul_comm a c x

@[simp] theorem actionEndo_apply (a : A) (x : M) : actionEndo k A M a x = a • x := rfl

theorem actionEndo_add (a b : A) :
    actionEndo k A M (a + b) = actionEndo k A M a + actionEndo k A M b := by
  ext x; simp [add_smul]

theorem actionEndo_smul (c : k) (a : A) :
    actionEndo k A M (c • a) = c • actionEndo k A M a := by
  ext x; simp

theorem actionEndo_one : actionEndo k A M (1 : A) = LinearMap.id := by
  ext x; simp

def actionEndoHom : A →ₗ[k] (M →ₗ[k] M) where
  toFun := actionEndo k A M
  map_add' := actionEndo_add k A M
  map_smul' c a := actionEndo_smul k A M c a

@[simp] theorem actionEndoHom_apply (a : A) : actionEndoHom k A M a = actionEndo k A M a := rfl

def actionTrace : A →ₗ[k] k :=
  (LinearMap.trace k M) ∘ₗ actionEndoHom k A M

@[simp] theorem actionTrace_apply (a : A) :
    actionTrace k A M a = LinearMap.trace k M (actionEndo k A M a) := rfl

end ActionEndo

section Transport

variable {k : Type*} [Field k]
variable {A : Type*} [Ring A] [Algebra k A]

theorem trace_actionEndo_eq_of_linearEquiv
    {M₁ : Type*} [AddCommGroup M₁] [Module k M₁] [Module A M₁] [IsScalarTower k A M₁]
    {M₂ : Type*} [AddCommGroup M₂] [Module k M₂] [Module A M₂] [IsScalarTower k A M₂]
    (e : M₁ ≃ₗ[A] M₂) (a : A) :
    LinearMap.trace k M₁ (actionEndo k A M₁ a) = LinearMap.trace k M₂ (actionEndo k A M₂ a) := by
  have h : (e.restrictScalars k).conj (actionEndo k A M₁ a) = actionEndo k A M₂ a := by
    ext x
    simp [LinearEquiv.conj_apply]
  rw [← h, LinearMap.trace_conj']

theorem actionEndo_prod
    {M : Type*} [AddCommGroup M] [Module k M] [Module A M] [IsScalarTower k A M]
    {N : Type*} [AddCommGroup N] [Module k N] [Module A N] [IsScalarTower k A N] (a : A) :
    actionEndo k A (M × N) a = (actionEndo k A M a).prodMap (actionEndo k A N a) := by
  ext x <;> simp

theorem trace_actionEndo_eq_add_of_isCompl
    {M : Type*} [AddCommGroup M] [Module k M] [Module A M] [IsScalarTower k A M]
    {p q : Submodule A M} [Module.Finite k ↥p] [Module.Finite k ↥q]
    (h : IsCompl p q) (a : A) :
    LinearMap.trace k M (actionEndo k A M a)
      = LinearMap.trace k ↥p (actionEndo k A ↥p a)
        + LinearMap.trace k ↥q (actionEndo k A ↥q a) := by
  rw [← trace_actionEndo_eq_of_linearEquiv (Submodule.prodEquivOfIsCompl p q h) a,
    actionEndo_prod, LinearMap.trace_prodMap']

end Transport

section Density

variable {k : Type*} [Field k]
variable {A : Type*} [Ring A] [Algebra k A]
variable {P : Type*} [AddCommGroup P] [Module k P] [Module A P] [IsScalarTower k A P]

theorem exists_smul_eq_projection [IsSemisimpleModule A P] [Module.Finite k P]
    {C C' : Submodule A P} (hC : C.IsFullyInvariant) (hC' : C'.IsFullyInvariant)
    (hcompl : IsCompl C C') :
    ∃ a : A, ∀ x : P, a • x = C.projection C' hcompl x := by
  classical
  set π : P →ₗ[A] P := C.projection C' hcompl with hπ

  have hcomm : ∀ (φ : Module.End A P) (x : P), π (φ x) = φ (π x) := by
    intro φ x
    obtain ⟨c, hc, c', hc', rfl⟩ : ∃ c ∈ C, ∃ c' ∈ C', x = c + c' := by
      have hx : x ∈ C ⊔ C' := by rw [hcompl.sup_eq_top]; trivial
      obtain ⟨c, hc, c', hc', hx⟩ := Submodule.mem_sup.mp hx
      exact ⟨c, hc, c', hc', hx.symm⟩
    have hπc : π c = c := Submodule.projection_apply_left hcompl ⟨c, hc⟩
    have hπc' : π c' = 0 := (Submodule.projection_apply_eq_zero_iff hcompl).mpr hc'
    have hφc : φ c ∈ C := hC φ hc
    have hφc' : φ c' ∈ C' := hC' φ hc'
    have hπφc : π (φ c) = φ c := Submodule.projection_apply_left hcompl ⟨φ c, hφc⟩
    have hπφc' : π (φ c') = 0 := (Submodule.projection_apply_eq_zero_iff hcompl).mpr hφc'
    calc π (φ (c + c')) = π (φ c) + π (φ c') := by rw [map_add φ, map_add π]
      _ = φ c := by rw [hπφc, hπφc', add_zero]
      _ = φ (π (c + c')) := by rw [map_add π, hπc, hπc', add_zero]
  let f : P →ₗ[Module.End A P] P :=
    { toFun := fun x => π x
      map_add' := fun x y => map_add π x y
      map_smul' := fun φ x => by
        simp only [Module.End.smul_def]
        exact hcomm φ x }

  obtain ⟨s, hs⟩ := Module.Finite.fg_top (R := k) (M := P)
  obtain ⟨a, ha⟩ := jacobson_density (R := A) (M := P) f s
  refine ⟨a, fun x => ?_⟩

  have hmaps : actionEndo k A P a = π.restrictScalars k := by
    refine LinearMap.ext_on hs fun y hy => ?_
    have h1 : π y = a • y := ha y hy
    exact h1.symm
  have h2 := congrArg (fun (g : P →ₗ[k] P) => g x) hmaps
  exact h2

end Density

section ProjectionTrace

variable {k : Type*} [Field k]
variable {A : Type*} [Ring A] [Algebra k A]
variable {P : Type*} [AddCommGroup P] [Module k P] [Module A P] [IsScalarTower k A P]

theorem finiteDimensional_coe_submodule [FiniteDimensional k P] (W : Submodule A P) :
    FiniteDimensional k ↥W :=
  FiniteDimensional.of_injective ((W.subtype).restrictScalars k) (Submodule.injective_subtype W)

theorem trace_actionEndo_eq_finrank_comap [FiniteDimensional k P]
    {C C' : Submodule A P} (hcompl : IsCompl C C') {a : A}
    (ha : ∀ x : P, a • x = C.projection C' hcompl x) (W : Submodule A P) :
    LinearMap.trace k ↥W (actionEndo k A ↥W a)
      = (finrank k ↥((C.restrictScalars k).comap ((W.subtype).restrictScalars k)) : k) := by
  haveI : FiniteDimensional k ↥W := finiteDimensional_coe_submodule W
  set p : Submodule k ↥W := (C.restrictScalars k).comap ((W.subtype).restrictScalars k) with hp
  have hmem : ∀ x : ↥W, x ∈ p ↔ (x : P) ∈ C := by
    intro x
    rw [hp, Submodule.mem_comap]
    simp
  have hcoe : ∀ x : ↥W, ((a • x : ↥W) : P) = a • (x : P) := fun x => rfl
  have hproj : LinearMap.IsProj p (actionEndo k A ↥W a) := by
    constructor
    · intro x
      rw [hmem, actionEndo_apply, hcoe, ha]
      exact Submodule.projection_apply_mem hcompl _
    · intro x hx
      rw [hmem] at hx
      have h1 : a • (x : P) = (x : P) := by
        rw [ha]
        exact Submodule.projection_apply_left hcompl ⟨(x : P), hx⟩
      rw [actionEndo_apply]
      exact Subtype.ext (by rw [hcoe, h1])
  exact hproj.trace

private theorem finrank_comap_pos_of_mem (W C : Submodule A P) [FiniteDimensional k ↥W]
    {v : P} (hvW : v ∈ W) (hvC : v ∈ C) (hvne : v ≠ 0) :
    0 < finrank k ↥((C.restrictScalars k).comap ((W.subtype).restrictScalars k)) := by
  set w : ↥((C.restrictScalars k).comap ((W.subtype).restrictScalars k)) :=
    ⟨⟨v, hvW⟩, by rw [Submodule.mem_comap]; exact hvC⟩ with hw
  have hwne : w ≠ 0 := by
    intro h0
    apply hvne
    have h1 : ((w : ↥W) : P) = 0 := by rw [h0]; rfl
    exact h1
  haveI : Nontrivial ↥((C.restrictScalars k).comap ((W.subtype).restrictScalars k)) :=
    nontrivial_of_ne w 0 hwne
  exact (Module.finrank_pos_iff_of_free k _).mpr inferInstance

end ProjectionTrace

section Comparison

variable {k : Type*} [Field k]
variable {A : Type*} [Ring A] [Algebra k A]
variable {M : Type*} [AddCommGroup M] [Module k M] [Module A M] [IsScalarTower k A M]
variable {N : Type*} [AddCommGroup N] [Module k N] [Module A N] [IsScalarTower k A N]

theorem isSemisimpleModule_prod [IsSemisimpleModule A M] [IsSemisimpleModule A N] :
    IsSemisimpleModule A (M × N) := by
  refine isSemisimpleModule_of_isSemisimpleModule_submodule'
    (p := Bool.rec (LinearMap.range (LinearMap.inr A M N)) (LinearMap.range (LinearMap.inl A M N)))
    (fun b => ?_) ?_
  · cases b with
    | true =>
      exact IsSemisimpleModule.congr
        (LinearEquiv.ofInjective (LinearMap.inl A M N) LinearMap.inl_injective).symm
    | false =>
      exact IsSemisimpleModule.congr
        (LinearEquiv.ofInjective (LinearMap.inr A M N) LinearMap.inr_injective).symm
  · rw [iSup_bool_eq]
    exact LinearMap.sup_range_inl_inr

theorem exists_linearEquiv_simple_of_actionTrace_eq [CharZero k]
    [IsSemisimpleModule A M] [IsSemisimpleModule A N]
    [FiniteDimensional k M] [FiniteDimensional k N]
    (htr : ∀ a : A, actionTrace k A M a = actionTrace k A N a)
    (S : Submodule A M) [hS : IsSimpleModule A ↥S] :
    ∃ T : Submodule A N, Nonempty (↥S ≃ₗ[A] ↥T) := by
  classical
  by_contra hcon
  haveI : IsSemisimpleModule A (M × N) := isSemisimpleModule_prod

  set M' : Submodule A (M × N) := LinearMap.range (LinearMap.inl A M N) with hM'
  set N' : Submodule A (M × N) := LinearMap.range (LinearMap.inr A M N) with hN'
  have eM : M ≃ₗ[A] ↥M' := LinearEquiv.ofInjective (LinearMap.inl A M N) LinearMap.inl_injective
  have eN : N ≃ₗ[A] ↥N' := LinearEquiv.ofInjective (LinearMap.inr A M N) LinearMap.inr_injective

  set S₁ : Submodule A (M × N) := S.map (LinearMap.inl A M N) with hS₁
  have eS₁ : ↥S ≃ₗ[A] ↥S₁ :=
    Submodule.equivMapOfInjective (LinearMap.inl A M N) LinearMap.inl_injective S
  haveI hS₁simple : IsSimpleModule A ↥S₁ := IsSimpleModule.congr eS₁.symm
  set C : Submodule A (M × N) := isotypicComponent A (M × N) S₁ with hC
  have hCmem : C ∈ isotypicComponents A (M × N) := ⟨S₁, hS₁simple, hC⟩
  set C' : Submodule A (M × N) := sSup (isotypicComponents A (M × N) \ {C}) with hC'

  have hdisj : Disjoint C C' := sSupIndep_isotypicComponents A (M × N) hCmem
  have hcodisj : Codisjoint C C' := by
    rw [codisjoint_iff_le_sup, ← sSup_isotypicComponents A (M × N)]
    refine sSup_le fun x hx => ?_
    by_cases hxC : x = C
    · exact hxC.le.trans le_sup_left
    · exact le_sup_of_le_right (le_sSup ⟨hx, hxC⟩)
  have hcompl : IsCompl C C' := ⟨hdisj, hcodisj⟩
  have hCfi : C.IsFullyInvariant := Submodule.IsFullyInvariant.isotypicComponent A (M × N) S₁
  have hC'fi : C'.IsFullyInvariant :=
    (fullyInvariantSubmodule A (M × N)).sSupClosed
      (fun x hx => Submodule.IsFullyInvariant.of_mem_isotypicComponents hx.1)

  obtain ⟨a, ha⟩ := exists_smul_eq_projection (k := k) hCfi hC'fi hcompl

  have htraceM : LinearMap.trace k M (actionEndo k A M a)
      = (finrank k ↥((C.restrictScalars k).comap ((M'.subtype).restrictScalars k)) : k) := by
    rw [trace_actionEndo_eq_of_linearEquiv eM a]
    exact trace_actionEndo_eq_finrank_comap hcompl ha M'
  have htraceN : LinearMap.trace k N (actionEndo k A N a)
      = (finrank k ↥((C.restrictScalars k).comap ((N'.subtype).restrictScalars k)) : k) := by
    rw [trace_actionEndo_eq_of_linearEquiv eN a]
    exact trace_actionEndo_eq_finrank_comap hcompl ha N'

  have hNbot : (C.restrictScalars k).comap ((N'.subtype).restrictScalars k) = ⊥ := by
    rw [Submodule.eq_bot_iff]
    intro x hx
    rw [Submodule.mem_comap] at hx
    have hxC : (x : M × N) ∈ C := hx
    by_contra hxne

    have hmemNC : (x : M × N) ∈ N' ⊓ C := Submodule.mem_inf.mpr ⟨x.2, hxC⟩
    have hne : N' ⊓ C ≠ ⊥ := by
      intro hbot
      apply hxne
      have hx0 : (x : M × N) ∈ (⊥ : Submodule A (M × N)) := hbot ▸ hmemNC
      have : (x : M × N) = 0 := hx0
      exact Subtype.ext this

    obtain ⟨T', hT'le, hT'simple⟩ :=
      (IsSemisimpleModule.eq_bot_or_exists_simple_le (N' ⊓ C)).resolve_left hne
    haveI := hT'simple
    have hT'C : T' ≤ C := hT'le.trans inf_le_right
    have hT'N' : T' ≤ N' := hT'le.trans inf_le_left

    have hT'S₁ : Nonempty (↥T' ≃ₗ[A] ↥S₁) :=
      isIsotypicOfType_submodule_iff.mp (IsIsotypicOfType.isotypicComponent A (M × N) S₁) T' hT'C

    set T : Submodule A N := T'.comap (LinearMap.inr A M N) with hT
    have hmapT : T.map (LinearMap.inr A M N) = T' := by
      rw [hT, Submodule.map_comap_eq]
      exact inf_eq_right.mpr hT'N'
    have eT : ↥T ≃ₗ[A] ↥T' :=
      (Submodule.equivMapOfInjective (LinearMap.inr A M N) LinearMap.inr_injective T).trans
        (LinearEquiv.ofEq _ _ hmapT)
    exact hcon ⟨T, ⟨eS₁.trans (hT'S₁.some.symm.trans eT.symm)⟩⟩

  haveI : FiniteDimensional k ↥M' := finiteDimensional_coe_submodule M'
  have hMpos : 0 < finrank k ↥((C.restrictScalars k).comap ((M'.subtype).restrictScalars k)) := by
    have hS₁M' : S₁ ≤ M' := by
      rw [hS₁, hM']
      intro x hx
      rw [Submodule.mem_map] at hx
      obtain ⟨y, -, rfl⟩ := hx
      exact LinearMap.mem_range_self _ y
    have hS₁C : S₁ ≤ C := Submodule.le_isotypicComponent S₁

    haveI : Nontrivial ↥S₁ := IsSimpleModule.nontrivial A ↥S₁
    obtain ⟨v, hv⟩ := exists_ne (0 : ↥S₁)
    exact finrank_comap_pos_of_mem M' C (hS₁M' v.2) (hS₁C v.2)
      (fun h => hv (Subtype.ext h))

  have hcontr := htr a
  rw [actionTrace_apply, actionTrace_apply, htraceM, htraceN, hNbot, finrank_bot,
    Nat.cast_zero] at hcontr
  have h0 : finrank k ↥((C.restrictScalars k).comap ((M'.subtype).restrictScalars k)) = 0 :=
    Nat.cast_eq_zero.mp hcontr
  omega

end Comparison

section Headline

universe vM vN

variable {k : Type*} [Field k] [CharZero k]
variable {A : Type*} [Ring A] [Algebra k A]

private theorem nonempty_linearEquiv_of_subsingleton
    {M : Type vM} [AddCommGroup M] [Module k M] [Module A M] [IsScalarTower k A M]
    {N : Type vN} [AddCommGroup N] [Module k N] [Module A N] [IsScalarTower k A N]
    [FiniteDimensional k M] [FiniteDimensional k N] [Subsingleton M]
    (htr : ∀ a : A, actionTrace k A M a = actionTrace k A N a) :
    Nonempty (M ≃ₗ[A] N) := by
  have h1 : (finrank k N : k) = (finrank k M : k) := by
    have h2 := (htr 1).symm
    rwa [actionTrace_apply, actionTrace_apply, actionEndo_one, actionEndo_one,
      LinearMap.trace_id, LinearMap.trace_id] at h2
  have hM0 : finrank k M = 0 := by
    by_contra hne
    have hnt : Nontrivial M := (Module.finrank_pos_iff_of_free k M).mp (Nat.pos_of_ne_zero hne)
    exact (not_subsingleton_iff_nontrivial.mpr hnt) ‹Subsingleton M›
  have hN0 : finrank k N = 0 := by
    have h3 : (finrank k N : k) = 0 := by rw [h1, hM0, Nat.cast_zero]
    exact_mod_cast h3
  haveI : Subsingleton N := by
    rw [← not_nontrivial_iff_subsingleton]
    intro h
    have h4 : 0 < finrank k N := (Module.finrank_pos_iff_of_free k N).mpr h
    omega
  refine ⟨LinearEquiv.ofLinear (0 : M →ₗ[A] N) (0 : N →ₗ[A] M) ?_ ?_⟩
  · ext x; exact Subsingleton.elim _ _
  · ext x; exact Subsingleton.elim _ _

private theorem nonempty_linearEquiv_of_actionTrace_eq_aux : ∀ (d : ℕ)
    (M : Type vM) (N : Type vN)
    [AddCommGroup M] [Module k M] [Module A M] [IsScalarTower k A M]
    [AddCommGroup N] [Module k N] [Module A N] [IsScalarTower k A N]
    [IsSemisimpleModule A M] [IsSemisimpleModule A N]
    [FiniteDimensional k M] [FiniteDimensional k N],
    finrank k M ≤ d →
    (∀ a : A, actionTrace k A M a = actionTrace k A N a) →
    Nonempty (M ≃ₗ[A] N) := by
  intro d
  induction d with
  | zero =>
    intro M N _ _ _ _ _ _ _ _ _ _ _ _ hle htr
    haveI : Subsingleton M := by
      rw [← not_nontrivial_iff_subsingleton]
      intro h
      have h1 : 0 < finrank k M := (Module.finrank_pos_iff_of_free k M).mpr h
      omega
    exact nonempty_linearEquiv_of_subsingleton htr
  | succ d ih =>
    intro M N _ _ _ _ _ _ _ _ _ _ _ _ hle htr
    by_cases hsub : Subsingleton M
    · exact nonempty_linearEquiv_of_subsingleton htr
    · haveI : Nontrivial M := not_subsingleton_iff_nontrivial.mp hsub

      have htop : (⊤ : Submodule A M) ≠ ⊥ := by
        intro h
        refine hsub ⟨fun u v => ?_⟩
        have hu : u ∈ (⊤ : Submodule A M) := trivial
        have hv : v ∈ (⊤ : Submodule A M) := trivial
        rw [h, Submodule.mem_bot] at hu hv
        rw [hu, hv]
      obtain ⟨S, -, hSsimple⟩ :=
        (IsSemisimpleModule.eq_bot_or_exists_simple_le (⊤ : Submodule A M)).resolve_left htop
      haveI := hSsimple

      obtain ⟨T, ⟨eST⟩⟩ := exists_linearEquiv_simple_of_actionTrace_eq htr S
      haveI : IsSimpleModule A ↥T := IsSimpleModule.congr eST.symm

      obtain ⟨Sc, hScompl⟩ := exists_isCompl S
      obtain ⟨Tc, hTcompl⟩ := exists_isCompl T
      haveI : FiniteDimensional k ↥S := finiteDimensional_coe_submodule S
      haveI : FiniteDimensional k ↥Sc := finiteDimensional_coe_submodule Sc
      haveI : FiniteDimensional k ↥T := finiteDimensional_coe_submodule T
      haveI : FiniteDimensional k ↥Tc := finiteDimensional_coe_submodule Tc

      have htr' : ∀ a : A, actionTrace k A ↥Sc a = actionTrace k A ↥Tc a := by
        intro a
        have h1 := trace_actionEndo_eq_add_of_isCompl (k := k) hScompl a
        have h2 := trace_actionEndo_eq_add_of_isCompl (k := k) hTcompl a
        have h3 := trace_actionEndo_eq_of_linearEquiv (k := k) eST a
        have h4 := htr a
        rw [actionTrace_apply, actionTrace_apply, h1, h2, h3] at h4
        rw [actionTrace_apply, actionTrace_apply]
        exact add_left_cancel h4

      have hdim : finrank k ↥S + finrank k ↥Sc = finrank k M := by
        have h5 := LinearEquiv.finrank_eq
          ((Submodule.prodEquivOfIsCompl S Sc hScompl).restrictScalars k)
        rwa [Module.finrank_prod] at h5
      have hSpos : 0 < finrank k ↥S := by
        haveI : Nontrivial ↥S := IsSimpleModule.nontrivial A ↥S
        exact (Module.finrank_pos_iff_of_free k ↥S).mpr inferInstance
      have hScle : finrank k ↥Sc ≤ d := by omega

      obtain ⟨e'⟩ := ih ↥Sc ↥Tc hScle htr'

      exact ⟨((Submodule.prodEquivOfIsCompl S Sc hScompl).symm.trans
        (eST.prodCongr e')).trans (Submodule.prodEquivOfIsCompl T Tc hTcompl)⟩

theorem nonempty_linearEquiv_of_actionTrace_eq
    {M : Type vM} [AddCommGroup M] [Module k M] [Module A M] [IsScalarTower k A M]
    {N : Type vN} [AddCommGroup N] [Module k N] [Module A N] [IsScalarTower k A N]
    [IsSemisimpleModule A M] [IsSemisimpleModule A N]
    [FiniteDimensional k M] [FiniteDimensional k N]
    (htr : ∀ a : A, actionTrace k A M a = actionTrace k A N a) :
    Nonempty (M ≃ₗ[A] N) :=
  nonempty_linearEquiv_of_actionTrace_eq_aux (finrank k M) M N le_rfl htr

end Headline

section MonoidAlgebraForm

variable {k : Type*} [Field k]
variable {G : Type*} [Monoid G]
variable {M : Type*} [AddCommGroup M] [Module k M] [Module (MonoidAlgebra k G) M]
  [IsScalarTower k (MonoidAlgebra k G) M]
variable {N : Type*} [AddCommGroup N] [Module k N] [Module (MonoidAlgebra k G) N]
  [IsScalarTower k (MonoidAlgebra k G) N]

theorem actionTrace_eq_of_forall_of
    (htr : ∀ g : G, actionTrace k (MonoidAlgebra k G) M (MonoidAlgebra.of k G g)
      = actionTrace k (MonoidAlgebra k G) N (MonoidAlgebra.of k G g)) :
    ∀ a : MonoidAlgebra k G,
      actionTrace k (MonoidAlgebra k G) M a = actionTrace k (MonoidAlgebra k G) N a := by
  intro a
  induction a using MonoidAlgebra.induction_on with
  | of g => exact htr g
  | add x y hx hy => rw [map_add, map_add, hx, hy]
  | smul c x hx => rw [map_smul, map_smul, hx]

theorem nonempty_linearEquiv_of_forall_trace_of_eq [CharZero k]
    [IsSemisimpleModule (MonoidAlgebra k G) M] [IsSemisimpleModule (MonoidAlgebra k G) N]
    [FiniteDimensional k M] [FiniteDimensional k N]
    (htr : ∀ g : G,
      LinearMap.trace k M (actionEndo k (MonoidAlgebra k G) M (MonoidAlgebra.of k G g))
      = LinearMap.trace k N (actionEndo k (MonoidAlgebra k G) N (MonoidAlgebra.of k G g))) :
    Nonempty (M ≃ₗ[MonoidAlgebra k G] N) :=
  nonempty_linearEquiv_of_actionTrace_eq (actionTrace_eq_of_forall_of (fun g => htr g))

end MonoidAlgebraForm

end BrauerNesbitt
end
