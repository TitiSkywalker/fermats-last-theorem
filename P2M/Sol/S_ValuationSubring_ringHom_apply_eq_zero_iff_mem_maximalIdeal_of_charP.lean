import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.DirectSum.Internal
import Mathlib.Algebra.GCDMonoid.PUnit
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.FunctionField
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Num.Lemmas
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Manifold.Sheaf.LocallyRingedSpace
import Mathlib.Geometry.RingedSpace.LocallyRingedSpace.ResidueField
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Basic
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
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.DirectSum.Algebra
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Bitwise
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Data.Nat.PSub
import Mathlib.Data.Nat.Size
import Mathlib.Data.Num.Bitwise
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.Geometry.Manifold.Sheaf.Smooth
import Mathlib.GroupTheory.ClassEquation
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
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RepresentationTheory.Homological.GroupCohomology.Basic
import Mathlib.RepresentationTheory.Invariants
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_ValuationSubring_ringHom_apply_eq_zero_iff_mem_maximalIdeal_of_charP
set_option autoImplicit false

namespace HKer

open Polynomial

theorem exists_isPrimitive_aeval_eq_zero (c : AlgebraicClosure ℚ) :
    ∃ p : ℤ[X], p.IsPrimitive ∧ aeval c p = 0 := by
  obtain ⟨p, hp, hpc⟩ := (AlgebraicClosure.isAlgebraic ℚ).isAlgebraic c
  set p' : ℤ[X] := IsLocalization.integerNormalization (nonZeroDivisors ℤ) p with hp'def
  have hp' : p' ≠ 0 := fun h => hp ((IsFractionRing.integerNormalization_eq_zero_iff).mp h)
  have hpc' : aeval c p' = 0 := IsLocalization.integerNormalization_aeval_eq_zero (nonZeroDivisors ℤ) p hpc
  refine ⟨p'.primPart, p'.isPrimitive_primPart, ?_⟩
  rw [p'.eq_C_content_mul_primPart, map_mul, aeval_C] at hpc'
  rcases mul_eq_zero.mp hpc' with h | h
  · exfalso
    rw [map_eq_zero_iff _ (algebraMap ℤ (AlgebraicClosure ℚ)).injective_int, content_eq_zero_iff] at h
    exact hp' h
  · exact h

theorem map_ne_zero_of_isPrimitive {p : ℤ[X]} (hp : p.IsPrimitive) (q : ℕ) [Fact q.Prime] :
    p.map (Int.castRingHom (ZMod q)) ≠ 0 := by
  intro h
  have hdvd : (C (q : ℤ)) ∣ p := by
    rw [C_dvd_iff_dvd_coeff]
    intro n
    have hn : (p.map (Int.castRingHom (ZMod q))).coeff n = 0 := by rw [h, coeff_zero]
    rw [coeff_map, eq_intCast, ZMod.intCast_zmod_eq_zero_iff_dvd] at hn
    exact hn
  have := hp (q : ℤ) hdvd
  rw [Int.isUnit_iff_natAbs_eq, Int.natAbs_natCast] at this
  exact (Fact.out : q.Prime).one_lt.ne' this

section
variable (A : ValuationSubring (AlgebraicClosure ℚ)) {k : Type*} [Field k]

theorem isMaximal_ker (q : ℕ) [Fact q.Prime] [CharP k q] (red : A →+* k) : (RingHom.ker red).IsMaximal := by
  set 𝔭 := RingHom.ker red
  haveI : 𝔭.IsPrime := RingHom.ker_isPrime red
  have hι : Function.Injective (RingHom.kerLift red) := RingHom.kerLift_injective red
  haveI : CharP (A ⧸ 𝔭) q := RingHom.charP (RingHom.kerLift red) hι q
  letI : Algebra (ZMod q) (A ⧸ 𝔭) := ZMod.algebra _ q

  haveI : Algebra.IsIntegral (ZMod q) (A ⧸ 𝔭) := by
    refine ⟨fun x => ?_⟩
    obtain ⟨a, rfl⟩ := Ideal.Quotient.mk_surjective x
    obtain ⟨p, hprim, hpa⟩ := exists_isPrimitive_aeval_eq_zero (a : AlgebraicClosure ℚ)

    have key : (A.subtype : A →+* AlgebraicClosure ℚ) (aeval a p) = aeval (a : AlgebraicClosure ℚ) (p.map (RingHom.id ℤ)) :=
      map_aeval_eq_aeval_map (RingHom.ext_int _ _) p a
    rw [Polynomial.map_id, hpa] at key
    have hpaA : aeval a p = 0 := Subtype.val_injective (by simpa using key)

    have hpq : aeval (Ideal.Quotient.mk 𝔭 a) (p.map (Int.castRingHom (ZMod q))) = 0 := by
      have := map_aeval_eq_aeval_map (φ := Int.castRingHom (ZMod q)) (ψ := Ideal.Quotient.mk 𝔭) (RingHom.ext_int _ _) p a
      rw [← this, hpaA, map_zero]
    exact (isAlgebraic_iff_isIntegral).mp ⟨_, map_ne_zero_of_isPrimitive hprim q, hpq⟩
  have hF : IsField (A ⧸ 𝔭) := isField_of_isIntegral_of_isField' (R := ZMod q) (Field.toIsField (ZMod q))
  exact Ideal.Quotient.maximal_of_isField _ hF

theorem ker_eq_maximalIdeal (q : ℕ) [Fact q.Prime] [CharP k q] (red : A →+* k) :
    RingHom.ker red = IsLocalRing.maximalIdeal A :=
  IsLocalRing.eq_maximalIdeal (isMaximal_ker A q red)

end

end HKer

theorem solution
    (A : ValuationSubring (AlgebraicClosure ℚ)) {k : Type*} [Field k] (q : ℕ) [Fact q.Prime] [CharP k q]
    (red : A →+* k) (c : A) :
    red c = 0 ↔ c ∈ IsLocalRing.maximalIdeal A := by
  rw [← HKer.ker_eq_maximalIdeal A q red, RingHom.mem_ker]

end S_ValuationSubring_ringHom_apply_eq_zero_iff_mem_maximalIdeal_of_charP
end P2MW

-- merged from Theorems/Thm_ValuationSubring_ringHom_apply_eq_zero_iff_mem_maximalIdeal_of_charP.lean
section
set_option autoImplicit false

theorem ValuationSubring.ringHom_apply_eq_zero_iff_mem_maximalIdeal_of_charP
    (A : ValuationSubring (AlgebraicClosure ℚ)) {k : Type*} [Field k] (q : ℕ) [Fact q.Prime] [CharP k q]
    (red : A →+* k) (c : A) :
    red c = 0 ↔ c ∈ IsLocalRing.maximalIdeal A := by p2m_exact_reverting @_root_.P2MW.S_ValuationSubring_ringHom_apply_eq_zero_iff_mem_maximalIdeal_of_charP.solution

end
