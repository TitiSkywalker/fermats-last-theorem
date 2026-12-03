import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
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
import Mathlib.CategoryTheory.Limits.Shapes.ConcreteCategory
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.FinEnum
import Mathlib.Data.Finsupp.Pointwise
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.Nilpotent
import Mathlib.LinearAlgebra.TensorProduct.Graded.External
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.RingTheory.HopfAlgebra.MonoidAlgebra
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
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.PEmptyInstances
import Mathlib.Algebra.Ring.Subsemiring.Order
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
import Mathlib.RingTheory.Bialgebra.MonoidAlgebra
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Ideal_exists_eq_smul_one_tmul_and_one_tmul_eq_zero_of_isLocalization

set_option autoImplicit false

open MvPolynomial TensorProduct

theorem solution
    (R : Type) [CommRing R] {n : ℕ} (M : Submonoid (MvPolynomial (Fin n) R))
    (P : Type) [CommRing P] [Algebra (MvPolynomial (Fin n) R) P] [IsLocalization M P]
    (I J : Ideal (MvPolynomial (Fin n) R)) (𝔞 : Ideal P) (h𝔞 : 𝔞 = I.map (algebraMap (MvPolynomial (Fin n) R) P))
    (K : Type) [CommRing K] [Algebra P K] [Algebra (MvPolynomial (Fin n) R) K]
    [IsScalarTower (MvPolynomial (Fin n) R) P K]
    (hK : Function.Surjective (algebraMap (MvPolynomial (Fin n) R) K))
    (hJK : ∀ j ∈ J, algebraMap (MvPolynomial (Fin n) R) K j = 0) :
    (∀ z : K ⊗[P] ↥𝔞, ∃ (c : K) (a : MvPolynomial (Fin n) R) (ha : a ∈ I),
        z = c • ((1 : K) ⊗ₜ[P] (⟨algebraMap (MvPolynomial (Fin n) R) P a,
          h𝔞 ▸ Ideal.mem_map_of_mem (algebraMap (MvPolynomial (Fin n) R) P) ha⟩ : ↥𝔞))) ∧
    (∀ (a : MvPolynomial (Fin n) R) (ha : a ∈ J * I),
        ((1 : K) ⊗ₜ[P] (⟨algebraMap (MvPolynomial (Fin n) R) P a,
          h𝔞 ▸ Ideal.mem_map_of_mem (algebraMap (MvPolynomial (Fin n) R) P) (Ideal.mul_le_right ha)⟩ : ↥𝔞) : K ⊗[P] ↥𝔞) = 0) := by
  classical
  set P₀ := MvPolynomial (Fin n) R with hP₀
  have hmemI : ∀ a ∈ I, algebraMap P₀ P a ∈ 𝔞 := fun a ha => by
    rw [h𝔞]; exact Ideal.mem_map_of_mem _ ha

  have hsmulP : ∀ (r : P) (w : ↥𝔞), (1 : K) ⊗ₜ[P] (r • w) = (algebraMap P K r) • ((1 : K) ⊗ₜ[P] w) := by
    intro r w
    rw [tmul_smul, ← algebraMap_smul K r, smul_tmul']
  constructor
  · intro z

    have h1 : ∃ v : ↥𝔞, z = (1 : K) ⊗ₜ[P] v := by
      induction z using TensorProduct.induction_on with
      | zero => exact ⟨0, (tmul_zero _ _).symm⟩
      | tmul c w =>
        obtain ⟨p, rfl⟩ := hK c
        refine ⟨algebraMap P₀ P p • w, ?_⟩
        rw [hsmulP, ← IsScalarTower.algebraMap_apply P₀ P K, algebraMap_smul, smul_tmul', Algebra.algebraMap_eq_smul_one]
      | add z z' hz hz' =>
        obtain ⟨v, rfl⟩ := hz
        obtain ⟨v', rfl⟩ := hz'
        exact ⟨v + v', (tmul_add _ _ _).symm⟩
    obtain ⟨v, rfl⟩ := h1

    have hv : (v : P) ∈ I.map (algebraMap P₀ P) := h𝔞 ▸ v.2
    rw [IsLocalization.mem_map_algebraMap_iff M P] at hv
    obtain ⟨⟨⟨a, ha⟩, s⟩, hvs⟩ := hv
    obtain ⟨u, hu⟩ := IsLocalization.map_units P s
    have hveq : v = ((↑u⁻¹ : P)) • (⟨algebraMap P₀ P a, hmemI a ha⟩ : ↥𝔞) := by
      apply Subtype.ext
      show (v : P) = ↑u⁻¹ * algebraMap P₀ P a
      simp only at hvs
      rw [← hvs, ← hu, mul_comm (v : P), ← mul_assoc, Units.inv_mul, one_mul]
    refine ⟨algebraMap P K ↑u⁻¹, a, ha, ?_⟩
    rw [hveq, hsmulP]
  · intro a ha
    have key : ∀ b ∈ J * I, ∃ hb : algebraMap P₀ P b ∈ 𝔞, (1 : K) ⊗ₜ[P] (⟨algebraMap P₀ P b, hb⟩ : ↥𝔞) = 0 := by
      intro b hb
      refine Submodule.mul_induction_on hb ?_ ?_
      · intro j hj i hi
        have hi' : algebraMap P₀ P i ∈ 𝔞 := hmemI i hi
        refine ⟨by rw [map_mul]; exact Ideal.mul_mem_left _ _ hi', ?_⟩
        have : (⟨algebraMap P₀ P (j * i), by rw [map_mul]; exact Ideal.mul_mem_left _ _ hi'⟩ : ↥𝔞) =
            algebraMap P₀ P j • (⟨algebraMap P₀ P i, hi'⟩ : ↥𝔞) := by
          apply Subtype.ext
          show algebraMap P₀ P (j * i) = algebraMap P₀ P j * algebraMap P₀ P i
          rw [map_mul]
        rw [this, hsmulP, ← IsScalarTower.algebraMap_apply P₀ P K, hJK j hj, zero_smul]
      · intro x y hx hy
        obtain ⟨hx1, hx2⟩ := hx
        obtain ⟨hy1, hy2⟩ := hy
        refine ⟨by rw [map_add]; exact Ideal.add_mem _ hx1 hy1, ?_⟩
        have : (⟨algebraMap P₀ P (x + y), by rw [map_add]; exact Ideal.add_mem _ hx1 hy1⟩ : ↥𝔞) =
            (⟨algebraMap P₀ P x, hx1⟩ : ↥𝔞) + ⟨algebraMap P₀ P y, hy1⟩ := by
          apply Subtype.ext
          show algebraMap P₀ P (x + y) = algebraMap P₀ P x + algebraMap P₀ P y
          rw [map_add]
        rw [this, tmul_add, hx2, hy2, add_zero]
    obtain ⟨_, h⟩ := key a ha
    exact h

end S_Ideal_exists_eq_smul_one_tmul_and_one_tmul_eq_zero_of_isLocalization
end P2MW

-- merged from Theorems/Thm_Ideal_exists_eq_smul_one_tmul_and_one_tmul_eq_zero_of_isLocalization.lean
section
set_option autoImplicit false

open MvPolynomial TensorProduct

theorem Ideal.exists_eq_smul_one_tmul_and_one_tmul_eq_zero_of_isLocalization
    (R : Type) [CommRing R] {n : ℕ} (M : Submonoid (MvPolynomial (Fin n) R))
    (P : Type) [CommRing P] [Algebra (MvPolynomial (Fin n) R) P] [IsLocalization M P]
    (I J : Ideal (MvPolynomial (Fin n) R)) (𝔞 : Ideal P) (h𝔞 : 𝔞 = I.map (algebraMap (MvPolynomial (Fin n) R) P))
    (K : Type) [CommRing K] [Algebra P K] [Algebra (MvPolynomial (Fin n) R) K]
    [IsScalarTower (MvPolynomial (Fin n) R) P K]
    (hK : Function.Surjective (algebraMap (MvPolynomial (Fin n) R) K))
    (hJK : ∀ j ∈ J, algebraMap (MvPolynomial (Fin n) R) K j = 0) :
    (∀ z : K ⊗[P] ↥𝔞, ∃ (c : K) (a : MvPolynomial (Fin n) R) (ha : a ∈ I),
        z = c • ((1 : K) ⊗ₜ[P] (⟨algebraMap (MvPolynomial (Fin n) R) P a,
          h𝔞 ▸ Ideal.mem_map_of_mem (algebraMap (MvPolynomial (Fin n) R) P) ha⟩ : ↥𝔞))) ∧
    (∀ (a : MvPolynomial (Fin n) R) (ha : a ∈ J * I),
        ((1 : K) ⊗ₜ[P] (⟨algebraMap (MvPolynomial (Fin n) R) P a,
          h𝔞 ▸ Ideal.mem_map_of_mem (algebraMap (MvPolynomial (Fin n) R) P) (Ideal.mul_le_right ha)⟩ : ↥𝔞) : K ⊗[P] ↥𝔞) = 0) := by p2m_exact_reverting @_root_.P2MW.S_Ideal_exists_eq_smul_one_tmul_and_one_tmul_eq_zero_of_isLocalization.solution

end
