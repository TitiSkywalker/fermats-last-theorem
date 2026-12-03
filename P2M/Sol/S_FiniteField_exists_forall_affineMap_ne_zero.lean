import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Quandle
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Scheme
import Mathlib.AlgebraicTopology.FundamentalGroupoid.SimplyConnected
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Limits.Sifted
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.GroupTheory.SpecificGroups.KleinFour
import Mathlib.ModelTheory.Order
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.ModularForms.LevelOne.DimensionFormula
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Invariants
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PicardGroup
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
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.Spec
import Mathlib.AlgebraicTopology.FundamentalGroupoid.FundamentalGroup
import Mathlib.AlgebraicTopology.FundamentalGroupoid.InducedMaps
import Mathlib.AlgebraicTopology.FundamentalGroupoid.PUnit
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.CategoryTheory.Limits.IsConnected
import Mathlib.CategoryTheory.Limits.Preserves.Bifunctor
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.Closed.Types
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.ExternalProduct.Basic
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Monoidal.Limits.Preserves
import Mathlib.CategoryTheory.Monoidal.Skeleton
import Mathlib.CategoryTheory.Products.Associator
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Computability.TuringMachine.StackTuringMachine
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.LinearAlgebra.LinearDisjoint
import Mathlib.ModelTheory.Complexity
import Mathlib.ModelTheory.Fraisse
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.ModularForms.CuspFormSubmodule
import Mathlib.NumberTheory.ModularForms.Discriminant
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Category.PartOrd
import Mathlib.Order.CountableDenseLinearOrder
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RepresentationTheory.FDRep
import Mathlib.RepresentationTheory.Rep.Res
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.AssociatedPrime.Finiteness
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.UniqueFactorizationDomain.ClassGroup
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_FiniteField_exists_forall_affineMap_ne_zero

set_option autoImplicit false

namespace FiniteField
p2m_export "FiniteField" "card"
p2m_open "FiniteField"

variable {𝔽 : Type*} [Field 𝔽] [Fintype 𝔽]

theorem card_zeroSet_le {n : ℕ} (hn : 0 < n) {V : Type*} [AddCommGroup V] [Module 𝔽 V]
    (φ : (Fin n → 𝔽) →ᵃ[𝔽] V) (hφ : ∃ x, φ x ≠ 0) [DecidablePred fun x : Fin n → 𝔽 => φ x = 0] :
    (Finset.univ.filter fun x : Fin n → 𝔽 => φ x = 0).card ≤ Fintype.card 𝔽 ^ (n - 1) := by
  classical
  by_cases hZ : (Finset.univ.filter fun x : Fin n → 𝔽 => φ x = 0) = ∅
  · rw [hZ, Finset.card_empty]; exact Nat.zero_le _
  obtain ⟨x₀, hx₀⟩ := Finset.nonempty_iff_ne_empty.mpr hZ
  simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hx₀

  let K : Submodule 𝔽 (Fin n → 𝔽) := LinearMap.ker φ.linear
  have hmem : ∀ x, φ x = 0 ↔ x - x₀ ∈ K := fun x => by
    change φ x = 0 ↔ φ.linear (x - x₀) = 0
    have h := φ.linearMap_vsub x x₀
    simp only [vsub_eq_sub] at h
    rw [h, hx₀, sub_zero]
  have hK : K ≠ ⊤ := by
    intro htop
    obtain ⟨x, hx⟩ := hφ
    exact hx ((hmem x).mpr (htop ▸ Submodule.mem_top))
  have hlt : Module.finrank 𝔽 K < n := by
    have := Submodule.finrank_lt hK
    simpa using this

  have hcard : (Finset.univ.filter fun x : Fin n → 𝔽 => φ x = 0).card ≤ Fintype.card K := by
    rw [← Fintype.card_coe]
    refine Fintype.card_le_of_injective
      (fun x => ⟨x.1 - x₀, (hmem x.1).mp ((Finset.mem_filter.mp x.2).2)⟩) ?_
    intro a b h
    have : a.1 - x₀ = b.1 - x₀ := congrArg Subtype.val h
    exact Subtype.ext (sub_left_injective this)
  calc (Finset.univ.filter fun x : Fin n → 𝔽 => φ x = 0).card ≤ Fintype.card K := hcard
    _ = Fintype.card 𝔽 ^ Module.finrank 𝔽 K := Module.card_eq_pow_finrank (K := 𝔽) (V := K)
    _ ≤ Fintype.card 𝔽 ^ (n - 1) := Nat.pow_le_pow_right Fintype.card_pos (by omega)

end FiniteField

open _root_.FiniteField _root_.P2MW.S_FiniteField_exists_forall_affineMap_ne_zero.FiniteField in

theorem solution
    {𝔽 : Type*} [Field 𝔽] [Fintype 𝔽] {n : ℕ} {ι : Type*} [Fintype ι]
    {V : ι → Type*} [∀ j, AddCommGroup (V j)] [∀ j, Module 𝔽 (V j)]
    (φ : ∀ j, (Fin n → 𝔽) →ᵃ[𝔽] V j) (hφ : ∀ j, ∃ x, φ j x ≠ 0)
    (hm : Fintype.card ι < Fintype.card 𝔽) :
    ∃ x, ∀ j, φ j x ≠ 0 := by
  classical
  rcases Nat.eq_zero_or_pos n with rfl | hn
  ·
    refine ⟨fun i => i.elim0, fun j => ?_⟩
    obtain ⟨x, hx⟩ := hφ j
    rwa [Subsingleton.elim x (fun i => i.elim0)] at hx
  by_contra hcon
  push Not at hcon

  have hcover : (Finset.univ : Finset (Fin n → 𝔽)) ⊆
      Finset.univ.biUnion fun j => Finset.univ.filter fun x : Fin n → 𝔽 => φ j x = 0 := by
    intro x _
    obtain ⟨j, hj⟩ := hcon x
    exact Finset.mem_biUnion.mpr ⟨j, Finset.mem_univ j, by simpa using hj⟩
  have h1 : Fintype.card 𝔽 ^ n ≤ Fintype.card ι * Fintype.card 𝔽 ^ (n - 1) := by
    calc Fintype.card 𝔽 ^ n = (Finset.univ : Finset (Fin n → 𝔽)).card := by simp
      _ ≤ (Finset.univ.biUnion fun j => Finset.univ.filter fun x : Fin n → 𝔽 => φ j x = 0).card :=
          Finset.card_le_card hcover
      _ ≤ ∑ j, (Finset.univ.filter fun x : Fin n → 𝔽 => φ j x = 0).card := Finset.card_biUnion_le
      _ ≤ ∑ _j : ι, Fintype.card 𝔽 ^ (n - 1) := Finset.sum_le_sum fun j _ => card_zeroSet_le hn (φ j) (hφ j)
      _ = Fintype.card ι * Fintype.card 𝔽 ^ (n - 1) := by simp
  have h2 : Fintype.card ι * Fintype.card 𝔽 ^ (n - 1) < Fintype.card 𝔽 * Fintype.card 𝔽 ^ (n - 1) :=
    Nat.mul_lt_mul_of_pos_right hm (pow_pos Fintype.card_pos _)
  have h3 : Fintype.card 𝔽 * Fintype.card 𝔽 ^ (n - 1) = Fintype.card 𝔽 ^ n := by
    rw [← pow_succ']; congr 1; omega
  omega

end S_FiniteField_exists_forall_affineMap_ne_zero
end P2MW

-- merged from Theorems/Thm_FiniteField_exists_forall_affineMap_ne_zero.lean
section
set_option autoImplicit false

theorem FiniteField.exists_forall_affineMap_ne_zero
    {𝔽 : Type*} [Field 𝔽] [Fintype 𝔽] {n : ℕ} {ι : Type*} [Fintype ι]
    {V : ι → Type*} [∀ j, AddCommGroup (V j)] [∀ j, Module 𝔽 (V j)]
    (φ : ∀ j, (Fin n → 𝔽) →ᵃ[𝔽] V j) (hφ : ∀ j, ∃ x, φ j x ≠ 0)
    (hm : Fintype.card ι < Fintype.card 𝔽) :
    ∃ x, ∀ j, φ j x ≠ 0 := by p2m_exact_reverting @_root_.P2MW.S_FiniteField_exists_forall_affineMap_ne_zero.solution

end
