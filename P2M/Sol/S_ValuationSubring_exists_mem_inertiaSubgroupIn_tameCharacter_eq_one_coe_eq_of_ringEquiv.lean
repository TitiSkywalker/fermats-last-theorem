import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.DirectSum.Internal
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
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
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Manifold.Sheaf.LocallyRingedSpace
import Mathlib.Geometry.RingedSpace.LocallyRingedSpace.ResidueField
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
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.DirectSum.Algebra
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.AlgebraicGeometry.EllipticCurve.Affine.Point
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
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
import Mathlib.Geometry.Manifold.Sheaf.Smooth
import Mathlib.Geometry.RingedSpace.OpenImmersion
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
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.Valuation.RamificationGroup
import Mathlib.Tactic.ModCases
import Mathlib.Topology.Algebra.LinearMapCompletion
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Definitions.Def_GaloisRep_TameCharacter
import Definitions.Def_FLTPrelim_Ramification
import P2M.Util
namespace P2MW.S_ValuationSubring_exists_mem_inertiaSubgroupIn_tameCharacter_eq_one_coe_eq_of_ringEquiv

set_option autoImplicit false

open scoped Pointwise

namespace R1AF8Card3

noncomputable def toAlgEquiv (σ : AlgebraicClosure ℚ ≃+* AlgebraicClosure ℚ) :
    AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ :=
  AlgEquiv.ofRingEquiv (f := σ) (fun x => by rw [eq_ratCast, map_ratCast])

@[scoped simp] theorem toAlgEquiv_apply (σ : AlgebraicClosure ℚ ≃+* AlgebraicClosure ℚ)
    (a : AlgebraicClosure ℚ) : toAlgEquiv σ a = σ a := rfl

theorem mem_decompositionSubgroup (P : ValuationSubring (AlgebraicClosure ℚ))
    (τ : AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ)
    (hτP : ∀ a : AlgebraicClosure ℚ, a ∈ P ↔ τ a ∈ P) :
    τ ∈ P.decompositionSubgroup ℚ := by
  rw [MulAction.mem_stabilizer_iff]
  ext a
  rw [ValuationSubring.mem_smul_pointwise_iff_exists]
  constructor
  · rintro ⟨s, hs, rfl⟩
    exact (hτP s).1 hs
  · intro ha
    refine ⟨τ.symm a, (hτP _).2 (by simpa using ha), by simp [AlgEquiv.smul_def]⟩

theorem mem_inertiaSubgroupIn (P : ValuationSubring (AlgebraicClosure ℚ))
    (τ : AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ)
    (hτP : ∀ a : AlgebraicClosure ℚ, a ∈ P ↔ τ a ∈ P)
    (hres : ∀ (a : P) (h : τ (a : AlgebraicClosure ℚ) ∈ P),
      IsLocalRing.residue P ⟨τ (a : AlgebraicClosure ℚ), h⟩ = IsLocalRing.residue P a) :
    τ ∈ P.inertiaSubgroupIn ℚ := by
  have hdec : τ ∈ P.decompositionSubgroup ℚ := mem_decompositionSubgroup P τ hτP
  refine Subgroup.mem_map.2 ⟨⟨τ, hdec⟩, ?_, rfl⟩
  rw [ValuationSubring.inertiaSubgroup, MonoidHom.mem_ker]
  ext x
  obtain ⟨a, rfl⟩ := IsLocalRing.residue_surjective x
  change (⟨τ, hdec⟩ : P.decompositionSubgroup ℚ) • IsLocalRing.residue P a = IsLocalRing.residue P a
  rw [← IsLocalRing.ResidueField.residue_smul]
  have hmem : τ (a : AlgebraicClosure ℚ) ∈ P := (hτP _).1 a.2
  have hsmul : ((⟨τ, hdec⟩ : P.decompositionSubgroup ℚ) • a : P) =
      ⟨τ (a : AlgebraicClosure ℚ), hmem⟩ := by
    apply Subtype.ext
    rfl
  rw [hsmul, hres a hmem]

theorem tameCharacter_eq_one_of_apply_eq (P : ValuationSubring (AlgebraicClosure ℚ))
    (π : AlgebraicClosure ℚ) (hπ0 : π ≠ 0)
    (τ : AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ) (hτπ : τ π = π) :
    P.tameCharacter π τ = 1 := by
  have h1 : τ π / π = 1 := by rw [hτπ, div_self hπ0]
  unfold ValuationSubring.tameCharacter
  rw [dif_pos (by rw [h1]; exact P.one_mem)]
  have : (⟨τ π / π, by rw [h1]; exact P.one_mem⟩ : P) = 1 := Subtype.ext h1
  rw [this, map_one]

end R1AF8Card3
p2m_reactivate "P2MW.S_ValuationSubring_exists_mem_inertiaSubgroupIn_tameCharacter_eq_one_coe_eq_of_ringEquiv.R1AF8Card3"

open R1AF8Card3 in
theorem solution
    (P : ValuationSubring (AlgebraicClosure ℚ)) (π : AlgebraicClosure ℚ) (hπ0 : π ≠ 0)
    (σ : AlgebraicClosure ℚ ≃+* AlgebraicClosure ℚ)
    (hσP : ∀ a : AlgebraicClosure ℚ, a ∈ P ↔ σ a ∈ P) (hσπ : σ π = π)
    (hσres : ∀ (a : P) (h : σ (a : AlgebraicClosure ℚ) ∈ P),
      IsLocalRing.residue P ⟨σ (a : AlgebraicClosure ℚ), h⟩ = IsLocalRing.residue P a) :
    ∃ τ : AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ, τ ∈ P.inertiaSubgroupIn ℚ ∧ P.tameCharacter π τ = 1 ∧
      ∀ a, τ a = σ a :=
  ⟨toAlgEquiv σ, mem_inertiaSubgroupIn P (toAlgEquiv σ) hσP hσres,
    tameCharacter_eq_one_of_apply_eq P π hπ0 (toAlgEquiv σ) hσπ, fun _ => rfl⟩
