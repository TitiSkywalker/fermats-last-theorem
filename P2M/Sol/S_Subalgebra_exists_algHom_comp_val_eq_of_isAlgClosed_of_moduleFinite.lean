import Mathlib.Algebra.GradedMonoid
import Mathlib.Algebra.Lie.OfAssociative
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.Classes
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.SpecialFunctions.Bernstein
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Action.Concrete
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Nat.Choose.Multinomial
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.FieldTheory.PurelyInseparable.Exponent
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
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
import Mathlib.Tactic.Polynomial.Basic
import Lean.Meta.Inductive
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Submodule
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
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
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.List.ToFinsupp
import Mathlib.Data.Nat.Factorial.DoubleFactorial
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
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
import Mathlib.RingTheory.Bialgebra.Basic
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Polynomial.Bernstein
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Topology.Algebra.NonUnitalStarAlgebra
import Mathlib.Topology.Algebra.StarSubalgebra
import Mathlib.Topology.ContinuousMap.Polynomial
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Subalgebra_exists_algHom_comp_val_eq_of_isAlgClosed_of_moduleFinite

set_option autoImplicit false

universe u v w x

namespace E89C6

theorem extend {K : Type u} [CommRing K] {A : Type v} [CommRing A] [Algebra K A] [Module.Finite K A]
    (C : Subalgebra K A) (Ω : Type x) [Field Ω] [Algebra K Ω] [IsAlgClosed Ω]
    (h : ↥C →ₐ[K] Ω) : ∃ ν : A →ₐ[K] Ω, ν.comp C.val = h := by
  classical

  haveI : Algebra.IsIntegral K A := inferInstance
  haveI : Algebra.IsIntegral ↥C A :=
    ⟨fun x => (Algebra.IsIntegral.isIntegral (R := K) x).tower_top⟩

  let 𝔭 : Ideal ↥C := RingHom.ker h.toRingHom
  haveI h𝔭 : 𝔭.IsPrime := RingHom.ker_isPrime h.toRingHom
  obtain ⟨Q, -, hQprime, hQ⟩ :=
    Ideal.exists_ideal_over_prime_of_isIntegral 𝔭 (⊥ : Ideal A) (by
      intro c hc
      rw [Ideal.mem_comap, Ideal.mem_bot] at hc
      show h.toRingHom c = 0
      have : (c : A) = 0 := hc
      have hc0 : c = 0 := Subtype.ext this
      rw [hc0, map_zero])
  haveI := hQprime

  let 𝔭' : Ideal ↥C := Q.comap (algebraMap ↥C A)
  have h𝔭' : 𝔭' = 𝔭 := hQ
  haveI : 𝔭'.IsPrime := by rw [h𝔭']; exact h𝔭
  haveI : IsDomain (↥C ⧸ 𝔭') := Ideal.Quotient.isDomain 𝔭'
  haveI : IsDomain (A ⧸ Q) := Ideal.Quotient.isDomain Q

  have hker : ∀ c ∈ 𝔭', h.toRingHom c = 0 := by
    intro c hc
    rw [h𝔭'] at hc
    exact hc
  let h' : ↥C ⧸ 𝔭' →+* Ω := Ideal.Quotient.lift 𝔭' h.toRingHom hker
  letI algΩ : Algebra (↥C ⧸ 𝔭') Ω := h'.toAlgebra
  have h'inj : Function.Injective h' :=
    RingHom.lift_injective_of_ker_le_ideal 𝔭' hker (fun c hc => by
      change h.toRingHom c = 0 at hc
      rw [h𝔭']
      exact hc)
  haveI : Module.IsTorsionFree (↥C ⧸ 𝔭') Ω := by
    refine Module.IsTorsionFree.mk fun r hr => ?_
    intro a b hab
    have hr0 : algebraMap (↥C ⧸ 𝔭') Ω r ≠ 0 := fun h0 =>
      hr.left.ne_zero (h'inj (by change algebraMap (↥C ⧸ 𝔭') Ω r = h' 0; rw [h0, map_zero]))
    have hab' : algebraMap (↥C ⧸ 𝔭') Ω r * a = algebraMap (↥C ⧸ 𝔭') Ω r * b := by
      simpa only [Algebra.smul_def] using hab
    exact mul_left_cancel₀ hr0 hab'

  haveI : FaithfulSMul (↥C ⧸ 𝔭') (A ⧸ Q) :=
    (faithfulSMul_iff_algebraMap_injective _ _).mpr Ideal.algebraMap_quotient_injective
  haveI : Module.IsTorsionFree (↥C ⧸ 𝔭') (A ⧸ Q) := by
    refine Module.IsTorsionFree.mk fun r hr => ?_
    intro a b hab
    have hr0 : algebraMap (↥C ⧸ 𝔭') (A ⧸ Q) r ≠ 0 := fun h0 =>
      hr.left.ne_zero (Ideal.algebraMap_quotient_injective (by rw [h0, map_zero]))
    have hab' : algebraMap (↥C ⧸ 𝔭') (A ⧸ Q) r * a = algebraMap (↥C ⧸ 𝔭') (A ⧸ Q) r * b := by
      simpa only [Algebra.smul_def] using hab
    exact mul_left_cancel₀ hr0 hab'
  haveI : Algebra.IsIntegral (↥C ⧸ 𝔭') (A ⧸ Q) := inferInstance
  haveI : Algebra.IsAlgebraic (↥C ⧸ 𝔭') (A ⧸ Q) := Algebra.IsIntegral.isAlgebraic

  let ψ : (A ⧸ Q) →ₐ[↥C ⧸ 𝔭'] Ω := IsAlgClosed.lift
  let ν₀ : A →+* Ω := ψ.toRingHom.comp (Ideal.Quotient.mk Q)
  have hν₀C : ∀ c : ↥C, ν₀ (c : A) = h c := by
    intro c
    show ψ (Ideal.Quotient.mk Q (algebraMap ↥C A c)) = h c
    have h1 : Ideal.Quotient.mk Q (algebraMap ↥C A c) =
        algebraMap (↥C ⧸ 𝔭') (A ⧸ Q) (Ideal.Quotient.mk 𝔭' c) := rfl
    rw [h1, AlgHom.commutes]
    show h' (Ideal.Quotient.mk 𝔭' c) = h c
    rw [Ideal.Quotient.lift_mk]
    rfl
  refine ⟨{ ν₀ with commutes' := fun k => ?_ }, ?_⟩
  · show ν₀ (algebraMap K A k) = algebraMap K Ω k
    have : algebraMap K A k = ((algebraMap K ↥C k : ↥C) : A) := rfl
    rw [this, hν₀C, AlgHom.commutes]
  · apply AlgHom.ext
    intro c
    exact hν₀C c

end E89C6

theorem solution
    {R : Type u} [CommRing R] {A : Type v} [CommRing A] [Algebra R A] [Module.Finite R A]
    (C : Subalgebra R A) (Ω : Type w) [Field Ω] [Algebra R Ω] [IsAlgClosed Ω]
    (h : ↥C →ₐ[R] Ω) : ∃ ν : A →ₐ[R] Ω, ν.comp C.val = h :=
  E89C6.extend C Ω h

end S_Subalgebra_exists_algHom_comp_val_eq_of_isAlgClosed_of_moduleFinite
end P2MW

-- merged from Theorems/Thm_Subalgebra_exists_algHom_comp_val_eq_of_isAlgClosed_of_moduleFinite.lean
section
set_option autoImplicit false

universe u v w

theorem Subalgebra.exists_algHom_comp_val_eq_of_isAlgClosed_of_moduleFinite
    {R : Type u} [CommRing R] {A : Type v} [CommRing A] [Algebra R A] [Module.Finite R A]
    (C : Subalgebra R A) (Ω : Type w) [Field Ω] [Algebra R Ω] [IsAlgClosed Ω]
    (h : ↥C →ₐ[R] Ω) : ∃ ν : A →ₐ[R] Ω, ν.comp C.val = h := by p2m_exact_reverting @_root_.P2MW.S_Subalgebra_exists_algHom_comp_val_eq_of_isAlgClosed_of_moduleFinite.solution

end
