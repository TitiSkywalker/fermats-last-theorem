import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.DirectSum.Internal
import Mathlib.Algebra.GCDMonoid.PUnit
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Basic
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Num.Lemmas
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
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
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.DirectSum.Algebra
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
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

namespace P2MW.S_ValuationSubring_forall_exists_pow_prime_pow_eq_self_residueField

set_option autoImplicit false

theorem exists_pow_prime_pow_eq_self_of_aeval_int_eq_zero {k : Type*} [Field k] (p : ℕ) [Fact p.Prime] [CharP k p]
    (x : k) (f : Polynomial ℤ) (hf : Polynomial.map (Int.castRingHom (ZMod p)) f ≠ 0) (hfx : Polynomial.aeval x f = 0) :
    ∃ n : ℕ, 0 < n ∧ x ^ p ^ n = x := by
  classical
  letI : Algebra (ZMod p) k := ZMod.algebra k p

  have halg : IsAlgebraic (ZMod p) x := by
    refine ⟨Polynomial.map (Int.castRingHom (ZMod p)) f, hf, ?_⟩
    rw [show Int.castRingHom (ZMod p) = algebraMap ℤ (ZMod p) from (algebraMap_int_eq (ZMod p)).symm,
      Polynomial.aeval_map_algebraMap]
    exact hfx
  have hint : IsIntegral (ZMod p) x := halg.isIntegral

  let F := IntermediateField.adjoin (ZMod p) ({x} : Set k)
  haveI : FiniteDimensional (ZMod p) F := IntermediateField.adjoin.finiteDimensional hint
  haveI : Finite F := Module.finite_of_finite (ZMod p)
  letI : Fintype F := Fintype.ofFinite F
  haveI : CharP F p := by
    have := (algebraMap F k).charP_iff_charP p
    exact this.mpr inferInstance
  obtain ⟨n, hp', hcard⟩ := FiniteField.card F p
  refine ⟨(n : ℕ), n.pos, ?_⟩
  have hxF : x ∈ F := IntermediateField.subset_adjoin _ _ (Set.mem_singleton x)
  have key := FiniteField.pow_card (⟨x, hxF⟩ : F)
  rw [hcard] at key
  have := congrArg (fun y : F => (y : k)) key
  simpa using this

theorem solution
    {L : Type*} [Field L] [CharZero L] [Algebra ℚ L] [Algebra.IsAlgebraic ℚ L] (A : ValuationSubring L)
    (p : ℕ) [Fact p.Prime] [CharP (IsLocalRing.ResidueField ↥A) p] :
    ∀ x : IsLocalRing.ResidueField ↥A, ∃ n : ℕ, 0 < n ∧ x ^ p ^ n = x := by
  classical
  intro x
  obtain ⟨a, rfl⟩ := IsLocalRing.residue_surjective x

  have haQ : IsAlgebraic ℚ (a : L) := Algebra.IsAlgebraic.isAlgebraic _
  have haZ : IsAlgebraic ℤ (a : L) := (IsFractionRing.isAlgebraic_iff ℤ ℚ L).mpr haQ
  obtain ⟨f₀, hf₀, hf₀a⟩ := haZ
  set f := f₀.primPart with hfdef
  have hfprim : f.IsPrimitive := f₀.isPrimitive_primPart
  have hfa : Polynomial.aeval (a : L) f = 0 := by
    have h := hf₀a
    rw [f₀.eq_C_content_mul_primPart, map_mul, Polynomial.aeval_C] at h
    rcases mul_eq_zero.mp h with h | h
    · rw [eq_intCast, Int.cast_eq_zero] at h
      exact absurd h (fun hc => hf₀ (Polynomial.content_eq_zero_iff.mp hc))
    · exact h

  have hfaA : Polynomial.aeval a f = 0 := by
    apply Subtype.val_injective

    have : ((Polynomial.aeval a f : ↥A) : L) = Polynomial.aeval (a : L) f := by
      rw [show ((a : ↥A) : L) = algebraMap (↥A) L a from rfl, Polynomial.aeval_algebraMap_apply]
      rfl
    rw [this, hfa]; rfl
  have hfx : Polynomial.aeval (IsLocalRing.residue ↥A a) f = 0 := by
    have h1 : Polynomial.aeval (IsLocalRing.residue ↥A a) f = IsLocalRing.residue ↥A (Polynomial.aeval a f) :=
      Polynomial.aeval_algHom_apply ((IsLocalRing.residue ↥A).toIntAlgHom) a f
    rw [h1, hfaA, map_zero]

  have hfbar : Polynomial.map (Int.castRingHom (ZMod p)) f ≠ 0 := by
    intro h0
    apply (Nat.Prime.ne_one Fact.out : p ≠ 1)
    have hdvd : ∀ i, (p : ℤ) ∣ f.coeff i := fun i => by
      have := congrArg (fun g => Polynomial.coeff g i) h0
      simp only [Polynomial.coeff_map, Int.coe_castRingHom, Polynomial.coeff_zero] at this
      exact (ZMod.intCast_zmod_eq_zero_iff_dvd _ p).mp this
    have h1 : IsUnit ((p : ℤ)) := hfprim (p : ℤ) ((Polynomial.C_dvd_iff_dvd_coeff _ _).mpr hdvd)
    rcases Int.isUnit_iff.mp h1 with h | h
    · exact_mod_cast h
    · exact absurd h (by have := (Fact.out : p.Prime).pos; omega)
  exact exists_pow_prime_pow_eq_self_of_aeval_int_eq_zero p _ f hfbar hfx

end S_ValuationSubring_forall_exists_pow_prime_pow_eq_self_residueField
end P2MW

-- merged from Theorems/Thm_ValuationSubring_forall_exists_pow_prime_pow_eq_self_residueField.lean
section
set_option autoImplicit false

theorem ValuationSubring.forall_exists_pow_prime_pow_eq_self_residueField
    {L : Type*} [Field L] [CharZero L] [Algebra ℚ L] [Algebra.IsAlgebraic ℚ L] (A : ValuationSubring L)
    (p : ℕ) [Fact p.Prime] [CharP (IsLocalRing.ResidueField ↥A) p] :
    ∀ x : IsLocalRing.ResidueField ↥A, ∃ n : ℕ, 0 < n ∧ x ^ p ^ n = x := by p2m_exact_reverting @_root_.P2MW.S_ValuationSubring_forall_exists_pow_prime_pow_eq_self_residueField.solution

end
