import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Action.Concrete
import Mathlib.CategoryTheory.MarkovCategory.Positive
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
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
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
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.PEmptyInstances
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
import Mathlib.CategoryTheory.CopyDiscardCategory.Deterministic
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.MarkovCategory.Basic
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
import Mathlib.NumberTheory.Padics.PadicNumbers
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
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
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_MvPolynomial_forall_apply_eq_apply_smul_of_forall_X_of_eq_act

set_option autoImplicit false

open MvPolynomial

theorem solution
    {σ : Type*} {E : Type*} {M : Type*} {R : Type*}
    [AddCommGroup M] [Module (MvPolynomial σ ℤ) M] [AddCommGroup R]
    (K : E → Prop) (mul : E → E → E) (act : MvPolynomial σ ℤ → E → E)
    (hKact : ∀ (t : MvPolynomial σ ℤ) (x : E), K x → K (act t x))
    (hact_mul : ∀ (s t : MvPolynomial σ ℤ) (x : E), K x → act (s * t) x = act t (act s x))
    (hact_add : ∀ (s t : MvPolynomial σ ℤ) (x : E), K x → act (s + t) x = mul (act s x) (act t x))
    (hact_one : ∀ x : E, K x → act 1 x = x)
    (τ : {x : E // K x} → (M →+ R))
    (hτ : ∀ x y z : {x : E // K x}, z.1 = mul x.1 y.1 → τ z = τ x + τ y)
    (hX : ∀ (n : σ) (x y : {x : E // K x}), y.1 = act (X n) x.1 → ∀ g : M, τ y g = τ x ((X n : MvPolynomial σ ℤ) • g)) :
    ∀ (t : MvPolynomial σ ℤ) (x y : {x : E // K x}), y.1 = act t x.1 → ∀ g : M, τ y g = τ x (t • g) := by
  intro t
  induction t using MvPolynomial.induction_on with
  | C a =>
    induction a using Int.induction_on with
    | zero =>
      intro x y hy g

      have hyy : y.1 = mul y.1 y.1 := by
        conv_lhs => rw [hy, C_0, ← add_zero (0 : MvPolynomial σ ℤ), hact_add _ _ _ x.2, ← C_0, ← hy]
      have h := hτ y y y hyy
      have h0 : τ y = 0 := by
        have : τ y + τ y = τ y + 0 := by rw [add_zero]; exact h.symm
        exact add_left_cancel this
      rw [h0, C_0, zero_smul, map_zero, AddMonoidHom.zero_apply]
    | succ i ih =>
      intro x y hy g
      let u : {x : E // K x} := ⟨act (C (i : ℤ)) x.1, hKact _ _ x.2⟩
      have hyu : y.1 = mul u.1 x.1 := by
        rw [hy, C_add, C_1, hact_add _ _ _ x.2, hact_one _ x.2]
      rw [hτ u x y hyu, AddMonoidHom.add_apply, ih x u rfl g, C_add, C_1, add_smul, one_smul, map_add]
    | pred i ih =>
      intro x y hy g

      let u : {x : E // K x} := ⟨act (C (-(i : ℤ))) x.1, hKact _ _ x.2⟩
      have huy : u.1 = mul y.1 x.1 := by
        change act (C (-(i : ℤ))) x.1 = _
        rw [show (C (-(i : ℤ)) : MvPolynomial σ ℤ) = C (-(i : ℤ) - 1) + 1 by rw [← C_1, ← C_add]; ring_nf,
          hact_add _ _ _ x.2, hact_one _ x.2, ← hy]
      have h := hτ y x u huy
      have hih := ih x u rfl g
      rw [h, AddMonoidHom.add_apply] at hih

      have : τ y g = τ x (C (-(i : ℤ)) • g) - τ x g := eq_sub_of_add_eq hih
      rw [this, C_sub, C_1, sub_smul, one_smul, map_sub]
  | add p q ihp ihq =>
    intro x y hy g
    let u : {x : E // K x} := ⟨act p x.1, hKact _ _ x.2⟩
    let v : {x : E // K x} := ⟨act q x.1, hKact _ _ x.2⟩
    have hyuv : y.1 = mul u.1 v.1 := by rw [hy, hact_add _ _ _ x.2]
    rw [hτ u v y hyuv, AddMonoidHom.add_apply, ihp x u rfl g, ihq x v rfl g, add_smul, map_add]
  | mul_X p n ih =>
    intro x y hy g
    let u : {x : E // K x} := ⟨act p x.1, hKact _ _ x.2⟩
    have hyu : y.1 = act (X n) u.1 := by rw [hy, hact_mul _ _ _ x.2]
    rw [hX n u y hyu g, ih x u rfl ((X n : MvPolynomial σ ℤ) • g), mul_smul]

end S_MvPolynomial_forall_apply_eq_apply_smul_of_forall_X_of_eq_act
end P2MW

-- merged from Theorems/Thm_MvPolynomial_forall_apply_eq_apply_smul_of_forall_X_of_eq_act.lean
section
set_option autoImplicit false

open MvPolynomial

theorem MvPolynomial.forall_apply_eq_apply_smul_of_forall_X_of_eq_act
    {σ : Type*} {E : Type*} {M : Type*} {R : Type*}
    [AddCommGroup M] [Module (MvPolynomial σ ℤ) M] [AddCommGroup R]
    (K : E → Prop) (mul : E → E → E) (act : MvPolynomial σ ℤ → E → E)
    (hKact : ∀ (t : MvPolynomial σ ℤ) (x : E), K x → K (act t x))
    (hact_mul : ∀ (s t : MvPolynomial σ ℤ) (x : E), K x → act (s * t) x = act t (act s x))
    (hact_add : ∀ (s t : MvPolynomial σ ℤ) (x : E), K x → act (s + t) x = mul (act s x) (act t x))
    (hact_one : ∀ x : E, K x → act 1 x = x)
    (τ : {x : E // K x} → (M →+ R))
    (hτ : ∀ x y z : {x : E // K x}, z.1 = mul x.1 y.1 → τ z = τ x + τ y)
    (hX : ∀ (n : σ) (x y : {x : E // K x}), y.1 = act (X n) x.1 → ∀ g : M, τ y g = τ x ((X n : MvPolynomial σ ℤ) • g)) :
    ∀ (t : MvPolynomial σ ℤ) (x y : {x : E // K x}), y.1 = act t x.1 → ∀ g : M, τ y g = τ x (t • g) := by p2m_exact_reverting @_root_.P2MW.S_MvPolynomial_forall_apply_eq_apply_smul_of_forall_X_of_eq_act.solution

end
