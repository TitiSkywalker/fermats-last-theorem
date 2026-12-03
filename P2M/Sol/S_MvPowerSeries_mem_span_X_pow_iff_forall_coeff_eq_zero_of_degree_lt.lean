import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Unbundled.AlgebraNorm
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Limits.Shapes.ConcreteCategory
import Mathlib.CategoryTheory.MarkovCategory.Positive
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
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
import Mathlib.NumberTheory.NumberField.CMField
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.MvPowerSeries.Basic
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
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Sheaves.Presheaf
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Unbundled.RingSeminorm
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Adjunction.Unique
import Mathlib.CategoryTheory.CopyDiscardCategory.Deterministic
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Limits.Filtered
import Mathlib.CategoryTheory.Limits.Shapes.Multiequalizer
import Mathlib.CategoryTheory.Limits.Types.Coproducts
import Mathlib.CategoryTheory.Limits.Types.Pullbacks
import Mathlib.CategoryTheory.MarkovCategory.Basic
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
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.Cyclotomic.Embeddings
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.NumberField.Units.Regulator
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
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.LinearMapCompletion
import Mathlib.Topology.Category.TopCat.Opens
import Mathlib.Topology.Sheaves.Init
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_MvPowerSeries_mem_span_X_pow_iff_forall_coeff_eq_zero_of_degree_lt

set_option autoImplicit false

open IsLocalRing

theorem solution
    (W : Type) [CommRing W] (e : ℕ) (g : MvPowerSeries (Fin 2) W) :
    g ∈ (Ideal.span {(MvPowerSeries.X 0 : MvPowerSeries (Fin 2) W), MvPowerSeries.X 1}) ^ e ↔
      ∀ n : Fin 2 →₀ ℕ, n 0 + n 1 < e → MvPowerSeries.coeff n g = 0 := by
  classical

  set N : Ideal (MvPowerSeries (Fin 2) W) :=
    Ideal.span {(MvPowerSeries.X 0 : MvPowerSeries (Fin 2) W), MvPowerSeries.X 1} with hN

  let P : ℕ → MvPowerSeries (Fin 2) W → Prop := fun d a => ∀ n : Fin 2 →₀ ℕ, n 0 + n 1 < d → MvPowerSeries.coeff n a = 0

  have hmul : ∀ d d' (a b : MvPowerSeries (Fin 2) W), P d a → P d' b → P (d + d') (a * b) := by
    intro d d' a b ha hb n hn
    rw [MvPowerSeries.coeff_mul]
    refine Finset.sum_eq_zero fun p hp => ?_
    rw [Finset.HasAntidiagonal.mem_antidiagonal] at hp
    have h0 : p.1 0 + p.2 0 = n 0 := by rw [← Finsupp.add_apply, hp]
    have h1 : p.1 1 + p.2 1 = n 1 := by rw [← Finsupp.add_apply, hp]
    by_cases hlt : p.1 0 + p.1 1 < d
    · rw [ha p.1 hlt, zero_mul]
    · have : p.2 0 + p.2 1 < d' := by omega
      rw [hb p.2 this, mul_zero]
  have hadd : ∀ d (a b : MvPowerSeries (Fin 2) W), P d a → P d b → P d (a + b) := by
    intro d a b ha hb n hn
    rw [map_add, ha n hn, hb n hn, add_zero]
  have hzero : ∀ d, P d 0 := fun d n _ => by simp
  have hX : ∀ i : Fin 2, P 1 (MvPowerSeries.X i) := by
    intro i n hn
    have : n = 0 := by
      ext j; fin_cases j <;> simp <;> omega
    rw [this, MvPowerSeries.coeff_zero_X]

  have hN1 : ∀ b ∈ N, P 1 b := by
    intro b hb
    rw [hN] at hb
    induction hb using Submodule.span_induction with
    | mem x hx =>
      rcases hx with rfl | rfl
      · exact hX 0
      · exact hX 1
    | zero => exact hzero 1
    | add x y _ _ hx hy => exact hadd 1 x y hx hy
    | smul r x _ hx =>
      have := hmul 0 1 r x (fun n hn => by omega) hx
      simpa using this

  have hpow : ∀ d, ∀ a ∈ N ^ d, P d a := by
    intro d
    induction d with
    | zero => intro a _ n hn; omega
    | succ d ih =>
      intro a ha
      rw [pow_succ] at ha
      refine Submodule.mul_induction_on ha ?_ ?_
      · intro x hx y hy; exact hmul d 1 x y (ih x hx) (hN1 y hy)
      · intro x y hx hy; exact hadd _ x y hx hy
  constructor
  · exact hpow e g
  ·
    intro hg
    let α : ℕ → (Fin 2 →₀ ℕ) := fun i => Finsupp.single 0 i + Finsupp.single 1 (e - i)
    let gi : ℕ → MvPowerSeries (Fin 2) W := fun i =>
      fun γ => if min ((γ + α i) 0) e = i then MvPowerSeries.coeff (γ + α i) g else 0
    have hgi : ∀ (i : ℕ) (γ : Fin 2 →₀ ℕ), MvPowerSeries.coeff γ (gi i) =
        if min ((γ + α i) 0) e = i then MvPowerSeries.coeff (γ + α i) g else 0 := fun i γ => rfl
    have hdecomp : g = ∑ i ∈ Finset.range (e + 1), MvPowerSeries.monomial (α i) 1 * gi i := by
      ext β
      rw [map_sum]
      simp only [MvPowerSeries.coeff_monomial_mul, one_mul]
      by_cases hβ : e ≤ β 0 + β 1
      ·
        rw [Finset.sum_eq_single (min (β 0) e)]
        · have hle : α (min (β 0) e) ≤ β := by
            intro j
            fin_cases j
            · simp [α]
            · simp [α]; omega
          rw [if_pos hle, hgi, tsub_add_cancel_of_le hle, if_pos rfl]
        · intro i hi hne
          by_cases hle : α i ≤ β
          · rw [if_pos hle, hgi, tsub_add_cancel_of_le hle, if_neg (Ne.symm hne)]
          · rw [if_neg hle]
        · intro h
          exfalso
          apply h
          simp only [Finset.mem_range]
          omega
      ·
        push Not at hβ
        rw [hg β hβ]
        symm
        refine Finset.sum_eq_zero fun i hi => ?_
        rw [if_neg]
        intro hle
        have h0 := hle 0
        have h1 := hle 1
        simp only [α, Finsupp.add_apply, Finsupp.single_apply] at h0 h1
        simp at h0 h1
        simp only [Finset.mem_range] at hi
        omega
    rw [hdecomp]
    refine Ideal.sum_mem _ fun i hi => ?_
    apply Ideal.mul_mem_right
    have hmon : MvPowerSeries.monomial (α i) (1 : W) =
        (MvPowerSeries.X 0) ^ i * (MvPowerSeries.X 1) ^ (e - i) := by
      rw [MvPowerSeries.X_pow_eq, MvPowerSeries.X_pow_eq, MvPowerSeries.monomial_mul_monomial, one_mul]
    rw [hmon]
    simp only [Finset.mem_range] at hi
    have h1 : (MvPowerSeries.X 0 : MvPowerSeries (Fin 2) W) ^ i ∈ N ^ i :=
      Ideal.pow_mem_pow (Ideal.subset_span (by simp)) i
    have h2 : (MvPowerSeries.X 1 : MvPowerSeries (Fin 2) W) ^ (e - i) ∈ N ^ (e - i) :=
      Ideal.pow_mem_pow (Ideal.subset_span (by simp)) (e - i)
    have := Ideal.mul_mem_mul h1 h2
    rwa [← pow_add, show i + (e - i) = e by omega] at this

end S_MvPowerSeries_mem_span_X_pow_iff_forall_coeff_eq_zero_of_degree_lt
end P2MW

-- merged from Theorems/Thm_MvPowerSeries_mem_span_X_pow_iff_forall_coeff_eq_zero_of_degree_lt.lean
section
set_option autoImplicit false

open IsLocalRing

theorem MvPowerSeries.mem_span_X_pow_iff_forall_coeff_eq_zero_of_degree_lt
    (W : Type) [CommRing W] (e : ℕ) (g : MvPowerSeries (Fin 2) W) :
    g ∈ (Ideal.span {(MvPowerSeries.X 0 : MvPowerSeries (Fin 2) W), MvPowerSeries.X 1}) ^ e ↔
      ∀ n : Fin 2 →₀ ℕ, n 0 + n 1 < e → MvPowerSeries.coeff n g = 0 := by p2m_exact_reverting @_root_.P2MW.S_MvPowerSeries_mem_span_X_pow_iff_forall_coeff_eq_zero_of_degree_lt.solution

end
