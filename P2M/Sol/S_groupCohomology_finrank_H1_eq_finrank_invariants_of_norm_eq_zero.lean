import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.ModuleCat.Presheaf.EpiMono
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Quandle
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicGeometry.Scheme
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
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
import Mathlib.GroupTheory.SpecificGroups.KleinFour
import Mathlib.ModelTheory.Order
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Coinduced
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
import Mathlib.Algebra.Category.ModuleCat.Presheaf.Colimits
import Mathlib.Algebra.Category.ModuleCat.Presheaf.Limits
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.Spec
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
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
import Mathlib.Order.CountableDenseLinearOrder
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RepresentationTheory.Homological.GroupCohomology.Basic
import Mathlib.RepresentationTheory.Invariants
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.LinearMapCompletion
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree

namespace P2MW.S_groupCohomology_finrank_H1_eq_finrank_invariants_of_norm_eq_zero

universe u

namespace W2TD
open groupCohomology
open CategoryTheory Finset Module

namespace groupCohomology

section Cyclic

variable {k G : Type u} [CommRing k] [Group G] {A : Rep k G}

private noncomputable def pSum (A : Rep k G) (g : G) (m : ℕ) : Module.End k A :=
  ∑ i ∈ Finset.range m, A.ρ (g ^ i)

private lemma pSum_apply (g : G) (m : ℕ) (x : A) :
    pSum A g m x = ∑ i ∈ Finset.range m, A.ρ (g ^ i) x :=
  LinearMap.sum_apply _ _ _

private lemma pSum_zero_apply (g : G) (x : A) : pSum A g 0 x = 0 := by
  simp [pSum_apply]

private lemma pSum_one_apply (g : G) (x : A) : pSum A g 1 x = x := by
  simp [pSum_apply]

private lemma pSum_succ_apply (g : G) (m : ℕ) (x : A) :
    pSum A g (m + 1) x = A.ρ (g ^ m) x + pSum A g m x := by
  simp only [pSum_apply, Finset.sum_range_succ]
  exact add_comm _ _

private lemma pSum_add_apply (g : G) (m n : ℕ) (x : A) :
    pSum A g (m + n) x = pSum A g m x + A.ρ (g ^ m) (pSum A g n x) := by
  simp only [pSum_apply, Finset.sum_range_add, map_sum]
  congr 1
  exact Finset.sum_congr rfl fun i _ => by rw [pow_add, map_mul, Module.End.mul_apply]

private lemma exists_pow_eq [Finite G] {g : G} (hg : ∀ x, x ∈ Subgroup.zpowers g) (q : G) :
    ∃ m : ℕ, g ^ m = q :=
  (isOfFinOrder_of_finite g).mem_powers_iff_mem_zpowers.2 (hg q)

private lemma cocycles₁_apply_pow (f : cocycles₁ A) (g : G) (m : ℕ) :
    f (g ^ m) = pSum A g m (f g) := by
  induction m with
  | zero => rw [pow_zero, pSum_zero_apply]; exact cocycles₁_map_one f
  | succ m ih =>
      rw [pow_succ, (mem_cocycles₁_iff (⇑f)).1 f.2 (g ^ m) g, ih, pSum_succ_apply]

variable [Fintype G]

private lemma pSum_card_apply (g : G) (hg : ∀ x, x ∈ Subgroup.zpowers g) (x : A) :
    pSum A g (Fintype.card G) x = A.ρ.norm x := by
  have hord : orderOf g = Fintype.card G := by
    rw [orderOf_eq_card_of_forall_mem_zpowers hg, Nat.card_eq_fintype_card]
  rw [pSum_apply, Representation.norm, LinearMap.sum_apply]
  refine Finset.sum_bij (fun i _ => g ^ i) (fun i _ => Finset.mem_univ _) ?_ ?_ ?_
  · intro i hi j hj hij
    exact pow_injOn_Iio_orderOf (by simpa [hord] using Finset.mem_range.1 hi)
      (by simpa [hord] using Finset.mem_range.1 hj) hij
  · intro y _
    obtain ⟨m, hm⟩ := exists_pow_eq hg y
    refine ⟨m % Fintype.card G, Finset.mem_range.2 (Nat.mod_lt _ Fintype.card_pos), ?_⟩
    show g ^ (m % Fintype.card G) = y
    rw [← hord, pow_mod_orderOf]
    exact hm
  · exact fun i _ => rfl

variable (A) in

lemma norm_cocycles₁_apply_self {g : G} (hg : ∀ x, x ∈ Subgroup.zpowers g)
    (f : cocycles₁ A) : A.ρ.norm (f g) = 0 := by
  rw [← pSum_card_apply g hg, ← cocycles₁_apply_pow f g, pow_card_eq_one]
  exact cocycles₁_map_one f

private lemma pSum_card_mul_apply (g : G) (hg : ∀ x, x ∈ Subgroup.zpowers g) {x : A}
    (hx : A.ρ.norm x = 0) (j : ℕ) : pSum A g (Fintype.card G * j) x = 0 := by
  induction j with
  | zero => exact pSum_zero_apply g x
  | succ j ih =>
      rw [Nat.mul_succ, pSum_add_apply, ih, zero_add, pSum_card_apply g hg, hx, map_zero]

private lemma pSum_apply_eq_of_pow_eq (g : G) (hg : ∀ x, x ∈ Subgroup.zpowers g) {x : A}
    (hx : A.ρ.norm x = 0) {m m' : ℕ} (h : g ^ m = g ^ m') :
    pSum A g m x = pSum A g m' x := by
  have hord : orderOf g = Fintype.card G := by
    rw [orderOf_eq_card_of_forall_mem_zpowers hg, Nat.card_eq_fintype_card]
  have key : ∀ l : ℕ, pSum A g l x = pSum A g (l % Fintype.card G) x := by
    intro l
    conv_lhs => rw [← Nat.mod_add_div l (Fintype.card G)]
    rw [pSum_add_apply, pSum_card_mul_apply g hg hx, map_zero, add_zero]
  have hmod : m % Fintype.card G = m' % Fintype.card G := by
    rw [← hord]; exact pow_inj_mod.1 h
  rw [key m, key m', hmod]

private noncomputable def cocycleOfKerNorm (g : G) (hg : ∀ x, x ∈ Subgroup.zpowers g)
    (x : A) (hx : A.ρ.norm x = 0) : cocycles₁ A := by
  refine ⟨fun q => pSum A g (exists_pow_eq hg q).choose x, (mem_cocycles₁_iff _).2
    fun q₁ q₂ => ?_⟩
  have h12 : g ^ ((exists_pow_eq hg q₁).choose + (exists_pow_eq hg q₂).choose) = q₁ * q₂ := by
    rw [pow_add, (exists_pow_eq hg q₁).choose_spec, (exists_pow_eq hg q₂).choose_spec]
  rw [pSum_apply_eq_of_pow_eq g hg hx ((exists_pow_eq hg (q₁ * q₂)).choose_spec.trans
    h12.symm), pSum_add_apply, (exists_pow_eq hg q₁).choose_spec, add_comm]

private lemma cocycleOfKerNorm_apply (g : G) (hg : ∀ x, x ∈ Subgroup.zpowers g)
    (x : A) (hx : A.ρ.norm x = 0) {m : ℕ} {q : G} (hq : g ^ m = q) :
    cocycleOfKerNorm g hg x hx q = pSum A g m x :=
  pSum_apply_eq_of_pow_eq g hg hx ((exists_pow_eq hg q).choose_spec.trans hq.symm)

variable (A) in

noncomputable def cocycles₁EquivKerNorm {g : G} (hg : ∀ x, x ∈ Subgroup.zpowers g) :
    cocycles₁ A ≃ₗ[k] LinearMap.ker A.ρ.norm where
  toFun f := ⟨f g, norm_cocycles₁_apply_self A hg f⟩
  map_add' _ _ := rfl
  map_smul' _ _ := rfl
  invFun x := cocycleOfKerNorm g hg x.1 x.2
  left_inv f := by
    ext q
    obtain ⟨m, hm⟩ := exists_pow_eq hg q
    rw [cocycleOfKerNorm_apply g hg _ _ hm, ← cocycles₁_apply_pow f g m, hm]
  right_inv x := Subtype.ext <|
    (cocycleOfKerNorm_apply g hg x.1 x.2 (pow_one g)).trans (pSum_one_apply g x.1)

variable (A) in

lemma finrank_cocycles₁_of_forall_mem_zpowers {g : G} (hg : ∀ x, x ∈ Subgroup.zpowers g) :
    finrank k (cocycles₁ A) = finrank k (LinearMap.ker A.ρ.norm) :=
  (cocycles₁EquivKerNorm A hg).finrank_eq

end Cyclic

section DimensionCount

variable {k G : Type u} [Field k] [Group G] (A : Rep k G)

lemma finrank_coboundaries₁_add_finrank_invariants [FiniteDimensional k A] :
    finrank k (coboundaries₁ A) + finrank k A.ρ.invariants = finrank k A := by
  rw [coboundaries₁, ← d₀₁_ker_eq_invariants]
  exact LinearMap.finrank_range_add_finrank_ker (d₀₁ A).hom

scoped instance [Finite G] [FiniteDimensional k A] : FiniteDimensional k (cocycles₁ A) := by
  have : FiniteDimensional k (G → A) := Module.Finite.pi
  exact FiniteDimensional.finiteDimensional_submodule (cocycles₁ A)

scoped instance [Finite G] [FiniteDimensional k A] : FiniteDimensional k (H1 A) :=
  Module.Finite.of_surjective (ModuleCat.Hom.hom (H1π A))
    ((ModuleCat.epi_iff_surjective _).1 inferInstance)

lemma finrank_H1_add_finrank_coboundaries₁ [Finite G] [FiniteDimensional k A] :
    finrank k (H1 A) + finrank k (coboundaries₁ A) = finrank k (cocycles₁ A) := by
  have h1 := LinearMap.finrank_range_add_finrank_ker (ModuleCat.Hom.hom (H1π A))
  rw [LinearMap.range_eq_top.2 ((ModuleCat.epi_iff_surjective _).1 inferInstance),
    finrank_top] at h1
  have hker : LinearMap.ker (ModuleCat.Hom.hom (H1π A)) =
      Submodule.comap (cocycles₁ A).subtype (coboundaries₁ A) := by
    ext f
    rw [LinearMap.mem_ker, Submodule.mem_comap]
    exact H1π_eq_zero_iff f
  rw [hker, (Submodule.comapSubtypeEquivOfLe (coboundaries₁_le_cocycles₁ A)).finrank_eq] at h1
  exact h1

theorem finrank_H1_add_finrank_range_norm [Fintype G] [FiniteDimensional k A]
    {g : G} (hg : ∀ x, x ∈ Subgroup.zpowers g) :
    finrank k (H1 A) + finrank k (LinearMap.range A.ρ.norm) = finrank k A.ρ.invariants := by
  have h1 := finrank_H1_add_finrank_coboundaries₁ A
  have h2 := finrank_coboundaries₁_add_finrank_invariants A
  have h3 := finrank_cocycles₁_of_forall_mem_zpowers A hg
  have h4 := LinearMap.finrank_range_add_finrank_ker A.ρ.norm
  omega

theorem finrank_H1_eq_finrank_invariants_of_norm_eq_zero [Fintype G] [FiniteDimensional k A]
    {g : G} (hg : ∀ x, x ∈ Subgroup.zpowers g) (hN : A.ρ.norm = 0) :
    finrank k (H1 A) = finrank k A.ρ.invariants := by
  have h := finrank_H1_add_finrank_range_norm A hg
  rw [hN, LinearMap.range_zero, finrank_bot] at h
  omega

end DimensionCount

end groupCohomology
p2m_reactivate "P2MW.S_groupCohomology_finrank_H1_eq_finrank_invariants_of_norm_eq_zero.W2TD.groupCohomology"
end W2TD
p2m_reactivate "P2MW.S_groupCohomology_finrank_H1_eq_finrank_invariants_of_norm_eq_zero.W2TD.groupCohomology P2MW.S_groupCohomology_finrank_H1_eq_finrank_invariants_of_norm_eq_zero.W2TD"

namespace W2LB
open groupCohomology
open CategoryTheory Module

namespace groupCohomology

section CyclicEngine

variable {k G : Type u} [CommRing k] [CommGroup G] [Fintype G]

end CyclicEngine
p2m_reactivate "P2MW.S_groupCohomology_finrank_H1_eq_finrank_invariants_of_norm_eq_zero.W2TD.groupCohomology P2MW.S_groupCohomology_finrank_H1_eq_finrank_invariants_of_norm_eq_zero.W2TD"

end groupCohomology
p2m_reactivate "P2MW.S_groupCohomology_finrank_H1_eq_finrank_invariants_of_norm_eq_zero.W2TD.groupCohomology P2MW.S_groupCohomology_finrank_H1_eq_finrank_invariants_of_norm_eq_zero.W2TD"
end W2LB
p2m_reactivate "P2MW.S_groupCohomology_finrank_H1_eq_finrank_invariants_of_norm_eq_zero.W2TD.groupCohomology P2MW.S_groupCohomology_finrank_H1_eq_finrank_invariants_of_norm_eq_zero.W2TD"

open CategoryTheory Module groupCohomology

theorem solution
    {k G : Type u} [Field k] [Group G] (A : Rep k G) [Fintype G] [FiniteDimensional k A]
    {g : G} (hg : ∀ x, x ∈ Subgroup.zpowers g) (hN : A.ρ.norm = 0) :
    finrank k (groupCohomology.H1 A) = finrank k A.ρ.invariants :=
  W2TD.groupCohomology.finrank_H1_eq_finrank_invariants_of_norm_eq_zero A hg hN

end S_groupCohomology_finrank_H1_eq_finrank_invariants_of_norm_eq_zero
end P2MW

-- merged from Theorems/Thm_groupCohomology_finrank_H1_eq_finrank_invariants_of_norm_eq_zero.lean
section
universe u

open CategoryTheory Module
theorem groupCohomology.finrank_H1_eq_finrank_invariants_of_norm_eq_zero
    {k G : Type u} [Field k] [Group G] (A : Rep k G) [Fintype G] [FiniteDimensional k A]
    {g : G} (hg : ∀ x, x ∈ Subgroup.zpowers g) (hN : A.ρ.norm = 0) :
    finrank k (groupCohomology.H1 A) = finrank k A.ρ.invariants := by p2m_exact_reverting @_root_.P2MW.S_groupCohomology_finrank_H1_eq_finrank_invariants_of_norm_eq_zero.solution

end
