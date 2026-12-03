import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.IsFormallyReal
import Mathlib.AlgebraicGeometry.Properties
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
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.GroupTheory.SpecificGroups.ZGroup
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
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
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Order.ArchimedeanDiscrete
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Lean.Meta.Inductive
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.Algebra.Ring.SumsOfSquares
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Category.Bipointed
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
import Mathlib.GroupTheory.Abelianization.Finite
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.GroupTheory.SchurZassenhaus
import Mathlib.GroupTheory.SemidirectProduct
import Mathlib.Lean.Elab.Tactic.Basic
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
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Valued_forall_exists_pow_le_comap_span_singleton_pow_of_eq_span

set_option autoImplicit false
set_option maxHeartbeats 800000

p2m_open "Valued P2MW.S_Valued_forall_exists_pow_le_comap_span_singleton_pow_of_eq_span.Valued"

namespace Valued
p2m_export "Valued" "v"
namespace AdicComplete
p2m_open "Valued"

variable {K : Type*} [Field K] {Γ₀ : Type*} [LinearOrderedCommGroupWithZero Γ₀] [hK : Valued K Γ₀]

theorem pow_dvd_iff_v_le (ϖ : 𝒪[K]) (hϖ0 : (ϖ : K) ≠ 0) (x : 𝒪[K]) (n : ℕ) :
    ϖ ^ n ∣ x ↔ Valued.v (x : K) ≤ Valued.v (ϖ : K) ^ n := by
  constructor
  · rintro ⟨z, rfl⟩
    rw [Subring.coe_mul, Subring.coe_pow, Valuation.map_mul, Valuation.map_pow]
    exact mul_le_of_le_one_right' z.2
  · intro h
    have hϖn : (ϖ : K) ^ n ≠ 0 := pow_ne_zero n hϖ0
    refine ⟨⟨(x : K) / (ϖ : K) ^ n, ?_⟩, ?_⟩
    · change Valued.v ((x : K) / (ϖ : K) ^ n) ≤ 1
      rw [map_div₀, Valuation.map_pow]
      exact (div_le_one₀ (pow_pos ((Valuation.pos_iff _).mpr hϖ0) n)).mpr h
    · apply Subtype.ext
      simp only [Subring.coe_mul, Subring.coe_pow]
      rw [mul_div_cancel₀ _ hϖn]

end Valued.AdicComplete

namespace Valued
p2m_export "Valued" "v"
namespace LeIdeal
p2m_open "Valued"

variable {K : Type*} [Field K] {Γ₀ : Type*} [LinearOrderedCommGroupWithZero Γ₀] [hK : Valued K Γ₀]

def leIdeal (γ : Γ₀) : Ideal 𝒪[K] where
  carrier := {s | Valued.v (s : K) ≤ γ}
  add_mem' {a b} ha hb := by
    simp only [Set.mem_setOf_eq, Subring.coe_add] at *
    exact (Valued.v.map_add _ _).trans (max_le ha hb)
  zero_mem' := by simp
  smul_mem' c {s} hs := by
    simp only [Set.mem_setOf_eq, smul_eq_mul, Subring.coe_mul, Valuation.map_mul] at *
    calc Valued.v (c : K) * Valued.v (s : K) ≤ 1 * γ := mul_le_mul' c.2 hs
      _ = γ := one_mul γ

theorem mem_leIdeal {γ : Γ₀} {s : 𝒪[K]} : s ∈ leIdeal γ ↔ Valued.v (s : K) ≤ γ := Iff.rfl

theorem leIdeal_mono {γ γ' : Γ₀} (h : γ ≤ γ') : leIdeal (K := K) γ ≤ leIdeal γ' := fun _ hs => le_trans hs h

theorem leIdeal_mul_le (γ γ' : Γ₀) : leIdeal (K := K) γ * leIdeal γ' ≤ leIdeal (γ * γ') := by
  rw [Ideal.mul_le]
  intro a ha b hb
  rw [mem_leIdeal] at *
  rw [Subring.coe_mul, Valuation.map_mul]
  exact mul_le_mul' ha hb

theorem leIdeal_pow_le (γ : Γ₀) (n : ℕ) : leIdeal (K := K) γ ^ n ≤ leIdeal (γ ^ n) := by
  induction n with
  | zero =>
    rw [pow_zero, pow_zero, Ideal.one_eq_top]
    exact fun s _ => (s.2 : Valued.v (s : K) ≤ 1)
  | succ n ih =>
    rw [pow_succ, pow_succ]
    exact (Ideal.mul_mono_left ih).trans (leIdeal_mul_le _ _)

theorem span_singleton_pow_eq_leIdeal (ϖ : 𝒪[K]) (hϖ0 : (ϖ : K) ≠ 0) (k : ℕ) :
    Ideal.span {ϖ} ^ k = leIdeal (Valued.v (ϖ : K) ^ k) := by
  ext s
  rw [Ideal.span_singleton_pow, Ideal.mem_span_singleton, mem_leIdeal, Valued.AdicComplete.pow_dvd_iff_v_le ϖ hϖ0]

end Valued.LeIdeal

open _root_.Valued _root_.P2MW.S_Valued_forall_exists_pow_le_comap_span_singleton_pow_of_eq_span.Valued Valued.LeIdeal in

theorem solution
    {B : Type*} [CommRing B] {K : Type*} [Field K] {Γ₀ : Type*} [LinearOrderedCommGroupWithZero Γ₀] [hK : Valued K Γ₀]
    (𝔪 : Ideal B) (ev : B →+* 𝒪[K]) (G : Set B) (hG : 𝔪 = Ideal.span G)
    (δ : Γ₀) (hδ : ∀ g ∈ G, Valued.v (ev g : K) ≤ δ) (ϖ : 𝒪[K]) (hϖ0 : (ϖ : K) ≠ 0)
    (harch : ∀ k : ℕ, ∃ n : ℕ, δ ^ n ≤ Valued.v (ϖ : K) ^ k) :
    ∀ k : ℕ, ∃ n : ℕ, 𝔪 ^ n ≤ (Ideal.span {ϖ} ^ k).comap ev := by
  intro k
  obtain ⟨n, hn⟩ := harch k
  refine ⟨n, ?_⟩
  have h1 : 𝔪 ≤ (leIdeal δ).comap ev := by
    rw [hG, Ideal.span_le]
    intro g hg
    exact hδ g hg
  calc 𝔪 ^ n ≤ ((leIdeal δ).comap ev) ^ n := Ideal.pow_right_mono h1 n
    _ ≤ ((leIdeal δ) ^ n).comap ev := Ideal.le_comap_pow _ n
    _ ≤ (leIdeal (δ ^ n)).comap ev := Ideal.comap_mono (leIdeal_pow_le δ n)
    _ ≤ (leIdeal (Valued.v (ϖ : K) ^ k)).comap ev := Ideal.comap_mono (leIdeal_mono hn)
    _ = (Ideal.span {ϖ} ^ k).comap ev := by rw [span_singleton_pow_eq_leIdeal ϖ hϖ0 k]

end S_Valued_forall_exists_pow_le_comap_span_singleton_pow_of_eq_span
end P2MW

-- merged from Theorems/Thm_Valued_forall_exists_pow_le_comap_span_singleton_pow_of_eq_span.lean
section
set_option autoImplicit false
open Valued in

theorem Valued.forall_exists_pow_le_comap_span_singleton_pow_of_eq_span
    {B : Type*} [CommRing B] {K : Type*} [Field K] {Γ₀ : Type*} [LinearOrderedCommGroupWithZero Γ₀] [hK : Valued K Γ₀]
    (𝔪 : Ideal B) (ev : B →+* 𝒪[K]) (G : Set B) (hG : 𝔪 = Ideal.span G)
    (δ : Γ₀) (hδ : ∀ g ∈ G, Valued.v (ev g : K) ≤ δ) (ϖ : 𝒪[K]) (hϖ0 : (ϖ : K) ≠ 0)
    (harch : ∀ k : ℕ, ∃ n : ℕ, δ ^ n ≤ Valued.v (ϖ : K) ^ k) :
    ∀ k : ℕ, ∃ n : ℕ, 𝔪 ^ n ≤ (Ideal.span {ϖ} ^ k).comap ev := by p2m_exact_reverting @_root_.P2MW.S_Valued_forall_exists_pow_le_comap_span_singleton_pow_of_eq_span.solution

end
