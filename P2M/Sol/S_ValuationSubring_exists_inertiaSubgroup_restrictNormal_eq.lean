import Mathlib.RingTheory.Valuation.RamificationGroup
import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
import Mathlib.FieldTheory.Normal.Closure
import P2M.Util
import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.DirectSum.Internal
import Mathlib.Algebra.LieRinehartAlgebra.Defs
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
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Manifold.Sheaf.LocallyRingedSpace
import Mathlib.Geometry.RingedSpace.LocallyRingedSpace.ResidueField
import Mathlib.GroupTheory.Nilpotent
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.RingTheory.HopfAlgebra.Basic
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
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.DirectSum.Algebra
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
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
import Mathlib.GroupTheory.Commutator.Finite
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
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected

namespace P2MW.S_ValuationSubring_exists_inertiaSubgroup_restrictNormal_eq

set_option autoImplicit false

open IsLocalRing
open scoped Pointwise

local notation "Qb" => AlgebraicClosure ℚ

namespace InertiaRestrict

theorem inertia_restrictNormal (L : IntermediateField ℚ Qb) [FiniteDimensional ℚ L]
    [Normal ℚ L] (A : ValuationSubring Qb) (σ : A.inertiaSubgroup ℚ) :
    ∃ τ : (A.comap (algebraMap L Qb)).inertiaSubgroup ℚ,
      ((τ : (A.comap (algebraMap L Qb)).decompositionSubgroup ℚ) : L ≃ₐ[ℚ] L)
        = AlgEquiv.restrictNormalHom L
            ((σ : A.decompositionSubgroup ℚ) : Qb ≃ₐ[ℚ] Qb) := by
  obtain ⟨⟨σ₀, hσdec⟩, hσin⟩ := σ
  set S : ValuationSubring L := A.comap (algebraMap L Qb) with hS
  set τ₀ : L ≃ₐ[ℚ] L := AlgEquiv.restrictNormalHom L σ₀ with hτ₀

  have hσA : σ₀ • A = A := hσdec

  have hcomm : ∀ x : L, algebraMap L Qb (τ₀ x) = σ₀ (algebraMap L Qb x) := fun x =>
    AlgEquiv.restrictNormal_commutes σ₀ L x
  have hcomm_inv : ∀ x : L, algebraMap L Qb (τ₀⁻¹ x) = σ₀⁻¹ (algebraMap L Qb x) := by
    intro x
    have : τ₀⁻¹ = AlgEquiv.restrictNormalHom L σ₀⁻¹ := by
      rw [hτ₀, ← map_inv]
    rw [this]
    exact AlgEquiv.restrictNormal_commutes σ₀⁻¹ L x

  have hτdec : τ₀ ∈ S.decompositionSubgroup ℚ := by
    rw [MulAction.mem_stabilizer_iff]
    ext x
    rw [ValuationSubring.mem_pointwise_smul_iff_inv_smul_mem, ValuationSubring.mem_comap,
      ValuationSubring.mem_comap]
    have hx : algebraMap L Qb (τ₀⁻¹ • x) = σ₀⁻¹ • (algebraMap L Qb x) := hcomm_inv x
    rw [hx, ← ValuationSubring.mem_pointwise_smul_iff_inv_smul_mem, hσA]

  set ι : S →+* A :=
    RingHom.codRestrict ((algebraMap L Qb).comp S.subtype) A.toSubring
      (fun x => ValuationSubring.mem_comap.mp x.2) with hι

  have hσres : ∀ b : A, IsLocalRing.residue A ((⟨σ₀, hσdec⟩ : A.decompositionSubgroup ℚ) • b)
      = IsLocalRing.residue A b := by
    intro b
    have h1 : MulSemiringAction.toRingAut (A.decompositionSubgroup ℚ)
        (IsLocalRing.ResidueField A) ⟨σ₀, hσdec⟩ = 1 := hσin
    have h2 := RingEquiv.ext_iff.mp h1 (IsLocalRing.residue A b)
    rw [IsLocalRing.ResidueField.residue_smul]
    exact h2

  have hτin : (⟨τ₀, hτdec⟩ : S.decompositionSubgroup ℚ) ∈ S.inertiaSubgroup ℚ := by
    rw [ValuationSubring.inertiaSubgroup, MonoidHom.mem_ker]
    apply RingEquiv.ext
    intro r
    obtain ⟨y, rfl⟩ := Ideal.Quotient.mk_surjective r
    show (⟨τ₀, hτdec⟩ : S.decompositionSubgroup ℚ) • IsLocalRing.residue S y
      = IsLocalRing.residue S y
    rw [← IsLocalRing.ResidueField.residue_smul]

    have key : (⟨τ₀, hτdec⟩ : S.decompositionSubgroup ℚ) • y - y ∈ IsLocalRing.maximalIdeal S := by
      have himg : ι ((⟨τ₀, hτdec⟩ : S.decompositionSubgroup ℚ) • y - y)
          ∈ IsLocalRing.maximalIdeal A := by
        have hιsmul : ι ((⟨τ₀, hτdec⟩ : S.decompositionSubgroup ℚ) • y)
            = (⟨σ₀, hσdec⟩ : A.decompositionSubgroup ℚ) • ι y := by
          apply Subtype.ext
          exact hcomm y.val
        rw [map_sub, hιsmul]
        have := hσres (ι y)
        exact Ideal.Quotient.eq.mp this
      rw [IsLocalRing.mem_maximalIdeal, mem_nonunits_iff] at himg ⊢
      exact fun h => himg (h.map ι)
    exact Ideal.Quotient.eq.mpr key
  exact ⟨⟨⟨τ₀, hτdec⟩, hτin⟩, rfl⟩

end InertiaRestrict

theorem solution
    (L : IntermediateField ℚ (AlgebraicClosure ℚ)) [FiniteDimensional ℚ L] [Normal ℚ L]
    (A : ValuationSubring (AlgebraicClosure ℚ)) (σ : A.inertiaSubgroup ℚ) :
    ∃ τ : (A.comap (algebraMap L (AlgebraicClosure ℚ))).inertiaSubgroup ℚ,
      ((τ : (A.comap (algebraMap L (AlgebraicClosure ℚ))).decompositionSubgroup ℚ) : L ≃ₐ[ℚ] L)
        = AlgEquiv.restrictNormalHom L
            ((σ : A.decompositionSubgroup ℚ) : (AlgebraicClosure ℚ) ≃ₐ[ℚ] (AlgebraicClosure ℚ)) :=
  InertiaRestrict.inertia_restrictNormal L A σ

end S_ValuationSubring_exists_inertiaSubgroup_restrictNormal_eq
end P2MW

-- merged from Theorems/Thm_ValuationSubring_exists_inertiaSubgroup_restrictNormal_eq.lean
section
theorem ValuationSubring.exists_inertiaSubgroup_restrictNormal_eq
    (L : IntermediateField ℚ (AlgebraicClosure ℚ)) [FiniteDimensional ℚ L] [Normal ℚ L]
    (A : ValuationSubring (AlgebraicClosure ℚ)) (σ : A.inertiaSubgroup ℚ) :
    ∃ τ : (A.comap (algebraMap L (AlgebraicClosure ℚ))).inertiaSubgroup ℚ,
      ((τ : (A.comap (algebraMap L (AlgebraicClosure ℚ))).decompositionSubgroup ℚ) : L ≃ₐ[ℚ] L)
        = AlgEquiv.restrictNormalHom L
            ((σ : A.decompositionSubgroup ℚ) : (AlgebraicClosure ℚ) ≃ₐ[ℚ] (AlgebraicClosure ℚ)) := by p2m_exact_reverting @_root_.P2MW.S_ValuationSubring_exists_inertiaSubgroup_restrictNormal_eq.solution

end
