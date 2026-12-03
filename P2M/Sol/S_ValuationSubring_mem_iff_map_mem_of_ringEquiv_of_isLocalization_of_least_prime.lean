import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.DirectSum.Internal
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.Nilpotent
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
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
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.DirectSum.Algebra
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Field.Dense
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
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
import Mathlib.GroupTheory.Commutator.Finite
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.MeasureTheory.Measure.FiniteMeasure
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Padics.PadicNumbers
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Interval.Basic
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RepresentationTheory.Homological.GroupCohomology.Basic
import Mathlib.RepresentationTheory.Invariants
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.Topology.Algebra.LinearMapCompletion
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_ValuationSubring_mem_iff_map_mem_of_ringEquiv_of_isLocalization_of_least_prime

set_option autoImplicit false

namespace IValAux

theorem map_mem_maximalIdeal
    {R K : Type} [CommRing R] [Field K] [Algebra R K]
    (C B : Subalgebra R K) (hCB : C ≤ B) (W : ValuationSubring K)
    (hBW : ∀ f : K, f ∈ B → f ∈ W)
    (y : Ideal ↥C) (ϖ : R) (hϖy : algebraMap R ↥C ϖ ∈ y)
    (hcen : ∀ b : ↥C, b ∈ y ↔ ∃ hb : (b : K) ∈ W, (⟨(b : K), hb⟩ : ↥W) ∈ IsLocalRing.maximalIdeal ↥W)
    (hleast : ∀ Q : Ideal ↥B, Q.IsPrime → algebraMap R ↥B ϖ ∈ Q →
      (∀ b : ↥C, (⟨(b : K), hCB b.2⟩ : ↥B) ∈ Q ↔ b ∈ y) →
      ∀ b : ↥B, (⟨(b : K), hBW _ b.2⟩ : ↥W) ∈ IsLocalRing.maximalIdeal ↥W → b ∈ Q)
    (ρ : K ≃+* K)
    (hC : ∀ a : K, a ∈ C → ρ a ∈ C)
    (hB : ∀ f : K, f ∈ B → ρ f ∈ B)
    (hy : ∀ (b : ↥C) (hb : ρ (b : K) ∈ C), b ∈ y ↔ (⟨ρ (b : K), hb⟩ : ↥C) ∈ y)
    (b : ↥B) (hb : (⟨(b : K), hBW _ b.2⟩ : ↥W) ∈ IsLocalRing.maximalIdeal ↥W) :
    (⟨ρ (b : K), hBW _ (hB _ b.2)⟩ : ↥W) ∈ IsLocalRing.maximalIdeal ↥W := by
  classical

  let φ : ↥B →+* ↥W :=
    { toFun := fun b => ⟨ρ (b : K), hBW _ (hB _ b.2)⟩
      map_one' := by ext; simp
      map_mul' := by intro a b; ext; simp
      map_zero' := by ext; simp
      map_add' := by intro a b; ext; simp }
  have hφ : ∀ b : ↥B, (φ b : ↥W) = ⟨ρ (b : K), hBW _ (hB _ b.2)⟩ := fun _ => rfl
  let Q : Ideal ↥B := Ideal.comap φ (IsLocalRing.maximalIdeal ↥W)
  have hQp : Q.IsPrime := Ideal.comap_isPrime φ _
  have hϖQ : algebraMap R ↥B ϖ ∈ Q := by
    rw [Ideal.mem_comap, hφ]
    have h1 : ρ ((algebraMap R ↥C ϖ : ↥C) : K) ∈ C := hC _ (algebraMap R ↥C ϖ).2
    have h2 := (hy (algebraMap R ↥C ϖ) h1).mp hϖy
    obtain ⟨hb', hm⟩ := (hcen _).mp h2
    have hcoe : ((algebraMap R ↥B ϖ : ↥B) : K) = ((algebraMap R ↥C ϖ : ↥C) : K) := by
      simp [Subalgebra.algebraMap_eq]
    convert hm using 2
    rfl
  have hQC : ∀ b : ↥C, (⟨(b : K), hCB b.2⟩ : ↥B) ∈ Q ↔ b ∈ y := by
    intro b
    rw [Ideal.mem_comap, hφ]
    have h1 : ρ (b : K) ∈ C := hC _ b.2
    rw [hy b h1, hcen ⟨ρ (b : K), h1⟩]
    constructor
    · intro hm; exact ⟨_, hm⟩
    · rintro ⟨_, hm⟩; exact hm
  have := hleast Q hQp hϖQ hQC b hb
  rw [Ideal.mem_comap, hφ] at this
  exact this

theorem mem_of_mem
    {R K : Type} [CommRing R] [Field K] [Algebra R K]
    (C B : Subalgebra R K) (hCB : C ≤ B) (W : ValuationSubring K)
    (hBW : ∀ f : K, f ∈ B → f ∈ W)
    (y : Ideal ↥C) (ϖ : R) (hϖy : algebraMap R ↥C ϖ ∈ y)
    (hloc : ∀ f : K, f ∈ W ↔ ∃ g h : ↥B, (⟨(h : K), hBW _ h.2⟩ : ↥W) ∉ IsLocalRing.maximalIdeal ↥W ∧ f * (h : K) = (g : K))
    (hcen : ∀ b : ↥C, b ∈ y ↔ ∃ hb : (b : K) ∈ W, (⟨(b : K), hb⟩ : ↥W) ∈ IsLocalRing.maximalIdeal ↥W)
    (hleast : ∀ Q : Ideal ↥B, Q.IsPrime → algebraMap R ↥B ϖ ∈ Q →
      (∀ b : ↥C, (⟨(b : K), hCB b.2⟩ : ↥B) ∈ Q ↔ b ∈ y) →
      ∀ b : ↥B, (⟨(b : K), hBW _ b.2⟩ : ↥W) ∈ IsLocalRing.maximalIdeal ↥W → b ∈ Q)
    (ρ : K ≃+* K)
    (hC : ∀ a : K, a ∈ C → ρ a ∈ C) (hC' : ∀ a : K, a ∈ C → ρ.symm a ∈ C)
    (hB : ∀ f : K, f ∈ B → ρ f ∈ B) (hB' : ∀ f : K, f ∈ B → ρ.symm f ∈ B)
    (hy : ∀ (b : ↥C) (hb : ρ (b : K) ∈ C), b ∈ y ↔ (⟨ρ (b : K), hb⟩ : ↥C) ∈ y)
    (f : K) (hf : f ∈ W) : ρ f ∈ W := by
  classical

  have hy' : ∀ (b : ↥C) (hb : ρ.symm (b : K) ∈ C), b ∈ y ↔ (⟨ρ.symm (b : K), hb⟩ : ↥C) ∈ y := by
    intro b hb
    have h1 : ρ ((⟨ρ.symm (b : K), hb⟩ : ↥C) : K) ∈ C := by simp
    have h2 := hy ⟨ρ.symm (b : K), hb⟩ h1
    have h3 : (⟨ρ ((⟨ρ.symm (b : K), hb⟩ : ↥C) : K), h1⟩ : ↥C) = b := by ext; simp
    rw [h3] at h2
    exact h2.symm
  obtain ⟨g, h, hh, hfh⟩ := (hloc f).mp hf
  refine (hloc (ρ f)).mpr ⟨⟨ρ (g : K), hB _ g.2⟩, ⟨ρ (h : K), hB _ h.2⟩, ?_, ?_⟩
  · intro hm
    have := map_mem_maximalIdeal C B hCB W hBW y ϖ hϖy hcen hleast ρ.symm hC' hB' hy' ⟨ρ (h : K), hB _ h.2⟩ hm
    apply hh
    convert this using 2
    simp
  · simp only
    rw [← map_mul, hfh]

end IValAux

theorem solution
    {R K : Type} [CommRing R] [Field K] [Algebra R K]
    (C B : Subalgebra R K) (hCB : C ≤ B) (W : ValuationSubring K)
    (hBW : ∀ f : K, f ∈ B → f ∈ W)
    (y : Ideal ↥C) (ϖ : R) (hϖy : algebraMap R ↥C ϖ ∈ y)

    (hloc : ∀ f : K, f ∈ W ↔ ∃ g h : ↥B, (⟨(h : K), hBW _ h.2⟩ : ↥W) ∉ IsLocalRing.maximalIdeal ↥W ∧ f * (h : K) = (g : K))

    (hcen : ∀ b : ↥C, b ∈ y ↔ ∃ hb : (b : K) ∈ W, (⟨(b : K), hb⟩ : ↥W) ∈ IsLocalRing.maximalIdeal ↥W)

    (hleast : ∀ Q : Ideal ↥B, Q.IsPrime → algebraMap R ↥B ϖ ∈ Q →
      (∀ b : ↥C, (⟨(b : K), hCB b.2⟩ : ↥B) ∈ Q ↔ b ∈ y) →
      ∀ b : ↥B, (⟨(b : K), hBW _ b.2⟩ : ↥W) ∈ IsLocalRing.maximalIdeal ↥W → b ∈ Q)

    (τ : K ≃+* K)
    (hC : ∀ a : K, a ∈ C → τ a ∈ C) (hC' : ∀ a : K, a ∈ C → τ.symm a ∈ C)
    (hB : ∀ f : K, f ∈ B → τ f ∈ B) (hB' : ∀ f : K, f ∈ B → τ.symm f ∈ B)
    (hy : ∀ (b : ↥C) (hb : τ (b : K) ∈ C), b ∈ y ↔ (⟨τ (b : K), hb⟩ : ↥C) ∈ y) :
    ∀ f : K, f ∈ W ↔ τ f ∈ W := by
  intro f
  constructor
  · exact IValAux.mem_of_mem C B hCB W hBW y ϖ hϖy hloc hcen hleast τ hC hC' hB hB' hy f
  · intro hf
    have hy' : ∀ (b : ↥C) (hb : τ.symm (b : K) ∈ C), b ∈ y ↔ (⟨τ.symm (b : K), hb⟩ : ↥C) ∈ y := by
      intro b hb
      have h1 : τ ((⟨τ.symm (b : K), hb⟩ : ↥C) : K) ∈ C := by simp
      have h2 := hy ⟨τ.symm (b : K), hb⟩ h1
      have h3 : (⟨τ ((⟨τ.symm (b : K), hb⟩ : ↥C) : K), h1⟩ : ↥C) = b := by ext; simp
      rw [h3] at h2
      exact h2.symm
    have := IValAux.mem_of_mem C B hCB W hBW y ϖ hϖy hloc hcen hleast τ.symm hC' (by simpa using hC) hB' (by simpa using hB) hy' (τ f) hf
    simpa using this

end S_ValuationSubring_mem_iff_map_mem_of_ringEquiv_of_isLocalization_of_least_prime
end P2MW

-- merged from Theorems/Thm_ValuationSubring_mem_iff_map_mem_of_ringEquiv_of_isLocalization_of_least_prime.lean
section
set_option autoImplicit false

theorem ValuationSubring.mem_iff_map_mem_of_ringEquiv_of_isLocalization_of_least_prime
    {R K : Type} [CommRing R] [Field K] [Algebra R K]
    (C B : Subalgebra R K) (hCB : C ≤ B) (W : ValuationSubring K)
    (hBW : ∀ f : K, f ∈ B → f ∈ W)
    (y : Ideal ↥C) (ϖ : R) (hϖy : algebraMap R ↥C ϖ ∈ y)

    (hloc : ∀ f : K, f ∈ W ↔ ∃ g h : ↥B, (⟨(h : K), hBW _ h.2⟩ : ↥W) ∉ IsLocalRing.maximalIdeal ↥W ∧ f * (h : K) = (g : K))

    (hcen : ∀ b : ↥C, b ∈ y ↔ ∃ hb : (b : K) ∈ W, (⟨(b : K), hb⟩ : ↥W) ∈ IsLocalRing.maximalIdeal ↥W)

    (hleast : ∀ Q : Ideal ↥B, Q.IsPrime → algebraMap R ↥B ϖ ∈ Q →
      (∀ b : ↥C, (⟨(b : K), hCB b.2⟩ : ↥B) ∈ Q ↔ b ∈ y) →
      ∀ b : ↥B, (⟨(b : K), hBW _ b.2⟩ : ↥W) ∈ IsLocalRing.maximalIdeal ↥W → b ∈ Q)

    (τ : K ≃+* K)
    (hC : ∀ a : K, a ∈ C → τ a ∈ C) (hC' : ∀ a : K, a ∈ C → τ.symm a ∈ C)
    (hB : ∀ f : K, f ∈ B → τ f ∈ B) (hB' : ∀ f : K, f ∈ B → τ.symm f ∈ B)
    (hy : ∀ (b : ↥C) (hb : τ (b : K) ∈ C), b ∈ y ↔ (⟨τ (b : K), hb⟩ : ↥C) ∈ y) :
    ∀ f : K, f ∈ W ↔ τ f ∈ W := by p2m_exact_reverting @_root_.P2MW.S_ValuationSubring_mem_iff_map_mem_of_ringEquiv_of_isLocalization_of_least_prime.solution

end
