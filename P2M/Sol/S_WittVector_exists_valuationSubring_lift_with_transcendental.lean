import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.IsFormallyReal
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Basic
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Manifold.Sheaf.LocallyRingedSpace
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LaurentSeries
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.Valuation.LocalSubring
import Mathlib.RingTheory.WittVector.Complete
import Mathlib.RingTheory.WittVector.DiscreteValuationRing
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
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.AlgebraicGeometry.Limits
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
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Types.Basic
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.Geometry.Manifold.Sheaf.Smooth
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
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Binomial
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.HahnSeries.PowerSeries
import Mathlib.RingTheory.HahnSeries.Summable
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.LocalRing.LocalSubring
import Mathlib.RingTheory.PowerSeries.Inverse
import Mathlib.RingTheory.PowerSeries.Trunc
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.Valuation.Integral
import Mathlib.RingTheory.WittVector.Domain
import Mathlib.RingTheory.WittVector.MulCoeff
import Mathlib.RingTheory.WittVector.Teichmuller
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_WittVector_exists_valuationSubring_lift_with_transcendental

set_option autoImplicit false

namespace WittLift

open WittVector IsLocalRing

section Witt
variable (p : ℕ) [hp : Fact p.Prime] (k : Type*) [Field k] [CharP k p] [PerfectRing k p]

omit [CharP k p] [PerfectRing k p] in
theorem coeff_zero_natCast (m : ℕ) : ((m : WittVector p k)).coeff 0 = (m : k) := by
  rw [← WittVector.constantCoeff_apply, map_natCast]

private theorem _root_.WittLift.charZero : CharZero (WittVector p k) := by
  haveI : IsDomain (WittVector p k) := inferInstance
  refine charZero_of_inj_zero fun n hn => ?_
  by_contra hn0
  obtain ⟨a, m, hm, rfl⟩ := Nat.exists_eq_pow_mul_and_not_dvd hn0 p hp.out.ne_one
  have hmunit : IsUnit ((m : ℕ) : WittVector p k) := by
    apply isUnit_of_coeff_zero_ne_zero
    rw [coeff_zero_natCast]
    intro h0
    exact hm ((CharP.cast_eq_zero_iff k p m).mp h0)
  have hp0 : ((p : WittVector p k)) ≠ 0 := fun h => by
    have h1 := congrArg (fun x : WittVector p k => x.coeff 1) h
    simp only [WittVector.coeff_p_one, WittVector.zero_coeff] at h1
    exact one_ne_zero h1
  have hpa : ((p ^ a : ℕ) : WittVector p k) ≠ 0 := by
    rw [Nat.cast_pow]
    exact pow_ne_zero _ hp0
  rw [Nat.cast_mul] at hn
  exact hpa ((hmunit.mul_left_eq_zero).mp hn)

p2m_export "WittLift" "charZero"
omit [PerfectRing k p] in

theorem not_isUnit_p : ¬ IsUnit ((p : WittVector p k)) := by
  intro hu
  have h0 : WittVector.constantCoeff ((p : WittVector p k)) = (0 : k) := by
    rw [map_natCast, CharP.cast_eq_zero]
  have := hu.map (WittVector.constantCoeff : WittVector p k →+* k)
  rw [h0] at this
  exact not_isUnit_zero this

noncomputable def residueMap {A : Type*} [CommRing A] [IsLocalRing A] (f : WittVector p k →+* A) [IsLocalHom f] :
    k →+* ResidueField A :=
  (RingHom.liftOfRightInverse (WittVector.constantCoeff : WittVector p k →+* k) (WittVector.teichmuller p)
    (fun a => by rw [WittVector.constantCoeff_apply, WittVector.teichmuller_coeff_zero]))
    ⟨(residue A).comp f, by
      rw [WittVector.ker_constantCoeff, Ideal.span_le, Set.singleton_subset_iff, SetLike.mem_coe,
        RingHom.mem_ker, RingHom.comp_apply, residue_eq_zero_iff, mem_maximalIdeal, mem_nonunits_iff]
      exact fun hu => not_isUnit_p p k (IsUnit.of_map f _ hu)⟩

theorem residueMap_constantCoeff {A : Type*} [CommRing A] [IsLocalRing A] (f : WittVector p k →+* A)
    [IsLocalHom f] (x : WittVector p k) :
    residueMap p k f (WittVector.constantCoeff x) = residue A (f x) :=
  RingHom.liftOfRightInverse_comp_apply _ _ _ _ x

theorem residueMap_comp_teichmuller {A : Type*} [CommRing A] [IsLocalRing A] (f : WittVector p k →+* A)
    [IsLocalHom f] (a : k) :
    residueMap p k f a = residue A (f (WittVector.teichmuller p a)) := by
  conv_lhs => rw [show a = WittVector.constantCoeff (WittVector.teichmuller p a) by
    rw [WittVector.constantCoeff_apply, WittVector.teichmuller_coeff_zero]]
  exact residueMap_constantCoeff p k f _

end Witt

end WittLift

namespace WittLift

open WittVector IsLocalRing

theorem isLocalHom_powerSeriesC (R : Type*) [CommRing R] : IsLocalHom (PowerSeries.C (R := R)) := by
  refine ⟨fun a ha => ?_⟩
  rwa [PowerSeries.isUnit_iff_constantCoeff, PowerSeries.constantCoeff_C] at ha

theorem powerSeriesC_injective (R : Type*) [CommRing R] : Function.Injective (PowerSeries.C (R := R)) :=
  Function.LeftInverse.injective (g := PowerSeries.constantCoeff) fun a => PowerSeries.constantCoeff_C a

theorem eval₂_C_X_powerSeries {R : Type*} [CommRing R] (P : Polynomial R) :
    P.eval₂ (PowerSeries.C (R := R)) PowerSeries.X = (P : PowerSeries R) := by
  have h : Polynomial.eval₂RingHom (PowerSeries.C (R := R)) PowerSeries.X =
      Polynomial.coeToPowerSeries.ringHom := by
    refine Polynomial.ringHom_ext (fun a => ?_) ?_
    · rw [Polynomial.coe_eval₂RingHom, Polynomial.eval₂_C]
      exact (Polynomial.coe_C a).symm
    · rw [Polynomial.coe_eval₂RingHom, Polynomial.eval₂_X]
      exact Polynomial.coe_X.symm
  exact congrArg (fun φ : Polynomial R →+* PowerSeries R => φ P) h

end WittLift

universe u

set_option maxHeartbeats 12800000 in
set_option synthInstance.maxHeartbeats 1600000 in
theorem solution
    (p : ℕ) [Fact p.Prime] (K : Type u) [Field K] [CharP K p] [PerfectRing K p] :
    ∃ (L : Type u) (_ : Field L) (_ : IsAlgClosed L) (_ : CharZero L)
      (A : ValuationSubring L) (φ : WittVector p K →+* L) (hφ : ∀ x, φ x ∈ A)
      (ι : K →+* IsLocalRing.ResidueField A),
      (∀ a : K, IsLocalRing.residue A ⟨φ (WittVector.teichmuller p a), hφ _⟩ = ι a) ∧
      ∃ (t : L) (ht : t ∈ A), (⟨t, ht⟩ : A) ∈ IsLocalRing.maximalIdeal A ∧
        ∀ P : Polynomial (WittVector p K), P ≠ 0 → P.eval₂ φ t ≠ 0 := by
  classical
  haveI hW0 : CharZero (WittVector p K) := WittLift.charZero p K
  haveI hR'0 : CharZero (PowerSeries (WittVector p K)) :=
    charZero_of_injective_ringHom (f := PowerSeries.C (R := WittVector p K))
      (WittLift.powerSeriesC_injective _)
  haveI : CharZero (FractionRing (PowerSeries (WittVector p K))) :=
    IsFractionRing.charZero (PowerSeries (WittVector p K))
  haveI hL : CharZero (AlgebraicClosure (FractionRing (PowerSeries (WittVector p K)))) :=
    charZero_of_injective_algebraMap
      (algebraMap (FractionRing (PowerSeries (WittVector p K))) _).injective

  let ψ : PowerSeries (WittVector p K) →+* AlgebraicClosure (FractionRing (PowerSeries (WittVector p K))) :=
    (algebraMap (FractionRing (PowerSeries (WittVector p K))) _).comp
      (algebraMap (PowerSeries (WittVector p K)) (FractionRing (PowerSeries (WittVector p K))))
  have hψ : Function.Injective ψ :=
    (algebraMap (FractionRing (PowerSeries (WittVector p K))) _).injective.comp
      (IsFractionRing.injective (PowerSeries (WittVector p K)) _)

  obtain ⟨A, hAmem, hAloc⟩ := IsLocalRing.exists_factor_valuationRing ψ
  let g : PowerSeries (WittVector p K) →+* A := ψ.codRestrict A.toSubring hAmem
  haveI : IsLocalHom g := hAloc
  haveI := WittLift.isLocalHom_powerSeriesC (WittVector p K)
  let f : WittVector p K →+* A := g.comp (PowerSeries.C (R := WittVector p K))
  haveI : IsLocalHom f := RingHom.isLocalHom_comp g _
  let φ : WittVector p K →+* AlgebraicClosure (FractionRing (PowerSeries (WittVector p K))) :=
    ψ.comp (PowerSeries.C (R := WittVector p K))
  have hφ : ∀ x, φ x ∈ A := fun x => hAmem _
  refine ⟨AlgebraicClosure (FractionRing (PowerSeries (WittVector p K))), inferInstance, inferInstance, hL,
    A, φ, hφ, WittLift.residueMap p K f, fun a => ?_, ψ PowerSeries.X, hAmem _, ?_, ?_⟩
  ·
    exact (WittLift.residueMap_comp_teichmuller p K f a).symm
  ·
    rw [IsLocalRing.mem_maximalIdeal, mem_nonunits_iff]
    intro hu
    have hX : IsUnit (PowerSeries.X : PowerSeries (WittVector p K)) := IsUnit.of_map g _ hu
    rw [PowerSeries.isUnit_iff_constantCoeff, PowerSeries.constantCoeff_X] at hX
    exact not_isUnit_zero hX
  ·
    intro P hP h0
    apply hP
    rw [show P.eval₂ φ (ψ PowerSeries.X) = ψ (P.eval₂ (PowerSeries.C (R := WittVector p K)) PowerSeries.X)
      from (Polynomial.hom_eval₂ P _ ψ PowerSeries.X).symm, WittLift.eval₂_C_X_powerSeries] at h0
    exact Polynomial.coe_eq_zero_iff.mp (hψ (by rw [h0, map_zero]))

end S_WittVector_exists_valuationSubring_lift_with_transcendental
end P2MW

-- merged from Theorems/Thm_WittVector_exists_valuationSubring_lift_with_transcendental.lean
section
set_option autoImplicit false

universe u

theorem WittVector.exists_valuationSubring_lift_with_transcendental
    (p : ℕ) [Fact p.Prime] (K : Type u) [Field K] [CharP K p] [PerfectRing K p] :
    ∃ (L : Type u) (_ : Field L) (_ : IsAlgClosed L) (_ : CharZero L)
      (A : ValuationSubring L) (φ : WittVector p K →+* L) (hφ : ∀ x, φ x ∈ A)
      (ι : K →+* IsLocalRing.ResidueField A),
      (∀ a : K, IsLocalRing.residue A ⟨φ (WittVector.teichmuller p a), hφ _⟩ = ι a) ∧
      ∃ (t : L) (ht : t ∈ A), (⟨t, ht⟩ : A) ∈ IsLocalRing.maximalIdeal A ∧
        ∀ P : Polynomial (WittVector p K), P ≠ 0 → P.eval₂ φ t ≠ 0 := by p2m_exact_reverting @_root_.P2MW.S_WittVector_exists_valuationSubring_lift_with_transcendental.solution

end
