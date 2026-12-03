import Mathlib.Algebra.AffineMonoid.Basic
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Scheme
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Countable
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Computability.Primrec.Basic
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.Grade
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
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
import Mathlib.Topology.Algebra.Nonarchimedean.TotallyDisconnected
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Category.Compactum
import Mathlib.Topology.Category.TopCat.Monoidal
import Mathlib.Topology.Connected.Separation
import Mathlib.Topology.ContinuousMap.CompactlySupported
import Mathlib.Topology.EMetricSpace.Paracompact
import Mathlib.Topology.ExtremallyDisconnected
import Mathlib.Topology.Hom.Open
import Mathlib.Topology.MetricSpace.Ultra.TotallySeparated
import Mathlib.Topology.Order.Hom.Esakia
import Mathlib.Topology.Order.LawsonTopology
import Mathlib.Topology.Order.Priestley
import Mathlib.Topology.Separation.AlexandrovDiscrete
import Mathlib.Topology.Separation.Lemmas
import Mathlib.Topology.Separation.LinearUpperLowerSetTopology
import Mathlib.Topology.UniformSpace.Uniformizable
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.Spec
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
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
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.AdeleRing
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Equiv
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.Topology.Algebra.Group.OpenMapping
import Mathlib.Topology.Algebra.LinearMapCompletion
import Mathlib.Topology.Algebra.Order.Support
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Algebra.Valued.LocallyCompact
import Mathlib.Topology.Baire.LocallyCompactRegular
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Compactness.Paracompact
import Mathlib.Topology.Order.Hom.Basic
import Mathlib.Topology.Order.ScottTopology
import Mathlib.Topology.Separation.CompletelyRegular
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Definitions.Def_NumberField_AdelicHaar
import Definitions.Def_M4aHerbrand_AdeleTopologyFacts
import Definitions.Def_M4aHerbrand_IdeleClassVocab
import P2M.Util
namespace P2MW.S_M4aHerbrand_IdeleGaloisDescent_measurePreserving_unitsAct

set_option autoImplicit false

open MeasureTheory NumberField

namespace K42G1

p2m_open "MeasureTheory Measure MeasureTheory.Measure Topology"

theorem eq_smul_of_sigmaCompact {G : Type*} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]
    [LocallyCompactSpace G] [SigmaCompactSpace G] [MeasurableSpace G] [BorelSpace G]
    (μ' μ : Measure G) [IsHaarMeasure μ] [IsFiniteMeasureOnCompacts μ'] [IsMulLeftInvariant μ'] :
    μ' = haarScalarFactor μ' μ • μ := by
  ext s _hs
  have hcov : s = ⋃ n : ℕ, s ∩ compactCovering G n := by
    rw [← Set.inter_iUnion, iUnion_compactCovering, Set.inter_univ]
  have hmono : Monotone fun n : ℕ => s ∩ compactCovering G n := fun m n hmn =>
    Set.inter_subset_inter_right _ (compactCovering_subset G hmn)
  rw [hcov, hmono.measure_iUnion, hmono.measure_iUnion]
  congr 1
  ext n
  rw [Measure.smul_apply]
  exact measure_isMulInvariant_eq_smul_of_isCompact_closure μ' μ
    ((isCompact_compactCovering G n).closure_of_subset Set.inter_subset_right)

theorem hsf_congr {G : Type*} [Group G] [TopologicalSpace G] [IsTopologicalGroup G] [MeasurableSpace G]
    [BorelSpace G] {μ₁ μ₂ ν : Measure G} [IsHaarMeasure ν]
    [IsFiniteMeasureOnCompacts μ₁] [IsMulLeftInvariant μ₁]
    [IsFiniteMeasureOnCompacts μ₂] [IsMulLeftInvariant μ₂] (h : μ₁ = μ₂) :
    haarScalarFactor μ₁ ν = haarScalarFactor μ₂ ν := by
  subst h
  rfl

theorem haarScalarFactor_map_eq_one_of_iterate_eq_id {G : Type*} [Group G] [TopologicalSpace G]
    [IsTopologicalGroup G] [LocallyCompactSpace G] [MeasurableSpace G] [BorelSpace G]
    (ν : Measure G) [IsHaarMeasure ν] (φ : G ≃ₜ* G) {n : ℕ} (hn : n ≠ 0)
    (hφ : (⇑φ)^[n] = id) :
    haarScalarFactor (ν.map φ) ν = 1 := by
  have hmeas : Measurable (φ : G → G) := φ.continuous.measurable
  have step : ∀ (μ' : Measure G) [IsHaarMeasure μ'],
      haarScalarFactor (μ'.map φ) ν = haarScalarFactor μ' ν * haarScalarFactor (ν.map φ) ν := by
    intro μ' _
    rw [haarScalarFactor_eq_mul (μ'.map φ) (ν.map φ) ν, haarScalarFactor_map]
  let ψ : ℕ → (G ≃ₜ* G) := fun k => (fun e : G ≃ₜ* G => e.trans φ)^[k] (ContinuousMulEquiv.refl G)
  have hψ : ∀ k, (⇑(ψ k) : G → G) = (⇑φ)^[k] := by
    intro k
    induction k with
    | zero => rfl
    | succ k ih =>
      show (⇑((fun e : G ≃ₜ* G => e.trans φ)^[k + 1] (ContinuousMulEquiv.refl G)) : G → G) = (⇑φ)^[k + 1]
      rw [Function.iterate_succ_apply', Function.iterate_succ', ← ih]
      rfl
  have hk : ∀ k, haarScalarFactor (ν.map (ψ k)) ν = haarScalarFactor (ν.map φ) ν ^ k := by
    intro k
    induction k with
    | zero =>
      have h0 : ν.map (ψ 0) = ν := Measure.map_id
      rw [hsf_congr h0, haarScalarFactor_self, pow_zero]
    | succ k ih =>
      have h1 : ν.map (ψ (k + 1)) = (ν.map (ψ k)).map φ := by
        rw [show ψ (k + 1) = (ψ k).trans φ from Function.iterate_succ_apply' _ _ _]
        exact (Measure.map_map hmeas (ψ k).continuous.measurable).symm
      rw [hsf_congr h1, step, ih, pow_succ]
  have h2 : ν.map (ψ n) = ν := by
    rw [show (⇑(ψ n) : G → G) = id from (hψ n).trans hφ]
    exact Measure.map_id
  have hnn := hk n
  rw [hsf_congr h2, haarScalarFactor_self] at hnn
  have h' : ((haarScalarFactor (ν.map φ) ν : ℝ)) ^ n = 1 := by exact_mod_cast hnn.symm
  exact_mod_cast (pow_eq_one_iff_of_nonneg (NNReal.coe_nonneg _) hn).mp h'

end K42G1

theorem solution
    (K L : Type) [Field K] [Field L] [NumberField L] [Algebra K L] [FiniteDimensional K L]
    (D : M4aHerbrand.IdeleGaloisDescent (𝓞 L) K L) (σ : L ≃ₐ[K] L)
    [MeasurableSpace (AdeleRing (𝓞 L) L)ˣ] [BorelSpace (AdeleRing (𝓞 L) L)ˣ]
    (ν : Measure (AdeleRing (𝓞 L) L)ˣ) [ν.IsHaarMeasure] :
    MeasurePreserving (D.unitsAct σ) ν ν := by

  haveI : LocallyCompactSpace (AdeleRing (𝓞 L) L)ᵐᵒᵖ :=
    MulOpposite.opHomeomorph.symm.isClosedEmbedding.locallyCompactSpace
  haveI : LocallyCompactSpace (AdeleRing (𝓞 L) L)ˣ := Units.isClosedEmbedding_embedProduct.locallyCompactSpace
  haveI : SigmaCompactSpace (AdeleRing (𝓞 L) L)ᵐᵒᵖ :=
    MulOpposite.opHomeomorph.symm.isClosedEmbedding.sigmaCompactSpace
  haveI : SigmaCompactSpace (AdeleRing (𝓞 L) L)ˣ := Units.isClosedEmbedding_embedProduct.sigmaCompactSpace

  have hcont : ∀ τ : L ≃ₐ[K] L, Continuous (D.unitsAct τ) := fun τ =>
    Continuous.units_map ((D.act τ).toMulEquiv.toMonoidHom) (D.continuous_act τ)
  have hinv : ∀ x, (D.unitsAct σ).symm x = D.unitsAct σ⁻¹ x := fun x => by
    rw [map_inv]; rfl
  let φ : (AdeleRing (𝓞 L) L)ˣ ≃ₜ* (AdeleRing (𝓞 L) L)ˣ :=
    { (D.unitsAct σ : (AdeleRing (𝓞 L) L)ˣ ≃* (AdeleRing (𝓞 L) L)ˣ) with
      continuous_toFun := hcont σ
      continuous_invFun := by
        change Continuous fun x => (D.unitsAct σ).symm x
        simp_rw [hinv]
        exact hcont σ⁻¹ }
  have hφ : (φ : (AdeleRing (𝓞 L) L)ˣ → (AdeleRing (𝓞 L) L)ˣ) = D.unitsAct σ := rfl

  have hiter : ∀ (m : ℕ) (z : (AdeleRing (𝓞 L) L)ˣ), ((⇑φ)^[m]) z = D.unitsAct (σ ^ m) z := by
    intro m
    induction m with
    | zero => intro z; rw [Function.iterate_zero, pow_zero, map_one]; rfl
    | succ m ih =>
      intro z
      rw [Function.iterate_succ_apply', ih, hφ, pow_succ', map_mul]
      rfl
  have hid : ((⇑φ)^[orderOf σ]) = id := by
    funext z
    rw [hiter, pow_orderOf_eq_one, map_one]
    rfl
  haveI : Measure.IsHaarMeasure (ν.map φ) := ContinuousMulEquiv.isHaarMeasure_map ν φ
  have hc := K42G1.haarScalarFactor_map_eq_one_of_iterate_eq_id ν φ (orderOf_pos σ).ne' hid
  have hmap : ν.map (D.unitsAct σ) = ν := by
    rw [← hφ]
    have h := K42G1.eq_smul_of_sigmaCompact (ν.map φ) ν
    rwa [hc, one_smul] at h
  exact ⟨(hcont σ).measurable, hmap⟩
