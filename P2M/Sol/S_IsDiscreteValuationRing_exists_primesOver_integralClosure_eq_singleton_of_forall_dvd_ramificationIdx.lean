import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Nat.Choose.Multinomial
import Mathlib.Data.Num.Lemmas
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.RamificationInertia.Basic
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.SuccPred.Tree
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.TotallySplit
import Mathlib.RingTheory.WittVector.IsPoly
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
import Lean.Meta.Inductive
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Polynomial.Bivariate
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Basic
import Mathlib.Analysis.CStarAlgebra.Module.Constructions
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.Matrix.Normed
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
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
import Mathlib.Data.List.ToFinsupp
import Mathlib.Data.Nat.Bitwise
import Mathlib.Data.Nat.Factorial.DoubleFactorial
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Data.Nat.PSub
import Mathlib.Data.Nat.Size
import Mathlib.Data.Num.Bitwise
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RingTheory.Etale.Field
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Flat.Rank
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.Smooth.Flat
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.UniformSpace.Matrix
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_IsDiscreteValuationRing_exists_primesOver_integralClosure_eq_singleton_of_forall_dvd_ramificationIdx

set_option autoImplicit false
set_option maxHeartbeats 800000

theorem solution
    {O : Type*} [CommRing O] [IsDomain O] [IsDiscreteValuationRing O]
    (F : Type*) [Field F] [Algebra O F] [IsFractionRing O F]
    (E : Type*) [Field E] [Algebra F E] [Algebra O E] [IsScalarTower O F E]
    [FiniteDimensional F E]
    [IsDedekindDomain ↥(integralClosure O E)] [Module.Finite O ↥(integralClosure O E)]
    [IsFractionRing ↥(integralClosure O E) E]
    (n : ℕ) (hn : Module.finrank F E ≤ n)
    (hdvd : ∀ (𝔓 : Ideal ↥(integralClosure O E)) [𝔓.IsPrime], 𝔓 ≠ ⊥ →
      𝔓.LiesOver (IsLocalRing.maximalIdeal O) → n ∣ (IsLocalRing.maximalIdeal O).ramificationIdx' 𝔓) :
    ∃ (𝔓 : Ideal ↥(integralClosure O E)), 𝔓.IsPrime ∧ 𝔓 ≠ ⊥ ∧
      (IsLocalRing.maximalIdeal O).primesOver ↥(integralClosure O E) = {𝔓} ∧
      (IsLocalRing.maximalIdeal O).ramificationIdx' 𝔓 = n ∧
      (IsLocalRing.maximalIdeal O).inertiaDeg' 𝔓 = 1 ∧
      Module.finrank F E = n := by
  classical
  set p := IsLocalRing.maximalIdeal O with hpdef
  have hp0 : p ≠ ⊥ := IsDiscreteValuationRing.not_a_field O

  have hinjE : Function.Injective (algebraMap O E) := by
    rw [IsScalarTower.algebraMap_eq O F E]
    exact (algebraMap F E).injective.comp (IsFractionRing.injective O F)
  have hinjR : Function.Injective (algebraMap O ↥(integralClosure O E)) := fun x y hxy =>
    hinjE (by rw [IsScalarTower.algebraMap_apply O ↥(integralClosure O E) E x, IsScalarTower.algebraMap_apply O ↥(integralClosure O E) E y, hxy])
  haveI : FaithfulSMul O ↥(integralClosure O E) := (faithfulSMul_iff_algebraMap_injective O ↥(integralClosure O E)).mpr hinjR
  haveI : Module.IsTorsionFree O ↥(integralClosure O E) := Module.isTorsionFree_iff_faithfulSMul.mpr inferInstance
  have hmap0 : Ideal.map (algebraMap O ↥(integralClosure O E)) p ≠ ⊥ := by
    intro h
    apply hp0
    rw [eq_bot_iff]
    intro x hx
    have : algebraMap O ↥(integralClosure O E) x = 0 := by
      rw [← Ideal.mem_bot, ← h]
      exact Ideal.mem_map_of_mem _ hx
    exact (map_eq_zero_iff _ hinjR).mp this

  have hsum := Ideal.sum_ramification_inertia (R := O) ↥(integralClosure O E) F E hp0

  obtain ⟨Q, hQmax, hQ⟩ := Ideal.exists_ideal_over_maximal_of_isIntegral (S := ↥(integralClosure O E)) p
    (by rw [(RingHom.injective_iff_ker_eq_bot _).mp hinjR]; exact bot_le)
  haveI hQp : Q.IsPrime := hQmax.isPrime
  haveI hQover : Q.LiesOver p := ⟨hQ.symm⟩
  have hQ0 : Q ≠ ⊥ := by
    rintro rfl
    apply hp0
    rw [← hQ, Ideal.comap_bot_of_injective _ hinjR]
  have hQmem : Q ∈ IsDedekindDomain.primesOverFinset p ↥(integralClosure O E) :=
    (IsDedekindDomain.mem_primesOverFinset_iff hp0 ↥(integralClosure O E)).mpr ⟨hQp, hQover⟩

  have hfr : 0 < Module.finrank F E := Module.finrank_pos
  have hn0 : 0 < n := lt_of_lt_of_le hfr hn
  have hterm : ∀ P ∈ IsDedekindDomain.primesOverFinset p ↥(integralClosure O E), n ≤ p.ramificationIdx' P * p.inertiaDeg' P := by
    intro P hP
    obtain ⟨hPp, hPover⟩ := (IsDedekindDomain.mem_primesOverFinset_iff hp0 ↥(integralClosure O E)).mp hP
    have he0 : p.ramificationIdx' P ≠ 0 :=
      Ideal.IsDedekindDomain.ramificationIdx_ne_zero hmap0 hPp (Ideal.map_le_of_le_comap (le_of_eq hPover.over))
    have hf0 : 0 < p.inertiaDeg' P := Ideal.inertiaDeg'_pos p P
    have hP0 : P ≠ ⊥ := by
      rintro rfl
      exact he0 (Ideal.ramificationIdx_bot' hp0 hinjR)
    have hdvdP : n ∣ p.ramificationIdx' P := hdvd P hP0 hPover
    calc n ≤ p.ramificationIdx' P := Nat.le_of_dvd (Nat.pos_of_ne_zero he0) hdvdP
      _ ≤ p.ramificationIdx' P * p.inertiaDeg' P := Nat.le_mul_of_pos_right _ hf0

  have hcard : (IsDedekindDomain.primesOverFinset p ↥(integralClosure O E)).card = 1 := by
    have h1 : (IsDedekindDomain.primesOverFinset p ↥(integralClosure O E)).card * n ≤ n := by
      calc (IsDedekindDomain.primesOverFinset p ↥(integralClosure O E)).card * n
          = (IsDedekindDomain.primesOverFinset p ↥(integralClosure O E)).card • n := (smul_eq_mul _ _).symm
        _ ≤ ∑ P ∈ IsDedekindDomain.primesOverFinset p ↥(integralClosure O E), p.ramificationIdx' P * p.inertiaDeg' P :=
          Finset.card_nsmul_le_sum _ _ _ hterm
        _ = Module.finrank F E := hsum
        _ ≤ n := hn
    have h2 : 0 < (IsDedekindDomain.primesOverFinset p ↥(integralClosure O E)).card := Finset.card_pos.mpr ⟨Q, hQmem⟩
    have h3 : (IsDedekindDomain.primesOverFinset p ↥(integralClosure O E)).card ≤ 1 := by
      by_contra h
      push Not at h
      have : 2 * n ≤ (IsDedekindDomain.primesOverFinset p ↥(integralClosure O E)).card * n := Nat.mul_le_mul_right n h
      omega
    omega
  obtain ⟨P₀, hP₀⟩ := Finset.card_eq_one.mp hcard
  have hQP₀ : Q = P₀ := by
    have := hQmem
    rw [hP₀, Finset.mem_singleton] at this
    exact this
  subst hQP₀

  rw [hP₀, Finset.sum_singleton] at hsum
  have hdvdQ : n ∣ p.ramificationIdx' Q := hdvd Q hQ0 hQover
  have he_ge : n ≤ p.ramificationIdx' Q :=
    Nat.le_of_dvd (Nat.pos_of_ne_zero fun h => by rw [h, zero_mul] at hsum; omega) hdvdQ
  have hf1 : p.inertiaDeg' Q = 1 := by
    have hfpos : 0 < p.inertiaDeg' Q := Ideal.inertiaDeg'_pos p Q
    by_contra hf
    have hf2 : 2 ≤ p.inertiaDeg' Q := by omega
    have : p.ramificationIdx' Q * 2 ≤ p.ramificationIdx' Q * p.inertiaDeg' Q := Nat.mul_le_mul_left _ hf2
    omega
  rw [hf1, mul_one] at hsum
  refine ⟨Q, hQp, hQ0, ?_, by omega, hf1, by omega⟩
  rw [← IsDedekindDomain.coe_primesOverFinset hp0 ↥(integralClosure O E), hP₀, Finset.coe_singleton]

end S_IsDiscreteValuationRing_exists_primesOver_integralClosure_eq_singleton_of_forall_dvd_ramificationIdx
end P2MW

-- merged from Theorems/Thm_IsDiscreteValuationRing_exists_primesOver_integralClosure_eq_singleton_of_forall_dvd_ramificationIdx.lean
section
set_option autoImplicit false

theorem IsDiscreteValuationRing.exists_primesOver_integralClosure_eq_singleton_of_forall_dvd_ramificationIdx
    {O : Type*} [CommRing O] [IsDomain O] [IsDiscreteValuationRing O]
    (F : Type*) [Field F] [Algebra O F] [IsFractionRing O F]
    (E : Type*) [Field E] [Algebra F E] [Algebra O E] [IsScalarTower O F E]
    [FiniteDimensional F E]
    [IsDedekindDomain ↥(integralClosure O E)] [Module.Finite O ↥(integralClosure O E)]
    [IsFractionRing ↥(integralClosure O E) E]
    (n : ℕ) (hn : Module.finrank F E ≤ n)
    (hdvd : ∀ (𝔓 : Ideal ↥(integralClosure O E)) [𝔓.IsPrime], 𝔓 ≠ ⊥ →
      𝔓.LiesOver (IsLocalRing.maximalIdeal O) → n ∣ (IsLocalRing.maximalIdeal O).ramificationIdx' 𝔓) :
    ∃ (𝔓 : Ideal ↥(integralClosure O E)), 𝔓.IsPrime ∧ 𝔓 ≠ ⊥ ∧
      (IsLocalRing.maximalIdeal O).primesOver ↥(integralClosure O E) = {𝔓} ∧
      (IsLocalRing.maximalIdeal O).ramificationIdx' 𝔓 = n ∧
      (IsLocalRing.maximalIdeal O).inertiaDeg' 𝔓 = 1 ∧
      Module.finrank F E = n := by p2m_exact_reverting @_root_.P2MW.S_IsDiscreteValuationRing_exists_primesOver_integralClosure_eq_singleton_of_forall_dvd_ramificationIdx.solution

end
