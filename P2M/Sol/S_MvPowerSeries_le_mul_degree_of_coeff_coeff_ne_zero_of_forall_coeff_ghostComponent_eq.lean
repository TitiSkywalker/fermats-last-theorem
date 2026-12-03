import Mathlib.Algebra.AffineMonoid.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicGeometry.Scheme
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.FinEnum
import Mathlib.Data.Finsupp.Pointwise
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.MvPowerSeries.Basic
import Mathlib.RingTheory.PiTensorProduct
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
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.Spec
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Order
import Mathlib.Analysis.CStarAlgebra.SpecialFunctions.PosPart
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Field.Dense
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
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
import Mathlib.Computability.Encoding
import Mathlib.Computability.TuringMachine.StackTuringMachine
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.PiTensorProduct.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Padics.PadicNumbers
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
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_MvPowerSeries_le_mul_degree_of_coeff_coeff_ne_zero_of_forall_coeff_ghostComponent_eq

set_option autoImplicit false

universe u v

namespace MvPowerSeries
p2m_export "MvPowerSeries" "coeff C X monomial coeff_zero coeff_C_mul coeff_mul"
namespace D2Dwork
p2m_open "MvPowerSeries"

p2m_open "MvPowerSeries P2MW.S_MvPowerSeries_le_mul_degree_of_coeff_coeff_ne_zero_of_forall_coeff_ghostComponent_eq.MvPowerSeries Finset"

variable {𝓞 : Type*} [CommRing 𝓞] {τ : Type*}

private def WOrd (c L : ℕ) (f : MvPowerSeries τ 𝓞) : Prop :=
  ∀ μ : τ →₀ ℕ, coeff μ f ≠ 0 → L ≤ c * μ.degree

private theorem word_zero (c L : ℕ) : WOrd c L (0 : MvPowerSeries τ 𝓞) :=
  fun μ h => absurd (coeff_zero μ) h

private theorem word_add {c L : ℕ} {f g : MvPowerSeries τ 𝓞} (hf : WOrd c L f) (hg : WOrd c L g) :
    WOrd c L (f + g) := by
  intro μ h
  rw [map_add] at h
  by_cases hfμ : coeff μ f = 0
  · rw [hfμ, zero_add] at h
    exact hg μ h
  · exact hf μ hfμ

private theorem word_neg {c L : ℕ} {f : MvPowerSeries τ 𝓞} (hf : WOrd c L f) : WOrd c L (-f) := by
  intro μ h
  rw [map_neg, neg_ne_zero] at h
  exact hf μ h

private theorem word_sub {c L : ℕ} {f g : MvPowerSeries τ 𝓞} (hf : WOrd c L f) (hg : WOrd c L g) :
    WOrd c L (f - g) := by
  rw [sub_eq_add_neg]
  exact word_add hf (word_neg hg)

private theorem word_sum {c L : ℕ} {ι : Type*} (s : Finset ι) (f : ι → MvPowerSeries τ 𝓞)
    (h : ∀ i ∈ s, WOrd c L (f i)) : WOrd c L (∑ i ∈ s, f i) := by
  classical
  induction s using Finset.induction_on with
  | empty => rw [sum_empty]; exact word_zero c L
  | insert a s ha ih =>
    rw [sum_insert ha]
    exact word_add (h a (mem_insert_self a s)) (ih fun i hi => h i (mem_insert_of_mem hi))

private theorem word_mul {c L₁ L₂ : ℕ} {f g : MvPowerSeries τ 𝓞} (hf : WOrd c L₁ f) (hg : WOrd c L₂ g) :
    WOrd c (L₁ + L₂) (f * g) := by
  classical
  intro μ h
  rw [coeff_mul] at h
  obtain ⟨x, hx, hne⟩ := Finset.exists_ne_zero_of_sum_ne_zero h
  rw [HasAntidiagonal.mem_antidiagonal] at hx
  have h1 : coeff x.1 f ≠ 0 := fun h0 => hne (by rw [h0, zero_mul])
  have h2 : coeff x.2 g ≠ 0 := fun h0 => hne (by rw [h0, mul_zero])
  have := add_le_add (hf _ h1) (hg _ h2)
  rwa [← mul_add, ← map_add, hx] at this

private theorem word_pow {c L : ℕ} {f : MvPowerSeries τ 𝓞} (hf : WOrd c L f) :
    ∀ N : ℕ, WOrd c (N * L) (f ^ N)
  | 0 => fun μ _ => by rw [zero_mul]; exact Nat.zero_le _
  | N + 1 => by
    rw [pow_succ, Nat.succ_mul]
    exact word_mul (word_pow hf N) hf

private theorem word_of_mul {a c L : ℕ} (ha : 0 < a) {f : MvPowerSeries τ 𝓞} (hf : WOrd (a * c) (a * L) f) :
    WOrd c L f := fun μ h =>
  Nat.le_of_mul_le_mul_left (by simpa [mul_assoc] using hf μ h) ha

private theorem word_C_mul {c L : ℕ} (r : 𝓞) {f : MvPowerSeries τ 𝓞} (hf : WOrd c L f) :
    WOrd c L (C r * f) := by
  intro μ h
  rw [coeff_C_mul] at h
  exact hf μ (right_ne_zero_of_mul h)

private theorem word_of_C_mul {c L : ℕ} {r : 𝓞} (hr : r ∈ nonZeroDivisors 𝓞) {f : MvPowerSeries τ 𝓞}
    (hf : WOrd c L (C r * f)) : WOrd c L f := by
  intro μ h
  refine hf μ ?_
  rw [coeff_C_mul]
  exact fun h0 => h ((mem_nonZeroDivisors_iff.1 hr).1 _ h0)

end MvPowerSeries.D2Dwork

theorem solution
    {𝓞 : Type u} [CommRing 𝓞] (p : ℕ) [Fact p.Prime] (hp : (p : 𝓞) ∈ nonZeroDivisors 𝓞)
    {τ : Type v} [Fintype τ] (M L : ℕ) (H : MvPowerSeries τ 𝓞)
    (hL : ∀ μ : τ →₀ ℕ, MvPowerSeries.coeff μ H ≠ 0 → L ≤ μ.degree)
    (ℓ : WittVector p (MvPowerSeries τ 𝓞))
    (hℓ : ∀ n : ℕ, n < M → ∀ μ' : τ →₀ ℕ,
      MvPowerSeries.coeff μ' (WittVector.ghostComponent n ℓ) = MvPowerSeries.coeff (p ^ (M - 1 - n) • μ') H)
    (j : ℕ) (hj : j < M) (μ' : τ →₀ ℕ) (hμ' : MvPowerSeries.coeff μ' (ℓ.coeff j) ≠ 0) :
    L ≤ p ^ (M - 1 - j) * μ'.degree := by
  classical

  suffices key : ∀ j : ℕ, j < M → MvPowerSeries.D2Dwork.WOrd (p ^ (M - 1 - j)) L (ℓ.coeff j) from
    key j hj μ' hμ'
  intro j
  induction j using Nat.strong_induction_on with
  | _ j ih =>
  intro hjM
  have hp0 : 0 < p := (Fact.out : p.Prime).pos

  have hghost : MvPowerSeries.D2Dwork.WOrd (p ^ (M - 1 - j)) L (WittVector.ghostComponent j ℓ) := by
    intro μ hμ
    rw [hℓ j hjM] at hμ
    have h := hL _ hμ
    rwa [map_nsmul, smul_eq_mul] at h

  have hlow : ∀ i ∈ Finset.range j, MvPowerSeries.D2Dwork.WOrd (p ^ (M - 1 - j)) L
      ((p : MvPowerSeries τ 𝓞) ^ i * (ℓ.coeff i) ^ p ^ (j - i)) := by
    intro i hi
    rw [Finset.mem_range] at hi
    rw [← map_natCast (MvPowerSeries.C (σ := τ) (R := 𝓞)) p, ← map_pow]
    refine MvPowerSeries.D2Dwork.word_C_mul _ ?_
    refine MvPowerSeries.D2Dwork.word_of_mul (pow_pos hp0 (j - i)) ?_
    rw [← pow_add, show j - i + (M - 1 - j) = M - 1 - i by omega]
    exact MvPowerSeries.D2Dwork.word_pow (ih i hi (by omega)) _

  have hrec : (p : MvPowerSeries τ 𝓞) ^ j * ℓ.coeff j =
      WittVector.ghostComponent j ℓ -
        ∑ i ∈ Finset.range j, (p : MvPowerSeries τ 𝓞) ^ i * (ℓ.coeff i) ^ p ^ (j - i) := by
    rw [WittVector.ghostComponent_apply, aeval_wittPolynomial, Finset.sum_range_succ, Nat.sub_self,
      pow_zero, pow_one, add_sub_cancel_left]
  have hpj : MvPowerSeries.D2Dwork.WOrd (p ^ (M - 1 - j)) L ((p : MvPowerSeries τ 𝓞) ^ j * ℓ.coeff j) := by
    rw [hrec]
    exact MvPowerSeries.D2Dwork.word_sub hghost (MvPowerSeries.D2Dwork.word_sum _ _ hlow)
  rw [← map_natCast (MvPowerSeries.C (σ := τ) (R := 𝓞)) p, ← map_pow] at hpj
  exact MvPowerSeries.D2Dwork.word_of_C_mul (pow_mem hp j) hpj

end S_MvPowerSeries_le_mul_degree_of_coeff_coeff_ne_zero_of_forall_coeff_ghostComponent_eq
end P2MW

-- merged from Theorems/Thm_MvPowerSeries_le_mul_degree_of_coeff_coeff_ne_zero_of_forall_coeff_ghostComponent_eq.lean
section
set_option autoImplicit false

universe u v

theorem MvPowerSeries.le_mul_degree_of_coeff_coeff_ne_zero_of_forall_coeff_ghostComponent_eq
    {𝓞 : Type u} [CommRing 𝓞] (p : ℕ) [Fact p.Prime] (hp : (p : 𝓞) ∈ nonZeroDivisors 𝓞)
    {τ : Type v} [Fintype τ] (M L : ℕ) (H : MvPowerSeries τ 𝓞)
    (hL : ∀ μ : τ →₀ ℕ, MvPowerSeries.coeff μ H ≠ 0 → L ≤ μ.degree)
    (ℓ : WittVector p (MvPowerSeries τ 𝓞))
    (hℓ : ∀ n : ℕ, n < M → ∀ μ' : τ →₀ ℕ,
      MvPowerSeries.coeff μ' (WittVector.ghostComponent n ℓ) = MvPowerSeries.coeff (p ^ (M - 1 - n) • μ') H)
    (j : ℕ) (hj : j < M) (μ' : τ →₀ ℕ) (hμ' : MvPowerSeries.coeff μ' (ℓ.coeff j) ≠ 0) :
    L ≤ p ^ (M - 1 - j) * μ'.degree := by p2m_exact_reverting @_root_.P2MW.S_MvPowerSeries_le_mul_degree_of_coeff_coeff_ne_zero_of_forall_coeff_ghostComponent_eq.solution

end
