import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.DirectSum.Internal
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Manifold.Sheaf.LocallyRingedSpace
import Mathlib.GroupTheory.Nilpotent
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.Valuation.RamificationGroup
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
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.DirectSum.Algebra
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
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
import Mathlib.GroupTheory.Commutator.Finite
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.MeasureTheory.Measure.FiniteMeasure
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Interval.Basic
import Mathlib.RepresentationTheory.Homological.GroupCohomology.Basic
import Mathlib.RepresentationTheory.Invariants
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.Topology.Algebra.LinearMapCompletion
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_ValuationSubring_mem_inertiaSubgroup_map_subtype_iff

set_option autoImplicit false

open scoped Pointwise

namespace ValuationSubring
p2m_export "ValuationSubring" "comap subtype coe_mem_nonunits_iff mem_comap inertiaSubgroup ext nonunits mem_nonunits_iff mem_smul_pointwise_iff_exists decompositionSubgroup valuation_le_one_iff valuation"
namespace RestrictBrick
p2m_open "ValuationSubring"

open scoped Pointwise

variable {E F : Type*} [Field E] [Field F] [Algebra E F]

theorem mem_pointwise_smul_iff (A : ValuationSubring F) (σ : F ≃ₐ[E] F) (x : F) :
    x ∈ σ • A ↔ σ.symm x ∈ A := by
  rw [mem_smul_pointwise_iff_exists]
  constructor
  · rintro ⟨s, hs, rfl⟩
    simpa [AlgEquiv.smul_def] using hs
  · intro h
    exact ⟨σ.symm x, h, by simp [AlgEquiv.smul_def]⟩

theorem mem_decompositionSubgroup_iff (A : ValuationSubring F) (σ : F ≃ₐ[E] F) :
    σ ∈ A.decompositionSubgroup E ↔ ∀ x : F, σ x ∈ A ↔ x ∈ A := by
  rw [decompositionSubgroup, MulAction.mem_stabilizer_iff, SetLike.ext_iff]
  constructor
  · intro h x
    rw [← h (σ x), mem_pointwise_smul_iff, AlgEquiv.symm_apply_apply]
  · intro h x
    rw [mem_pointwise_smul_iff, ← h (σ.symm x), AlgEquiv.apply_symm_apply]

theorem mem_inertiaSubgroup_map_subtype_iff (A : ValuationSubring F) (σ : F ≃ₐ[E] F) :
    σ ∈ (A.inertiaSubgroup E).map (A.decompositionSubgroup E).subtype ↔
      (∀ x : F, σ x ∈ A ↔ x ∈ A) ∧ ∀ a : F, a ∈ A → σ a - a ∈ A.nonunits := by
  constructor
  · rintro ⟨δ, hδ, rfl⟩
    have hD := (mem_decompositionSubgroup_iff A (δ : F ≃ₐ[E] F)).mp δ.2
    refine ⟨hD, fun a ha => ?_⟩
    have hker : MulSemiringAction.toRingAut (A.decompositionSubgroup E) (IsLocalRing.ResidueField A) δ = 1 :=
      (MonoidHom.mem_ker).mp hδ
    have h1 := RingEquiv.congr_fun hker (IsLocalRing.residue A ⟨a, ha⟩)
    simp only [MulSemiringAction.toRingAut_apply, MulSemiringAction.toRingEquiv_apply,
      RingAut.one_apply] at h1
    rw [← IsLocalRing.ResidueField.residue_smul] at h1
    have h2 : (δ • (⟨a, ha⟩ : A)) - ⟨a, ha⟩ ∈ IsLocalRing.maximalIdeal A := Ideal.Quotient.eq.mp h1
    rw [← coe_mem_nonunits_iff] at h2
    simp at h2
    exact h2
  · rintro ⟨hD, hI⟩
    have hmem : σ ∈ A.decompositionSubgroup E := (mem_decompositionSubgroup_iff A σ).mpr hD
    refine ⟨⟨σ, hmem⟩, ?_, rfl⟩
    show (⟨σ, hmem⟩ : A.decompositionSubgroup E) ∈ A.inertiaSubgroup E
    rw [ValuationSubring.inertiaSubgroup, MonoidHom.mem_ker]
    ext r
    obtain ⟨a, rfl⟩ := IsLocalRing.residue_surjective r
    rw [MulSemiringAction.toRingAut_apply, MulSemiringAction.toRingEquiv_apply,
      ← IsLocalRing.ResidueField.residue_smul]
    change IsLocalRing.residue A _ = IsLocalRing.residue A a
    apply Ideal.Quotient.eq.mpr
    rw [← coe_mem_nonunits_iff]
    have h__af := hI a a.2
    simp at h__af ⊢
    exact h__af

section Restrict

variable (L : IntermediateField E F) [Normal E L] (A : ValuationSubring F)

end Restrict

end ValuationSubring.RestrictBrick

theorem solution
    {E F : Type*} [Field E] [Field F] [Algebra E F]
    (A : ValuationSubring F) (σ : F ≃ₐ[E] F) :
    σ ∈ (A.inertiaSubgroup E).map (A.decompositionSubgroup E).subtype ↔
      (∀ x : F, σ x ∈ A ↔ x ∈ A) ∧ ∀ a : F, a ∈ A → σ a - a ∈ A.nonunits :=
  ValuationSubring.RestrictBrick.mem_inertiaSubgroup_map_subtype_iff A σ

end S_ValuationSubring_mem_inertiaSubgroup_map_subtype_iff
end P2MW

-- merged from Theorems/Thm_ValuationSubring_mem_inertiaSubgroup_map_subtype_iff.lean
section
set_option autoImplicit false

open scoped Pointwise

theorem ValuationSubring.mem_inertiaSubgroup_map_subtype_iff
    {E F : Type*} [Field E] [Field F] [Algebra E F]
    (A : ValuationSubring F) (σ : F ≃ₐ[E] F) :
    σ ∈ (A.inertiaSubgroup E).map (A.decompositionSubgroup E).subtype ↔
      (∀ x : F, σ x ∈ A ↔ x ∈ A) ∧ ∀ a : F, a ∈ A → σ a - a ∈ A.nonunits := by p2m_exact_reverting @_root_.P2MW.S_ValuationSubring_mem_inertiaSubgroup_map_subtype_iff.solution

end
