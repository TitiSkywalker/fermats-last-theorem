import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.IsFormallyReal
import Mathlib.AlgebraicGeometry.Properties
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
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Nat.Choose.Multinomial
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.Nilpotent
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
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
import Lean.Meta.Inductive
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Ring.SumsOfSquares
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.Category.Bipointed
import Mathlib.CategoryTheory.FintypeCat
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
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Polynomial.Bernstein
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.Valuation.Discrete.IsDiscreteValuationRing
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.NonUnitalStarAlgebra
import Mathlib.Topology.Algebra.StarSubalgebra
import Mathlib.Topology.ContinuousMap.Polynomial
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Definitions.Def_AlgebraicCurve_DivisorClassGroup
import P2M.Util
namespace P2MW.S_AlgebraicCurve_Divisor_inv_smul_D_eq_inv_smul_D_of_isPrincipal_sub

set_option autoImplicit false

noncomputable section

open KaehlerDifferential

namespace AlgebraicCurve
p2m_export "AlgebraicCurve" "Place Divisor Divisor.IsPrincipal Pic"
p2m_open "AlgebraicCurve"

namespace DlogRecipeWD

variable {K F : Type*} [Field K] [Field F] [Algebra K F]

theorem D_pow_char (p : ℕ) [CharP K p] (h : F) : D K F (h ^ p) = 0 := by
  haveI : CharP F p := (algebraMap K F).charP_iff_charP p |>.mp inferInstance
  rw [Derivation.leibniz_pow, smul_comm, ← Nat.cast_smul_eq_nsmul F, CharP.cast_eq_zero, zero_smul,
    smul_zero]

theorem dlog_mul {a b : F} (ha : a ≠ 0) (hb : b ≠ 0) :
    (a * b)⁻¹ • D K F (a * b) = a⁻¹ • D K F a + b⁻¹ • D K F b := by
  rw [Derivation.leibniz, smul_add, smul_smul, smul_smul, mul_inv, add_comm]
  congr 1
  · rw [show a⁻¹ * b⁻¹ * b = a⁻¹ from inv_mul_cancel_right₀ hb _]
  · rw [show a⁻¹ * b⁻¹ * a = b⁻¹ by rw [mul_comm a⁻¹, inv_mul_cancel_right₀ ha]]

theorem dlog_algebraMap (c : K) : (algebraMap K F c)⁻¹ • D K F (algebraMap K F c) = 0 := by
  rw [Derivation.map_algebraMap, smul_zero]

theorem dlog_eq_of_isPrincipal_sub (p : ℕ) [CharP K p]
    (hconst : ∀ u : F, u ≠ 0 → (∀ v : Place K F, v.ord u = 0) → u ∈ (algebraMap K F).range)
    {D₁ D₂ : Divisor K F} (h : Divisor.IsPrincipal (D₁ - D₂))
    {f₁ f₂ : F} (hf₁ : f₁ ≠ 0) (hf₂ : f₂ ≠ 0)
    (h₁ : ∀ v : Place K F, (p : ℤ) * D₁ v = v.ord f₁)
    (h₂ : ∀ v : Place K F, (p : ℤ) * D₂ v = v.ord f₂) :
    f₁⁻¹ • D K F f₁ = f₂⁻¹ • D K F f₂ := by
  obtain ⟨h, hh, hDh⟩ := h
  have hhp : h ^ p ≠ 0 := pow_ne_zero _ hh

  set u : F := f₁ * (f₂ * h ^ p)⁻¹ with hu_def
  have hu0 : u ≠ 0 := mul_ne_zero hf₁ (inv_ne_zero (mul_ne_zero hf₂ hhp))
  have hu : ∀ v : Place K F, v.ord u = 0 := fun v => by
    rw [hu_def, v.ord_mul hf₁ (inv_ne_zero (mul_ne_zero hf₂ hhp)), v.ord_inv,
      v.ord_mul hf₂ hhp, ← h₁ v, ← h₂ v]
    have hp : v.ord (h ^ p) = (p : ℤ) * v.ord h := by
      rw [← zpow_natCast, v.ord_zpow]
    rw [hp, ← hDh v, Finsupp.sub_apply]
    ring

  obtain ⟨c, hc⟩ := hconst u hu0 hu
  have hf₁' : f₁ = algebraMap K F c * (f₂ * h ^ p) := by
    rw [hc, hu_def, inv_mul_cancel_right₀ (mul_ne_zero hf₂ hhp)]
  have hc0 : algebraMap K F c ≠ 0 := by rw [hc]; exact hu0
  rw [hf₁', dlog_mul hc0 (mul_ne_zero hf₂ hhp), dlog_algebraMap, zero_add, dlog_mul hf₂ hhp,
    D_pow_char p, smul_zero, add_zero]

end DlogRecipeWD

end AlgebraicCurve

end

theorem solution
    (K F : Type*) [Field K] [Field F] [Algebra K F] (p : ℕ) [CharP K p]
    (hconst : ∀ u : F, u ≠ 0 → (∀ v : AlgebraicCurve.Place K F, v.ord u = 0) →
      u ∈ (algebraMap K F).range)
    (D₁ D₂ : AlgebraicCurve.Divisor K F) (h : AlgebraicCurve.Divisor.IsPrincipal (D₁ - D₂))
    (f₁ f₂ : F) (hf₁ : f₁ ≠ 0) (hf₂ : f₂ ≠ 0)
    (h₁ : ∀ v : AlgebraicCurve.Place K F, (p : ℤ) * D₁ v = v.ord f₁)
    (h₂ : ∀ v : AlgebraicCurve.Place K F, (p : ℤ) * D₂ v = v.ord f₂) :
    f₁⁻¹ • KaehlerDifferential.D K F f₁ = f₂⁻¹ • KaehlerDifferential.D K F f₂ :=
  AlgebraicCurve.DlogRecipeWD.dlog_eq_of_isPrincipal_sub p hconst h hf₁ hf₂ h₁ h₂
