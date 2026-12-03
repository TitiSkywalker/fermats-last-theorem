import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.InnerProductSpace.TensorProduct
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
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
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.Nilpotent
import Mathlib.LinearAlgebra.TensorProduct.Graded.External
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PiTensorProduct
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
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
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.PEmptyInstances
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.AlgebraicGeometry.Limits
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
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Commutator.Finite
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
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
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

namespace P2MW.S_Algebra_TensorProduct_exists_eq_one_tmul_of_map_eq_one_tmul_of_mul_one_tmul_eq
set_option autoImplicit false
set_option maxHeartbeats 800000
set_option linter.unusedSectionVars false

open scoped TensorProduct

namespace RED2

variable {R : Type} [CommRing R] [IsDomain R] {K : Type} [Field K] [Algebra R K] [IsFractionRing R K]
  {H : Type} [CommRing H] [Algebra R H]

theorem exists_mul_one_tmul_eq (e : H)
    (hdiv : ∀ d : R, d ≠ 0 → ∀ y : H, ∃ z : H, d • (z * (1 - e)) = y * (1 - e))
    (γ : K ⊗[R] H) : ∃ m : H, γ * ((1 : K) ⊗ₜ[R] (1 - e)) = (1 : K) ⊗ₜ[R] (m * (1 - e)) := by
  induction γ using TensorProduct.induction_on with
  | zero => exact ⟨0, by rw [zero_mul, zero_mul, TensorProduct.tmul_zero]⟩
  | add x y hx hy =>
    obtain ⟨m₁, h₁⟩ := hx
    obtain ⟨m₂, h₂⟩ := hy
    exact ⟨m₁ + m₂, by rw [add_mul, h₁, h₂, add_mul, TensorProduct.tmul_add]⟩
  | tmul k y =>
    obtain ⟨r, d, hd, rfl⟩ := IsFractionRing.div_surjective (A := R) k
    have hd0 : (d : R) ≠ 0 := nonZeroDivisors.ne_zero hd
    have hdK : algebraMap R K d ≠ 0 := IsFractionRing.to_map_ne_zero_of_mem_nonZeroDivisors hd
    obtain ⟨z, hz⟩ := hdiv d hd0 (r • y)
    refine ⟨z, ?_⟩
    rw [Algebra.TensorProduct.tmul_mul_tmul, mul_one]
    have hk : algebraMap R K r / algebraMap R K d = r • (algebraMap R K d)⁻¹ := by
      rw [div_eq_inv_mul, Algebra.smul_def, mul_comm]
    rw [hk, TensorProduct.smul_tmul, ← smul_mul_assoc, ← hz, ← TensorProduct.smul_tmul, Algebra.smul_def,
      mul_inv_cancel₀ hdK]

theorem exists_section (e : H) (he : IsIdempotentElem e) {S : Type} [CommRing S] [Algebra R S]
    (πf : H →ₐ[R] S) (hπf : Function.Surjective πf) (hkerf : RingHom.ker πf = Ideal.span {1 - e}) :
    ∃ σ : S →ₗ[R] H, ∀ h : H, σ (πf h) = h * e := by
  let μ : H →ₗ[R] H := LinearMap.mulRight R e
  have hμ : LinearMap.ker πf.toLinearMap ≤ LinearMap.ker μ := by
    intro h hh
    rw [LinearMap.mem_ker] at hh ⊢
    change h * e = 0
    have hh' : h ∈ RingHom.ker πf := hh
    rw [hkerf, Ideal.mem_span_singleton] at hh'
    obtain ⟨x, rfl⟩ := hh'
    rw [mul_assoc, mul_comm x e, ← mul_assoc, sub_mul, one_mul, he.eq, sub_self, zero_mul]
  let μ' := (LinearMap.ker πf.toLinearMap).liftQ μ hμ
  let ε := (πf.toLinearMap.quotKerEquivOfSurjective hπf)
  refine ⟨μ'.comp ε.symm.toLinearMap, fun h => ?_⟩
  change μ' (ε.symm (πf.toLinearMap h)) = h * e
  rw [LinearMap.quotKerEquivOfSurjective_symm_apply]
  rfl

theorem baseChange_section_map (e : H) {S : Type} [CommRing S] [Algebra R S]
    (πf : H →ₐ[R] S) (σ : S →ₗ[R] H) (hσ : ∀ h : H, σ (πf h) = h * e) (γ : K ⊗[R] H) :
    σ.baseChange K (Algebra.TensorProduct.map (AlgHom.id K K) πf γ) = γ * ((1 : K) ⊗ₜ[R] e) := by
  induction γ using TensorProduct.induction_on with
  | zero => rw [map_zero, map_zero, zero_mul]
  | add x y hx hy => rw [map_add, map_add, hx, hy, add_mul]
  | tmul k h =>
    rw [Algebra.TensorProduct.map_tmul, AlgHom.id_apply, LinearMap.baseChange_tmul, hσ,
      Algebra.TensorProduct.tmul_mul_tmul, mul_one]

theorem main (e : H) (he : IsIdempotentElem e)
    (hdiv : ∀ d : R, d ≠ 0 → ∀ y : H, ∃ z : H, d • (z * (1 - e)) = y * (1 - e))
    (S : Type) [CommRing S] [Algebra R S]
    (πf : H →ₐ[R] S) (hπf : Function.Surjective πf) (hkerf : RingHom.ker πf = Ideal.span {1 - e})
    (β : K ⊗[R] H) (a : S) (hβa : Algebra.TensorProduct.map (AlgHom.id K K) πf β = (1 : K) ⊗ₜ[R] a) :
    ∃ h : H, β = (1 : K) ⊗ₜ[R] h ∧ πf h = a := by
  obtain ⟨σ, hσ⟩ := exists_section e he πf hπf hkerf
  obtain ⟨h₀, rfl⟩ := hπf a
  obtain ⟨m, hm⟩ := exists_mul_one_tmul_eq (K := K) e hdiv β

  have he_part : β * ((1 : K) ⊗ₜ[R] e) = (1 : K) ⊗ₜ[R] (h₀ * e) := by
    rw [← baseChange_section_map (K := K) e πf σ hσ β, hβa, LinearMap.baseChange_tmul, hσ]

  have hπe : πf (1 - e) = 0 := by
    rw [← RingHom.mem_ker, hkerf]
    exact Ideal.mem_span_singleton_self _
  have hπe' : πf e = 1 := by
    have := hπe
    rw [map_sub, map_one, sub_eq_zero] at this
    exact this.symm
  refine ⟨h₀ * e + m * (1 - e), ?_, ?_⟩
  · calc β = β * ((1 : K) ⊗ₜ[R] e) + β * ((1 : K) ⊗ₜ[R] (1 - e)) := by
          rw [← mul_add, ← TensorProduct.tmul_add, add_sub_cancel, ← Algebra.TensorProduct.one_def, mul_one]
      _ = (1 : K) ⊗ₜ[R] (h₀ * e + m * (1 - e)) := by rw [he_part, hm, TensorProduct.tmul_add]
  · rw [map_add, map_mul, map_mul, hπe, mul_zero, add_zero, hπe', mul_one]

end RED2

theorem solution
    (R : Type) [CommRing R] [IsDomain R] (K : Type) [Field K] [Algebra R K] [IsFractionRing R K]
    (H : Type) [CommRing H] [Algebra R H]
    (e f : H) (he : IsIdempotentElem e) (hf : IsIdempotentElem f) (hfe : f * e = e)
    (hdiv : ∀ d : R, d ≠ 0 → ∀ y : H, ∃ z : H, d • (z * (1 - e)) = y * (1 - e))
    (S : Type) [CommRing S] [Algebra R S]
    (πf : H →ₐ[R] S) (hπf : Function.Surjective πf) (hkerf : RingHom.ker πf = Ideal.span {1 - e})
    (β : K ⊗[R] H) (hβf : β * ((1 : K) ⊗ₜ[R] f) = β)
    (a : S) (hβa : Algebra.TensorProduct.map (AlgHom.id K K) πf β = (1 : K) ⊗ₜ[R] a) :
    ∃ h : H, β = (1 : K) ⊗ₜ[R] h ∧ πf h = a :=
  RED2.main e he hdiv S πf hπf hkerf β a hβa

end S_Algebra_TensorProduct_exists_eq_one_tmul_of_map_eq_one_tmul_of_mul_one_tmul_eq
end P2MW

-- merged from Theorems/Thm_Algebra_TensorProduct_exists_eq_one_tmul_of_map_eq_one_tmul_of_mul_one_tmul_eq.lean
section
set_option Elab.async false
set_option autoImplicit false

open scoped TensorProduct

theorem Algebra.TensorProduct.exists_eq_one_tmul_of_map_eq_one_tmul_of_mul_one_tmul_eq
    (R : Type) [CommRing R] [IsDomain R] (K : Type) [Field K] [Algebra R K] [IsFractionRing R K]
    (H : Type) [CommRing H] [Algebra R H]
    (e f : H) (he : IsIdempotentElem e) (hf : IsIdempotentElem f) (hfe : f * e = e)
    (hdiv : ∀ d : R, d ≠ 0 → ∀ y : H, ∃ z : H, d • (z * (1 - e)) = y * (1 - e))
    (S : Type) [CommRing S] [Algebra R S]
    (πf : H →ₐ[R] S) (hπf : Function.Surjective πf) (hkerf : RingHom.ker πf = Ideal.span {1 - e})
    (β : K ⊗[R] H) (hβf : β * ((1 : K) ⊗ₜ[R] f) = β)
    (a : S) (hβa : Algebra.TensorProduct.map (AlgHom.id K K) πf β = (1 : K) ⊗ₜ[R] a) :
    ∃ h : H, β = (1 : K) ⊗ₜ[R] h ∧ πf h = a := by p2m_exact_reverting @_root_.P2MW.S_Algebra_TensorProduct_exists_eq_one_tmul_of_map_eq_one_tmul_of_mul_one_tmul_eq.solution

end
