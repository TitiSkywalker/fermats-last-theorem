import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.IsFormallyReal
import Mathlib.AlgebraicGeometry.Scheme
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.Complex.UnitDisc.Basic
import Mathlib.Analysis.Complex.UpperHalfPlane.Measure
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.ContinuousFunctionalCalculus.Rpow.Order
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
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Computability.Primrec.Basic
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.FinEnum
import Mathlib.Data.Finsupp.MonomialOrder
import Mathlib.Data.Int.Star
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Pi.Interval
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.MeasureTheory.Category.MeasCat
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LocalField.Basic
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Modular
import Mathlib.NumberTheory.Pell
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.NumberTheory.Zsqrtd.GaussianInt
import Mathlib.Order.Category.CompleteLat
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.Grade
import Mathlib.Order.SuccPred.Tree
import Mathlib.Probability.Kernel.IonescuTulcea.Traj
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.WittVector.IsPoly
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
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Category.Compactum
import Mathlib.Topology.Order.UpperLowerSetTopology
import Mathlib.Topology.Separation.AlexandrovDiscrete
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.Group.NatPowAssoc
import Mathlib.Algebra.Group.PNatPowAssoc
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Ring.SumsOfSquares
import Mathlib.AlgebraicGeometry.Spec
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Complex.Circle
import Mathlib.Analysis.Complex.UpperHalfPlane.Manifold
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Module.Ball.Action
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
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
import Mathlib.Combinatorics.SimpleGraph.Walk.Counting
import Mathlib.Computability.Encoding
import Mathlib.Computability.TuringMachine.StackTuringMachine
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Finsupp.WellFounded
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Constructions.ProjectiveFamilyContent
import Mathlib.MeasureTheory.Function.FactorsThrough
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.MeasureTheory.OuterMeasure.OfAddContent
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.DiophantineApproximation.Basic
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Zsqrtd.Basic
import Mathlib.Order.Category.BddLat
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.Probability.Kernel.CondDistrib
import Mathlib.Probability.Kernel.IonescuTulcea.PartialTraj
import Mathlib.Probability.Kernel.SetIntegral
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.Valuation.DiscreteValuativeRel
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.Module.Compact
import Mathlib.Topology.Algebra.Valued.LocallyCompact
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Order.LowerUpperTopology
import Mathlib.Topology.Separation.Connected

open MeasureTheory Set ModularGroup UpperHalfPlane Filter
open scoped MatrixGroups Modular Pointwise NNReal ENNReal Topology

noncomputable section

namespace FLT.TruncatedDomainPartition

def unipotentDiagonalSum (k : ℍ → ℍ → ℝ≥0∞) (z : ℍ) : ℝ≥0∞ :=
  ∑' n : ℤ, if n = 0 then 0 else k z ((n : ℝ) +ᵥ z)

@[simp] theorem unipotentDiagonalSum_zero (z : ℍ) :
    unipotentDiagonalSum (fun _ _ => 0) z = 0 := by
  simp [unipotentDiagonalSum]

private def divBand (Y₀ : ℝ) (j : ℕ) : Set ℍ :=
  {z | |z.re| < 1 / 2 ∧ Y₀ * 2 ^ j < z.im ∧ z.im < Y₀ * 2 ^ (j + 1)}

private lemma isOpen_divBand (Y₀ : ℝ) (j : ℕ) : IsOpen (divBand Y₀ j) := by
  refine IsOpen.inter ?_ (IsOpen.inter ?_ ?_)
  · exact isOpen_lt (continuous_abs.comp UpperHalfPlane.continuous_re) continuous_const
  · exact isOpen_lt continuous_const UpperHalfPlane.continuous_im
  · exact isOpen_lt UpperHalfPlane.continuous_im continuous_const

private lemma divBand_subset_fd {Y₀ : ℝ} (hY : 1 ≤ Y₀) (j : ℕ) : divBand Y₀ j ⊆ 𝒟 := by
  rintro z ⟨hre, hlo, -⟩
  have h1 : (1 : ℝ) < z.im := by
    have h2j : (1 : ℝ) ≤ 2 ^ j := one_le_pow₀ (by norm_num)
    nlinarith
  refine ⟨?_, hre.le⟩
  calc (1 : ℝ) ≤ z.im ^ 2 := by nlinarith
    _ ≤ z.re ^ 2 + z.im ^ 2 := by nlinarith [sq_nonneg z.re]
    _ = Complex.normSq (z : ℂ) := by
        rw [Complex.normSq_apply, UpperHalfPlane.coe_re, UpperHalfPlane.coe_im]; ring

private lemma pairwise_disjoint_divBand {Y₀ : ℝ} (hY : 0 < Y₀) :
    Pairwise (Function.onFun Disjoint (divBand Y₀)) := by
  intro i j hij

  wlog hlt : i < j generalizing i j
  · exact (this hij.symm (by omega)).symm
  rw [Function.onFun, Set.disjoint_left]
  rintro z ⟨-, -, hi⟩ ⟨-, hj, -⟩
  have hij' : (2 : ℝ) ^ (i + 1) ≤ 2 ^ j := by
    apply pow_le_pow_right₀ (by norm_num)
    omega
  nlinarith

private lemma volume_obox (relo rehi imlo imhi : ℝ) :
    volume (Complex.measurableEquivRealProd ⁻¹'
      (Set.Ioo relo rehi ×ˢ Set.Ioo imlo imhi)) =
      ENNReal.ofReal (rehi - relo) * ENNReal.ofReal (imhi - imlo) := by
  rw [Complex.volume_preserving_equiv_real_prod.measure_preimage
    ((measurableSet_Ioo.prod measurableSet_Ioo).nullMeasurableSet)]
  rw [show (volume : Measure (ℝ × ℝ)) = (volume : Measure ℝ).prod volume from rfl,
    Measure.prod_prod, Real.volume_Ioo, Real.volume_Ioo]

private lemma volume_divBand_ge {Y₀ : ℝ} (hY : 0 < Y₀) (j : ℕ) :
    ENNReal.ofReal ((Y₀ * 2 ^ j) * (Y₀ * 2 ^ (j + 1))⁻¹ ^ 2) ≤ volume (divBand Y₀ j) := by
  have htop : (0 : ℝ) < Y₀ * 2 ^ (j + 1) := by positivity

  have himg : (UpperHalfPlane.coe '' divBand Y₀ j) =
      Complex.measurableEquivRealProd ⁻¹'
        (Set.Ioo (-(1 / 2) : ℝ) (1 / 2) ×ˢ Set.Ioo (Y₀ * 2 ^ j) (Y₀ * 2 ^ (j + 1))) := by
    ext w
    simp only [Set.mem_image, Set.mem_preimage, Complex.measurableEquivRealProd_apply,
      Set.mem_prod, Set.mem_Ioo, divBand, Set.mem_setOf_eq]
    constructor
    · rintro ⟨z, ⟨hre, hlo, hhi⟩, rfl⟩
      rw [abs_lt] at hre
      exact ⟨⟨hre.1, hre.2⟩, hlo, hhi⟩
    · rintro ⟨⟨hre1, hre2⟩, hlo, hhi⟩
      have hwim : 0 < w.im := lt_trans (by positivity) hlo
      exact ⟨⟨w, hwim⟩, ⟨abs_lt.mpr ⟨hre1, hre2⟩, hlo, hhi⟩, rfl⟩
  rw [UpperHalfPlane.volume_eq_lintegral, himg]

  set obox := Complex.measurableEquivRealProd ⁻¹'
    (Set.Ioo (-(1 / 2) : ℝ) (1 / 2) ×ˢ Set.Ioo (Y₀ * 2 ^ j) (Y₀ * 2 ^ (j + 1))) with hobox
  have hmeas : MeasurableSet obox :=
    Complex.measurableEquivRealProd.measurable (measurableSet_Ioo.prod measurableSet_Ioo)
  have hbound : ∀ w ∈ obox,
      ENNReal.ofReal ((Y₀ * 2 ^ (j + 1))⁻¹ ^ 2) ≤ (((1 / ‖w.im‖₊) ^ 2 : ℝ≥0) : ℝ≥0∞) := by
    intro w hw
    simp only [hobox, Set.mem_preimage, Complex.measurableEquivRealProd_apply, Set.mem_prod,
      Set.mem_Ioo] at hw
    have hwim : (0 : ℝ) < w.im := lt_trans (by positivity) hw.2.1
    rw [← ENNReal.ofReal_coe_nnreal]
    refine ENNReal.ofReal_le_ofReal ?_
    push_cast
    rw [Real.norm_eq_abs, abs_of_pos hwim]
    have h1 : (Y₀ * 2 ^ (j + 1))⁻¹ ^ 2 = (1 / (Y₀ * 2 ^ (j + 1))) ^ 2 := by rw [one_div]
    rw [h1]
    gcongr
    exact hw.2.2.le
  calc ENNReal.ofReal ((Y₀ * 2 ^ j) * (Y₀ * 2 ^ (j + 1))⁻¹ ^ 2)
      = ENNReal.ofReal ((Y₀ * 2 ^ (j + 1))⁻¹ ^ 2) * volume obox := by
        rw [hobox, volume_obox]
        rw [show (1 : ℝ) / 2 - -(1 / 2) = 1 by ring,
          show Y₀ * 2 ^ (j + 1) - Y₀ * 2 ^ j = Y₀ * 2 ^ j by ring,
          ENNReal.ofReal_one, one_mul, ← ENNReal.ofReal_mul (by positivity)]
        congr 1
        ring
    _ = ∫⁻ _ in obox, ENNReal.ofReal ((Y₀ * 2 ^ (j + 1))⁻¹ ^ 2) := by
        rw [setLIntegral_const]
    _ ≤ ∫⁻ w in obox, (((1 / ‖w.im‖₊) ^ 2 : ℝ≥0) : ℝ≥0∞) := by
        rw [← lintegral_indicator hmeas, ← lintegral_indicator hmeas]
        refine lintegral_mono fun w => ?_
        by_cases hw : w ∈ obox
        · simpa [Set.indicator_of_mem hw] using hbound w hw
        · simp [Set.indicator_of_notMem hw]

private lemma le_unipotentDiagonalSum_of_mem_divBand
    (k : ℍ → ℍ → ℝ≥0∞) {δ : ℝ≥0∞} {c : ℝ}
    (hk : ∀ (z : ℍ) (n : ℤ), n ≠ 0 → |(n : ℝ)| ≤ c * z.im → δ ≤ k z ((n : ℝ) +ᵥ z))
    {Y₀ : ℝ} (hcY : 2 ≤ c * Y₀) (hY : 0 < Y₀)
    {j : ℕ} {z : ℍ} (hz : z ∈ divBand Y₀ j) :
    (2 ^ j : ℝ≥0∞) * δ ≤ unipotentDiagonalSum k z := by
  obtain ⟨-, hlo, -⟩ := hz

  have hinj : Function.Injective (fun m : ℕ => (m : ℤ) + 1) := fun a b h => by simpa using h
  set S : Finset ℤ := (Finset.range (2 ^ j)).map ⟨fun m : ℕ => (m : ℤ) + 1, hinj⟩ with hS
  have hScard : S.card = 2 ^ j := by rw [hS, Finset.card_map, Finset.card_range]

  have hmem : ∀ n ∈ S, n ≠ 0 ∧ |(n : ℝ)| ≤ c * z.im := by
    intro n hn
    rw [hS, Finset.mem_map] at hn
    obtain ⟨m, hm, rfl⟩ := hn
    rw [Finset.mem_range] at hm
    constructor
    · simp only [Function.Embedding.coeFn_mk]; omega
    · simp only [Function.Embedding.coeFn_mk]
      push_cast
      rw [abs_of_pos (by positivity)]

      have h1 : (m : ℝ) + 1 ≤ 2 ^ j := by
        have : (m : ℝ) + 1 ≤ (2 ^ j : ℕ) := by exact_mod_cast hm
        simpa using this
      have h2 : (2 : ℝ) ^ j ≤ c * (Y₀ * 2 ^ j) := by nlinarith [pow_pos (zero_lt_two (α := ℝ)) j]
      have h3 : c * (Y₀ * 2 ^ j) ≤ c * z.im := by nlinarith
      linarith

  calc (2 ^ j : ℝ≥0∞) * δ
      = S.card • δ := by rw [hScard]; rw [nsmul_eq_mul]; norm_cast
    _ = ∑ _n ∈ S, δ := (Finset.sum_const δ).symm
    _ ≤ ∑ n ∈ S, (if n = 0 then 0 else k z ((n : ℝ) +ᵥ z)) := by
        refine Finset.sum_le_sum fun n hn => ?_
        obtain ⟨hn0, hnle⟩ := hmem n hn
        rw [if_neg hn0]
        exact hk z n hn0 hnle
    _ ≤ unipotentDiagonalSum k z := ENNReal.sum_le_tsum S

private lemma unipotentDiagonalSum_le_of_bounded
    (k : ℍ → ℍ → ℝ≥0∞) {M : ℝ≥0∞} {c : ℝ}
    (hbd : ∀ z w, k z w ≤ M)
    (hsupp : ∀ (z : ℍ) (n : ℤ), c * z.im < |(n : ℝ)| → k z ((n : ℝ) +ᵥ z) = 0)
    {N : ℕ} {z : ℍ} (hzN : c * z.im ≤ N) :
    unipotentDiagonalSum k z ≤ (2 * N + 1) * M := by
  set S : Finset ℤ := Finset.Icc (-(N : ℤ)) (N : ℤ) with hS
  have hScard : S.card ≤ 2 * N + 1 := by
    rw [hS, Int.card_Icc]
    omega

  have hoff : ∀ n : ℤ, n ∉ S → (if n = 0 then 0 else k z ((n : ℝ) +ᵥ z)) = 0 := by
    intro n hn
    rw [hS, Finset.mem_Icc, not_and_or, not_le, not_le] at hn
    have hn0 : n ≠ 0 := by rcases hn with h | h <;> omega
    rw [if_neg hn0]
    refine hsupp z n ?_
    have hNn : (N : ℝ) < |(n : ℝ)| := by
      rcases hn with h | h
      ·
        have hneg : (n : ℝ) < 0 := by
          have : n < 0 := by omega
          exact_mod_cast this
        rw [abs_of_neg hneg]
        have : (N : ℤ) < -n := by omega
        exact_mod_cast this
      ·
        have hpos : (0 : ℝ) < n := by
          have : 0 < n := by omega
          exact_mod_cast this
        rw [abs_of_pos hpos]
        exact_mod_cast h
    linarith

  rw [unipotentDiagonalSum, ENNReal.tsum_eq_iSup_sum]
  refine iSup_le fun s => ?_
  calc ∑ n ∈ s, (if n = 0 then 0 else k z ((n : ℝ) +ᵥ z))
      = ∑ n ∈ s ∩ S, (if n = 0 then 0 else k z ((n : ℝ) +ᵥ z)) := by
        refine (Finset.sum_subset Finset.inter_subset_left fun n hn hn' => ?_).symm
        refine hoff n fun hnS => hn' (Finset.mem_inter.mpr ⟨hn, hnS⟩)
    _ ≤ (s ∩ S).card • M := by
        refine Finset.sum_le_card_nsmul _ _ _ fun n _ => ?_
        split
        · exact zero_le'
        · exact hbd z _
    _ ≤ ((2 * N + 1) : ℕ) • M := by
        refine nsmul_le_nsmul_left zero_le' ?_
        exact le_trans (Finset.card_le_card Finset.inter_subset_right) hScard
    _ = (2 * N + 1) * M := by
        rw [nsmul_eq_mul]
        push_cast
        ring

example : ((Finset.range (2 ^ 2)).map
    (⟨fun m : ℕ => (m : ℤ) + 1, fun a b h => by simpa using h⟩ : ℕ ↪ ℤ)).card = 4 := by
  rw [Finset.card_map, Finset.card_range]
  norm_num

end FLT.TruncatedDomainPartition
end
