import Mathlib.Algebra.Azumaya.Defs
import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.Module.StablyFree.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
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
import Mathlib.LinearAlgebra.TensorProduct.Graded.External
import Mathlib.ModelTheory.Order
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.TotallySplit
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
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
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
import Mathlib.CategoryTheory.Monoidal.Skeleton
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
import Mathlib.LinearAlgebra.LinearDisjoint
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.ModelTheory.Complexity
import Mathlib.ModelTheory.Fraisse
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.CountableDenseLinearOrder
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Basic
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Etale.Field
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Flat.Rank
import Mathlib.RingTheory.Ideal.AssociatedPrime.Finiteness
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.Smooth.Flat
import Mathlib.RingTheory.UniqueFactorizationDomain.ClassGroup
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_TensorProduct_exists_linearEquiv_span_range_apply_tmul_of_natCard_eq_pow_finrank

set_option autoImplicit false

open scoped TensorProduct

theorem solution
    {p : ℕ} [Fact p.Prime] {V : Type*} [AddCommGroup V] [Module (ZMod p) V] [Finite V]
    (K : Type*) [Field K] [Algebra (ZMod p) K]
    {W : Type*} [AddCommGroup W] [Module K W] [Module (ZMod p) W] [IsScalarTower (ZMod p) K W]
    (Θ : V →ₗ[ZMod p] W)
    (hcard : Nat.card V = p ^ Module.finrank K (Submodule.span K (Set.range Θ))) :
    ∃ e : K ⊗[ZMod p] V ≃ₗ[K] Submodule.span K (Set.range Θ),
      ∀ (c : K) (v : V), (e (c ⊗ₜ[ZMod p] v) : W) = c • Θ v := by
  classical

  let Φ : K ⊗[ZMod p] V →ₗ[K] W := Θ.liftBaseChange K
  have hrange : LinearMap.range Φ = Submodule.span K (Set.range Θ) := by
    rw [LinearMap.range_liftBaseChange, LinearMap.coe_range]

  haveI : Module.Finite (ZMod p) V := Module.Finite.of_finite
  haveI : FiniteDimensional K ↥(Submodule.span K (Set.range Θ)) :=
    FiniteDimensional.span_of_finite K (Set.finite_range Θ)

  have hp : 2 ≤ p := (Fact.out : p.Prime).two_le
  have hdim : Module.finrank K (K ⊗[ZMod p] V) = Module.finrank K ↥(Submodule.span K (Set.range Θ)) := by
    rw [Module.finrank_baseChange]
    apply Nat.pow_right_injective hp
    simp only
    rw [← hcard, Module.natCard_eq_pow_finrank (K := ZMod p), Nat.card_zmod]

  let Ψ : K ⊗[ZMod p] V →ₗ[K] ↥(Submodule.span K (Set.range Θ)) :=
    LinearMap.codRestrict _ Φ (fun x => hrange ▸ LinearMap.mem_range_self Φ x)
  have hsurj : Function.Surjective Ψ := by
    rintro ⟨w, hw⟩
    rw [← hrange] at hw
    obtain ⟨x, rfl⟩ := hw
    exact ⟨x, rfl⟩
  have hinj : Function.Injective Ψ := (LinearMap.injective_iff_surjective_of_finrank_eq_finrank hdim).mpr hsurj
  refine ⟨LinearEquiv.ofBijective Ψ ⟨hinj, hsurj⟩, fun c v => ?_⟩
  show (Φ (c ⊗ₜ[ZMod p] v)) = c • Θ v
  exact LinearMap.liftBaseChange_tmul K Θ c v

end S_TensorProduct_exists_linearEquiv_span_range_apply_tmul_of_natCard_eq_pow_finrank
end P2MW

-- merged from Theorems/Thm_TensorProduct_exists_linearEquiv_span_range_apply_tmul_of_natCard_eq_pow_finrank.lean
section
set_option autoImplicit false

open scoped TensorProduct

theorem TensorProduct.exists_linearEquiv_span_range_apply_tmul_of_natCard_eq_pow_finrank
    {p : ℕ} [Fact p.Prime] {V : Type*} [AddCommGroup V] [Module (ZMod p) V] [Finite V]
    (K : Type*) [Field K] [Algebra (ZMod p) K]
    {W : Type*} [AddCommGroup W] [Module K W] [Module (ZMod p) W] [IsScalarTower (ZMod p) K W]
    (Θ : V →ₗ[ZMod p] W)
    (hcard : Nat.card V = p ^ Module.finrank K (Submodule.span K (Set.range Θ))) :
    ∃ e : K ⊗[ZMod p] V ≃ₗ[K] Submodule.span K (Set.range Θ),
      ∀ (c : K) (v : V), (e (c ⊗ₜ[ZMod p] v) : W) = c • Θ v := by p2m_exact_reverting @_root_.P2MW.S_TensorProduct_exists_linearEquiv_span_range_apply_tmul_of_natCard_eq_pow_finrank.solution

end
