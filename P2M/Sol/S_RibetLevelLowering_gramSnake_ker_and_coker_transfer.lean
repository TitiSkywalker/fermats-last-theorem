import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.GradedMonoid
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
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
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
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
import Mathlib.RingTheory.Bialgebra.Basic
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_RibetLevelLowering_gramSnake_ker_and_coker_transfer

set_option autoImplicit false

theorem solution
    {R : Type*} [CommRing R]
    {Y L X Yd Ld Xd : Type*}
    [AddCommGroup Y] [Module R Y] [AddCommGroup L] [Module R L] [AddCommGroup X] [Module R X]
    [AddCommGroup Yd] [Module R Yd] [AddCommGroup Ld] [Module R Ld] [AddCommGroup Xd] [Module R Xd]
    (ι : Y →ₗ[R] L) (δ : L →ₗ[R] X) (hδι : ∀ y : Y, δ (ι y) = 0)
    (σ : X →ₗ[R] L) (η : R) (hσ : ∀ x : X, δ (σ x) = η • x)
    (κd : Xd →ₗ[R] Ld) (ρd : Ld →ₗ[R] Yd) (hρd : Function.Surjective ρd)
    (hdc : ∀ φ : Xd, ρd (κd φ) = 0) (hexd : ∀ l : Ld, ρd l = 0 → ∃ φ : Xd, κd φ = l)
    (gL : L →ₗ[R] Ld) (hgL : Function.Injective gL) (gX : X →ₗ[R] Xd) (gY : Y →ₗ[R] Yd)
    (hsq : ∀ x : X, gL (σ x) = κd (gX x))
    (hres : ∀ y : Y, gY y = ρd (gL (ι y))) :
    let Θ : L →ₗ[R] (Yd ⧸ LinearMap.range gY) := (LinearMap.range gY).mkQ ∘ₗ ρd ∘ₗ gL
    (∀ y : Y, Θ (ι y) = 0) ∧
    (∀ x : X, Θ (σ x) = 0) ∧
    (∀ u : R, (∀ φ : Xd, ∃ x : X, u • φ = gX x) →
        ∀ l : L, Θ l = 0 → ∃ x₁ : X, u • δ l = η • x₁) ∧
    (∀ u : R, (∀ m : Ld, ∃ l : L, u • m = gL l) →
        ∀ ψ : Yd ⧸ LinearMap.range gY, ∃ l : L, u • ψ = Θ l) := by
  intro Θ
  have hΘ : ∀ l : L, Θ l = (LinearMap.range gY).mkQ (ρd (gL l)) := fun l => rfl
  refine ⟨?_, ?_, ?_, ?_⟩
  ·
    intro y
    rw [hΘ, ← hres, Submodule.mkQ_apply, Submodule.Quotient.mk_eq_zero]
    exact LinearMap.mem_range_self gY y
  ·
    intro x
    rw [hΘ, hsq, hdc, map_zero]
  ·
    intro u hu l hl
    rw [hΘ, Submodule.mkQ_apply, Submodule.Quotient.mk_eq_zero, LinearMap.mem_range] at hl
    obtain ⟨y, hy⟩ := hl
    rw [hres] at hy

    have h0 : ρd (gL (l - ι y)) = 0 := by rw [map_sub, map_sub, hy, sub_self]
    obtain ⟨φ, hφ⟩ := hexd _ h0
    obtain ⟨x₁, hx₁⟩ := hu φ
    have h1 : gL (u • (l - ι y)) = gL (σ x₁) := by
      rw [map_smul, ← hφ, ← map_smul, hx₁, ← hsq]
    have h2 : u • (l - ι y) = σ x₁ := hgL h1
    refine ⟨x₁, ?_⟩
    have h3 := congrArg δ h2
    rw [map_smul, map_sub, hδι, sub_zero, hσ] at h3
    exact h3
  ·
    intro u hu ψ
    obtain ⟨φ, rfl⟩ := (LinearMap.range gY).mkQ_surjective ψ
    obtain ⟨m, rfl⟩ := hρd φ
    obtain ⟨l, hl⟩ := hu m
    refine ⟨l, ?_⟩
    rw [hΘ, ← hl, map_smul, map_smul]

end S_RibetLevelLowering_gramSnake_ker_and_coker_transfer
end P2MW

-- merged from Theorems/Thm_RibetLevelLowering_gramSnake_ker_and_coker_transfer.lean
section
set_option autoImplicit false

theorem RibetLevelLowering.gramSnake_ker_and_coker_transfer
    {R : Type*} [CommRing R]
    {Y L X Yd Ld Xd : Type*}
    [AddCommGroup Y] [Module R Y] [AddCommGroup L] [Module R L] [AddCommGroup X] [Module R X]
    [AddCommGroup Yd] [Module R Yd] [AddCommGroup Ld] [Module R Ld] [AddCommGroup Xd] [Module R Xd]
    (ι : Y →ₗ[R] L) (δ : L →ₗ[R] X) (hδι : ∀ y : Y, δ (ι y) = 0)
    (σ : X →ₗ[R] L) (η : R) (hσ : ∀ x : X, δ (σ x) = η • x)
    (κd : Xd →ₗ[R] Ld) (ρd : Ld →ₗ[R] Yd) (hρd : Function.Surjective ρd)
    (hdc : ∀ φ : Xd, ρd (κd φ) = 0) (hexd : ∀ l : Ld, ρd l = 0 → ∃ φ : Xd, κd φ = l)
    (gL : L →ₗ[R] Ld) (hgL : Function.Injective gL) (gX : X →ₗ[R] Xd) (gY : Y →ₗ[R] Yd)
    (hsq : ∀ x : X, gL (σ x) = κd (gX x))
    (hres : ∀ y : Y, gY y = ρd (gL (ι y))) :
    let Θ : L →ₗ[R] (Yd ⧸ LinearMap.range gY) := (LinearMap.range gY).mkQ ∘ₗ ρd ∘ₗ gL
    (∀ y : Y, Θ (ι y) = 0) ∧
    (∀ x : X, Θ (σ x) = 0) ∧
    (∀ u : R, (∀ φ : Xd, ∃ x : X, u • φ = gX x) →
        ∀ l : L, Θ l = 0 → ∃ x₁ : X, u • δ l = η • x₁) ∧
    (∀ u : R, (∀ m : Ld, ∃ l : L, u • m = gL l) →
        ∀ ψ : Yd ⧸ LinearMap.range gY, ∃ l : L, u • ψ = Θ l) := by p2m_exact_reverting @_root_.P2MW.S_RibetLevelLowering_gramSnake_ker_and_coker_transfer.solution

end
