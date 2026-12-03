import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Limits.Shapes.ConcreteCategory
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.LinearAlgebra.RootSystem.Defs
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PiTensorProduct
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
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.Analysis.CStarAlgebra.Module.Constructions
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
import Mathlib.CategoryTheory.Limits.Shapes.Multiequalizer
import Mathlib.CategoryTheory.Limits.Types.Coproducts
import Mathlib.CategoryTheory.Limits.Types.Pullbacks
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
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.PerfectPairing.Basic
import Mathlib.LinearAlgebra.PiTensorProduct.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.LinearAlgebra.Reflection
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
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.LinearMapCompletion
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_QuaternionAlgebra_forall_isUnit_iff_forall_normForm_eq_zero

set_option autoImplicit false

open scoped Quaternion

namespace E1aChi

variable {K : Type} [Field K] (a b : K)

def nrd (x : ℍ[K, a, b]) : K := x.re ^ 2 - a * x.imI ^ 2 - b * x.imJ ^ 2 + a * b * x.imK ^ 2

theorem re_mul_star (x : ℍ[K, a, b]) : (x * star x).re = nrd a b x := by
  simp [nrd, QuaternionAlgebra.re_mul]
  ring

theorem mul_star (x : ℍ[K, a, b]) : x * star x = ((nrd a b x : K) : ℍ[K, a, b]) := by
  rw [QuaternionAlgebra.mul_star_eq_coe, re_mul_star]

theorem star_mul (x : ℍ[K, a, b]) : star x * x = ((nrd a b x : K) : ℍ[K, a, b]) := by
  rw [star_comm_self', mul_star]

theorem isUnit_of_aniso (h : ∀ x : ℍ[K, a, b], nrd a b x = 0 → x = 0) (x : ℍ[K, a, b]) (hx : x ≠ 0) : IsUnit x := by
  have hn : nrd a b x ≠ 0 := fun h0 => hx (h x h0)
  refine ⟨⟨x, (nrd a b x)⁻¹ • star x, ?_, ?_⟩, rfl⟩
  · rw [mul_smul_comm, mul_star, ← QuaternionAlgebra.coe_mul_eq_smul, ← QuaternionAlgebra.coe_mul, inv_mul_cancel₀ hn,
      QuaternionAlgebra.coe_one]
  · rw [smul_mul_assoc, star_mul, ← QuaternionAlgebra.coe_mul_eq_smul, ← QuaternionAlgebra.coe_mul, inv_mul_cancel₀ hn,
      QuaternionAlgebra.coe_one]

theorem aniso_of_isUnit (h : ∀ x : ℍ[K, a, b], x ≠ 0 → IsUnit x) (x : ℍ[K, a, b]) (hx : nrd a b x = 0) : x = 0 := by
  by_contra hne
  obtain ⟨u, rfl⟩ := h x hne
  have h1 : (u : ℍ[K, a, b]) * star (u : ℍ[K, a, b]) = 0 := by
    rw [mul_star, hx, QuaternionAlgebra.coe_zero]
  have h2 : star (u : ℍ[K, a, b]) = 0 := by
    have := congrArg (fun y => (↑u⁻¹ : ℍ[K, a, b]) * y) h1
    simpa [← mul_assoc] using this
  have h3 : (u : ℍ[K, a, b]) = 0 := by
    have := congrArg star h2
    rwa [star_star, star_zero] at this
  exact hne h3

theorem main :
    (∀ x : ℍ[K, a, b], x ≠ 0 → IsUnit x) ↔
      ∀ x₀ x₁ x₂ x₃ : K, x₀ ^ 2 - a * x₁ ^ 2 - b * x₂ ^ 2 + a * b * x₃ ^ 2 = 0 →
        x₀ = 0 ∧ x₁ = 0 ∧ x₂ = 0 ∧ x₃ = 0 := by
  constructor
  · intro h x₀ x₁ x₂ x₃ h0
    have := aniso_of_isUnit a b h ⟨x₀, x₁, x₂, x₃⟩ h0
    simp [QuaternionAlgebra.ext_iff] at this
    exact this
  · intro h
    refine isUnit_of_aniso a b fun x hx => ?_
    obtain ⟨h0, h1, h2, h3⟩ := h x.re x.imI x.imJ x.imK hx
    ext <;> simp [h0, h1, h2, h3]

end E1aChi

theorem solution
    (K : Type) [Field K] (a b : K) :
    (∀ x : ℍ[K, a, b], x ≠ 0 → IsUnit x) ↔
      ∀ x₀ x₁ x₂ x₃ : K, x₀ ^ 2 - a * x₁ ^ 2 - b * x₂ ^ 2 + a * b * x₃ ^ 2 = 0 →
        x₀ = 0 ∧ x₁ = 0 ∧ x₂ = 0 ∧ x₃ = 0 :=
  E1aChi.main a b

end S_QuaternionAlgebra_forall_isUnit_iff_forall_normForm_eq_zero
end P2MW

-- merged from Theorems/Thm_QuaternionAlgebra_forall_isUnit_iff_forall_normForm_eq_zero.lean
section
set_option autoImplicit false

open scoped TensorProduct Quaternion
open IsDedekindDomain NumberField

theorem QuaternionAlgebra.forall_isUnit_iff_forall_normForm_eq_zero
    (K : Type) [Field K] (a b : K) :
    (∀ x : ℍ[K, a, b], x ≠ 0 → IsUnit x) ↔
      ∀ x₀ x₁ x₂ x₃ : K, x₀ ^ 2 - a * x₁ ^ 2 - b * x₂ ^ 2 + a * b * x₃ ^ 2 = 0 →
        x₀ = 0 ∧ x₁ = 0 ∧ x₂ = 0 ∧ x₃ = 0 := by p2m_exact_reverting @_root_.P2MW.S_QuaternionAlgebra_forall_isUnit_iff_forall_normForm_eq_zero.solution

end
