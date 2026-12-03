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
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.Finsupp.Pointwise
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.NumberField.CMField
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.MvPowerSeries.Basic
import Mathlib.RingTheory.PiTensorProduct
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.WittVector.IsPoly
import Mathlib.Tactic.ENatToNat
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
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.AlgebraicGeometry.Spec
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Field.Dense
import Mathlib.CategoryTheory.Abelian.NonPreadditive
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
import Mathlib.Combinatorics.SimpleGraph.Walk.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.PiTensorProduct.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.Cyclotomic.Embeddings
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.NumberField.Units.Regulator
import Mathlib.NumberTheory.Padics.PadicNumbers
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.LinearMapCompletion
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_MvPowerSeries_exists_apply_eq_mul_pow_mul_add_of_mem_span_X_pow_of_apply_X_eq_mul

set_option autoImplicit false

open IsLocalRing

noncomputable section

namespace P2mWs2IF

open MvPowerSeries

variable {W : Type} [CommRing W]

theorem coeff_X_mul' (s : Fin 2) (f : MvPowerSeries (Fin 2) W) (m : Fin 2 →₀ ℕ) :
    coeff m (X s * f) = if 1 ≤ m s then coeff (m - Finsupp.single s 1) f else 0 := by
  rw [X_def, coeff_monomial_mul]
  simp only [Finsupp.single_le_iff, one_mul]

def form (d : ℕ) (g : MvPowerSeries (Fin 2) W) (p₀ p₁ : W) : W :=
  ∑ i ∈ Finset.range (d + 1), coeff (Finsupp.single (0 : Fin 2) i + Finsupp.single (1 : Fin 2) (d - i)) g * p₀ ^ i * p₁ ^ (d - i)

theorem form_add (d : ℕ) (g g' : MvPowerSeries (Fin 2) W) (p₀ p₁ : W) :
    form d (g + g') p₀ p₁ = form d g p₀ p₁ + form d g' p₀ p₁ := by
  simp only [form, map_add, add_mul, Finset.sum_add_distrib]

theorem form_zero (g : MvPowerSeries (Fin 2) W) (p₀ p₁ : W) : form 0 g p₀ p₁ = coeff 0 g := by
  simp [form]

private theorem _root_.P2mWs2IF.single_le_iff (s : Fin 2) (m : Fin 2 →₀ ℕ) : Finsupp.single s 1 ≤ m ↔ 1 ≤ m s := by
  rw [Finsupp.single_le_iff]

p2m_export "P2mWs2IF" "single_le_iff"

theorem form_X0_mul (d : ℕ) (b : MvPowerSeries (Fin 2) W) (p₀ p₁ : W) :
    form (d + 1) (X 0 * b) p₀ p₁ = p₀ * form d b p₀ p₁ := by
  simp only [form]
  rw [Finset.sum_range_succ', Finset.mul_sum]
  have h0 : coeff (Finsupp.single (0 : Fin 2) 0 + Finsupp.single (1 : Fin 2) (d + 1 - 0)) (X 0 * b) = 0 := by
    rw [coeff_X_mul', if_neg (by simp)]
  rw [h0, zero_mul, zero_mul, add_zero]
  refine Finset.sum_congr rfl fun i hi => ?_
  rw [coeff_X_mul', if_pos (by simp)]
  have : Finsupp.single (0 : Fin 2) (i + 1) + Finsupp.single (1 : Fin 2) (d + 1 - (i + 1)) - Finsupp.single 0 1 =
      Finsupp.single (0 : Fin 2) i + Finsupp.single (1 : Fin 2) (d - i) := by
    ext s; fin_cases s <;> simp
  rw [this, show d + 1 - (i + 1) = d - i from by omega]; ring

theorem form_X1_mul (d : ℕ) (b : MvPowerSeries (Fin 2) W) (p₀ p₁ : W) :
    form (d + 1) (X 1 * b) p₀ p₁ = p₁ * form d b p₀ p₁ := by
  simp only [form]
  rw [Finset.sum_range_succ, Finset.mul_sum]
  have hlast : coeff (Finsupp.single (0 : Fin 2) (d + 1) + Finsupp.single (1 : Fin 2) (d + 1 - (d + 1))) (X 1 * b) = 0 := by
    rw [coeff_X_mul', if_neg (by simp)]
  rw [hlast, zero_mul, zero_mul, add_zero]
  refine Finset.sum_congr rfl fun i hi => ?_
  have hid : i ≤ d := Nat.lt_succ_iff.mp (Finset.mem_range.mp hi)
  rw [coeff_X_mul', if_pos (by simp; omega)]
  have : Finsupp.single (0 : Fin 2) i + Finsupp.single (1 : Fin 2) (d + 1 - i) - Finsupp.single 1 1 =
      Finsupp.single (0 : Fin 2) i + Finsupp.single (1 : Fin 2) (d - i) := by
    ext s; fin_cases s <;> simp; omega
  rw [this, show d + 1 - i = (d - i) + 1 by omega, pow_succ]; ring

theorem mem_span_X_of_coeff_zero (f : MvPowerSeries (Fin 2) W) (hf : coeff 0 f = 0) :
    f ∈ Ideal.span {(X 0 : MvPowerSeries (Fin 2) W), X 1} := by
  classical

  let f₀ : MvPowerSeries (Fin 2) W := fun n => coeff (n + Finsupp.single 0 1) f
  let f₁ : MvPowerSeries (Fin 2) W := fun n => if n 0 = 0 then coeff (n + Finsupp.single 1 1) f else 0
  have hdec : f = X 0 * f₀ + X 1 * f₁ := by
    ext m
    rw [map_add, coeff_X_mul', coeff_X_mul']
    by_cases h0 : 1 ≤ m 0
    · rw [if_pos h0]
      have : coeff (m - Finsupp.single 0 1) f₀ = coeff m f := by
        show coeff (m - Finsupp.single 0 1 + Finsupp.single 0 1) f = coeff m f
        rw [tsub_add_cancel_of_le (Finsupp.single_le_iff.mpr h0)]
      rw [this]
      by_cases h1 : 1 ≤ m 1
      · rw [if_pos h1]
        have : coeff (m - Finsupp.single 1 1) f₁ = 0 := by
          show (if ((m - Finsupp.single (1 : Fin 2) 1 : Fin 2 →₀ ℕ) 0) = 0 then coeff (m - Finsupp.single 1 1 + Finsupp.single 1 1) f else 0) = 0
          rw [if_neg]; simp; omega
        rw [this, add_zero]
      · rw [if_neg h1, add_zero]
    · rw [if_neg h0, zero_add]
      push Not at h0
      have hm0 : m 0 = 0 := by omega
      by_cases h1 : 1 ≤ m 1
      · rw [if_pos h1]
        show coeff m f = if ((m - Finsupp.single (1 : Fin 2) 1 : Fin 2 →₀ ℕ) 0) = 0 then coeff (m - Finsupp.single 1 1 + Finsupp.single 1 1) f else 0
        rw [if_pos (by simp [hm0]), tsub_add_cancel_of_le (Finsupp.single_le_iff.mpr h1)]
      · rw [if_neg h1]
        have : m = 0 := by ext s; fin_cases s <;> simp <;> omega
        rw [this]; exact hf
  rw [hdec]
  exact Ideal.add_mem _ (Ideal.mul_mem_right _ _ (Ideal.subset_span (by simp)))
    (Ideal.mul_mem_right _ _ (Ideal.subset_span (by simp)))

end P2mWs2IF

end

open P2mWs2IF in
theorem solution
    (W : Type) [CommRing W] (M : Type) [CommRing M] [IsLocalRing M]
    (Φ : MvPowerSeries (Fin 2) W →+* M) (ρ : W →+* M)
    (hC : ∀ w : W, Φ (MvPowerSeries.C w) = ρ w)
    (v α β : M) (p₀ p₁ : W)
    (hX0 : Φ (MvPowerSeries.X 0) = v * α) (hX1 : Φ (MvPowerSeries.X 1) = v * β)
    (hv : v ∈ maximalIdeal M)
    (hα : α - ρ p₀ ∈ maximalIdeal M) (hβ : β - ρ p₁ ∈ maximalIdeal M)
    (d : ℕ) (g : MvPowerSeries (Fin 2) W)
    (hg : g ∈ (Ideal.span {(MvPowerSeries.X 0 : MvPowerSeries (Fin 2) W), MvPowerSeries.X 1}) ^ d) :
    ∃ r ∈ maximalIdeal M,
      Φ g = v ^ d * (ρ (∑ i ∈ Finset.range (d + 1),
        MvPowerSeries.coeff (Finsupp.single (0 : Fin 2) i + Finsupp.single (1 : Fin 2) (d - i)) g * p₀ ^ i * p₁ ^ (d - i)) + r) := by
  classical

  have hbase : ∀ f : MvPowerSeries (Fin 2) W, ∃ r ∈ maximalIdeal M, Φ f = ρ (MvPowerSeries.coeff 0 f) + r := by
    intro f
    have hmem := mem_span_X_of_coeff_zero (f - MvPowerSeries.C (MvPowerSeries.coeff 0 f)) (by simp)
    obtain ⟨a, b, hab⟩ := Ideal.mem_span_pair.mp hmem
    refine ⟨Φ (f - MvPowerSeries.C (MvPowerSeries.coeff 0 f)), ?_, ?_⟩
    · rw [← hab, map_add, map_mul, map_mul, hX0, hX1]
      exact Ideal.add_mem _ (Ideal.mul_mem_left _ _ (Ideal.mul_mem_right _ _ hv)) (Ideal.mul_mem_left _ _ (Ideal.mul_mem_right _ _ hv))
    · rw [map_sub, hC]; ring

  suffices key : ∀ (d : ℕ) (g : MvPowerSeries (Fin 2) W),
      g ∈ (Ideal.span {(MvPowerSeries.X 0 : MvPowerSeries (Fin 2) W), MvPowerSeries.X 1}) ^ d →
      ∃ r ∈ maximalIdeal M, Φ g = v ^ d * (ρ (form d g p₀ p₁) + r) by
    exact key d g hg
  intro d
  induction d with
  | zero =>
    intro g _
    obtain ⟨r, hr, h⟩ := hbase g
    exact ⟨r, hr, by rw [pow_zero, one_mul, form_zero, h]⟩
  | succ d ih =>
    intro g hg
    rw [pow_succ'] at hg
    refine Submodule.mul_induction_on hg ?_ ?_
    · intro a ha b hb
      obtain ⟨c₀, c₁, rfl⟩ := Ideal.mem_span_pair.mp ha
      obtain ⟨r₀, hr₀, h₀⟩ := ih (c₀ * b) (Ideal.mul_mem_left _ _ hb)
      obtain ⟨r₁, hr₁, h₁⟩ := ih (c₁ * b) (Ideal.mul_mem_left _ _ hb)
      refine ⟨(α - ρ p₀) * (ρ (form d (c₀ * b) p₀ p₁) + r₀) + ρ p₀ * r₀ +
        ((β - ρ p₁) * (ρ (form d (c₁ * b) p₀ p₁) + r₁) + ρ p₁ * r₁), ?_, ?_⟩
      · refine Ideal.add_mem _ (Ideal.add_mem _ (Ideal.mul_mem_right _ _ hα) (Ideal.mul_mem_left _ _ hr₀))
          (Ideal.add_mem _ (Ideal.mul_mem_right _ _ hβ) (Ideal.mul_mem_left _ _ hr₁))
      · have e : (c₀ * MvPowerSeries.X 0 + c₁ * MvPowerSeries.X 1) * b =
            MvPowerSeries.X 0 * (c₀ * b) + MvPowerSeries.X 1 * (c₁ * b) := by ring
        rw [e, map_add, map_mul Φ (MvPowerSeries.X 0) (c₀ * b), map_mul Φ (MvPowerSeries.X 1) (c₁ * b), hX0, hX1, h₀, h₁,
          form_add, form_X0_mul, form_X1_mul, map_add, map_mul, map_mul, pow_succ]
        ring
    · intro x y hx hy
      obtain ⟨r, hr, h⟩ := hx
      obtain ⟨r', hr', h'⟩ := hy
      exact ⟨r + r', Ideal.add_mem _ hr hr', by rw [map_add, h, h', form_add, map_add]; ring⟩

end S_MvPowerSeries_exists_apply_eq_mul_pow_mul_add_of_mem_span_X_pow_of_apply_X_eq_mul
end P2MW

-- merged from Theorems/Thm_MvPowerSeries_exists_apply_eq_mul_pow_mul_add_of_mem_span_X_pow_of_apply_X_eq_mul.lean
section
set_option autoImplicit false

open IsLocalRing

theorem MvPowerSeries.exists_apply_eq_mul_pow_mul_add_of_mem_span_X_pow_of_apply_X_eq_mul
    (W : Type) [CommRing W] (M : Type) [CommRing M] [IsLocalRing M]
    (Φ : MvPowerSeries (Fin 2) W →+* M) (ρ : W →+* M)
    (hC : ∀ w : W, Φ (MvPowerSeries.C w) = ρ w)
    (v α β : M) (p₀ p₁ : W)
    (hX0 : Φ (MvPowerSeries.X 0) = v * α) (hX1 : Φ (MvPowerSeries.X 1) = v * β)
    (hv : v ∈ maximalIdeal M)
    (hα : α - ρ p₀ ∈ maximalIdeal M) (hβ : β - ρ p₁ ∈ maximalIdeal M)
    (d : ℕ) (g : MvPowerSeries (Fin 2) W)
    (hg : g ∈ (Ideal.span {(MvPowerSeries.X 0 : MvPowerSeries (Fin 2) W), MvPowerSeries.X 1}) ^ d) :
    ∃ r ∈ maximalIdeal M,
      Φ g = v ^ d * (ρ (∑ i ∈ Finset.range (d + 1),
        MvPowerSeries.coeff (Finsupp.single (0 : Fin 2) i + Finsupp.single (1 : Fin 2) (d - i)) g * p₀ ^ i * p₁ ^ (d - i)) + r) := by p2m_exact_reverting @_root_.P2MW.S_MvPowerSeries_exists_apply_eq_mul_pow_mul_add_of_mem_span_X_pow_of_apply_X_eq_mul.solution

end
