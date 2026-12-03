import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.GroupWithZero.Submonoid.CancelMulZero
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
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
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Manifold.Sheaf.LocallyRingedSpace
import Mathlib.GroupTheory.IsPerfect
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.Valuation.RamificationGroup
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
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.PEmptyInstances
import Mathlib.Algebra.Ring.Semireal.Defs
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
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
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
import Mathlib.Geometry.Manifold.Sheaf.Smooth
import Mathlib.Geometry.RingedSpace.OpenImmersion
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
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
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

namespace P2MW.S_ValuationSubring_exists_normal_commutator_mem_of_isDiscreteValuationRing

set_option autoImplicit false

universe u v

namespace S17C2

variable {K : Type u} [Field K] {L : Type v} [Field L] [Algebra K L]
variable {A : ValuationSubring L}

theorem smul_sub_mem (σ : ↥(A.decompositionSubgroup K)) (hσ : σ ∈ A.inertiaSubgroup K) (a : ↥A) :
    σ • a - a ∈ IsLocalRing.maximalIdeal ↥A := by
  rw [← IsLocalRing.residue_eq_zero_iff, map_sub, IsLocalRing.ResidueField.residue_smul, sub_eq_zero]
  exact DFunLike.congr_fun (MonoidHom.mem_ker.mp hσ) (IsLocalRing.residue (↥A) a)

theorem residue_smul_eq (σ : ↥(A.decompositionSubgroup K)) (hσ : σ ∈ A.inertiaSubgroup K) (a : ↥A) :
    IsLocalRing.residue (↥A) (σ • a) = IsLocalRing.residue (↥A) a := by
  rw [← sub_eq_zero, ← map_sub, IsLocalRing.residue_eq_zero_iff]
  exact smul_sub_mem σ hσ a

variable [IsDiscreteValuationRing ↥A]

theorem exists_mul_eq_smul (σ : ↥(A.decompositionSubgroup K)) {ϖ : ↥A} (hϖ : Irreducible ϖ) :
    ∃ u : ↥A, u * ϖ = σ • ϖ := by
  have hmem : σ • ϖ ∈ IsLocalRing.maximalIdeal ↥A := by
    rw [IsLocalRing.mem_maximalIdeal, mem_nonunits_iff]
    intro hu
    apply hϖ.not_isUnit
    have h := hu.map (MulSemiringAction.toRingHom (↥(A.decompositionSubgroup K)) (↥A) σ⁻¹)
    rwa [MulSemiringAction.toRingHom_apply, inv_smul_smul] at h
  rw [(IsDiscreteValuationRing.irreducible_iff_uniformizer ϖ).mp hϖ] at hmem
  exact Ideal.mem_span_singleton'.mp hmem

section Theta

variable (K A)
variable {ϖ : ↥A} (hϖ : Irreducible ϖ)

noncomputable def U (σ : ↥(A.decompositionSubgroup K)) : ↥A := (exists_mul_eq_smul σ hϖ).choose

theorem U_spec (σ : ↥(A.decompositionSubgroup K)) : U K A hϖ σ * ϖ = σ • ϖ := (exists_mul_eq_smul σ hϖ).choose_spec

include hϖ in
theorem U_mul (σ τ : ↥(A.decompositionSubgroup K)) : U K A hϖ (σ * τ) = σ • U K A hϖ τ * U K A hϖ σ := by
  have hne : ϖ ≠ 0 := hϖ.ne_zero
  apply mul_right_cancel₀ hne
  rw [U_spec, mul_smul, ← U_spec K A hϖ τ, smul_mul', ← U_spec K A hϖ σ, mul_assoc]

theorem U_one : U K A hϖ 1 = 1 := by
  have hne : ϖ ≠ 0 := hϖ.ne_zero
  apply mul_right_cancel₀ hne
  rw [U_spec, one_smul, one_mul]

noncomputable def theta : ↥(A.inertiaSubgroup K) →* IsLocalRing.ResidueField ↥A where
  toFun σ := IsLocalRing.residue (↥A) (U K A hϖ (σ : ↥(A.decompositionSubgroup K)))
  map_one' := by
    show IsLocalRing.residue (↥A) (U K A hϖ 1) = 1
    rw [U_one, map_one]
  map_mul' σ τ := by
    show IsLocalRing.residue (↥A) (U K A hϖ ((σ : ↥(A.decompositionSubgroup K)) * τ)) = _
    rw [U_mul, map_mul, residue_smul_eq _ σ.2, mul_comm]

theorem theta_apply (σ : ↥(A.inertiaSubgroup K)) :
    theta K A hϖ σ = IsLocalRing.residue (↥A) (U K A hϖ (σ : ↥(A.decompositionSubgroup K))) := rfl

theorem theta_eq_one_iff (σ : ↥(A.inertiaSubgroup K)) :
    theta K A hϖ σ = 1 ↔ ((σ : ↥(A.decompositionSubgroup K)) • ϖ - ϖ : ↥A) ∈ IsLocalRing.maximalIdeal ↥A ^ 2 := by
  have hspan : IsLocalRing.maximalIdeal ↥A = Ideal.span {ϖ} := (IsDiscreteValuationRing.irreducible_iff_uniformizer ϖ).mp hϖ
  have hkey : ((σ : ↥(A.decompositionSubgroup K)) • ϖ - ϖ : ↥A) = (U K A hϖ σ - 1) * ϖ := by
    rw [sub_mul, one_mul, U_spec]
  rw [theta_apply, ← (IsLocalRing.residue (↥A)).map_one, ← sub_eq_zero, ← map_sub,
    IsLocalRing.residue_eq_zero_iff, hkey, pow_two]
  constructor
  · intro h
    exact Ideal.mul_mem_mul h (hspan ▸ Ideal.mem_span_singleton_self ϖ)
  · intro h
    rw [hspan, Ideal.span_singleton_mul_span_singleton, Ideal.mem_span_singleton'] at h
    obtain ⟨c, hc⟩ := h
    rw [hspan, Ideal.mem_span_singleton']
    exact ⟨c, mul_right_cancel₀ hϖ.ne_zero (by rw [mul_assoc, hc])⟩

theorem smul_sub_mem_sq_of_theta_eq_one (σ : ↥(A.inertiaSubgroup K)) (h : theta K A hϖ σ = 1)
    (ϖ' : ↥A) (hϖ' : Irreducible ϖ') :
    ((σ : ↥(A.decompositionSubgroup K)) • ϖ' - ϖ' : ↥A) ∈ IsLocalRing.maximalIdeal ↥A ^ 2 := by
  have hspan : IsLocalRing.maximalIdeal ↥A = Ideal.span {ϖ} := (IsDiscreteValuationRing.irreducible_iff_uniformizer ϖ).mp hϖ

  have hmem : ϖ' ∈ Ideal.span {ϖ} := by
    rw [← hspan, IsLocalRing.mem_maximalIdeal, mem_nonunits_iff]
    exact hϖ'.not_isUnit
  obtain ⟨w, rfl⟩ := Ideal.mem_span_singleton'.mp hmem
  have hU : U K A hϖ σ - 1 ∈ IsLocalRing.maximalIdeal ↥A := by
    rw [← IsLocalRing.residue_eq_zero_iff, map_sub, map_one, sub_eq_zero]
    exact h
  have hw : (σ : ↥(A.decompositionSubgroup K)) • w - w ∈ IsLocalRing.maximalIdeal ↥A := smul_sub_mem _ σ.2 w
  have hcalc : ((σ : ↥(A.decompositionSubgroup K)) • (w * ϖ) - w * ϖ : ↥A)
      = (((σ : ↥(A.decompositionSubgroup K)) • w - w) * U K A hϖ σ + w * (U K A hϖ σ - 1)) * ϖ := by
    rw [smul_mul', ← U_spec K A hϖ]
    ring
  rw [hcalc, pow_two]
  refine Ideal.mul_mem_mul ?_ (hspan ▸ Ideal.mem_span_singleton_self ϖ)
  exact Ideal.add_mem _ (Ideal.mul_mem_right _ _ hw) (Ideal.mul_mem_left _ _ hU)

end Theta

end S17C2

open S17C2 in
theorem solution
    (K : Type u) [Field K] {L : Type v} [Field L] [Algebra K L] [FiniteDimensional K L] [IsGalois K L]
    (A : ValuationSubring L) [IsDiscreteValuationRing ↥A] :
    ∃ Pw : Subgroup ↥(A.inertiaSubgroup K),
      (∀ σ : ↥(A.inertiaSubgroup K), σ ∈ Pw ↔
        ∀ ϖ : ↥A, Irreducible ϖ →
          ((σ : ↥(A.decompositionSubgroup K)) • ϖ - ϖ : ↥A) ∈ IsLocalRing.maximalIdeal ↥A ^ 2) ∧
      Pw.Normal ∧ ∀ a b : ↥(A.inertiaSubgroup K), a⁻¹ * b⁻¹ * a * b ∈ Pw := by
  obtain ⟨ϖ, hϖ⟩ := IsDiscreteValuationRing.exists_irreducible ↥A
  let θ := theta K A hϖ
  refine ⟨θ.ker, fun σ => ?_, ?_, fun a b => ?_⟩
  · rw [MonoidHom.mem_ker]
    constructor
    · intro h ϖ' hϖ'
      exact smul_sub_mem_sq_of_theta_eq_one K A hϖ σ h ϖ' hϖ'
    · intro h
      exact (theta_eq_one_iff K A hϖ σ).mpr (h ϖ hϖ)
  · refine ⟨fun n hn g => ?_⟩
    rw [MonoidHom.mem_ker] at hn ⊢
    rw [map_mul, map_mul, hn, mul_one, ← map_mul, mul_inv_cancel, map_one]
  · rw [MonoidHom.mem_ker, map_mul, map_mul, map_mul]
    calc θ a⁻¹ * θ b⁻¹ * θ a * θ b = (θ a⁻¹ * θ a) * (θ b⁻¹ * θ b) := by ring
      _ = 1 := by rw [← map_mul, ← map_mul, inv_mul_cancel, inv_mul_cancel, map_one, one_mul]

end S_ValuationSubring_exists_normal_commutator_mem_of_isDiscreteValuationRing
end P2MW

-- merged from Theorems/Thm_ValuationSubring_exists_normal_commutator_mem_of_isDiscreteValuationRing.lean
section
set_option autoImplicit false

universe u v

theorem ValuationSubring.exists_normal_commutator_mem_of_isDiscreteValuationRing
    (K : Type u) [Field K] {L : Type v} [Field L] [Algebra K L] [FiniteDimensional K L] [IsGalois K L]
    (A : ValuationSubring L) [IsDiscreteValuationRing ↥A] :
    ∃ Pw : Subgroup ↥(A.inertiaSubgroup K),
      (∀ σ : ↥(A.inertiaSubgroup K), σ ∈ Pw ↔
        ∀ ϖ : ↥A, Irreducible ϖ →
          ((σ : ↥(A.decompositionSubgroup K)) • ϖ - ϖ : ↥A) ∈ IsLocalRing.maximalIdeal ↥A ^ 2) ∧
      Pw.Normal ∧ ∀ a b : ↥(A.inertiaSubgroup K), a⁻¹ * b⁻¹ * a * b ∈ Pw := by p2m_exact_reverting @_root_.P2MW.S_ValuationSubring_exists_normal_commutator_mem_of_isDiscreteValuationRing.solution

end
