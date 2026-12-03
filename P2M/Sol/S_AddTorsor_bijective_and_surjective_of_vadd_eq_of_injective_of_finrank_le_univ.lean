import Mathlib.Algebra.Category.MonCat.FilteredColimits
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Analysis.CStarAlgebra.Classes
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.SpecialFunctions.Bernstein
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Nat.Choose.Multinomial
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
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
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Limits.Filtered
import Mathlib.CategoryTheory.Limits.Preserves.Filtered
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.List.ToFinsupp
import Mathlib.Data.Nat.Factorial.DoubleFactorial
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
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
import Mathlib.Order.Category.PartOrd
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Polynomial.Bernstein
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.Topology.Algebra.NonUnitalStarAlgebra
import Mathlib.Topology.Algebra.StarSubalgebra
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.ContinuousMap.Polynomial
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_AddTorsor_bijective_and_surjective_of_vadd_eq_of_injective_of_finrank_le_univ

set_option autoImplicit false

universe u v w x y

theorem solution
    {k : Type u} [Field k]
    {V : Type v} [AddCommGroup V] [Module k V] {W : Type w} [AddCommGroup W] [Module k W] [FiniteDimensional k W]
    (τ : V →ₗ[k] W)
    {LA : Type x} [AddTorsor V LA] {LG : Type y} [AddAction W LG] [AddAction.IsPretransitive W LG]
    (f : LA → LG) (hf : ∀ (v : V) (a : LA), f (v +ᵥ a) = τ v +ᵥ f a) (hinj : Function.Injective f)
    (U : Submodule k V) [FiniteDimensional k ↥U] (hdim : Module.finrank k W ≤ Module.finrank k ↥U) :
    Function.Bijective τ ∧ Function.Surjective f := by
  classical
  obtain ⟨a⟩ := (AddTorsor.nonempty : Nonempty LA)

  have hτinj : Function.Injective τ := by
    intro v₁ v₂ h
    have : f (v₁ +ᵥ a) = f (v₂ +ᵥ a) := by rw [hf, hf, h]
    exact vadd_right_cancel a (hinj this)

  have hτsurj : Function.Surjective τ := by
    let τU : ↥U →ₗ[k] W := τ.comp U.subtype
    have hτU : Function.Injective τU := hτinj.comp Subtype.val_injective
    have h1 : Module.finrank k ↥(LinearMap.range τU) = Module.finrank k ↥U := LinearMap.finrank_range_of_inj hτU
    have h2 : Module.finrank k ↥(LinearMap.range τU) ≤ Module.finrank k W := Submodule.finrank_le _
    have htop : LinearMap.range τU = ⊤ := Submodule.eq_top_of_finrank_eq (le_antisymm h2 (by rw [h1]; exact hdim))
    intro w
    have hw : w ∈ LinearMap.range τU := by rw [htop]; exact Submodule.mem_top
    obtain ⟨u, hu⟩ := hw
    exact ⟨(u : V), hu⟩
  refine ⟨⟨hτinj, hτsurj⟩, ?_⟩
  intro x
  obtain ⟨w, hw⟩ := AddAction.IsPretransitive.exists_vadd_eq (M := W) (f a) x
  obtain ⟨v, rfl⟩ := hτsurj w
  exact ⟨v +ᵥ a, by rw [hf, hw]⟩

end S_AddTorsor_bijective_and_surjective_of_vadd_eq_of_injective_of_finrank_le_univ
end P2MW

-- merged from Theorems/Thm_AddTorsor_bijective_and_surjective_of_vadd_eq_of_injective_of_finrank_le_univ.lean
section
set_option autoImplicit false

universe u v w x y

theorem AddTorsor.bijective_and_surjective_of_vadd_eq_of_injective_of_finrank_le_univ
    {k : Type u} [Field k]
    {V : Type v} [AddCommGroup V] [Module k V] {W : Type w} [AddCommGroup W] [Module k W] [FiniteDimensional k W]
    (τ : V →ₗ[k] W)
    {LA : Type x} [AddTorsor V LA] {LG : Type y} [AddAction W LG] [AddAction.IsPretransitive W LG]
    (f : LA → LG) (hf : ∀ (v : V) (a : LA), f (v +ᵥ a) = τ v +ᵥ f a) (hinj : Function.Injective f)
    (U : Submodule k V) [FiniteDimensional k ↥U] (hdim : Module.finrank k W ≤ Module.finrank k ↥U) :
    Function.Bijective τ ∧ Function.Surjective f := by p2m_exact_reverting @_root_.P2MW.S_AddTorsor_bijective_and_surjective_of_vadd_eq_of_injective_of_finrank_le_univ.solution

end
