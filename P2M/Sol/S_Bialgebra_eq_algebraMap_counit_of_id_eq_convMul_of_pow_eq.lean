import Mathlib.Algebra.Category.CoalgCat.ComonEquivalence
import Mathlib.Algebra.Lie.Derivation.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Scheme
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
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
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Coalgebra.CoassocSimps
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Coalgebra.GroupLike
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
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
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CoalgCat.Basic
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.NonUnitalNonAssocAlgebra
import Mathlib.Algebra.Lie.OfAssociative
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.WithConv
import Mathlib.AlgebraicGeometry.Spec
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
import Mathlib.CategoryTheory.Monoidal.Types.Basic
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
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
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.TensorProduct
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Flat.Domain
import Mathlib.RingTheory.Nilpotent.Exp
import Mathlib.RingTheory.Radical.Basic
import Mathlib.Topology.Algebra.LinearMapCompletion
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Bialgebra_eq_algebraMap_counit_of_id_eq_convMul_of_pow_eq

set_option autoImplicit false

open scoped TensorProduct

universe u v

namespace Ws50S5

open Coalgebra WithConv

variable {R : Type*} [CommSemiring R] {D : Type*} [Semiring D] [Bialgebra R D]

def cpow (V : D →ₗc[R] D) : ℕ → (D →ₗc[R] D)
  | 0 => CoalgHom.id R D
  | k + 1 => V.comp (cpow V k)

@[scoped simp] theorem cpow_zero (V : D →ₗc[R] D) : cpow V 0 = CoalgHom.id R D := rfl
theorem cpow_succ (V : D →ₗc[R] D) (k : ℕ) : cpow V (k + 1) = V.comp (cpow V k) := rfl

theorem toLinearMap_cpow (V : D →ₗc[R] D) (k : ℕ) :
    (cpow V k).toLinearMap = V.toLinearMap ^ k := by
  induction k with
  | zero => rfl
  | succ k ih =>
      rw [cpow_succ, show (V.comp (cpow V k)).toLinearMap = V.toLinearMap ∘ₗ (cpow V k).toLinearMap from rfl,
        ih, pow_succ', Module.End.mul_eq_comp]

theorem surjective_of_id_eq_convMul_of_cpow_eq_unit
    (F Y : D →ₐ[R] D) (X : D →ₗ[R] D) (V : D →ₗc[R] D)
    (hFY : F.toLinearMap ∘ₗ Y.toLinearMap = Y.toLinearMap ∘ₗ F.toLinearMap)
    (n : ℕ) (hV : (cpow V n).toLinearMap = Algebra.linearMap R D ∘ₗ counit)
    (hid : (LinearMap.id : D →ₗ[R] D) =
      (toConv (F.toLinearMap ∘ₗ X) * toConv (Y.toLinearMap ∘ₗ V.toLinearMap)).ofConv) :
    Function.Surjective F := by

  have claim : ∀ j : ℕ, j ≤ n → ∃ W : D →ₗ[R] D, (cpow V (n - j)).toLinearMap = F.toLinearMap ∘ₗ W := by
    intro j
    induction j with
    | zero =>
        intro _
        refine ⟨Algebra.linearMap R D ∘ₗ counit, ?_⟩
        rw [Nat.sub_zero, hV]
        ext x
        simp [AlgHom.commutes]
    | succ j ih =>
        intro hj
        obtain ⟨W', hW'⟩ := ih (Nat.le_of_succ_le hj)
        have hk : n - j = (n - (j + 1)) + 1 := by omega
        rw [hk, cpow_succ, show (V.comp (cpow V (n - (j + 1)))).toLinearMap =
          V.toLinearMap ∘ₗ (cpow V (n - (j + 1))).toLinearMap from rfl] at hW'

        set k := n - (j + 1) with hkdef
        have e1 : (F.toLinearMap ∘ₗ X) ∘ₗ (cpow V k).toLinearMap = F.toLinearMap ∘ₗ (X ∘ₗ (cpow V k).toLinearMap) :=
          LinearMap.comp_assoc _ _ _
        have e2 : (Y.toLinearMap ∘ₗ V.toLinearMap) ∘ₗ (cpow V k).toLinearMap =
            F.toLinearMap ∘ₗ (Y.toLinearMap ∘ₗ W') := by
          rw [LinearMap.comp_assoc, hW', ← LinearMap.comp_assoc, ← hFY, LinearMap.comp_assoc]
        have key : (cpow V k).toLinearMap =
            F.toLinearMap ∘ₗ (toConv (X ∘ₗ (cpow V k).toLinearMap) * toConv (Y.toLinearMap ∘ₗ W')).ofConv := by
          calc (cpow V k).toLinearMap
              = LinearMap.id ∘ₗ (cpow V k).toLinearMap := (LinearMap.id_comp _).symm
            _ = (toConv (F.toLinearMap ∘ₗ X) * toConv (Y.toLinearMap ∘ₗ V.toLinearMap)).ofConv ∘ₗ
                  (cpow V k).toLinearMap := by rw [← hid]
            _ = (toConv ((F.toLinearMap ∘ₗ X) ∘ₗ (cpow V k).toLinearMap) *
                  toConv ((Y.toLinearMap ∘ₗ V.toLinearMap) ∘ₗ (cpow V k).toLinearMap)).ofConv :=
                LinearMap.convMul_comp_coalgHom_distrib _ _ _
            _ = (toConv (F.toLinearMap ∘ₗ (X ∘ₗ (cpow V k).toLinearMap)) *
                  toConv (F.toLinearMap ∘ₗ (Y.toLinearMap ∘ₗ W'))).ofConv := by rw [e1, e2]
            _ = F.toLinearMap ∘ₗ (toConv (X ∘ₗ (cpow V k).toLinearMap) * toConv (Y.toLinearMap ∘ₗ W')).ofConv :=
                (LinearMap.algHom_comp_convMul_distrib F _ _).symm
        exact ⟨_, key⟩
  obtain ⟨W, hW⟩ := claim n le_rfl
  rw [Nat.sub_self, cpow_zero] at hW
  change LinearMap.id = F.toLinearMap ∘ₗ W at hW
  intro y
  exact ⟨W y, (LinearMap.congr_fun hW y).symm⟩

end Ws50S5
p2m_reactivate "P2MW.S_Bialgebra_eq_algebraMap_counit_of_id_eq_convMul_of_pow_eq.Ws50S5"

theorem solution
    {k : Type u} [CommRing k] {X : Type v} [CommRing X] [Bialgebra k X]
    (F : X →ₐ[k] X) (V : X →ₗc[k] X) (a b : X →ₐc[k] X) (m : ℕ)
    (hFa : F.comp (a : X →ₐ[k] X) = (a : X →ₐ[k] X).comp F)
    (hFb : F.comp (b : X →ₐ[k] X) = (b : X →ₐ[k] X).comp F)
    (hFm : ∀ x, (F.toLinearMap ^ m) x = algebraMap k X (Coalgebra.counit (R := k) x))
    (hVm : ∀ x, ((V : X →ₗ[k] X) ^ m) x = algebraMap k X (Coalgebra.counit (R := k) x))
    (hid : (LinearMap.id : X →ₗ[k] X) =
      (WithConv.toConv (F.toLinearMap ∘ₗ (a : X →ₗ[k] X)) *
        WithConv.toConv ((b : X →ₗ[k] X) ∘ₗ (V : X →ₗ[k] X))).ofConv) :
    ∀ x : X, x = algebraMap k X (Coalgebra.counit (R := k) x) := by

  have hFY : F.toLinearMap ∘ₗ (b : X →ₐ[k] X).toLinearMap = (b : X →ₐ[k] X).toLinearMap ∘ₗ F.toLinearMap := by
    have h := congrArg AlgHom.toLinearMap hFb
    rwa [AlgHom.comp_toLinearMap, AlgHom.comp_toLinearMap] at h
  have hV : (Ws50S5.cpow V m).toLinearMap = Algebra.linearMap k X ∘ₗ Coalgebra.counit := by
    rw [Ws50S5.toLinearMap_cpow]
    ext x
    simpa using hVm x
  have hsurj : Function.Surjective F :=
    Ws50S5.surjective_of_id_eq_convMul_of_cpow_eq_unit F (b : X →ₐ[k] X) (a : X →ₗ[k] X) V hFY m hV hid

  intro x
  obtain ⟨y, hy⟩ := (hsurj.iterate m) x
  have hx : x = algebraMap k X (Coalgebra.counit (R := k) y) := by
    rw [← hy, ← hFm y, Module.End.pow_apply]
    rfl
  have hc : Coalgebra.counit (R := k) x = Coalgebra.counit (R := k) y := by
    rw [hx, Bialgebra.counit_algebraMap]
  rw [hc]
  exact hx

end S_Bialgebra_eq_algebraMap_counit_of_id_eq_convMul_of_pow_eq
end P2MW

-- merged from Theorems/Thm_Bialgebra_eq_algebraMap_counit_of_id_eq_convMul_of_pow_eq.lean
section
set_option autoImplicit false

open scoped TensorProduct

universe u v

theorem Bialgebra.eq_algebraMap_counit_of_id_eq_convMul_of_pow_eq
    {k : Type u} [CommRing k] {X : Type v} [CommRing X] [Bialgebra k X]
    (F : X →ₐ[k] X) (V : X →ₗc[k] X) (a b : X →ₐc[k] X) (m : ℕ)
    (hFa : F.comp (a : X →ₐ[k] X) = (a : X →ₐ[k] X).comp F)
    (hFb : F.comp (b : X →ₐ[k] X) = (b : X →ₐ[k] X).comp F)
    (hFm : ∀ x, (F.toLinearMap ^ m) x = algebraMap k X (Coalgebra.counit (R := k) x))
    (hVm : ∀ x, ((V : X →ₗ[k] X) ^ m) x = algebraMap k X (Coalgebra.counit (R := k) x))
    (hid : (LinearMap.id : X →ₗ[k] X) =
      (WithConv.toConv (F.toLinearMap ∘ₗ (a : X →ₗ[k] X)) *
        WithConv.toConv ((b : X →ₗ[k] X) ∘ₗ (V : X →ₗ[k] X))).ofConv) :
    ∀ x : X, x = algebraMap k X (Coalgebra.counit (R := k) x) := by p2m_exact_reverting @_root_.P2MW.S_Bialgebra_eq_algebraMap_counit_of_id_eq_convMul_of_pow_eq.solution

end
