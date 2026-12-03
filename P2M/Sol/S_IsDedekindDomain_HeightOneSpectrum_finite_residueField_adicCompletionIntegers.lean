import Mathlib.Algebra.AffineMonoid.Basic
import Mathlib.Algebra.Azumaya.Basic
import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.Module.StablyFree.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Algebra.Ring.WithZero
import Mathlib.AlgebraicGeometry.Scheme
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Manifold.Sheaf.LocallyRingedSpace
import Mathlib.GroupTheory.IsPerfect
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.Ideal.Quotient.HasFiniteQuotients
import Mathlib.RingTheory.LaurentSeries
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleModule.WedderburnArtin
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.TotallySplit
import Mathlib.RingTheory.WittVector.IsPoly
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
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Category.Compactum
import Lean.Meta.Inductive
import Mathlib.Algebra.Azumaya.Defs
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.Central.End
import Mathlib.Algebra.Central.TensorProduct
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Polynomial.Bivariate
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.AlgebraicGeometry.Spec
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Order
import Mathlib.Analysis.CStarAlgebra.Module.Constructions
import Mathlib.Analysis.CStarAlgebra.SpecialFunctions.PosPart
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Category.Bipointed
import Mathlib.CategoryTheory.Monad.Types
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Monoidal.Skeleton
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Combinatorics.SimpleGraph.Walk.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.Geometry.Manifold.Sheaf.Smooth
import Mathlib.Geometry.RingedSpace.OpenImmersion
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.LinearDisjoint
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.MeasureTheory.Measure.FiniteMeasure
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Interval.Basic
import Mathlib.RepresentationTheory.Homological.GroupCohomology.Basic
import Mathlib.RepresentationTheory.Invariants
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Binomial
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Etale.Field
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Flat.Rank
import Mathlib.RingTheory.HahnSeries.PowerSeries
import Mathlib.RingTheory.HahnSeries.Summable
import Mathlib.RingTheory.Ideal.AssociatedPrime.Finiteness
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.PowerSeries.Inverse
import Mathlib.RingTheory.PowerSeries.Trunc
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleModule.Isotypic
import Mathlib.RingTheory.SimpleRing.Congr
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.SimpleRing.Matrix
import Mathlib.RingTheory.Smooth.Flat
import Mathlib.RingTheory.UniqueFactorizationDomain.ClassGroup
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_IsDedekindDomain_HeightOneSpectrum_finite_residueField_adicCompletionIntegers

set_option autoImplicit false
universe u v
open IsDedekindDomain
set_option maxHeartbeats 6400000
set_option synthInstance.maxHeartbeats 1600000

theorem solution
    {R : Type u} [CommRing R] [IsDedekindDomain R] (K : Type v) [Field K] [Algebra R K] [IsFractionRing R K]
    (v : HeightOneSpectrum R) [Finite (R ⧸ v.asIdeal)] :
    Finite (IsLocalRing.ResidueField (v.adicCompletionIntegers K)) := by
  classical
  have hv : (Valued.v : Valuation (v.adicCompletion K) (WithZero (Multiplicative ℤ))).Integers (v.adicCompletionIntegers K) :=
    Valuation.valuationSubring.integers _

  have step1 : ∀ k : K, v.valuation K k ≤ 1 → ∃ r : R, v.valuation K (k - algebraMap R K r) < 1 := by
    intro k hk
    have hkmem : k ∈ (v.valuation K).valuationSubring := hk
    rw [← IsDedekindDomain.HeightOneSpectrum.valuationSubringAtPrime_eq_valuationSubring] at hkmem
    obtain ⟨a, s, hs, rfl⟩ : ∃ (a s : R) (_ : s ∈ v.asIdeal.primeCompl), k = algebraMap R K a * (algebraMap R K s)⁻¹ := hkmem
    have hs' : s ∉ v.asIdeal := hs

    haveI := v.isMaximal
    letI := Ideal.Quotient.field v.asIdeal
    obtain ⟨t, ht⟩ : ∃ t : R, s * t - 1 ∈ v.asIdeal := by
      have hs0 : (Ideal.Quotient.mk v.asIdeal s) ≠ 0 := by
        rwa [ne_eq, Ideal.Quotient.eq_zero_iff_mem]
      obtain ⟨t, ht⟩ := Ideal.Quotient.mk_surjective ((Ideal.Quotient.mk v.asIdeal s)⁻¹)
      refine ⟨t, ?_⟩
      rw [← Ideal.Quotient.eq_zero_iff_mem, map_sub, map_one, map_mul, ht, mul_inv_cancel₀ hs0, sub_self]
    refine ⟨a * t, ?_⟩
    have hvs : v.valuation K (algebraMap R K s) = 1 := by
      rw [IsDedekindDomain.HeightOneSpectrum.valuation_of_algebraMap]
      exact (IsDedekindDomain.HeightOneSpectrum.intValuation_eq_one_iff).2 hs'
    have hs0K : algebraMap R K s ≠ 0 := by
      intro h; rw [h, map_zero] at hvs; exact zero_ne_one hvs
    have hrw : algebraMap R K a * (algebraMap R K s)⁻¹ - algebraMap R K (a * t) =
        algebraMap R K a * (algebraMap R K s)⁻¹ * (1 - algebraMap R K (s * t)) := by
      rw [map_mul, map_mul]; field_simp
    rw [hrw, map_mul, map_mul, map_inv₀, hvs, inv_one, mul_one]
    calc v.valuation K (algebraMap R K a) * v.valuation K (1 - algebraMap R K (s * t))
        ≤ 1 * v.valuation K (1 - algebraMap R K (s * t)) := by
          gcongr; exact v.valuation_le_one a
      _ < 1 := by
          have ht' : 1 - s * t ∈ v.asIdeal := by rw [← neg_sub]; exact v.asIdeal.neg_mem ht
          rw [one_mul, ← map_one (algebraMap R K), ← map_sub, IsDedekindDomain.HeightOneSpectrum.valuation_lt_one_iff_mem]
          exact ht'

  let ψ : R →+* IsLocalRing.ResidueField (v.adicCompletionIntegers K) :=
    (IsLocalRing.residue (v.adicCompletionIntegers K)).comp (algebraMap R (v.adicCompletionIntegers K))
  have hψ : Function.Surjective ψ := by
    intro xbar
    obtain ⟨x, rfl⟩ := Ideal.Quotient.mk_surjective xbar

    have hopen : IsOpen {y : v.adicCompletion K | Valued.v (y - x) < 1} := by
      rw [isOpen_iff_mem_nhds]
      intro y hy
      rw [Valued.mem_nhds]
      refine ⟨1, fun z hz => ?_⟩
      have hz' : Valued.v (z - y) < 1 := by
        have h := hz
        simp only [Set.mem_setOf_eq, Units.val_one] at h
        exact (Valuation.restrict_lt_one_iff Valued.v).1 h
      show Valued.v (z - x) < 1
      calc Valued.v (z - x) = Valued.v (z - y + (y - x)) := by rw [sub_add_sub_cancel]
        _ ≤ max (Valued.v (z - y)) (Valued.v (y - x)) := Valuation.map_add _ _ _
        _ < 1 := max_lt hz' hy
    obtain ⟨k, hk⟩ := (IsDedekindDomain.HeightOneSpectrum.denseRange_algebraMap K v).exists_mem_open hopen
      ⟨x, by simp⟩
    have hk' : Valued.v (algebraMap K (v.adicCompletion K) k - (x : v.adicCompletion K)) < 1 := hk
    have hcoeK : ∀ k : K, Valued.v (algebraMap K (v.adicCompletion K) k) = v.valuation K k := fun k =>
      IsDedekindDomain.HeightOneSpectrum.valuedAdicCompletion_eq_valuation' v k
    have hkv : Valued.v (algebraMap K (v.adicCompletion K) k) = v.valuation K k := hcoeK k
    have hk1 : v.valuation K k ≤ 1 := by
      rw [← hkv]
      calc Valued.v (algebraMap K (v.adicCompletion K) k)
          = Valued.v (algebraMap K (v.adicCompletion K) k - x + x) := by rw [sub_add_cancel]
        _ ≤ max (Valued.v (algebraMap K (v.adicCompletion K) k - x)) (Valued.v (x : v.adicCompletion K)) := Valuation.map_add _ _ _
        _ ≤ 1 := max_le hk'.le x.2
    obtain ⟨r, hr⟩ := step1 k hk1
    refine ⟨r, ?_⟩
    show IsLocalRing.residue _ (algebraMap R (v.adicCompletionIntegers K) r) = IsLocalRing.residue _ x
    rw [← sub_eq_zero, ← map_sub, IsLocalRing.residue_eq_zero_iff, IsLocalRing.mem_maximalIdeal, mem_nonunits_iff,
      hv.isUnit_iff_valuation_eq_one]

    apply ne_of_lt
    have hcoe : (((algebraMap R (v.adicCompletionIntegers K) r - x : v.adicCompletionIntegers K) : v.adicCompletion K)) =
        algebraMap K (v.adicCompletion K) (algebraMap R K r) - (x : v.adicCompletion K) := by
      rw [AddSubgroupClass.coe_sub, IsDedekindDomain.HeightOneSpectrum.algebraMap_adicCompletionIntegers_apply]
      rfl
    show Valued.v (((algebraMap R (v.adicCompletionIntegers K) r - x : v.adicCompletionIntegers K) : v.adicCompletion K)) < 1
    rw [hcoe]
    have hrk : Valued.v (algebraMap K (v.adicCompletion K) (algebraMap R K r) - algebraMap K (v.adicCompletion K) k) < 1 := by
      rw [← map_sub, hcoeK, ← neg_sub, Valuation.map_neg]
      exact hr
    calc Valued.v (algebraMap K (v.adicCompletion K) (algebraMap R K r) - (x : v.adicCompletion K))
        = Valued.v (algebraMap K (v.adicCompletion K) (algebraMap R K r) - algebraMap K (v.adicCompletion K) k +
            (algebraMap K (v.adicCompletion K) k - x)) := by rw [sub_add_sub_cancel]
      _ ≤ max (Valued.v (algebraMap K (v.adicCompletion K) (algebraMap R K r) - algebraMap K (v.adicCompletion K) k))
            (Valued.v (algebraMap K (v.adicCompletion K) k - x)) := Valuation.map_add _ _ _
      _ < 1 := max_lt hrk hk'
  haveI : Finite (R ⧸ v.asIdeal) := inferInstance

  have hker : ∀ r ∈ v.asIdeal, ψ r = 0 := by
    intro r hr
    show IsLocalRing.residue _ (algebraMap R (v.adicCompletionIntegers K) r) = 0
    rw [IsLocalRing.residue_eq_zero_iff, IsLocalRing.mem_maximalIdeal, mem_nonunits_iff,
      hv.isUnit_iff_valuation_eq_one]
    apply ne_of_lt
    show Valued.v ((algebraMap R (v.adicCompletionIntegers K) r : v.adicCompletionIntegers K) : v.adicCompletion K) < 1
    rw [IsDedekindDomain.HeightOneSpectrum.algebraMap_adicCompletionIntegers_apply]
    show Valued.v (algebraMap K (v.adicCompletion K) (algebraMap R K r)) < 1
    have h1 : Valued.v (algebraMap K (v.adicCompletion K) (algebraMap R K r)) = v.valuation K (algebraMap R K r) :=
      IsDedekindDomain.HeightOneSpectrum.valuedAdicCompletion_eq_valuation' v _
    rw [h1, IsDedekindDomain.HeightOneSpectrum.valuation_lt_one_iff_mem]
    exact hr
  let ψbar : R ⧸ v.asIdeal →+* IsLocalRing.ResidueField (v.adicCompletionIntegers K) :=
    Ideal.Quotient.lift v.asIdeal ψ hker
  refine Finite.of_surjective ψbar fun y => ?_
  obtain ⟨r, rfl⟩ := hψ y
  exact ⟨Ideal.Quotient.mk _ r, rfl⟩

end S_IsDedekindDomain_HeightOneSpectrum_finite_residueField_adicCompletionIntegers
end P2MW

-- merged from Theorems/Thm_IsDedekindDomain_HeightOneSpectrum_finite_residueField_adicCompletionIntegers.lean
section
set_option autoImplicit false
universe u v
open IsDedekindDomain
theorem IsDedekindDomain.HeightOneSpectrum.finite_residueField_adicCompletionIntegers
    {R : Type u} [CommRing R] [IsDedekindDomain R] (K : Type v) [Field K] [Algebra R K] [IsFractionRing R K]
    (v : HeightOneSpectrum R) [Finite (R ⧸ v.asIdeal)] :
    Finite (IsLocalRing.ResidueField (v.adicCompletionIntegers K)) := by p2m_exact_reverting @_root_.P2MW.S_IsDedekindDomain_HeightOneSpectrum_finite_residueField_adicCompletionIntegers.solution

end
