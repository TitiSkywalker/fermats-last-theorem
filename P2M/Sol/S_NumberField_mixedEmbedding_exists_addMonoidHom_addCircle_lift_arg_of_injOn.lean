import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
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
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.NumberField.CanonicalEmbedding.Basic
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Continuous.TopRep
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
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Algebra.Order.ArchimedeanDiscrete
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Order.UpperLowerSetTopology
import Mathlib.Topology.Separation.AlexandrovDiscrete
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.ZLattice.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Limits.Shapes.Multiequalizer
import Mathlib.CategoryTheory.Limits.Types.Coproducts
import Mathlib.CategoryTheory.Limits.Types.Pullbacks
import Mathlib.CategoryTheory.Linear.LinearFunctor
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
import Mathlib.NumberTheory.NumberField.FractionalIdeal
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.NumberField.Units.Basic
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Order.LowerUpperTopology
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_NumberField_mixedEmbedding_exists_addMonoidHom_addCircle_lift_arg_of_injOn

set_option autoImplicit false

open NumberField NumberField.InfinitePlace NumberField.mixedEmbedding

open scoped Classical in
theorem solution
    (K : Type) [Field K] [NumberField K] {c : ℕ}
    (arg : mixedSpace K → (Fin (nrComplexPlaces K) → ℝ))
    (harg : ∀ y y' : mixedSpace K, IsUnit y → IsUnit y' →
      ∃ k : Fin (nrComplexPlaces K) → ℤ, arg (y * y') = arg y + arg y' + fun j => (k j : ℝ))
    (F : Subgroup Kˣ)
    (L : Kˣ → (Fin (Fintype.card (InfinitePlace K)) → ℝ) × (Fin c → ℤ))
    (hL_mul : ∀ φ ∈ F, ∀ ψ ∈ F, L (φ * ψ) = L φ + L ψ)
    (hL_inj : ∀ φ ∈ F, L φ = 0 → φ = 1)
    (Λ : AddSubgroup ((Fin (Fintype.card (InfinitePlace K)) → ℝ) × (Fin c → ℤ)))
    (hΛ : ∀ γ, γ ∈ Λ ↔ ∃ φ ∈ F, L φ = γ)
    (b : Fin c → ℝ) :
    ∃ (χ : Λ →+ (Fin (Fintype.card (InfinitePlace K) + c) → AddCircle (1 : ℝ)))
      (lift : (Fin (Fintype.card (InfinitePlace K)) → ℝ) × (Fin c → ℤ) →
        (Fin (Fintype.card (InfinitePlace K) + c) → ℝ)),
      lift 0 = 0 ∧
      (∀ (γ : (Fin (Fintype.card (InfinitePlace K)) → ℝ) × (Fin c → ℤ)) (hγ : γ ∈ Λ)
          (j : Fin (Fintype.card (InfinitePlace K) + c)), ((lift γ j : ℝ) : AddCircle (1 : ℝ)) = χ ⟨γ, hγ⟩ j) ∧
      ∀ φ ∈ F,
        (∀ w : {w : InfinitePlace K // w.IsComplex},
          ((lift (L φ) (Fin.castAdd c (Fintype.equivFin (InfinitePlace K) w.1)) : ℝ) : AddCircle (1 : ℝ)) =
            ((arg (mixedEmbedding K (φ : K)) (Fintype.equivFin {w : InfinitePlace K // w.IsComplex} w) : ℝ) :
              AddCircle (1 : ℝ))) ∧
        (∀ j : Fin c,
          ((lift (L φ) (Fin.natAdd (Fintype.card (InfinitePlace K)) j) : ℝ) : AddCircle (1 : ℝ)) =
            ((b j * ((L φ).2 j : ℝ) : ℝ) : AddCircle (1 : ℝ))) := by
  classical

  have hL1 : L 1 = 0 := by
    have := hL_mul 1 F.one_mem 1 F.one_mem
    rw [one_mul] at this

    have h2 : L 1 + L 1 = L 1 + 0 := by rw [add_zero]; exact this.symm
    exact add_left_cancel h2
  have hLinj : ∀ φ ∈ F, ∀ ψ ∈ F, L φ = L ψ → φ = ψ := by
    intro φ hφ ψ hψ h
    have hinv : L ψ⁻¹ = - L ψ := by
      have := hL_mul ψ hψ ψ⁻¹ (F.inv_mem hψ)
      rw [mul_inv_cancel, hL1] at this
      exact (neg_eq_of_add_eq_zero_right this.symm).symm
    have h0 : L (φ * ψ⁻¹) = 0 := by rw [hL_mul φ hφ ψ⁻¹ (F.inv_mem hψ), hinv, h, add_neg_cancel]
    have := hL_inj (φ * ψ⁻¹) (F.mul_mem hφ (F.inv_mem hψ)) h0
    exact mul_inv_eq_one.mp this

  obtain ⟨k₁, hk₁⟩ := harg 1 1 isUnit_one isUnit_one
  have harg1 : ∀ i, arg 1 i = -(k₁ i : ℝ) := by
    intro i
    have := congrFun hk₁ i
    simp only [mul_one, Pi.add_apply] at this
    linarith
  have hιu : ∀ φ : Kˣ, IsUnit (mixedEmbedding K (φ : K)) := fun φ => (Units.isUnit φ).map (mixedEmbedding K)

  let argC : Kˣ → InfinitePlace K → ℝ := fun φ w =>
    if h : w.IsComplex then arg (mixedEmbedding K (φ : K)) (Fintype.equivFin {w : InfinitePlace K // w.IsComplex} ⟨w, h⟩) else 0
  let v : Kˣ → (Fin (Fintype.card (InfinitePlace K) + c) → ℝ) := fun φ =>
    Fin.addCases (fun i => argC φ ((Fintype.equivFin (InfinitePlace K)).symm i)) (fun j => b j * ((L φ).2 j : ℝ))
  have v_left : ∀ φ (i : Fin (Fintype.card (InfinitePlace K))), v φ (Fin.castAdd c i) = argC φ ((Fintype.equivFin (InfinitePlace K)).symm i) := by
    intro φ i; simp [v]
  have v_right : ∀ φ (j : Fin c), v φ (Fin.natAdd (Fintype.card (InfinitePlace K)) j) = b j * ((L φ).2 j : ℝ) := by
    intro φ j; simp [v]

  have hv1 : ∀ j, ∃ m : ℤ, v 1 j = (m : ℝ) := by
    intro j
    induction j using Fin.addCases with
    | left i =>
      rw [v_left]
      simp only [argC]
      split_ifs with h
      · exact ⟨-k₁ _, by rw [Units.val_one, map_one, harg1]; push_cast; ring⟩
      · exact ⟨0, by simp⟩
    | right j =>
      rw [v_right, hL1]
      exact ⟨0, by simp⟩
  have hvmul : ∀ φ ∈ F, ∀ ψ ∈ F, ∀ j, ∃ m : ℤ, v (φ * ψ) j = v φ j + v ψ j + (m : ℝ) := by
    intro φ hφ ψ hψ j
    obtain ⟨k, hk⟩ := harg _ _ (hιu φ) (hιu ψ)
    induction j using Fin.addCases with
    | left i =>
      rw [v_left, v_left, v_left]
      simp only [argC]
      split_ifs with h
      · refine ⟨k (Fintype.equivFin {w : InfinitePlace K // w.IsComplex} ⟨_, h⟩), ?_⟩
        have := congrFun hk (Fintype.equivFin {w : InfinitePlace K // w.IsComplex} ⟨_, h⟩)
        simp only [Pi.add_apply] at this
        rw [Units.val_mul, map_mul, this]
      · exact ⟨0, by simp⟩
    | right j =>
      rw [v_right, v_right, v_right, hL_mul φ hφ ψ hψ]
      exact ⟨0, by push_cast; simp only [Prod.snd_add, Pi.add_apply, Int.cast_add]; ring⟩

  let lift : (Fin (Fintype.card (InfinitePlace K)) → ℝ) × (Fin c → ℤ) → (Fin (Fintype.card (InfinitePlace K) + c) → ℝ) := fun γ =>
    if h : ∃ φ ∈ F, L φ = γ then v (Classical.choose h) - v 1 else 0
  have lift_of : ∀ φ ∈ F, lift (L φ) = v φ - v 1 := by
    intro φ hφ
    have h : ∃ ψ ∈ F, L ψ = L φ := ⟨φ, hφ, rfl⟩
    simp only [lift, dif_pos h]
    have hc := Classical.choose_spec h
    rw [hLinj _ hc.1 φ hφ hc.2]
  have lift0 : lift 0 = 0 := by
    rw [← hL1, lift_of 1 F.one_mem, sub_self]
  have hcoe_int : ∀ (x : ℝ) (m : ℤ), (((x + (m : ℝ)) : ℝ) : AddCircle (1 : ℝ)) = ((x : ℝ) : AddCircle (1 : ℝ)) := by
    intro x m
    have hm0 : (((m : ℝ)) : AddCircle (1 : ℝ)) = 0 := (AddCircle.coe_eq_zero_iff (1 : ℝ)).mpr ⟨m, by simp⟩
    rw [AddCircle.coe_add, hm0, add_zero]
  refine ⟨{ toFun := fun γ j => ((lift γ.1 j : ℝ) : AddCircle (1 : ℝ)),
            map_zero' := ?_, map_add' := ?_ }, lift, lift0, ?_, ?_⟩
  · funext j
    show ((lift (0 : Λ).1 j : ℝ) : AddCircle (1 : ℝ)) = 0
    have : (0 : Λ).1 = 0 := rfl
    rw [this, lift0, Pi.zero_apply]
    exact (AddCircle.coe_eq_zero_iff (1 : ℝ)).mpr ⟨0, by simp⟩
  · intro γ γ'
    funext j
    show ((lift (γ + γ').1 j : ℝ) : AddCircle (1 : ℝ)) =
      ((lift γ.1 j : ℝ) : AddCircle (1 : ℝ)) + ((lift γ'.1 j : ℝ) : AddCircle (1 : ℝ))
    obtain ⟨φ, hφ, hφγ⟩ := (hΛ _).mp γ.2
    obtain ⟨ψ, hψ, hψγ⟩ := (hΛ _).mp γ'.2
    have hsum : (γ + γ').1 = L (φ * ψ) := by
      rw [hL_mul φ hφ ψ hψ, hφγ, hψγ]; rfl
    rw [hsum, lift_of _ (F.mul_mem hφ hψ)]
    rw [show γ.1 = L φ from hφγ.symm, show γ'.1 = L ψ from hψγ.symm, lift_of φ hφ, lift_of ψ hψ]
    obtain ⟨m, hm⟩ := hvmul φ hφ ψ hψ j
    obtain ⟨m1, hm1⟩ := hv1 j
    simp only [Pi.sub_apply, hm, hm1]
    rw [show (v φ j + v ψ j + (m : ℝ) - (m1 : ℝ) : ℝ) = ((v φ j - (m1 : ℝ)) + (v ψ j - (m1 : ℝ))) + ((m + m1 : ℤ) : ℝ) by
      push_cast; ring, hcoe_int, AddCircle.coe_add]
  · intro γ hγ j; rfl
  · intro φ hφ
    constructor
    · intro w
      show ((lift (L φ) (Fin.castAdd c (Fintype.equivFin (InfinitePlace K) w.1)) : ℝ) : AddCircle (1 : ℝ)) = _
      rw [lift_of φ hφ, Pi.sub_apply, v_left, v_left]
      simp only [argC, Equiv.symm_apply_apply, dif_pos w.2]
      rw [Units.val_one, map_one, harg1, sub_neg_eq_add, hcoe_int]
    · intro j
      show ((lift (L φ) (Fin.natAdd (Fintype.card (InfinitePlace K)) j) : ℝ) : AddCircle (1 : ℝ)) = _
      rw [lift_of φ hφ, Pi.sub_apply, v_right, v_right, hL1]
      simp

end S_NumberField_mixedEmbedding_exists_addMonoidHom_addCircle_lift_arg_of_injOn
end P2MW

-- merged from Theorems/Thm_NumberField_mixedEmbedding_exists_addMonoidHom_addCircle_lift_arg_of_injOn.lean
section
set_option autoImplicit false

open NumberField NumberField.InfinitePlace NumberField.mixedEmbedding
open scoped Classical in

theorem NumberField.mixedEmbedding.exists_addMonoidHom_addCircle_lift_arg_of_injOn
    (K : Type) [Field K] [NumberField K] {c : ℕ}
    (arg : mixedSpace K → (Fin (nrComplexPlaces K) → ℝ))
    (harg : ∀ y y' : mixedSpace K, IsUnit y → IsUnit y' →
      ∃ k : Fin (nrComplexPlaces K) → ℤ, arg (y * y') = arg y + arg y' + fun j => (k j : ℝ))
    (F : Subgroup Kˣ)
    (L : Kˣ → (Fin (Fintype.card (InfinitePlace K)) → ℝ) × (Fin c → ℤ))
    (hL_mul : ∀ φ ∈ F, ∀ ψ ∈ F, L (φ * ψ) = L φ + L ψ)
    (hL_inj : ∀ φ ∈ F, L φ = 0 → φ = 1)
    (Λ : AddSubgroup ((Fin (Fintype.card (InfinitePlace K)) → ℝ) × (Fin c → ℤ)))
    (hΛ : ∀ γ, γ ∈ Λ ↔ ∃ φ ∈ F, L φ = γ)
    (b : Fin c → ℝ) :
    ∃ (χ : Λ →+ (Fin (Fintype.card (InfinitePlace K) + c) → AddCircle (1 : ℝ)))
      (lift : (Fin (Fintype.card (InfinitePlace K)) → ℝ) × (Fin c → ℤ) →
        (Fin (Fintype.card (InfinitePlace K) + c) → ℝ)),
      lift 0 = 0 ∧
      (∀ (γ : (Fin (Fintype.card (InfinitePlace K)) → ℝ) × (Fin c → ℤ)) (hγ : γ ∈ Λ)
          (j : Fin (Fintype.card (InfinitePlace K) + c)), ((lift γ j : ℝ) : AddCircle (1 : ℝ)) = χ ⟨γ, hγ⟩ j) ∧
      ∀ φ ∈ F,
        (∀ w : {w : InfinitePlace K // w.IsComplex},
          ((lift (L φ) (Fin.castAdd c (Fintype.equivFin (InfinitePlace K) w.1)) : ℝ) : AddCircle (1 : ℝ)) =
            ((arg (mixedEmbedding K (φ : K)) (Fintype.equivFin {w : InfinitePlace K // w.IsComplex} w) : ℝ) :
              AddCircle (1 : ℝ))) ∧
        (∀ j : Fin c,
          ((lift (L φ) (Fin.natAdd (Fintype.card (InfinitePlace K)) j) : ℝ) : AddCircle (1 : ℝ)) =
            ((b j * ((L φ).2 j : ℝ) : ℝ) : AddCircle (1 : ℝ))) := by p2m_exact_reverting @_root_.P2MW.S_NumberField_mixedEmbedding_exists_addMonoidHom_addCircle_lift_arg_of_injOn.solution

end
