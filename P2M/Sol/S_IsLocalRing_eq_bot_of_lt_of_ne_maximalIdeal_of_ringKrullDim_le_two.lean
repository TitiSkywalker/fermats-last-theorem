import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.Classes
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.SpecialFunctions.Bernstein
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Nat.Choose.Multinomial
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.SuccPred.Tree
import Mathlib.RingTheory.AdicCompletion.AsTensorProduct
import Mathlib.RingTheory.Ideal.GoingDown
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
import Lean.Meta.Inductive
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.List.ToFinsupp
import Mathlib.Data.Nat.Factorial.DoubleFactorial
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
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
import Mathlib.RingTheory.AdicCompletion.Exactness
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.Height
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Polynomial.Bernstein
import Mathlib.RingTheory.Radical.Basic
import Mathlib.Topology.Algebra.NonUnitalStarAlgebra
import Mathlib.Topology.Algebra.StarSubalgebra
import Mathlib.Topology.ContinuousMap.Polynomial
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_IsLocalRing_eq_bot_of_lt_of_ne_maximalIdeal_of_ringKrullDim_le_two

set_option maxHeartbeats 800000
set_option autoImplicit false

universe u v

open IsLocalRing

theorem solution
    {B : Type u} [CommRing B] [IsDomain B] [IsLocalRing B] [IsNoetherianRing B]
    {R : Type v} [CommRing R] (e : AdicCompletion (maximalIdeal B) B ≃+* R) (hR : ringKrullDim R ≤ 2) :
    ∀ 𝔭 𝔮 : Ideal B, 𝔭.IsPrime → 𝔮.IsPrime → 𝔮 ≠ maximalIdeal B → 𝔭 < 𝔮 → 𝔭 = ⊥ := by
  intro 𝔭 𝔮 h𝔭 h𝔮 h𝔮m hlt
  by_contra h0
  set S := AdicCompletion (maximalIdeal B) B with hSdef
  have hS : ringKrullDim S ≤ 2 := (ringKrullDim_eq_of_ringEquiv e).trans_le hR
  haveI : Algebra.HasGoingDown B S := Algebra.HasGoingDown.of_flat

  have hsurj : Function.Surjective (AdicCompletion.evalOneₐ (maximalIdeal B)) := by
    intro z
    obtain ⟨b, rfl⟩ := Ideal.Quotient.mk_surjective z
    exact ⟨algebraMap B S b, by rw [AlgHom.commutes]; rfl⟩
  haveI hmaxB : (maximalIdeal B).IsMaximal := IsLocalRing.maximalIdeal.isMaximal B
  letI : Field (B ⧸ maximalIdeal B) := Ideal.Quotient.field (maximalIdeal B)
  set Q₃ : Ideal S := RingHom.ker (AdicCompletion.evalOneₐ (maximalIdeal B)).toRingHom with hQ₃
  haveI hQ₃max : Q₃.IsMaximal := RingHom.ker_isMaximal_of_surjective _ hsurj
  haveI : Q₃.IsPrime := hQ₃max.isPrime
  have hunder₃ : Q₃.under B = maximalIdeal B := by
    ext b
    rw [Ideal.mem_comap, hQ₃, RingHom.mem_ker]
    change AdicCompletion.evalOneₐ (maximalIdeal B) (algebraMap B S b) = 0 ↔ _
    rw [AlgHom.commutes, Ideal.Quotient.algebraMap_eq, Ideal.Quotient.eq_zero_iff_mem]
  haveI : Q₃.LiesOver (maximalIdeal B) := ⟨hunder₃.symm⟩

  haveI := h𝔮
  haveI := h𝔭
  have h𝔮le : 𝔮 ≤ maximalIdeal B := IsLocalRing.le_maximalIdeal h𝔮.ne_top
  obtain ⟨Q₂, hQ₂₃, hQ₂p, hQ₂o⟩ := Ideal.exists_ideal_le_liesOver_of_le (p := 𝔮) (q := maximalIdeal B) Q₃ h𝔮le
  haveI := hQ₂p
  haveI := hQ₂o
  obtain ⟨Q₁, hQ₁₂, hQ₁p, hQ₁o⟩ := Ideal.exists_ideal_le_liesOver_of_le (p := 𝔭) (q := 𝔮) Q₂ hlt.le
  haveI := hQ₁p
  haveI := hQ₁o
  haveI : (⊥ : Ideal B).IsPrime := Ideal.isPrime_bot
  obtain ⟨Q₀, hQ₀₁, hQ₀p, hQ₀o⟩ := Ideal.exists_ideal_le_liesOver_of_le (p := (⊥ : Ideal B)) (q := 𝔭) Q₁ bot_le

  have hu₂ : Q₂.under B = 𝔮 := (hQ₂o.over).symm
  have hu₁ : Q₁.under B = 𝔭 := (hQ₁o.over).symm
  have hu₀ : Q₀.under B = ⊥ := (hQ₀o.over).symm
  have h₀₁ : Q₀ < Q₁ := lt_of_le_of_ne hQ₀₁ (fun h => h0 (by rw [← hu₁, ← h, hu₀]))
  have h₁₂ : Q₁ < Q₂ := lt_of_le_of_ne hQ₁₂ (fun h => hlt.ne (by rw [← hu₁, h, hu₂]))
  have h₂₃ : Q₂ < Q₃ := lt_of_le_of_ne hQ₂₃ (fun h => h𝔮m (by rw [← hu₂, h, hunder₃]))

  let c : LTSeries (PrimeSpectrum S) :=
    { length := 3
      toFun := fun i => match i with
        | ⟨0, _⟩ => ⟨Q₀, hQ₀p⟩
        | ⟨1, _⟩ => ⟨Q₁, hQ₁p⟩
        | ⟨2, _⟩ => ⟨Q₂, hQ₂p⟩
        | ⟨_ + 3, _⟩ => ⟨Q₃, inferInstance⟩
      step := by
        intro i
        fin_cases i
        · exact h₀₁
        · exact h₁₂
        · exact h₂₃ }
  have h3 : (3 : WithBot ℕ∞) ≤ ringKrullDim S := Order.LTSeries.length_le_krullDim c
  have : (3 : WithBot ℕ∞) ≤ 2 := h3.trans hS
  exact absurd this (by decide)

end S_IsLocalRing_eq_bot_of_lt_of_ne_maximalIdeal_of_ringKrullDim_le_two
end P2MW

-- merged from Theorems/Thm_IsLocalRing_eq_bot_of_lt_of_ne_maximalIdeal_of_ringKrullDim_le_two.lean
section
set_option autoImplicit false

universe u v
open IsLocalRing in

theorem IsLocalRing.eq_bot_of_lt_of_ne_maximalIdeal_of_ringKrullDim_le_two
    {B : Type u} [CommRing B] [IsDomain B] [IsLocalRing B] [IsNoetherianRing B]
    {R : Type v} [CommRing R] (e : AdicCompletion (maximalIdeal B) B ≃+* R) (hR : ringKrullDim R ≤ 2) :
    ∀ 𝔭 𝔮 : Ideal B, 𝔭.IsPrime → 𝔮.IsPrime → 𝔮 ≠ maximalIdeal B → 𝔭 < 𝔮 → 𝔭 = ⊥ := by p2m_exact_reverting @_root_.P2MW.S_IsLocalRing_eq_bot_of_lt_of_ne_maximalIdeal_of_ringKrullDim_le_two.solution

end
