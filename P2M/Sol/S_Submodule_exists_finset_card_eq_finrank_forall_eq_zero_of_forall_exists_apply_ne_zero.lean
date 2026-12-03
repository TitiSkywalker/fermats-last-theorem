import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Quandle
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Limits.Sifted
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.ModelTheory.Order
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.SuccPred.Tree
import Mathlib.RepresentationTheory.Invariants
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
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
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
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
import Mathlib.CategoryTheory.Products.Associator
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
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
import Mathlib.Order.Category.PartOrd
import Mathlib.Order.CountableDenseLinearOrder
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RepresentationTheory.FDRep
import Mathlib.RepresentationTheory.Rep.Res
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.Smooth.Flat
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

namespace P2MW.S_Submodule_exists_finset_card_eq_finrank_forall_eq_zero_of_forall_exists_apply_ne_zero

set_option autoImplicit false

namespace P2mTWSel

open Module

variable {k : Type*} [Field k] {V : Type*} [AddCommGroup V] [Module k V]
  {ι : Type*} {W : ι → Type*} [∀ i, AddCommGroup (W i)] [∀ i, Module k (W i)]

def K (f : ∀ i, V →ₗ[k] W i) (D : Submodule k V) (Q : Finset ι) : Submodule k V :=
  D ⊓ ⨅ i ∈ Q, LinearMap.ker (f i)

lemma mem_K {f : ∀ i, V →ₗ[k] W i} {D : Submodule k V} {Q : Finset ι} {ψ : V} :
    ψ ∈ K f D Q ↔ ψ ∈ D ∧ ∀ i ∈ Q, f i ψ = 0 := by
  simp [K, Submodule.mem_inf, Submodule.mem_iInf, LinearMap.mem_ker]

lemma K_le (f : ∀ i, V →ₗ[k] W i) (D : Submodule k V) (Q : Finset ι) : K f D Q ≤ D :=
  inf_le_left

lemma K_anti (f : ∀ i, V →ₗ[k] W i) (D : Submodule k V) {Q Q' : Finset ι} (h : Q ⊆ Q') :
    K f D Q' ≤ K f D Q := by
  intro ψ hψ
  rw [mem_K] at hψ ⊢
  exact ⟨hψ.1, fun i hi => hψ.2 i (h hi)⟩

lemma K_empty (f : ∀ i, V →ₗ[k] W i) (D : Submodule k V) : K f D ∅ = D := by
  ext ψ; simp [mem_K]

scoped instance (f : ∀ i, V →ₗ[k] W i) (D : Submodule k V) [FiniteDimensional k D] (Q : Finset ι) :
    FiniteDimensional k (K f D Q) :=
  Submodule.finiteDimensional_of_le (K_le f D Q)

lemma exists_kill [DecidableEq ι] (f : ∀ i, V →ₗ[k] W i) (D : Submodule k V)
    [FiniteDimensional k D] (good : Set ι)
    (hkill : ∀ ψ ∈ D, ψ ≠ 0 → ∀ T : Finset ι, ∃ i ∈ good, i ∉ T ∧ f i ψ ≠ 0)
    (T₀ : Finset ι) :
    ∀ d : ℕ, ∀ Q : Finset ι, ↑Q ⊆ good → Disjoint Q T₀ → finrank k (K f D Q) ≤ d →
      ∃ Q' : Finset ι, Q ⊆ Q' ∧ ↑Q' ⊆ good ∧ Disjoint Q' T₀ ∧ K f D Q' = ⊥ ∧
        Q'.card ≤ Q.card + finrank k (K f D Q) := by
  intro d
  induction d with
  | zero =>
    intro Q hQ hQT hd
    refine ⟨Q, subset_rfl, hQ, hQT, ?_, by omega⟩
    exact Submodule.finrank_eq_zero.mp (Nat.le_zero.mp hd)
  | succ d ih =>
    intro Q hQ hQT hd
    by_cases hbot : K f D Q = ⊥
    · exact ⟨Q, subset_rfl, hQ, hQT, hbot, by omega⟩
    obtain ⟨ψ, hψK, hψ0⟩ := (Submodule.ne_bot_iff _).mp hbot
    have hψD : ψ ∈ D := K_le f D Q hψK
    obtain ⟨i, higood, hiT, hiψ⟩ := hkill ψ hψD hψ0 (Q ∪ T₀)
    rw [Finset.mem_union, not_or] at hiT
    have hlt : K f D (insert i Q) < K f D Q := by
      refine lt_of_le_of_ne (K_anti f D (Finset.subset_insert i Q)) ?_
      intro heq
      have : ψ ∈ K f D (insert i Q) := heq ▸ hψK
      exact hiψ ((mem_K.mp this).2 i (Finset.mem_insert_self i Q))
    have hfin : finrank k (K f D (insert i Q)) < finrank k (K f D Q) :=
      Submodule.finrank_lt_finrank_of_lt hlt
    have hgood' : (↑(insert i Q) : Set ι) ⊆ good := by
      rw [Finset.coe_insert]
      exact Set.insert_subset higood hQ
    have hdisj' : Disjoint (insert i Q) T₀ := by
      rw [Finset.disjoint_insert_left]
      exact ⟨hiT.2, hQT⟩
    obtain ⟨Q', hQQ', hQ'good, hQ'T, hQ'bot, hcard⟩ :=
      ih (insert i Q) hgood' hdisj' (by omega)
    refine ⟨Q', (Finset.subset_insert i Q).trans hQQ', hQ'good, hQ'T, hQ'bot, ?_⟩
    have hci : (insert i Q).card = Q.card + 1 := Finset.card_insert_of_notMem hiT.1
    omega

lemma exists_pad [DecidableEq ι] (good : Set ι) (hpad : ∀ T : Finset ι, ∃ i ∈ good, i ∉ T)
    (T₀ : Finset ι) :
    ∀ m : ℕ, ∀ Q : Finset ι, ↑Q ⊆ good → Disjoint Q T₀ →
      ∃ Q' : Finset ι, Q ⊆ Q' ∧ ↑Q' ⊆ good ∧ Disjoint Q' T₀ ∧ Q'.card = Q.card + m := by
  intro m
  induction m with
  | zero => exact fun Q hQ hQT => ⟨Q, subset_rfl, hQ, hQT, by omega⟩
  | succ m ih =>
    intro Q hQ hQT
    obtain ⟨i, higood, hiT⟩ := hpad (Q ∪ T₀)
    rw [Finset.mem_union, not_or] at hiT
    have hgood' : (↑(insert i Q) : Set ι) ⊆ good := by
      rw [Finset.coe_insert]
      exact Set.insert_subset higood hQ
    have hdisj' : Disjoint (insert i Q) T₀ := by
      rw [Finset.disjoint_insert_left]
      exact ⟨hiT.2, hQT⟩
    obtain ⟨Q', hQQ', hQ'good, hQ'T, hcard⟩ := ih (insert i Q) hgood' hdisj'
    refine ⟨Q', (Finset.subset_insert i Q).trans hQQ', hQ'good, hQ'T, ?_⟩
    rw [hcard, Finset.card_insert_of_notMem hiT.1]
    omega

theorem main (f : ∀ i, V →ₗ[k] W i) (D : Submodule k V) [FiniteDimensional k D]
    (good : Set ι)
    (hpad : ∀ T : Finset ι, ∃ i ∈ good, i ∉ T)
    (hkill : ∀ ψ ∈ D, ψ ≠ 0 → ∀ T : Finset ι, ∃ i ∈ good, i ∉ T ∧ f i ψ ≠ 0)
    (T₀ : Finset ι) :
    ∃ Q : Finset ι, ↑Q ⊆ good ∧ Disjoint Q T₀ ∧ Q.card = Module.finrank k D ∧
      ∀ ψ ∈ D, (∀ i ∈ Q, f i ψ = 0) → ψ = 0 := by
  classical

  have hK0 : finrank k (K f D ∅) = finrank k D := by rw [K_empty]
  obtain ⟨Q₁, -, hQ₁good, hQ₁T, hQ₁bot, hcard₁⟩ :=
    exists_kill f D good hkill T₀ (finrank k D) ∅ (by simp)
      (Finset.disjoint_empty_left T₀) hK0.le
  rw [Finset.card_empty, zero_add, hK0] at hcard₁

  obtain ⟨Q, hQ₁Q, hQgood, hQT, hcard⟩ :=
    exists_pad good hpad T₀ (finrank k D - Q₁.card) Q₁ hQ₁good hQ₁T
  refine ⟨Q, hQgood, hQT, by omega, ?_⟩
  intro ψ hψD hψ
  have hmem : ψ ∈ K f D Q := mem_K.mpr ⟨hψD, hψ⟩
  have : ψ ∈ K f D Q₁ := K_anti f D hQ₁Q hmem
  rw [hQ₁bot] at this
  exact (Submodule.mem_bot k).mp this

end P2mTWSel
p2m_reactivate "P2MW.S_Submodule_exists_finset_card_eq_finrank_forall_eq_zero_of_forall_exists_apply_ne_zero.P2mTWSel"

theorem solution
    {k : Type*} [Field k] {V : Type*} [AddCommGroup V] [Module k V]
    {ι : Type*} {W : ι → Type*} [∀ i, AddCommGroup (W i)] [∀ i, Module k (W i)]
    (f : ∀ i, V →ₗ[k] W i) (D : Submodule k V) [FiniteDimensional k D]
    (good : Set ι)
    (hpad : ∀ T : Finset ι, ∃ i ∈ good, i ∉ T)
    (hkill : ∀ ψ ∈ D, ψ ≠ 0 → ∀ T : Finset ι, ∃ i ∈ good, i ∉ T ∧ f i ψ ≠ 0)
    (T₀ : Finset ι) :
    ∃ Q : Finset ι, ↑Q ⊆ good ∧ Disjoint Q T₀ ∧ Q.card = Module.finrank k D ∧
      ∀ ψ ∈ D, (∀ i ∈ Q, f i ψ = 0) → ψ = 0 :=
  P2mTWSel.main f D good hpad hkill T₀

end S_Submodule_exists_finset_card_eq_finrank_forall_eq_zero_of_forall_exists_apply_ne_zero
end P2MW

-- merged from Theorems/Thm_Submodule_exists_finset_card_eq_finrank_forall_eq_zero_of_forall_exists_apply_ne_zero.lean
section
set_option autoImplicit false

theorem Submodule.exists_finset_card_eq_finrank_forall_eq_zero_of_forall_exists_apply_ne_zero
    {k : Type*} [Field k] {V : Type*} [AddCommGroup V] [Module k V]
    {ι : Type*} {W : ι → Type*} [∀ i, AddCommGroup (W i)] [∀ i, Module k (W i)]
    (f : ∀ i, V →ₗ[k] W i) (D : Submodule k V) [FiniteDimensional k D]
    (good : Set ι)
    (hpad : ∀ T : Finset ι, ∃ i ∈ good, i ∉ T)
    (hkill : ∀ ψ ∈ D, ψ ≠ 0 → ∀ T : Finset ι, ∃ i ∈ good, i ∉ T ∧ f i ψ ≠ 0)
    (T₀ : Finset ι) :
    ∃ Q : Finset ι, ↑Q ⊆ good ∧ Disjoint Q T₀ ∧ Q.card = Module.finrank k D ∧
      ∀ ψ ∈ D, (∀ i ∈ Q, f i ψ = 0) → ψ = 0 := by p2m_exact_reverting @_root_.P2MW.S_Submodule_exists_finset_card_eq_finrank_forall_eq_zero_of_forall_exists_apply_ne_zero.solution

end
