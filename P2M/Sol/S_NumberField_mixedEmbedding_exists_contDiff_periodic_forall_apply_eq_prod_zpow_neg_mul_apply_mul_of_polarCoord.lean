import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Scheme
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp.Completion
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Countable
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Computability.Primrec.Basic
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.LinearAlgebra.RootSystem.Defs
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LocalField.Basic
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.ModularForms.LevelOne.DimensionFormula
import Mathlib.NumberTheory.NumberField.CanonicalEmbedding.Basic
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PiTensorProduct
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.WittVector.IsPoly
import Mathlib.Tactic.ENatToNat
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
import Mathlib.Topology.Algebra.Nonarchimedean.TotallyDisconnected
import Mathlib.Topology.Category.Compactum
import Mathlib.Topology.Connected.Separation
import Mathlib.Topology.ExtremallyDisconnected
import Mathlib.Topology.MetricSpace.Ultra.TotallySeparated
import Mathlib.Topology.Order.Priestley
import Mathlib.Topology.Order.UpperLowerSetTopology
import Mathlib.Topology.Separation.AlexandrovDiscrete
import Mathlib.Topology.Separation.Lemmas
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.ZLattice.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.Spec
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Field.Dense
import Mathlib.Analysis.Normed.Group.HomCompletion
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Monad.Types
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Preadditive.SingleObj
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Combinatorics.SimpleGraph.Walk.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Matrix.DMatrix
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.PerfectPairing.Basic
import Mathlib.LinearAlgebra.PiTensorProduct.Basic
import Mathlib.LinearAlgebra.Reflection
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.ModularForms.CuspFormSubmodule
import Mathlib.NumberTheory.ModularForms.Discriminant
import Mathlib.NumberTheory.NumberField.FractionalIdeal
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.NumberField.Units.Basic
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.Valuation.DiscreteValuativeRel
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.Module.Compact
import Mathlib.Topology.Algebra.Valued.LocallyCompact
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Order.LowerUpperTopology
import Mathlib.Topology.Separation.CompletelyRegular
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_NumberField_mixedEmbedding_exists_contDiff_periodic_forall_apply_eq_prod_zpow_neg_mul_apply_mul_of_polarCoord

set_option autoImplicit false

open NumberField NumberField.InfinitePlace NumberField.mixedEmbedding

open scoped Classical in

theorem solution
    (K : Type) [Field K] [NumberField K]
    (P₀ P₁ : (Fin (Fintype.card (InfinitePlace K)) → ℝ) × (Fin (nrComplexPlaces K) → ℝ) → mixedSpace K)
    (hP₀ : ContDiff ℝ (⊤ : ℕ∞) P₀)
    (hP₀_per : ∀ (x : Fin (Fintype.card (InfinitePlace K)) → ℝ) (θ : Fin (nrComplexPlaces K) → ℝ)
      (k : Fin (nrComplexPlaces K) → ℤ), P₀ (x, θ + fun j => (k j : ℝ)) = P₀ (x, θ))
    (hP_mul : ∀ (x x' : Fin (Fintype.card (InfinitePlace K)) → ℝ) (θ θ' : Fin (nrComplexPlaces K) → ℝ),
      P₀ (x + x', θ + θ') = P₀ (x, θ) * P₁ (x', θ'))
    (hP₀_bdd : ∀ C : Set (mixedSpace K), IsCompact C → (∀ y ∈ C, IsUnit y) →
      ∃ R : ℝ, ∀ (x : Fin (Fintype.card (InfinitePlace K)) → ℝ) (θ : Fin (nrComplexPlaces K) → ℝ),
        P₀ (x, θ) ∈ C → ∀ i, |x i| ≤ R)
    (Wa : mixedSpace K → ℂ) (hWa : ContDiff ℝ (⊤ : ℕ∞) Wa)
    (C₀ : Set (mixedSpace K)) (hC₀ : IsCompact C₀) (hC₀u : ∀ y ∈ C₀, IsUnit y)
    (hWa0 : ∀ y, Wa y ≠ 0 → y ∈ C₀)
    {c d : ℕ} (cs : Fin (nrComplexPlaces K) → Fin d) (ts : Fin c → Fin d)
    (t : Fin c → ℂ) (ht : ∀ j, t j ≠ 0)
    (ℓ : (Fin (Fintype.card (InfinitePlace K)) → ℝ) →ₗ[ℝ] ℝ)
    (x₀ : Fin (Fintype.card (InfinitePlace K)) → ℝ) (θ₀ : Fin (nrComplexPlaces K) → ℝ) (n₀ : Fin c → ℤ) :
    ∃ G : (Fin (Fintype.card (InfinitePlace K)) → ℝ) × (Fin d → ℝ) → ℂ, ContDiff ℝ (⊤ : ℕ∞) G ∧
      (∃ Rb : ℝ, 0 ≤ Rb ∧
        ∀ p : (Fin (Fintype.card (InfinitePlace K)) → ℝ) × (Fin d → ℝ), (∃ i, Rb < |p.1 i|) → G p = 0) ∧
      (∀ (p : (Fin (Fintype.card (InfinitePlace K)) → ℝ) × (Fin d → ℝ)) (J : Fin d),
        G (p.1, p.2 + Pi.single J 1) = G p) ∧
      ∀ (x : Fin (Fintype.card (InfinitePlace K)) → ℝ) (θ : Fin (nrComplexPlaces K) → ℝ) (k : Fin c → ℤ)
        (Θ : Fin d → ℝ),
        (∀ j, ((Θ (cs j) : ℝ) : AddCircle (1 : ℝ)) = ((θ j : ℝ) : AddCircle (1 : ℝ))) →
        (∀ j, ((Θ (ts j) : ℝ) : AddCircle (1 : ℝ)) =
          ((-(k j : ℝ) * (t j).arg / (2 * Real.pi) : ℝ) : AddCircle (1 : ℝ))) →
        Real.exp (ℓ x) = ∏ j, ‖t j‖ ^ (-(k j)) →
        G (x₀ + x, Θ) = (∏ j, t j ^ (-(n₀ j + k j))) * Wa (P₀ (x₀, θ₀) * P₁ (x, θ)) := by
  obtain ⟨R, hR⟩ := hP₀_bdd C₀ hC₀ hC₀u
  let A : ℂ := ∏ j, t j ^ (-(n₀ j))
  let θof : (Fin d → ℝ) → (Fin (nrComplexPlaces K) → ℝ) := fun Θ j => θ₀ j + Θ (cs j)
  let G : (Fin (Fintype.card (InfinitePlace K)) → ℝ) × (Fin d → ℝ) → ℂ := fun p =>
    A * Complex.exp ((ℓ (p.1 - x₀) : ℝ) : ℂ) *
      Complex.exp (∑ j, (p.2 (ts j) : ℂ) * (2 * Real.pi * Complex.I)) * Wa (P₀ (p.1, θof p.2))
  have hθof_smooth : ContDiff ℝ (⊤ : ℕ∞)
      fun p : (Fin (Fintype.card (InfinitePlace K)) → ℝ) × (Fin d → ℝ) => θof p.2 := by
    refine contDiff_pi.2 fun j => ?_
    exact contDiff_const.add ((contDiff_apply ℝ ℝ (cs j)).comp contDiff_snd)
  have hG_smooth : ContDiff ℝ (⊤ : ℕ∞) G := by
    refine ((contDiff_const.mul ?_).mul ?_).mul ?_
    · refine Complex.contDiff_exp.comp ?_
      refine (Complex.ofRealCLM.contDiff).comp ?_
      exact (ℓ.toContinuousLinearMap.contDiff).comp (contDiff_fst.sub contDiff_const)
    · refine Complex.contDiff_exp.comp ?_
      refine ContDiff.sum fun j _ => ?_
      refine ContDiff.mul ?_ contDiff_const
      exact (Complex.ofRealCLM.contDiff).comp ((contDiff_apply ℝ ℝ (ts j)).comp contDiff_snd)
    · exact hWa.comp (hP₀.comp (contDiff_fst.prodMk hθof_smooth))
  refine ⟨G, hG_smooth, ⟨max R 0, le_max_right _ _, ?_⟩, ?_, ?_⟩
  ·
    rintro p ⟨i, hi⟩
    suffices hW : Wa (P₀ (p.1, θof p.2)) = 0 by
      simp only [G, hW, mul_zero]
    by_contra hW
    have hmem := hWa0 _ hW
    have := hR p.1 (θof p.2) hmem i
    exact absurd (lt_of_le_of_lt (le_max_left R 0) hi) (not_lt.2 this)
  ·
    intro p J
    have h1 : θof (p.2 + Pi.single J 1) = θof p.2 + fun j => ((if cs j = J then (1 : ℤ) else 0 : ℤ) : ℝ) := by
      funext j
      simp only [θof, Pi.add_apply, Pi.single_apply]
      split_ifs <;> push_cast <;> ring
    have h2 : Complex.exp (∑ j, ((p.2 + Pi.single J (1 : ℝ) : Fin d → ℝ) (ts j) : ℂ) * (2 * Real.pi * Complex.I)) =
        Complex.exp (∑ j, (p.2 (ts j) : ℂ) * (2 * Real.pi * Complex.I)) := by
      rw [Complex.exp_sum, Complex.exp_sum]
      refine Finset.prod_congr rfl fun j _ => ?_
      simp only [Pi.add_apply, Pi.single_apply, Complex.ofReal_add, add_mul, Complex.exp_add]
      split_ifs
      · simp [Complex.exp_two_pi_mul_I]
      · simp
    show A * _ * _ * _ = A * _ * _ * _
    rw [h2, h1, hP₀_per]
  ·
    intro x θ k Θ hcs hts hℓ

    have ha : Complex.exp ((ℓ (x₀ + x - x₀) : ℝ) : ℂ) = ∏ j, ((‖t j‖ : ℝ) : ℂ) ^ (-(k j)) := by
      rw [add_sub_cancel_left, ← Complex.ofReal_exp, hℓ]
      push_cast
      rfl

    have hb : Complex.exp (∑ j, (Θ (ts j) : ℂ) * (2 * Real.pi * Complex.I)) =
        ∏ j, Complex.exp ((t j).arg * Complex.I) ^ (-(k j)) := by
      rw [Complex.exp_sum]
      refine Finset.prod_congr rfl fun j _ => ?_
      obtain ⟨m, hm⟩ : ∃ m : ℤ, Θ (ts j) = -(k j : ℝ) * (t j).arg / (2 * Real.pi) + m := by
        have h := hts j
        rw [eq_comm, ← sub_eq_zero, ← AddCircle.coe_sub, AddCircle.coe_eq_zero_iff] at h
        obtain ⟨m, hm⟩ := h
        refine ⟨-m, ?_⟩
        simp only [zsmul_eq_mul, mul_one] at hm
        push_cast
        linarith
      have hπ : (Real.pi : ℂ) ≠ 0 := by exact_mod_cast Real.pi_ne_zero
      have harg : ((-(k j : ℝ) * (t j).arg / (2 * Real.pi) + (m : ℝ) : ℝ) : ℂ) * (2 * Real.pi * Complex.I) =
          ((-(k j) : ℤ) : ℂ) * (((t j).arg : ℂ) * Complex.I) + (m : ℂ) * (2 * Real.pi * Complex.I) := by
        push_cast
        field_simp
      rw [hm, harg, Complex.exp_add, Complex.exp_int_mul, Complex.exp_int_mul_two_pi_mul_I, mul_one]

    have hc : P₀ (x₀ + x, θof Θ) = P₀ (x₀, θ₀) * P₁ (x, θ) := by
      have : ∃ m : Fin (nrComplexPlaces K) → ℤ, θof Θ = θ₀ + θ + fun j => (m j : ℝ) := by
        have hm : ∀ j, ∃ m : ℤ, Θ (cs j) = θ j + m := by
          intro j
          have h := hcs j
          rw [← sub_eq_zero, ← AddCircle.coe_sub, AddCircle.coe_eq_zero_iff] at h
          obtain ⟨m, hm⟩ := h
          refine ⟨m, ?_⟩
          simp only [zsmul_eq_mul, mul_one] at hm
          linarith
        choose m hm using hm
        refine ⟨m, funext fun j => ?_⟩
        simp only [θof, Pi.add_apply, hm j]
        ring
      obtain ⟨m, hm⟩ := this
      rw [hm, hP₀_per, hP_mul]

    show A * Complex.exp ((ℓ (x₀ + x - x₀) : ℝ) : ℂ) *
        Complex.exp (∑ j, (Θ (ts j) : ℂ) * (2 * Real.pi * Complex.I)) * Wa (P₀ (x₀ + x, θof Θ)) = _
    rw [ha, hb, hc, mul_assoc A, ← Finset.prod_mul_distrib]
    have hd : ∀ j, ((‖t j‖ : ℝ) : ℂ) ^ (-(k j)) * Complex.exp ((t j).arg * Complex.I) ^ (-(k j)) =
        t j ^ (-(k j)) := by
      intro j
      rw [← mul_zpow, Complex.norm_mul_exp_arg_mul_I]
    simp_rw [hd]
    rw [show A * ∏ j, t j ^ (-(k j)) = ∏ j, t j ^ (-(n₀ j + k j)) from ?_]
    rw [← Finset.prod_mul_distrib]
    refine Finset.prod_congr rfl fun j _ => ?_
    rw [neg_add, zpow_add₀ (ht j)]

end S_NumberField_mixedEmbedding_exists_contDiff_periodic_forall_apply_eq_prod_zpow_neg_mul_apply_mul_of_polarCoord
end P2MW

-- merged from Theorems/Thm_NumberField_mixedEmbedding_exists_contDiff_periodic_forall_apply_eq_prod_zpow_neg_mul_apply_mul_of_polarCoord.lean
section
set_option autoImplicit false

open NumberField NumberField.InfinitePlace NumberField.mixedEmbedding

open scoped Classical in

theorem NumberField.mixedEmbedding.exists_contDiff_periodic_forall_apply_eq_prod_zpow_neg_mul_apply_mul_of_polarCoord
    (K : Type) [Field K] [NumberField K]
    (P₀ P₁ : (Fin (Fintype.card (InfinitePlace K)) → ℝ) × (Fin (nrComplexPlaces K) → ℝ) → mixedSpace K)
    (hP₀ : ContDiff ℝ (⊤ : ℕ∞) P₀)
    (hP₀_per : ∀ (x : Fin (Fintype.card (InfinitePlace K)) → ℝ) (θ : Fin (nrComplexPlaces K) → ℝ)
      (k : Fin (nrComplexPlaces K) → ℤ), P₀ (x, θ + fun j => (k j : ℝ)) = P₀ (x, θ))
    (hP_mul : ∀ (x x' : Fin (Fintype.card (InfinitePlace K)) → ℝ) (θ θ' : Fin (nrComplexPlaces K) → ℝ),
      P₀ (x + x', θ + θ') = P₀ (x, θ) * P₁ (x', θ'))
    (hP₀_bdd : ∀ C : Set (mixedSpace K), IsCompact C → (∀ y ∈ C, IsUnit y) →
      ∃ R : ℝ, ∀ (x : Fin (Fintype.card (InfinitePlace K)) → ℝ) (θ : Fin (nrComplexPlaces K) → ℝ),
        P₀ (x, θ) ∈ C → ∀ i, |x i| ≤ R)
    (Wa : mixedSpace K → ℂ) (hWa : ContDiff ℝ (⊤ : ℕ∞) Wa)
    (C₀ : Set (mixedSpace K)) (hC₀ : IsCompact C₀) (hC₀u : ∀ y ∈ C₀, IsUnit y)
    (hWa0 : ∀ y, Wa y ≠ 0 → y ∈ C₀)
    {c d : ℕ} (cs : Fin (nrComplexPlaces K) → Fin d) (ts : Fin c → Fin d)
    (t : Fin c → ℂ) (ht : ∀ j, t j ≠ 0)
    (ℓ : (Fin (Fintype.card (InfinitePlace K)) → ℝ) →ₗ[ℝ] ℝ)
    (x₀ : Fin (Fintype.card (InfinitePlace K)) → ℝ) (θ₀ : Fin (nrComplexPlaces K) → ℝ) (n₀ : Fin c → ℤ) :
    ∃ G : (Fin (Fintype.card (InfinitePlace K)) → ℝ) × (Fin d → ℝ) → ℂ, ContDiff ℝ (⊤ : ℕ∞) G ∧
      (∃ Rb : ℝ, 0 ≤ Rb ∧
        ∀ p : (Fin (Fintype.card (InfinitePlace K)) → ℝ) × (Fin d → ℝ), (∃ i, Rb < |p.1 i|) → G p = 0) ∧
      (∀ (p : (Fin (Fintype.card (InfinitePlace K)) → ℝ) × (Fin d → ℝ)) (J : Fin d),
        G (p.1, p.2 + Pi.single J 1) = G p) ∧
      ∀ (x : Fin (Fintype.card (InfinitePlace K)) → ℝ) (θ : Fin (nrComplexPlaces K) → ℝ) (k : Fin c → ℤ)
        (Θ : Fin d → ℝ),
        (∀ j, ((Θ (cs j) : ℝ) : AddCircle (1 : ℝ)) = ((θ j : ℝ) : AddCircle (1 : ℝ))) →
        (∀ j, ((Θ (ts j) : ℝ) : AddCircle (1 : ℝ)) =
          ((-(k j : ℝ) * (t j).arg / (2 * Real.pi) : ℝ) : AddCircle (1 : ℝ))) →
        Real.exp (ℓ x) = ∏ j, ‖t j‖ ^ (-(k j)) →
        G (x₀ + x, Θ) = (∏ j, t j ^ (-(n₀ j + k j))) * Wa (P₀ (x₀, θ₀) * P₁ (x, θ)) := by p2m_exact_reverting @_root_.P2MW.S_NumberField_mixedEmbedding_exists_contDiff_periodic_forall_apply_eq_prod_zpow_neg_mul_apply_mul_of_polarCoord.solution

end
