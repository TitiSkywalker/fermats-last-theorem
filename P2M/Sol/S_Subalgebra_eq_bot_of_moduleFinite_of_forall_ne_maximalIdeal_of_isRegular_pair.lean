import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.AffineScheme
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Subobject.Lattice
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.GroupTheory.MonoidLocalization.Order
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.SuccPred.Tree
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.Regular.RegularSequence
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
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
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.AlgebraicGeometry.GammaSpecAdjunction
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Monad.Limits
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Subobject.FactorThru
import Mathlib.CategoryTheory.Subobject.WellPowered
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
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.Regular.IsSMulRegular
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Sheaves.CommRingCat
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Subalgebra_eq_bot_of_moduleFinite_of_forall_ne_maximalIdeal_of_isRegular_pair

set_option autoImplicit false
set_option maxHeartbeats 800000

open IsLocalRing in
theorem solution
    {B : Type*} [CommRing B] [IsNoetherianRing B] [IsLocalRing B]
    (R : Subalgebra B (Localization (nonZeroDivisors B))) [Module.Finite B ↥R]
    (ha : ∀ (𝔮 : Ideal B) [𝔮.IsPrime], 𝔮 ≠ IsLocalRing.maximalIdeal B →
      ∀ r ∈ R, ∃ s : B, s ∉ 𝔮 ∧ (algebraMap B (Localization (nonZeroDivisors B)) s) * r ∈
        (algebraMap B (Localization (nonZeroDivisors B))).range)
    (hb : ∃ a b : B, a ∈ IsLocalRing.maximalIdeal B ∧ b ∈ IsLocalRing.maximalIdeal B ∧
      RingTheory.Sequence.IsRegular B [a, b]) :
    R = ⊥ := by
  classical
  obtain ⟨a, b, ha𝔪, hb𝔪, hreg⟩ := hb
  have hw := hreg.toIsWeaklyRegular
  rw [RingTheory.Sequence.isWeaklyRegular_cons_iff] at hw
  obtain ⟨hrega, hw2⟩ := hw
  rw [RingTheory.Sequence.isWeaklyRegular_cons_iff] at hw2
  obtain ⟨hregb, -⟩ := hw2
  have hinjι : Function.Injective (algebraMap B (Localization (nonZeroDivisors B))) :=
    IsLocalization.injective _ le_rfl
  have ha0 : a ∈ nonZeroDivisors B := by
    rw [mem_nonZeroDivisors_iff_right]
    intro x hx
    refine hrega (?_ : a • x = a • 0)
    rw [smul_eq_mul, smul_eq_mul, mul_zero, mul_comm, hx]

  have L1 : ∀ (n : ℕ) (x : B), (∃ z, b ^ n * x = a * z) → ∃ z, x = a * z := by
    intro n
    induction n with
    | zero =>
      rintro x ⟨z, hz⟩
      exact ⟨z, by simpa using hz⟩
    | succ n ih =>
      rintro x ⟨z, hz⟩
      apply ih
      have hmem : b • (Submodule.Quotient.mk (b ^ n * x) : QuotSMulTop a B) = 0 := by
        rw [← Submodule.Quotient.mk_smul, Submodule.Quotient.mk_eq_zero, Submodule.mem_smul_pointwise_iff_exists]
        exact ⟨z, Submodule.mem_top, by rw [smul_eq_mul, smul_eq_mul, ← hz]; ring⟩
      have h0 : (Submodule.Quotient.mk (b ^ n * x) : QuotSMulTop a B) = 0 :=
        hregb (show b • (Submodule.Quotient.mk (b ^ n * x) : QuotSMulTop a B) = b • (0 : QuotSMulTop a B) by
          rw [hmem, smul_zero])
      rw [Submodule.Quotient.mk_eq_zero, Submodule.mem_smul_pointwise_iff_exists] at h0
      obtain ⟨w, -, hw⟩ := h0
      exact ⟨w, by rw [← hw, smul_eq_mul]⟩

  have L2 : ∀ (m n : ℕ) (x y : B), b ^ n * x = a ^ m * y → ∃ x', x = a ^ m * x' := by
    intro m
    induction m with
    | zero =>
      intro n x y _
      exact ⟨x, by simp⟩
    | succ m ih =>
      intro n x y h
      obtain ⟨x₁, rfl⟩ := L1 n x ⟨a ^ m * y, by rw [h]; ring⟩
      have h2 : b ^ n * x₁ = a ^ m * y := by
        refine hrega (?_ : a • (b ^ n * x₁) = a • (a ^ m * y))
        simp only [smul_eq_mul]
        calc a * (b ^ n * x₁) = b ^ n * (a * x₁) := by ring
          _ = a ^ (m + 1) * y := h
          _ = a * (a ^ m * y) := by ring
      obtain ⟨x₂, rfl⟩ := ih n x₁ y h2
      exact ⟨x₂, by ring⟩

  refine eq_bot_iff.2 fun r hr => ?_
  rw [Algebra.mem_bot]
  let C : Ideal B := Submodule.comap (LinearMap.toSpanSingleton B (Localization (nonZeroDivisors B)) r)
    (LinearMap.range (Algebra.linearMap B (Localization (nonZeroDivisors B))))
  have hC : ∀ s : B, s ∈ C ↔ ∃ x : B, algebraMap B (Localization (nonZeroDivisors B)) x =
      algebraMap B (Localization (nonZeroDivisors B)) s * r := by
    intro s
    simp only [C, Submodule.mem_comap, LinearMap.toSpanSingleton_apply, LinearMap.mem_range,
      Algebra.linearMap_apply, Algebra.smul_def]
  have hrad : maximalIdeal B ≤ C.radical := by
    rw [Ideal.radical_eq_sInf]
    refine le_sInf ?_
    rintro P ⟨hCP, hP⟩
    by_cases hPm : P = maximalIdeal B
    · exact hPm ▸ le_rfl
    · exfalso
      haveI := hP
      obtain ⟨s, hs𝔮, hs⟩ := ha P hPm r hr
      apply hs𝔮
      apply hCP
      rw [hC]
      obtain ⟨x, hx⟩ := RingHom.mem_range.1 hs
      exact ⟨x, hx⟩
  obtain ⟨N, hN⟩ := Ideal.exists_radical_pow_le_of_fg C (IsNoetherian.noetherian _)
  have hpow : maximalIdeal B ^ N ≤ C := (Ideal.pow_right_mono hrad N).trans hN
  obtain ⟨x, hx⟩ := (hC _).1 (hpow (Ideal.pow_mem_pow ha𝔪 N))
  obtain ⟨y, hy⟩ := (hC _).1 (hpow (Ideal.pow_mem_pow hb𝔪 N))

  have hxy : b ^ N * x = a ^ N * y := by
    apply hinjι
    rw [map_mul, map_mul, hx, hy]
    ring
  obtain ⟨x', rfl⟩ := L2 N N x y hxy
  refine ⟨x', ?_⟩
  have hu : IsUnit (algebraMap B (Localization (nonZeroDivisors B)) (a ^ N)) :=
    IsLocalization.map_units _ ⟨a ^ N, pow_mem ha0 N⟩
  rw [map_mul] at hx
  exact hu.mul_left_cancel hx

end S_Subalgebra_eq_bot_of_moduleFinite_of_forall_ne_maximalIdeal_of_isRegular_pair
end P2MW

-- merged from Theorems/Thm_Subalgebra_eq_bot_of_moduleFinite_of_forall_ne_maximalIdeal_of_isRegular_pair.lean
section
set_option autoImplicit false

theorem Subalgebra.eq_bot_of_moduleFinite_of_forall_ne_maximalIdeal_of_isRegular_pair
    {B : Type*} [CommRing B] [IsNoetherianRing B] [IsLocalRing B]
    (R : Subalgebra B (Localization (nonZeroDivisors B))) [Module.Finite B ↥R]
    (ha : ∀ (𝔮 : Ideal B) [𝔮.IsPrime], 𝔮 ≠ IsLocalRing.maximalIdeal B →
      ∀ r ∈ R, ∃ s : B, s ∉ 𝔮 ∧ (algebraMap B (Localization (nonZeroDivisors B)) s) * r ∈
        (algebraMap B (Localization (nonZeroDivisors B))).range)
    (hb : ∃ a b : B, a ∈ IsLocalRing.maximalIdeal B ∧ b ∈ IsLocalRing.maximalIdeal B ∧
      RingTheory.Sequence.IsRegular B [a, b]) :
    R = ⊥ := by p2m_exact_reverting @_root_.P2MW.S_Subalgebra_eq_bot_of_moduleFinite_of_forall_ne_maximalIdeal_of_isRegular_pair.solution

end
