import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.CharP.MixedCharZero
import Mathlib.Algebra.Field.Action.ConjAct
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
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
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.Nilpotent
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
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
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.GroupWithZero.Action.ConjAct
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.PEmptyInstances
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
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
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Commutator.Finite
import Mathlib.Lean.Elab.Tactic.Basic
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
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_QuaternionAlgebra_star_image_smul_eq_mulRight_image_star_image_smul_iff

set_option autoImplicit false
open scoped Quaternion Pointwise

noncomputable section

namespace QuatA6

variable {a b : ℚ}

theorem mem_smul_iff' (d : (ℍ[ℚ, a, b])ˣ) (I : Submodule ℤ ℍ[ℚ, a, b]) (z : ℍ[ℚ, a, b]) :
    z ∈ ((d • I : Submodule ℤ ℍ[ℚ, a, b]) : Set ℍ[ℚ, a, b]) ↔ ∃ w ∈ I, (d : ℍ[ℚ, a, b]) * w = z :=
  Submodule.mem_smul_pointwise_iff_exists z d I

theorem image_eq_image_mul_of_smul {K K' : Set ℍ[ℚ, a, b]} {I J : Submodule ℤ ℍ[ℚ, a, b]}
    (d d' δ : (ℍ[ℚ, a, b])ˣ) (hJ : J = δ • I)
    (hK : K = star '' ((d • I : Submodule ℤ ℍ[ℚ, a, b]) : Set ℍ[ℚ, a, b]))
    (hK' : K' = star '' ((d' • J : Submodule ℤ ℍ[ℚ, a, b]) : Set ℍ[ℚ, a, b])) :
    K' = (· * star ((d' * δ * d⁻¹ : (ℍ[ℚ, a, b])ˣ) : ℍ[ℚ, a, b])) '' K := by
  subst hK hK' hJ
  have key : ∀ w : ℍ[ℚ, a, b], star ((d : ℍ[ℚ, a, b]) * w) * star ((d' * δ * d⁻¹ : (ℍ[ℚ, a, b])ˣ) : ℍ[ℚ, a, b]) =
      star ((d' : ℍ[ℚ, a, b]) * ((δ : ℍ[ℚ, a, b]) * w)) := by
    intro w
    rw [← star_mul, Units.val_mul, Units.val_mul, mul_assoc, mul_assoc, Units.inv_mul_cancel_left]
  ext z
  simp only [Set.mem_image]
  constructor
  · rintro ⟨w', hw', rfl⟩
    obtain ⟨t, ht, rfl⟩ := (mem_smul_iff' d' _ w').mp hw'
    obtain ⟨w, hw, rfl⟩ := (mem_smul_iff' δ _ t).mp ht
    exact ⟨star ((d : ℍ[ℚ, a, b]) * w), ⟨_, (mem_smul_iff' d I _).mpr ⟨w, hw, rfl⟩, rfl⟩, key w⟩
  · rintro ⟨_, ⟨v, hv, rfl⟩, rfl⟩
    obtain ⟨w, hw, rfl⟩ := (mem_smul_iff' d I v).mp hv
    exact ⟨_, (mem_smul_iff' d' _ _).mpr ⟨_, (mem_smul_iff' δ I _).mpr ⟨w, hw, rfl⟩, rfl⟩, (key w).symm⟩

theorem exists_smul_of_image_eq_image_mul {K K' : Set ℍ[ℚ, a, b]} {I J : Submodule ℤ ℍ[ℚ, a, b]}
    (d d' c : (ℍ[ℚ, a, b])ˣ)
    (hK : K = star '' ((d • I : Submodule ℤ ℍ[ℚ, a, b]) : Set ℍ[ℚ, a, b]))
    (hK' : K' = star '' ((d' • J : Submodule ℤ ℍ[ℚ, a, b]) : Set ℍ[ℚ, a, b]))
    (h : K' = (· * (c : ℍ[ℚ, a, b])) '' K) : J = (d'⁻¹ * star c * d) • I := by
  subst hK hK'
  have key : ∀ w : ℍ[ℚ, a, b], star ((d : ℍ[ℚ, a, b]) * w) * (c : ℍ[ℚ, a, b]) =
      star ((star c : (ℍ[ℚ, a, b])ˣ) * (d : ℍ[ℚ, a, b]) * w) := by
    intro w
    simp only [star_mul, Units.coe_star, star_star, mul_assoc]
  have h1 : ∀ t ∈ J, ∃ w ∈ I, (d' : ℍ[ℚ, a, b]) * t = (star c : (ℍ[ℚ, a, b])ˣ) * (d : ℍ[ℚ, a, b]) * w := by
    intro t ht
    have : star ((d' : ℍ[ℚ, a, b]) * t) ∈ star '' ((d' • J : Submodule ℤ ℍ[ℚ, a, b]) : Set ℍ[ℚ, a, b]) :=
      ⟨_, (mem_smul_iff' d' J _).mpr ⟨t, ht, rfl⟩, rfl⟩
    rw [h] at this
    obtain ⟨_, ⟨v, hv, rfl⟩, hz⟩ := this
    obtain ⟨w, hw, rfl⟩ := (mem_smul_iff' d I v).mp hv
    have hz' : star ((d : ℍ[ℚ, a, b]) * w) * (c : ℍ[ℚ, a, b]) = star ((d' : ℍ[ℚ, a, b]) * t) := hz
    rw [key] at hz'
    exact ⟨w, hw, (star_injective hz').symm⟩
  have h2 : ∀ w ∈ I, ∃ t ∈ J, (d' : ℍ[ℚ, a, b]) * t = (star c : (ℍ[ℚ, a, b])ˣ) * (d : ℍ[ℚ, a, b]) * w := by
    intro w hw
    have : star ((d : ℍ[ℚ, a, b]) * w) * (c : ℍ[ℚ, a, b]) ∈
        (· * (c : ℍ[ℚ, a, b])) '' (star '' ((d • I : Submodule ℤ ℍ[ℚ, a, b]) : Set ℍ[ℚ, a, b])) :=
      ⟨_, ⟨_, (mem_smul_iff' d I _).mpr ⟨w, hw, rfl⟩, rfl⟩, rfl⟩
    rw [← h] at this
    obtain ⟨_, hv, hz⟩ := this
    obtain ⟨t, ht, rfl⟩ := (mem_smul_iff' d' J _).mp hv
    rw [key] at hz
    exact ⟨t, ht, star_injective hz⟩
  apply le_antisymm
  · intro z hz
    obtain ⟨w, hw, hzw⟩ := h1 z hz
    have hz' : z = ((d'⁻¹ * star c * d : (ℍ[ℚ, a, b])ˣ) : ℍ[ℚ, a, b]) * w := by
      rw [Units.val_mul, Units.val_mul, mul_assoc, mul_assoc, ← mul_assoc ((star c : (ℍ[ℚ, a, b])ˣ) : ℍ[ℚ, a, b]),
        ← hzw, Units.inv_mul_cancel_left]
    rw [hz']
    exact Submodule.smul_mem_pointwise_smul w _ I hw
  · intro z hz
    obtain ⟨w, hw, rfl⟩ := (Submodule.mem_smul_pointwise_iff_exists z _ I).mp hz
    obtain ⟨t, ht, htw⟩ := h2 w hw
    have hz' : ((d'⁻¹ * star c * d : (ℍ[ℚ, a, b])ˣ) : ℍ[ℚ, a, b]) * w = t := by
      rw [Units.val_mul, Units.val_mul, mul_assoc, mul_assoc, ← mul_assoc ((star c : (ℍ[ℚ, a, b])ˣ) : ℍ[ℚ, a, b]),
        ← htw, Units.inv_mul_cancel_left]
    show ((d'⁻¹ * star c * d : (ℍ[ℚ, a, b])ˣ) : ℍ[ℚ, a, b]) * w ∈ J
    rw [hz']
    exact ht

end QuatA6

theorem solution
    {a b : ℚ} (I J : Submodule ℤ ℍ[ℚ, a, b]) (d d' c : (ℍ[ℚ, a, b])ˣ) :
    star '' ((d' • J : Submodule ℤ ℍ[ℚ, a, b]) : Set ℍ[ℚ, a, b]) =
        (· * (c : ℍ[ℚ, a, b])) '' (star '' ((d • I : Submodule ℤ ℍ[ℚ, a, b]) : Set ℍ[ℚ, a, b])) ↔
      J = (d'⁻¹ * star c * d) • I := by
  constructor
  · intro h
    exact QuatA6.exists_smul_of_image_eq_image_mul d d' c rfl rfl h
  · intro hJ
    have := QuatA6.image_eq_image_mul_of_smul (K := star '' ((d • I : Submodule ℤ ℍ[ℚ, a, b]) : Set ℍ[ℚ, a, b]))
      (K' := star '' ((d' • J : Submodule ℤ ℍ[ℚ, a, b]) : Set ℍ[ℚ, a, b])) d d' (d'⁻¹ * star c * d) hJ rfl rfl
    have e : d' * (d'⁻¹ * star c * d) * d⁻¹ = star c := by group
    rw [e, Units.coe_star, star_star] at this
    exact this

end

end S_QuaternionAlgebra_star_image_smul_eq_mulRight_image_star_image_smul_iff
end P2MW

-- merged from Theorems/Thm_QuaternionAlgebra_star_image_smul_eq_mulRight_image_star_image_smul_iff.lean
section
set_option autoImplicit false
open scoped Quaternion Pointwise

theorem QuaternionAlgebra.star_image_smul_eq_mulRight_image_star_image_smul_iff
    {a b : ℚ} (I J : Submodule ℤ ℍ[ℚ, a, b]) (d d' c : (ℍ[ℚ, a, b])ˣ) :
    star '' ((d' • J : Submodule ℤ ℍ[ℚ, a, b]) : Set ℍ[ℚ, a, b]) =
        (· * (c : ℍ[ℚ, a, b])) '' (star '' ((d • I : Submodule ℤ ℍ[ℚ, a, b]) : Set ℍ[ℚ, a, b])) ↔
      J = (d'⁻¹ * star c * d) • I := by p2m_exact_reverting @_root_.P2MW.S_QuaternionAlgebra_star_image_smul_eq_mulRight_image_star_image_smul_iff.solution

end
