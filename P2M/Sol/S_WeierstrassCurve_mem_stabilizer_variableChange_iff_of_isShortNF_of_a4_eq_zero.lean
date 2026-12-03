import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.IsFormallyReal
import Mathlib.AlgebraicGeometry.EllipticCurve.NormalForms
import Mathlib.AlgebraicGeometry.Properties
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
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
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
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.AlgebraicGeometry.EllipticCurve.VariableChange
import Mathlib.AlgebraicGeometry.Limits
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
import Mathlib.RingTheory.Bialgebra.Equiv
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
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_WeierstrassCurve_mem_stabilizer_variableChange_iff_of_isShortNF_of_a4_eq_zero

set_option autoImplicit false

namespace WeierstrassCurve
p2m_export "WeierstrassCurve" "a₃_of_isShortNF variableChange_c₆ VariableChange.ext a₃ a₁ a₁_of_isShortNF IsShortNF variableChange_a₃ a₂_of_isShortNF a₄ a₂ a₆ c₆_of_isShortNF variableChange_a₆ c₆ variableChange_a₂ variableChange_a₁ variableChange_a₄ VariableChange"
p2m_open "WeierstrassCurve"

open MulAction

namespace VariableChange
p2m_export "WeierstrassCurve.VariableChange" "u t s r"
p2m_open "WeierstrassCurve.VariableChange"

variable {R : Type*} [CommRing R]

def ofUnit (u : Rˣ) : VariableChange R := ⟨u, 0, 0, 0⟩

@[scoped simp] lemma ofUnit_u (u : Rˣ) : (ofUnit u).u = u := rfl
@[scoped simp] lemma ofUnit_r (u : Rˣ) : (ofUnit u).r = 0 := rfl
@[scoped simp] lemma ofUnit_s (u : Rˣ) : (ofUnit u).s = 0 := rfl
@[scoped simp] lemma ofUnit_t (u : Rˣ) : (ofUnit u).t = 0 := rfl

end VariableChange
p2m_reactivate "P2MW.S_WeierstrassCurve_mem_stabilizer_variableChange_iff_of_isShortNF_of_a4_eq_zero.WeierstrassCurve.VariableChange"

section ShortNF

variable {F : Type*} [Field F]

lemma ofUnit_smul_of_isShortNF_of_a₄_eq_zero (E : WeierstrassCurve F) [E.IsShortNF]
    (ha₄ : E.a₄ = 0) {u : Fˣ} (hu : (u : F) ^ 6 = 1) :
    VariableChange.ofUnit u • E = E := by
  have h6 : ((u⁻¹ : Fˣ) : F) ^ 6 = 1 := by
    rw [Units.val_inv_eq_inv_val, inv_pow, hu, inv_one]
  refine WeierstrassCurve.ext ?_ ?_ ?_ ?_ ?_ <;>
    simp only [variableChange_a₁, variableChange_a₂, variableChange_a₃, variableChange_a₄,
      variableChange_a₆, VariableChange.ofUnit_u, VariableChange.ofUnit_r,
      VariableChange.ofUnit_s, VariableChange.ofUnit_t, E.a₁_of_isShortNF,
      E.a₂_of_isShortNF, E.a₃_of_isShortNF, ha₄]
  · ring
  · ring
  · ring
  · ring
  · linear_combination E.a₆ * h6

theorem mem_stabilizer_isShortNF_a₄_eq_zero_iff (h2 : (2 : F) ≠ 0) (h3 : (3 : F) ≠ 0)
    (E : WeierstrassCurve F) [E.IsShortNF] (ha₄ : E.a₄ = 0) (ha₆ : E.a₆ ≠ 0)
    (C : VariableChange F) :
    C ∈ stabilizer (VariableChange F) E ↔
      C.r = 0 ∧ C.s = 0 ∧ C.t = 0 ∧ (C.u : F) ^ 6 = 1 := by
  constructor
  · intro hC
    rw [mem_stabilizer_iff] at hC
    have huinv : ((C.u⁻¹ : Fˣ) : F) ≠ 0 := C.u⁻¹.ne_zero
    have hs : C.s = 0 := by
      have h := congrArg WeierstrassCurve.a₁ hC
      rw [variableChange_a₁, E.a₁_of_isShortNF, zero_add, mul_eq_zero, mul_eq_zero] at h
      exact (h.resolve_left huinv).resolve_left h2
    have hr : C.r = 0 := by
      have h := congrArg WeierstrassCurve.a₂ hC
      rw [variableChange_a₂, E.a₁_of_isShortNF, E.a₂_of_isShortNF, hs] at h
      have h' : ((C.u⁻¹ : Fˣ) : F) ^ 2 * (3 * C.r) = 0 := by linear_combination h
      rw [mul_eq_zero, mul_eq_zero] at h'
      exact (h'.resolve_left (pow_ne_zero 2 huinv)).resolve_left h3
    have ht : C.t = 0 := by
      have h := congrArg WeierstrassCurve.a₃ hC
      rw [variableChange_a₃, E.a₁_of_isShortNF, E.a₃_of_isShortNF, hr, zero_mul, add_zero,
        zero_add, mul_eq_zero, mul_eq_zero] at h
      exact (h.resolve_left (pow_ne_zero 3 huinv)).resolve_left h2
    have hu6 : (C.u : F) ^ 6 = 1 := by
      have h := congrArg WeierstrassCurve.c₆ hC
      rw [variableChange_c₆, Units.val_inv_eq_inv_val, E.c₆_of_isShortNF] at h
      have h864 : (-864 : F) ≠ 0 := fun habs =>
        mul_ne_zero (pow_ne_zero 5 h2) (pow_ne_zero 3 h3) (by linear_combination -habs)
      have h6 : ((C.u : F)⁻¹) ^ 6 = 1 :=
        mul_right_cancel₀ (mul_ne_zero h864 ha₆) (h.trans (one_mul _).symm)
      rw [inv_pow, inv_eq_one] at h6; exact h6
    exact ⟨hr, hs, ht, hu6⟩
  · rintro ⟨hr, hs, ht, hu6⟩
    have hC : C = VariableChange.ofUnit C.u := VariableChange.ext rfl hr hs ht
    rw [mem_stabilizer_iff, hC]
    exact ofUnit_smul_of_isShortNF_of_a₄_eq_zero E ha₄ hu6

end ShortNF
p2m_reactivate "P2MW.S_WeierstrassCurve_mem_stabilizer_variableChange_iff_of_isShortNF_of_a4_eq_zero.WeierstrassCurve.VariableChange"

end WeierstrassCurve
p2m_reactivate "P2MW.S_WeierstrassCurve_mem_stabilizer_variableChange_iff_of_isShortNF_of_a4_eq_zero.WeierstrassCurve.VariableChange P2MW.S_WeierstrassCurve_mem_stabilizer_variableChange_iff_of_isShortNF_of_a4_eq_zero.WeierstrassCurve"

theorem solution
    {F : Type*} [Field F] (h2 : (2 : F) ≠ 0) (h3 : (3 : F) ≠ 0)
    (E : WeierstrassCurve F) [E.IsShortNF] (ha₄ : E.a₄ = 0) (ha₆ : E.a₆ ≠ 0)
    (C : WeierstrassCurve.VariableChange F) :
    C ∈ MulAction.stabilizer (WeierstrassCurve.VariableChange F) E ↔
      C.r = 0 ∧ C.s = 0 ∧ C.t = 0 ∧ (C.u : F) ^ 6 = 1 :=
  WeierstrassCurve.mem_stabilizer_isShortNF_a₄_eq_zero_iff h2 h3 E ha₄ ha₆ C

end S_WeierstrassCurve_mem_stabilizer_variableChange_iff_of_isShortNF_of_a4_eq_zero
end P2MW

-- merged from Theorems/Thm_WeierstrassCurve_mem_stabilizer_variableChange_iff_of_isShortNF_of_a4_eq_zero.lean
section
theorem WeierstrassCurve.mem_stabilizer_variableChange_iff_of_isShortNF_of_a4_eq_zero
    {F : Type*} [Field F] (h2 : (2 : F) ≠ 0) (h3 : (3 : F) ≠ 0)
    (E : WeierstrassCurve F) [E.IsShortNF] (ha₄ : E.a₄ = 0) (ha₆ : E.a₆ ≠ 0)
    (C : WeierstrassCurve.VariableChange F) :
    C ∈ MulAction.stabilizer (WeierstrassCurve.VariableChange F) E ↔
      C.r = 0 ∧ C.s = 0 ∧ C.t = 0 ∧ (C.u : F) ^ 6 = 1 := by p2m_exact_reverting @_root_.P2MW.S_WeierstrassCurve_mem_stabilizer_variableChange_iff_of_isShortNF_of_a4_eq_zero.solution

end
