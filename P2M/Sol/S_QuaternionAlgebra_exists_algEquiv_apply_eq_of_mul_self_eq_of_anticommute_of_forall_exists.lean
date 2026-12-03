import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.QuaternionBasis
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Analysis.CStarAlgebra.Classes
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.SpecialFunctions.Bernstein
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
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Nat.Choose.Multinomial
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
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
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Quaternion
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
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
import Mathlib.Data.List.ToFinsupp
import Mathlib.Data.Nat.Factorial.DoubleFactorial
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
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
import Mathlib.RingTheory.Polynomial.Bernstein
import Mathlib.RingTheory.Radical.Basic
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
import P2M.Util

namespace P2MW.S_QuaternionAlgebra_exists_algEquiv_apply_eq_of_mul_self_eq_of_anticommute_of_forall_exists

set_option autoImplicit false

open scoped Quaternion

namespace BasisEquiv

open QuaternionAlgebra

theorem main {a b : ℚ} (t s : ℚ) (x w : ℍ[ℚ, a, b])
    (hx : x * x = algebraMap ℚ ℍ[ℚ, a, b] t) (hw : w * w = algebraMap ℚ ℍ[ℚ, a, b] s) (hxw : x * w = -(w * x))
    (hspan : ∀ u : ℍ[ℚ, a, b], ∃ α β γ δ : ℚ, u = α • 1 + β • x + γ • w + δ • (x * w)) :
    ∃ e : ℍ[ℚ, t, s] ≃ₐ[ℚ] ℍ[ℚ, a, b], e ⟨0, 1, 0, 0⟩ = x ∧ e ⟨0, 0, 1, 0⟩ = w := by
  let q : QuaternionAlgebra.Basis ℍ[ℚ, a, b] t 0 s :=
    { i := x, j := w, k := x * w
      i_mul_i := by rw [hx, Algebra.algebraMap_eq_smul_one, zero_smul, add_zero]
      j_mul_j := by rw [hw, Algebra.algebraMap_eq_smul_one]
      i_mul_j := rfl
      j_mul_i := by rw [zero_smul, zero_sub, hxw, neg_neg] }
  let f : ℍ[ℚ, t, s] →ₐ[ℚ] ℍ[ℚ, a, b] := q.liftHom
  have hf_apply : ∀ z : ℍ[ℚ, t, s], f z = algebraMap ℚ ℍ[ℚ, a, b] z.re + z.imI • x + z.imJ • w + z.imK • (x * w) :=
    fun z => rfl
  have hsurj : Function.Surjective f := by
    intro u
    obtain ⟨α, β, γ, δ, rfl⟩ := hspan u
    refine ⟨⟨α, β, γ, δ⟩, ?_⟩
    rw [hf_apply, Algebra.algebraMap_eq_smul_one]
  have hinj : Function.Injective f := by
    have h := (LinearMap.injective_iff_surjective_of_finrank_eq_finrank
      (f := f.toLinearMap) (by rw [QuaternionAlgebra.finrank_eq_four, QuaternionAlgebra.finrank_eq_four])).2
      (fun u => hsurj u)
    exact fun a₁ a₂ h12 => h h12
  refine ⟨AlgEquiv.ofBijective f ⟨hinj, hsurj⟩, ?_, ?_⟩
  · change f ⟨0, 1, 0, 0⟩ = x
    rw [hf_apply]; simp
  · change f ⟨0, 0, 1, 0⟩ = w
    rw [hf_apply]; simp

end BasisEquiv

theorem solution
    {a b : ℚ} (t s : ℚ) (ht : t ≠ 0) (hs : s ≠ 0) (x w : ℍ[ℚ, a, b])
    (hx : x * x = algebraMap ℚ ℍ[ℚ, a, b] t) (hw : w * w = algebraMap ℚ ℍ[ℚ, a, b] s) (hxw : x * w = -(w * x))
    (hspan : ∀ u : ℍ[ℚ, a, b], ∃ α β γ δ : ℚ, u = α • 1 + β • x + γ • w + δ • (x * w)) :
    ∃ e : ℍ[ℚ, t, s] ≃ₐ[ℚ] ℍ[ℚ, a, b], e ⟨0, 1, 0, 0⟩ = x ∧ e ⟨0, 0, 1, 0⟩ = w :=
  BasisEquiv.main t s x w hx hw hxw hspan

end S_QuaternionAlgebra_exists_algEquiv_apply_eq_of_mul_self_eq_of_anticommute_of_forall_exists
end P2MW

-- merged from Theorems/Thm_QuaternionAlgebra_exists_algEquiv_apply_eq_of_mul_self_eq_of_anticommute_of_forall_exists.lean
section
set_option autoImplicit false

open scoped Quaternion

theorem QuaternionAlgebra.exists_algEquiv_apply_eq_of_mul_self_eq_of_anticommute_of_forall_exists
    {a b : ℚ} (t s : ℚ) (ht : t ≠ 0) (hs : s ≠ 0) (x w : ℍ[ℚ, a, b])
    (hx : x * x = algebraMap ℚ ℍ[ℚ, a, b] t) (hw : w * w = algebraMap ℚ ℍ[ℚ, a, b] s) (hxw : x * w = -(w * x))
    (hspan : ∀ u : ℍ[ℚ, a, b], ∃ α β γ δ : ℚ, u = α • 1 + β • x + γ • w + δ • (x * w)) :
    ∃ e : ℍ[ℚ, t, s] ≃ₐ[ℚ] ℍ[ℚ, a, b], e ⟨0, 1, 0, 0⟩ = x ∧ e ⟨0, 0, 1, 0⟩ = w := by p2m_exact_reverting @_root_.P2MW.S_QuaternionAlgebra_exists_algEquiv_apply_eq_of_mul_self_eq_of_anticommute_of_forall_exists.solution

end
