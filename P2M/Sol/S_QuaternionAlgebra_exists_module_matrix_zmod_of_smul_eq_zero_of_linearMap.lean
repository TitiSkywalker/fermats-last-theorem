import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.Bialgebra.Equiv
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
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Field.Dense
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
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
import Mathlib.NumberTheory.Padics.PadicNumbers
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.LinearMapCompletion
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_QuaternionAlgebra_exists_module_matrix_zmod_of_smul_eq_zero_of_linearMap

set_option autoImplicit false

universe u

open scoped Quaternion

namespace ASM21
namespace M2C

theorem exists_ringHom_of_factor {a b : ℚ} (Λ : Submodule ℤ ℍ[ℚ, a, b]) (ℓ : ℕ)
    (φ : ↥Λ →ₗ[ℤ] Matrix (Fin 2) (Fin 2) (ZMod ℓ))
    (hφ1 : ∀ h : (1 : ℍ[ℚ, a, b]) ∈ Λ, φ ⟨1, h⟩ = 1)
    (hφmul : ∀ (x y : ↥Λ) (h : (x : ℍ[ℚ, a, b]) * (y : ℍ[ℚ, a, b]) ∈ Λ), φ ⟨(x : ℍ[ℚ, a, b]) * (y : ℍ[ℚ, a, b]), h⟩ = φ x * φ y)
    (hφsurj : Function.Surjective φ)
    (h1 : (1 : ℍ[ℚ, a, b]) ∈ Λ) (hmul : ∀ x y : ↥Λ, (x : ℍ[ℚ, a, b]) * (y : ℍ[ℚ, a, b]) ∈ Λ)
    (E : Type u) [Ring E] (ρ : ↥Λ →+ E)
    (hρ1 : ρ ⟨1, h1⟩ = 1) (hρmul : ∀ x y : ↥Λ, ρ ⟨_, hmul x y⟩ = ρ x * ρ y)
    (hker : ∀ x : ↥Λ, φ x = 0 → ρ x = 0) :
    ∃ σ : Matrix (Fin 2) (Fin 2) (ZMod ℓ) →+* E, ∀ x : ↥Λ, σ (φ x) = ρ x := by
  classical

  have hfib : ∀ x y : ↥Λ, φ x = φ y → ρ x = ρ y := by
    intro x y hxy
    have h0 : φ (x - y) = 0 := by rw [map_sub, hxy, sub_self]
    have := hker _ h0
    rwa [map_sub, sub_eq_zero] at this
  let s : Matrix (Fin 2) (Fin 2) (ZMod ℓ) → ↥Λ := Function.surjInv hφsurj
  have hs : ∀ M, φ (s M) = M := Function.surjInv_eq hφsurj
  refine ⟨{ toFun := fun M => ρ (s M)
            map_one' := ?_
            map_mul' := ?_
            map_zero' := ?_
            map_add' := ?_ }, ?_⟩
  · show ρ (s 1) = 1
    rw [← hρ1]; exact hfib _ _ (by rw [hs, hφ1])
  · intro M N
    show ρ (s (M * N)) = ρ (s M) * ρ (s N)
    rw [← hρmul]; exact hfib _ _ (by rw [hs, hφmul, hs, hs])
  · show ρ (s 0) = 0
    rw [← map_zero ρ]; exact hfib _ _ (by rw [hs, map_zero])
  · intro M N
    show ρ (s (M + N)) = ρ (s M) + ρ (s N)
    rw [← map_add]; exact hfib _ _ (by rw [hs, map_add, hs, hs])
  · intro x
    show ρ (s (φ x)) = ρ x
    exact hfib _ _ (hs _)

end ASM21.M2C

theorem solution
    {a b : ℚ} (Λ : Submodule ℤ ℍ[ℚ, a, b]) (ℓ : ℕ) [Fact ℓ.Prime]
    (φ : ↥Λ →ₗ[ℤ] Matrix (Fin 2) (Fin 2) (ZMod ℓ))
    (hφ1 : ∀ h : (1 : ℍ[ℚ, a, b]) ∈ Λ, φ ⟨1, h⟩ = 1)
    (hφmul : ∀ (x y : ↥Λ) (h : (x : ℍ[ℚ, a, b]) * (y : ℍ[ℚ, a, b]) ∈ Λ), φ ⟨(x : ℍ[ℚ, a, b]) * (y : ℍ[ℚ, a, b]), h⟩ = φ x * φ y)
    (hφsurj : Function.Surjective φ)
    (hφker : ∀ x : ↥Λ, φ x = 0 ↔ ∃ y : ↥Λ, (x : ℍ[ℚ, a, b]) = (ℓ : ℚ) • (y : ℍ[ℚ, a, b]))
    (h1 : (1 : ℍ[ℚ, a, b]) ∈ Λ) (hmul : ∀ x y : ↥Λ, (x : ℍ[ℚ, a, b]) * (y : ℍ[ℚ, a, b]) ∈ Λ)
    (V : Type u) [AddCommGroup V] (hV : ∀ v : V, ℓ • v = 0)
    (act : ↥Λ → V →+ V)
    (hact1 : act ⟨1, h1⟩ = AddMonoidHom.id V)
    (hactmul : ∀ x y : ↥Λ, act ⟨_, hmul x y⟩ = (act x).comp (act y))
    (hactadd : ∀ x y : ↥Λ, act (x + y) = act x + act y) :
    ∃ inst : Module (Matrix (Fin 2) (Fin 2) (ZMod ℓ)) V,
      ∀ (m : ↥Λ) (v : V), @HSMul.hSMul (Matrix (Fin 2) (Fin 2) (ZMod ℓ)) V V (@instHSMul _ _ inst.toSMul) (φ m) v = act m v := by
  classical

  let ρ : ↥Λ →+ Module.End ℤ V :=
    { toFun := fun x => (act x).toIntLinearMap
      map_zero' := by
        have h := hactadd 0 0
        rw [add_zero] at h
        have h0 : act 0 = 0 := by
          have : act 0 + act 0 = act 0 + 0 := by rw [add_zero]; exact h.symm
          exact add_left_cancel this
        ext v; simp [h0]
      map_add' := fun x y => by ext v; simp [hactadd] }
  have hρ : ∀ (x : ↥Λ) (v : V), ρ x v = act x v := fun x v => rfl
  have hρ1 : ρ ⟨1, h1⟩ = 1 := by ext v; rw [hρ, hact1]; rfl
  have hρmul : ∀ x y : ↥Λ, ρ ⟨_, hmul x y⟩ = ρ x * ρ y := by
    intro x y; ext v; rw [hρ, hactmul]; rfl

  have hker : ∀ x : ↥Λ, φ x = 0 → ρ x = 0 := by
    intro x hx
    obtain ⟨y, hy⟩ := (hφker x).1 hx
    have hxy : x = ℓ • y := by
      apply Subtype.ext
      rw [hy, Submodule.coe_smul_of_tower, Nat.cast_smul_eq_nsmul]
    rw [hxy, map_nsmul]
    ext v
    rw [LinearMap.zero_apply]
    show (ℓ • ρ y) v = 0
    rw [LinearMap.smul_apply, hρ]
    exact hV _
  obtain ⟨σ, hσ⟩ := ASM21.M2C.exists_ringHom_of_factor Λ ℓ φ hφ1 hφmul hφsurj h1 hmul (Module.End ℤ V) ρ hρ1 hρmul hker
  refine ⟨Module.compHom V σ, fun m v => ?_⟩
  show (σ (φ m)) v = act m v
  rw [hσ, hρ]

end S_QuaternionAlgebra_exists_module_matrix_zmod_of_smul_eq_zero_of_linearMap
end P2MW

-- merged from Theorems/Thm_QuaternionAlgebra_exists_module_matrix_zmod_of_smul_eq_zero_of_linearMap.lean
section
set_option autoImplicit false

universe u

open scoped Quaternion

theorem QuaternionAlgebra.exists_module_matrix_zmod_of_smul_eq_zero_of_linearMap
    {a b : ℚ} (Λ : Submodule ℤ ℍ[ℚ, a, b]) (ℓ : ℕ) [Fact ℓ.Prime]
    (φ : ↥Λ →ₗ[ℤ] Matrix (Fin 2) (Fin 2) (ZMod ℓ))
    (hφ1 : ∀ h : (1 : ℍ[ℚ, a, b]) ∈ Λ, φ ⟨1, h⟩ = 1)
    (hφmul : ∀ (x y : ↥Λ) (h : (x : ℍ[ℚ, a, b]) * (y : ℍ[ℚ, a, b]) ∈ Λ), φ ⟨(x : ℍ[ℚ, a, b]) * (y : ℍ[ℚ, a, b]), h⟩ = φ x * φ y)
    (hφsurj : Function.Surjective φ)
    (hφker : ∀ x : ↥Λ, φ x = 0 ↔ ∃ y : ↥Λ, (x : ℍ[ℚ, a, b]) = (ℓ : ℚ) • (y : ℍ[ℚ, a, b]))
    (h1 : (1 : ℍ[ℚ, a, b]) ∈ Λ) (hmul : ∀ x y : ↥Λ, (x : ℍ[ℚ, a, b]) * (y : ℍ[ℚ, a, b]) ∈ Λ)
    (V : Type u) [AddCommGroup V] (hV : ∀ v : V, ℓ • v = 0)
    (act : ↥Λ → V →+ V)
    (hact1 : act ⟨1, h1⟩ = AddMonoidHom.id V)
    (hactmul : ∀ x y : ↥Λ, act ⟨_, hmul x y⟩ = (act x).comp (act y))
    (hactadd : ∀ x y : ↥Λ, act (x + y) = act x + act y) :
    ∃ inst : Module (Matrix (Fin 2) (Fin 2) (ZMod ℓ)) V,
      ∀ (m : ↥Λ) (v : V), @HSMul.hSMul (Matrix (Fin 2) (Fin 2) (ZMod ℓ)) V V (@instHSMul _ _ inst.toSMul) (φ m) v = act m v := by p2m_exact_reverting @_root_.P2MW.S_QuaternionAlgebra_exists_module_matrix_zmod_of_smul_eq_zero_of_linearMap.solution

end
