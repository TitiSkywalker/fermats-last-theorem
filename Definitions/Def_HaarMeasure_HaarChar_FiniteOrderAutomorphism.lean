module
import Mathlib.Algebra.AddConstMap.Equiv
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Group.End
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Positive.Field
import Mathlib.Algebra.QuadraticAlgebra.Basic
import Mathlib.Algebra.Quandle
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.Algebra.Symmetrized
import Mathlib.Algebra.Tropical.Basic
import Mathlib.AlgebraicGeometry.EllipticCurve.VariableChange
import Mathlib.AlgebraicGeometry.ProjectiveSpectrum.Topology
import Mathlib.AlgebraicGeometry.Scheme
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Complex.UnitDisc.Basic
import Mathlib.Analysis.Complex.UpperHalfPlane.Measure
import Mathlib.Analysis.Distribution.SchwartzSpace.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.LocallyConvex.WeakOperatorTopology
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Countable
import Mathlib.CategoryTheory.Galois.Topology
import Mathlib.CategoryTheory.Groupoid.VertexGroup
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Sites.NonabelianCohomology.H1
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Computability.Primrec.Basic
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.AbsoluteGaloisGroup
import Mathlib.FieldTheory.PerfectClosure
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Manifold.Bordism
import Mathlib.Geometry.Manifold.Instances.Real
import Mathlib.Geometry.Manifold.Sheaf.Smooth
import Mathlib.GroupTheory.Coxeter.Basic
import Mathlib.GroupTheory.HNNExtension
import Mathlib.GroupTheory.IsPerfect
import Mathlib.GroupTheory.MonoidLocalization.GrothendieckGroup
import Mathlib.GroupTheory.PushoutI
import Mathlib.GroupTheory.RegularWreathProduct
import Mathlib.GroupTheory.SemidirectProduct
import Mathlib.GroupTheory.SpecificGroups.Quaternion
import Mathlib.LinearAlgebra.CliffordAlgebra.SpinGroup
import Mathlib.LinearAlgebra.RootSystem.Hom
import Mathlib.LinearAlgebra.SpecialLinearGroup
import Mathlib.LinearAlgebra.SymplecticGroup
import Mathlib.MeasureTheory.Category.MeasCat
import Mathlib.MeasureTheory.Constructions.AddChar
import Mathlib.MeasureTheory.Constructions.BorelSpace.WithTop
import Mathlib.MeasureTheory.Constructions.SimpleGraph
import Mathlib.MeasureTheory.Constructions.SubmoduleQuotient
public import Mathlib.MeasureTheory.Measure.Haar.MulEquivHaarChar
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.ModelTheory.Topology.Types
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LocalField.Basic
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.NumberField.AdeleRing
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.Grade
import Mathlib.Order.Types.Arithmetic
import Mathlib.Probability.Distributions.Gaussian.Basic
import Mathlib.Probability.Kernel.Category.SFinKer
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.HopfAlgebra.Convolution
import Mathlib.RingTheory.HopfAlgebra.GroupLike
import Mathlib.RingTheory.IdealFilter.Topology
import Mathlib.RingTheory.LaurentSeries
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PiTensorProduct
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.Spectrum.Maximal.Topology
public import Mathlib.RingTheory.WittVector.IsPoly
import Mathlib.SetTheory.Ordinal.Notation
import Mathlib.SetTheory.Ordinal.Topology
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
public import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Algebra.Constructions.DomMulAct
import Mathlib.Topology.Algebra.Group.Matrix
import Mathlib.Topology.Algebra.Localization
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Nonarchimedean.TotallyDisconnected
import Mathlib.Topology.Algebra.PontryaginDual
import Mathlib.Topology.Algebra.Star.Unitary
import Mathlib.Topology.Category.Compactum
import Mathlib.Topology.Category.FinTopCat
import Mathlib.Topology.Category.TopCat.Monoidal
import Mathlib.Topology.Category.TopCommRingCat
import Mathlib.Topology.Compactification.OnePoint.Basic
import Mathlib.Topology.ContinuousMap.CompactlySupported
import Mathlib.Topology.Convenient.Category
import Mathlib.Topology.Convenient.HomSpace
import Mathlib.Topology.DiscreteQuotient
import Mathlib.Topology.ExtremallyDisconnected
import Mathlib.Topology.Filter
import Mathlib.Topology.Hom.Open
import Mathlib.Topology.Homotopy.HomotopyGroup
import Mathlib.Topology.Instances.ENat
import Mathlib.Topology.Instances.Shrink
import Mathlib.Topology.Instances.TrivSqZeroExt
import Mathlib.Topology.Instances.ZMod
import Mathlib.Topology.List
import Mathlib.Topology.LocallyConstant.Algebra
import Mathlib.Topology.MetricSpace.Snowflaking
import Mathlib.Topology.MetricSpace.Ultra.TotallySeparated
import Mathlib.Topology.Order.Category.FrameAdjunction
import Mathlib.Topology.Order.Completion
import Mathlib.Topology.Order.Hom.Esakia
import Mathlib.Topology.Order.LawsonTopology
import Mathlib.Topology.Order.Priestley
import Mathlib.Topology.Separation.AlexandrovDiscrete
import Mathlib.Topology.Separation.Lemmas
import Mathlib.Topology.Separation.LinearUpperLowerSetTopology
import Mathlib.Topology.Sheaves.EtaleSpace
import Mathlib.Topology.UniformSpace.Uniformizable
import Mathlib.Topology.VectorBundle.ContinuousAlternatingMap
import Mathlib.Topology.VectorBundle.Hom
import Std.Time.DateTime.Timestamp
import Batteries.Control.Nondet.Basic
import Mathlib.Algebra.AddConstMap.Basic
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.Group.PNatPowAssoc
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Jordan.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.QuadraticAlgebra.Defs
import Mathlib.AlgebraicGeometry.EllipticCurve.Weierstrass
import Mathlib.AlgebraicGeometry.Spec
import Mathlib.AlgebraicTopology.FundamentalGroupoid.FundamentalGroup
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Order
import Mathlib.Analysis.CStarAlgebra.Module.Constructions
import Mathlib.Analysis.CStarAlgebra.SpecialFunctions.PosPart
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Complex.UpperHalfPlane.Manifold
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.Distribution.TemperateGrowth
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Field.Dense
import Mathlib.Analysis.Normed.Group.ZeroAtInfty
import Mathlib.Analysis.Normed.Module.Ball.Action
import Mathlib.Analysis.SpecialFunctions.Complex.Circle
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.CopyDiscardCategory.Deterministic
import Mathlib.CategoryTheory.Galois.Prorepresentability
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Monad.Types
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
import Mathlib.Data.Finite.Perm
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Data.Ordering.Lemmas
import Mathlib.Data.Setoid.Partition
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.Geometry.Manifold.Algebra.SmoothFunctions
import Mathlib.Geometry.Manifold.IsManifold.InteriorBoundary
import Mathlib.Geometry.Manifold.Sheaf.Basic
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.CoprodI
import Mathlib.GroupTheory.Coxeter.Matrix
import Mathlib.GroupTheory.EckmannHilton
import Mathlib.GroupTheory.Nilpotent
import Mathlib.GroupTheory.PresentedGroup
import Mathlib.GroupTheory.SpecificGroups.Dihedral
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.CliffordAlgebra.Even
import Mathlib.LinearAlgebra.CliffordAlgebra.Inversion
import Mathlib.LinearAlgebra.CliffordAlgebra.Star
import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.FinTwo
import Mathlib.LinearAlgebra.PiTensorProduct.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.LinearAlgebra.RootSystem.Basic
import Mathlib.MeasureTheory.Measure.FiniteMeasure
import Mathlib.ModelTheory.Types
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
import Mathlib.Order.Completion
import Mathlib.Order.Filter.ListTraverse
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Types.Defs
import Mathlib.Probability.Distributions.Gaussian.Real
import Mathlib.Probability.Kernel.Deterministic
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RingTheory.Bialgebra.Convolution
import Mathlib.RingTheory.Bialgebra.GroupLike
import Mathlib.RingTheory.Binomial
import Mathlib.RingTheory.DedekindDomain.FiniteAdeleRing
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Fintype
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
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.Group.CompactOpen
import Mathlib.Topology.Algebra.Group.TopologicalAbelianization
import Mathlib.Topology.Algebra.Module.Compact
import Mathlib.Topology.Algebra.Order.Support
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Algebra.Valued.LocallyCompact
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Baire.LocallyCompactRegular
import Mathlib.Topology.Category.Locale
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Connected.Separation
import Mathlib.Topology.Convenient.ContinuousMapGeneratedBy
import Mathlib.Topology.EMetricSpace.Paracompact
import Mathlib.Topology.Homeomorph.TransferInstance
import Mathlib.Topology.Order.Hom.Basic
import Mathlib.Topology.Order.IsNormal
import Mathlib.Topology.Order.ScottTopology
import Mathlib.Topology.Order.SuccPred
import Mathlib.Topology.Order.WithTop
import Mathlib.Topology.Separation.CompletelyRegular
import Mathlib.Topology.Separation.Connected
import Std.Time.DateTime.WallTime
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open MeasureTheory.Measure
open scoped NNReal

namespace MeasureTheory

variable {G : Type*} [Group G] [TopologicalSpace G] [MeasurableSpace G]
    [BorelSpace G] [IsTopologicalGroup G] [LocallyCompactSpace G]

private lemma nnreal_eq_one_of_pow_eq_one {x : ℝ≥0} {n : ℕ} (hn : n ≠ 0) (h : x ^ n = 1) :
    x = 1 := by
  rcases lt_trichotomy x 1 with hlt | heq | hgt
  · exact absurd h (pow_lt_one₀ zero_le hlt hn).ne
  · exact heq
  · exact absurd h (one_lt_pow₀ hgt hn).ne'

@[to_additive]
lemma exists_continuousMulEquiv_iterate_mulEquivHaarChar (φ : G ≃ₜ* G) (n : ℕ) :
    ∃ ψ : G ≃ₜ* G, ⇑ψ = (⇑φ)^[n] ∧ mulEquivHaarChar ψ = mulEquivHaarChar φ ^ n := by
  induction n with
  | zero =>
      refine ⟨ContinuousMulEquiv.refl G, funext fun g => ?_, ?_⟩
      · exact (ContinuousMulEquiv.refl_apply G g).trans (Function.iterate_zero_apply (⇑φ) g).symm
      · exact (mulEquivHaarChar_refl (G := G)).trans (pow_zero _).symm
  | succ n ih =>
      obtain ⟨ψ, hcoe, hchar⟩ := ih
      refine ⟨ψ.trans φ, funext fun g => ?_, ?_⟩
      · exact (ContinuousMulEquiv.trans_apply ψ φ g).trans
          ((congrArg (⇑φ) (congrFun hcoe g)).trans (Function.iterate_succ_apply' (⇑φ) n g).symm)
      · calc mulEquivHaarChar (ψ.trans φ)
              = mulEquivHaarChar ψ * mulEquivHaarChar φ := mulEquivHaarChar_trans
          _ = mulEquivHaarChar φ ^ n * mulEquivHaarChar φ := by rw [hchar]
          _ = mulEquivHaarChar φ ^ (n + 1) := (pow_succ _ n).symm

@[to_additive addEquivAddHaarChar_pow_eq_one_of_iterate_eq_id]
lemma mulEquivHaarChar_pow_eq_one_of_iterate_eq_id (φ : G ≃ₜ* G) {ℓ : ℕ}
    (h : ∀ g, (⇑φ)^[ℓ] g = g) : mulEquivHaarChar φ ^ ℓ = 1 := by
  obtain ⟨ψ, hcoe, hchar⟩ := exists_continuousMulEquiv_iterate_mulEquivHaarChar φ ℓ
  have hψ : ψ = ContinuousMulEquiv.refl G := by
    refine ContinuousMulEquiv.ext fun g => ?_
    rw [ContinuousMulEquiv.refl_apply]
    exact (congrFun hcoe g).trans (h g)
  rw [← hchar, hψ, mulEquivHaarChar_refl]

@[to_additive addEquivAddHaarChar_eq_one_of_iterate_eq_id]
theorem mulEquivHaarChar_eq_one_of_iterate_eq_id (φ : G ≃ₜ* G) {ℓ : ℕ} (hℓ : ℓ ≠ 0)
    (h : ∀ g, (⇑φ)^[ℓ] g = g) : mulEquivHaarChar φ = 1 :=
  nnreal_eq_one_of_pow_eq_one hℓ (mulEquivHaarChar_pow_eq_one_of_iterate_eq_id φ h)

@[to_additive addEquivAddHaarChar_symm_eq_one_of_iterate_eq_id]
theorem mulEquivHaarChar_symm_eq_one_of_iterate_eq_id (φ : G ≃ₜ* G) {ℓ : ℕ} (hℓ : ℓ ≠ 0)
    (h : ∀ g, (⇑φ)^[ℓ] g = g) : mulEquivHaarChar φ.symm = 1 := by
  rw [mulEquivHaarChar_symm, mulEquivHaarChar_eq_one_of_iterate_eq_id φ hℓ h, inv_one]

@[to_additive]
theorem map_haar_eq_self_of_iterate_eq_id (μ : Measure G) [IsHaarMeasure μ] [Regular μ]
    (φ : G ≃ₜ* G) {ℓ : ℕ} (hℓ : ℓ ≠ 0) (h : ∀ g, (⇑φ)^[ℓ] g = g) :
    μ.map φ = μ := by
  have h1 := mulEquivHaarChar_smul_map μ φ
  rwa [mulEquivHaarChar_eq_one_of_iterate_eq_id φ hℓ h, one_smul] at h1

@[to_additive]
theorem map_haar_symm_eq_self_of_iterate_eq_id (μ : Measure G) [IsHaarMeasure μ] [Regular μ]
    (φ : G ≃ₜ* G) {ℓ : ℕ} (hℓ : ℓ ≠ 0) (h : ∀ g, (⇑φ)^[ℓ] g = g) :
    μ.map φ.symm = μ := by
  have h1 := mulEquivHaarChar_smul_map μ φ.symm
  rwa [mulEquivHaarChar_symm_eq_one_of_iterate_eq_id φ hℓ h, one_smul] at h1

@[to_additive]
theorem measurePreserving_haar_of_iterate_eq_id (μ : Measure G) [IsHaarMeasure μ] [Regular μ]
    (φ : G ≃ₜ* G) {ℓ : ℕ} (hℓ : ℓ ≠ 0) (h : ∀ g, (⇑φ)^[ℓ] g = g) :
    MeasurePreserving (⇑φ) μ μ :=
  ⟨(map_continuous φ).measurable, map_haar_eq_self_of_iterate_eq_id μ φ hℓ h⟩

@[to_additive]
theorem measurePreserving_haar_symm_of_iterate_eq_id (μ : Measure G) [IsHaarMeasure μ]
    [Regular μ] (φ : G ≃ₜ* G) {ℓ : ℕ} (hℓ : ℓ ≠ 0) (h : ∀ g, (⇑φ)^[ℓ] g = g) :
    MeasurePreserving (⇑φ.symm) μ μ :=
  ⟨(map_continuous φ.symm).measurable, map_haar_symm_eq_self_of_iterate_eq_id μ φ hℓ h⟩

@[to_additive]
theorem measure_preimage_haar_eq_of_iterate_eq_id (μ : Measure G) [IsHaarMeasure μ] [Regular μ]
    (φ : G ≃ₜ* G) {ℓ : ℕ} (hℓ : ℓ ≠ 0) (h : ∀ g, (⇑φ)^[ℓ] g = g) (X : Set G) :
    μ (⇑φ ⁻¹' X) = μ X := by
  have h1 := mulEquivHaarChar_smul_preimage μ (X := X) φ
  rwa [mulEquivHaarChar_eq_one_of_iterate_eq_id φ hℓ h, one_smul] at h1

@[to_additive]
theorem integral_comp_haar_eq_of_iterate_eq_id (μ : Measure G) [IsHaarMeasure μ] [Regular μ]
    (φ : G ≃ₜ* G) {ℓ : ℕ} (hℓ : ℓ ≠ 0) (h : ∀ g, (⇑φ)^[ℓ] g = g) (f : G → ℝ) :
    ∫ g, f (φ g) ∂μ = ∫ g, f g ∂μ := by
  have hemb : MeasurableEmbedding (⇑φ) := φ.toHomeomorph.measurableEmbedding
  exact (measurePreserving_haar_of_iterate_eq_id μ φ hℓ h).integral_comp hemb f

section Stability

omit [MeasurableSpace G] [BorelSpace G] [IsTopologicalGroup G] [LocallyCompactSpace G] in

@[to_additive]
theorem _root_.ContinuousMulEquiv.preimage_symm_eq_of_preimage_eq (φ : G ≃ₜ* G) {D : Set G}
    (hstable : ⇑φ ⁻¹' D = D) : ⇑φ.symm ⁻¹' D = D := by
  conv_lhs => rw [← hstable]
  ext g
  simp [ContinuousMulEquiv.apply_symm_apply]

omit [MeasurableSpace G] [BorelSpace G] [IsTopologicalGroup G] [LocallyCompactSpace G] in

@[to_additive]
theorem _root_.ContinuousMulEquiv.preimage_eq_of_image_eq (φ : G ≃ₜ* G) {D : Set G}
    (hstable : ⇑φ '' D = D) : ⇑φ ⁻¹' D = D := by
  conv_lhs => rw [← hstable]
  rw [Set.preimage_image_eq D φ.injective]

end Stability

section Restricted

omit [IsTopologicalGroup G] [LocallyCompactSpace G] in

@[to_additive addEquiv_measurePreserving_restrict_of_map_eq_self]
theorem measurePreserving_restrict_of_map_eq_self (μ : Measure G) (φ : G ≃ₜ* G)
    (hmap : μ.map φ = μ) {D : Set G} (hD : MeasurableSet D) (hstable : ⇑φ ⁻¹' D = D) :
    MeasurePreserving (⇑φ) (μ.restrict D) (μ.restrict D) := by
  refine ⟨(map_continuous φ).measurable, ?_⟩
  conv_lhs => rw [← hstable]
  rw [← Measure.restrict_map (map_continuous φ).measurable hD, hmap]

@[to_additive]
theorem measurePreserving_restrict_haar_of_iterate_eq_id (μ : Measure G) [IsHaarMeasure μ]
    [Regular μ] (φ : G ≃ₜ* G) {ℓ : ℕ} (hℓ : ℓ ≠ 0) (h : ∀ g, (⇑φ)^[ℓ] g = g)
    {D : Set G} (hD : MeasurableSet D) (hstable : ⇑φ ⁻¹' D = D) :
    MeasurePreserving (⇑φ) (μ.restrict D) (μ.restrict D) :=
  measurePreserving_restrict_of_map_eq_self μ φ
    (map_haar_eq_self_of_iterate_eq_id μ φ hℓ h) hD hstable

@[to_additive]
theorem measurePreserving_restrict_haar_symm_of_iterate_eq_id (μ : Measure G) [IsHaarMeasure μ]
    [Regular μ] (φ : G ≃ₜ* G) {ℓ : ℕ} (hℓ : ℓ ≠ 0) (h : ∀ g, (⇑φ)^[ℓ] g = g)
    {D : Set G} (hD : MeasurableSet D) (hstable : ⇑φ ⁻¹' D = D) :
    MeasurePreserving (⇑φ.symm) (μ.restrict D) (μ.restrict D) :=
  measurePreserving_restrict_of_map_eq_self μ φ.symm
    (map_haar_symm_eq_self_of_iterate_eq_id μ φ hℓ h) hD
    (φ.preimage_symm_eq_of_preimage_eq hstable)

end Restricted

section MulEquivCurrency

@[to_additive]
theorem mulEquiv_measurePreserving_restrict_of_iterate_eq_id (μ : Measure G) [IsHaarMeasure μ]
    [Regular μ] (ψ : G ≃* G) (hc : Continuous ψ) (hc' : Continuous ψ.symm) {ℓ : ℕ}
    (hℓ : ℓ ≠ 0) (h : ∀ g, (fun x => ψ x)^[ℓ] g = g) {D : Set G} (hD : MeasurableSet D)
    (hstable : (fun x => ψ x) ⁻¹' D = D) :
    MeasurePreserving (fun x => ψ x) (μ.restrict D) (μ.restrict D) :=
  measurePreserving_restrict_haar_of_iterate_eq_id μ
    ({ ψ with continuous_toFun := hc, continuous_invFun := hc' } : G ≃ₜ* G) hℓ h hD hstable

@[to_additive]
theorem mulEquiv_measurePreserving_restrict_symm_of_iterate_eq_id (μ : Measure G)
    [IsHaarMeasure μ] [Regular μ] (ψ : G ≃* G) (hc : Continuous ψ) (hc' : Continuous ψ.symm)
    {ℓ : ℕ} (hℓ : ℓ ≠ 0) (h : ∀ g, (fun x => ψ x)^[ℓ] g = g) {D : Set G} (hD : MeasurableSet D)
    (hstable : (fun x => ψ x) ⁻¹' D = D) :
    MeasurePreserving (fun x => ψ.symm x) (μ.restrict D) (μ.restrict D) :=
  measurePreserving_restrict_haar_symm_of_iterate_eq_id μ
    ({ ψ with continuous_toFun := hc, continuous_invFun := hc' } : G ≃ₜ* G) hℓ h hD hstable

@[to_additive]
theorem mulEquiv_measurePreserving_restrict_pair_of_iterate_eq_id (μ : Measure G)
    [IsHaarMeasure μ] [Regular μ] (ψ : G ≃* G) (hc : Continuous ψ) (hc' : Continuous ψ.symm)
    {ℓ : ℕ} (hℓ : ℓ ≠ 0) (h : ∀ g, (fun x => ψ x)^[ℓ] g = g) {D : Set G} (hD : MeasurableSet D)
    (hstable : (fun x => ψ x) ⁻¹' D = D) :
    MeasurePreserving (fun x => ψ.symm x) (μ.restrict D) (μ.restrict D) ∧
      MeasurePreserving (fun x => ψ x) (μ.restrict D) (μ.restrict D) :=
  ⟨mulEquiv_measurePreserving_restrict_symm_of_iterate_eq_id μ ψ hc hc' hℓ h hD hstable,
    mulEquiv_measurePreserving_restrict_of_iterate_eq_id μ ψ hc hc' hℓ h hD hstable⟩

end MulEquivCurrency

end MeasureTheory

namespace FLT.HaarFiniteOrderGates

open MeasureTheory MeasureTheory.Measure
open scoped NNReal

section Inversion

variable (G : Type*) [CommGroup G] [TopologicalSpace G] [MeasurableSpace G]
    [BorelSpace G] [IsTopologicalGroup G] [LocallyCompactSpace G]

@[to_additive

                                                   ]
def invContinuousMulEquiv : G ≃ₜ* G where
  toFun g := g⁻¹
  invFun g := g⁻¹
  left_inv g := inv_inv g
  right_inv g := inv_inv g
  map_mul' a b := mul_inv a b
  continuous_toFun := continuous_inv
  continuous_invFun := continuous_inv

omit [MeasurableSpace G] [BorelSpace G] [LocallyCompactSpace G] in
@[to_additive (attr := simp)]
lemma invContinuousMulEquiv_apply (g : G) : invContinuousMulEquiv G g = g⁻¹ := rfl

omit [MeasurableSpace G] [BorelSpace G] [LocallyCompactSpace G] in
@[to_additive]
lemma invContinuousMulEquiv_coe : ⇑(invContinuousMulEquiv G) = fun g : G => g⁻¹ := rfl

omit [MeasurableSpace G] [BorelSpace G] [LocallyCompactSpace G] in

@[to_additive]
lemma invContinuousMulEquiv_iterate_two (g : G) :
    (⇑(invContinuousMulEquiv G))^[2] g = g := by
  rw [show (2 : ℕ) = 1 + 1 from rfl, Function.iterate_add_apply, Function.iterate_one]
  simp

variable {G}

@[to_additive]
theorem gate_map_inv_eq_self (μ : Measure G) [IsHaarMeasure μ] [Regular μ] :
    μ.map (fun g : G => g⁻¹) = μ := by
  have h := MeasureTheory.map_haar_eq_self_of_iterate_eq_id μ (invContinuousMulEquiv G)
    (ℓ := 2) (by norm_num) (invContinuousMulEquiv_iterate_two G)
  rwa [invContinuousMulEquiv_coe] at h

@[to_additive]
theorem gate_inv_two_routes (μ : Measure G) [IsHaarMeasure μ] [Regular μ] :
    μ.map (fun g : G => g⁻¹) = μ ∧ Measure.map Inv.inv μ = μ :=
  ⟨gate_map_inv_eq_self μ, Measure.map_inv_eq_self μ⟩

end Inversion

section RealNegation

end RealNegation

section Separation

noncomputable def doublingContinuousAddEquiv : ℝ ≃ₜ+ ℝ where
  toFun x := 2 * x
  invFun x := 2⁻¹ * x
  left_inv x := by norm_num [← mul_assoc]
  right_inv x := by norm_num [← mul_assoc]
  map_add' a b := mul_add 2 a b
  continuous_toFun := by fun_prop
  continuous_invFun := by fun_prop

@[simp] lemma doublingContinuousAddEquiv_apply (x : ℝ) :
    doublingContinuousAddEquiv x = 2 * x := rfl

end Separation

end FLT.HaarFiniteOrderGates

