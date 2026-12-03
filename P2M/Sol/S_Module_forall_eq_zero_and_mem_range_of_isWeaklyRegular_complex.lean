import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicGeometry.Scheme
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Action.Concrete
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
import Mathlib.GroupTheory.Nilpotent
import Mathlib.ModelTheory.Order
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.Semilat
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.Regular.RegularSequence
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.WittVector.IsPoly
import Mathlib.Tactic.ENatToNat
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
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.PEmptyInstances
import Mathlib.AlgebraicGeometry.Spec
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
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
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
import Mathlib.GroupTheory.Commutator.Finite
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
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Basic
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.Regular.IsSMulRegular
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.WittVector.Basic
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

namespace P2MW.S_Module_forall_eq_zero_and_mem_range_of_isWeaklyRegular_complex

set_option autoImplicit false

universe u v

open TensorProduct
open RingTheory.Sequence Pointwise

namespace AcyclicHelpers

variable {R : Type u} [CommRing R]

theorem reg_zero {M : Type v} [AddCommGroup M] [Module R M] {x : R} (h : IsSMulRegular M x) {m : M}
    (hm : x • m = 0) : m = 0 :=
  h (show x • m = x • 0 by rw [hm, smul_zero])

theorem mem_smul_top {M : Type v} [AddCommGroup M] [Module R M] {x : R} {m : M}
    (h : m ∈ x • (⊤ : Submodule R M)) : ∃ m' : M, x • m' = m := by
  obtain ⟨m', -, hm'⟩ := (Submodule.mem_smul_pointwise_iff_exists m x ⊤).mp h
  exact ⟨m', hm'⟩

theorem smul_mem_smul_top {M : Type v} [AddCommGroup M] [Module R M] (x : R) (m : M) :
    x • m ∈ x • (⊤ : Submodule R M) :=
  Submodule.smul_mem_pointwise_smul m x ⊤ trivial

noncomputable def dBar {K : ℕ → Type v} [∀ i, AddCommGroup (K i)] [∀ i, Module R (K i)]
    (d : ∀ i, K i →ₗ[R] K (i + 1)) (x : R) (i : ℕ) :
    QuotSMulTop x (K i) →ₗ[R] QuotSMulTop x (K (i + 1)) :=
  Submodule.mapQ _ _ (d i) (by
    rintro m hm
    obtain ⟨m', rfl⟩ := mem_smul_top hm
    show d i (x • m') ∈ x • (⊤ : Submodule R (K (i + 1)))
    rw [map_smul]
    exact smul_mem_smul_top x (d i m'))

theorem dBar_mk {K : ℕ → Type v} [∀ i, AddCommGroup (K i)] [∀ i, Module R (K i)]
    (d : ∀ i, K i →ₗ[R] K (i + 1)) (x : R) (i : ℕ) (m : K i) :
    dBar d x i (Submodule.Quotient.mk m) = Submodule.Quotient.mk (d i m) := rfl

theorem core : ∀ (rs : List R) (K : ℕ → Type v) [∀ i, AddCommGroup (K i)] [∀ i, Module R (K i)]
    (d : ∀ i, K i →ₗ[R] K (i + 1)) (_hdd : ∀ i (m : K i), d (i + 1) (d i m) = 0)
    (_hreg : ∀ i, IsWeaklyRegular (K i) rs)
    (_htor0 : 0 < rs.length → ∃ N : ℕ, ∀ r ∈ Ideal.ofList rs ^ N, ∀ z : K 0, d 0 z = 0 → r • z = 0)
    (_htor : ∀ j : ℕ, j + 1 < rs.length → ∃ N : ℕ, ∀ r ∈ Ideal.ofList rs ^ N, ∀ z : K (j + 1),
      d (j + 1) z = 0 → r • z ∈ LinearMap.range (d j)),
    (0 < rs.length → ∀ z : K 0, d 0 z = 0 → z = 0) ∧
    (∀ j : ℕ, j + 1 < rs.length → ∀ z : K (j + 1), d (j + 1) z = 0 → z ∈ LinearMap.range (d j))
  | [] => by
    intro K _ _ d _ _ _ _
    exact ⟨fun h => absurd h (by simp), fun j h => absurd h (by simp)⟩
  | x :: t => by
    intro K _ _ d hdd hreg htor0 htor
    have hlen : (x :: t).length = t.length + 1 := rfl
    have hx : ∀ i, IsSMulRegular (K i) x := fun i => ((isWeaklyRegular_cons_iff (K i) x t).mp (hreg i)).1
    have ht : ∀ i, IsWeaklyRegular (QuotSMulTop x (K i)) t := fun i =>
      ((isWeaklyRegular_cons_iff (K i) x t).mp (hreg i)).2
    have hxI : x ∈ Ideal.ofList (x :: t) := by
      rw [Ideal.ofList_cons]; exact Submodule.mem_sup_left (Ideal.mem_span_singleton_self x)

    have hxk : ∀ (i k : ℕ) (m : K i), x ^ k • m = 0 → m = 0 := by
      intro i k
      induction k with
      | zero => intro m hm; simpa using hm
      | succ k ih => intro m hm; rw [pow_succ, mul_smul] at hm; exact reg_zero (hx i) (ih _ hm)

    have hIle : ∀ a b : ℕ, Ideal.ofList t ^ (a + b) ≤ Ideal.ofList (x :: t) ^ a * Ideal.ofList (x :: t) ^ b := by
      intro a b
      rw [pow_add]
      exact Ideal.mul_mono (Ideal.pow_right_mono (by rw [Ideal.ofList_cons]; exact le_sup_right) _)
        (Ideal.pow_right_mono (by rw [Ideal.ofList_cons]; exact le_sup_right) _)

    have hddb : ∀ (i : ℕ) (m : QuotSMulTop x (K i)), dBar d x (i + 1) (dBar d x i m) = 0 := by
      intro i m
      obtain ⟨m, rfl⟩ := Submodule.Quotient.mk_surjective _ m
      rw [dBar_mk, dBar_mk, hdd, Submodule.Quotient.mk_zero]

    have htorb : ∀ j : ℕ, j + 1 < t.length → ∃ N : ℕ, ∀ r ∈ Ideal.ofList t ^ N,
        ∀ zb : QuotSMulTop x (K (j + 1)), dBar d x (j + 1) zb = 0 → r • zb ∈ LinearMap.range (dBar d x j) := by
      intro j hj
      obtain ⟨N₁, h₁⟩ := htor j (by rw [hlen]; omega)
      obtain ⟨N₂, h₂⟩ := htor (j + 1) (by rw [hlen]; omega)
      refine ⟨N₁ + N₂, fun r hr zb hzb => ?_⟩
      refine Submodule.mul_induction_on (hIle N₁ N₂ hr) (fun s hs r hr => ?_)
        (fun a b ha hb => by rw [add_smul]; exact Submodule.add_mem _ ha hb)
      obtain ⟨b, rfl⟩ := Submodule.Quotient.mk_surjective _ zb
      have hdb : d (j + 1) b ∈ x • (⊤ : Submodule R (K (j + 1 + 1))) := by
        rw [← Submodule.Quotient.mk_eq_zero, ← dBar_mk]; exact hzb
      obtain ⟨c, hc⟩ := mem_smul_top hdb
      have hdc : d (j + 1 + 1) c = 0 := reg_zero (hx _) (by rw [← map_smul, hc, hdd])
      obtain ⟨e, he⟩ := h₂ r hr c hdc
      have hda : d (j + 1) (r • b - x • e) = 0 := by
        rw [map_sub, map_smul, map_smul, he, ← hc, smul_comm, sub_self]
      obtain ⟨f, hf⟩ := h₁ s hs (r • b - x • e) hda
      refine ⟨Submodule.Quotient.mk f, ?_⟩
      rw [dBar_mk, hf, ← Submodule.Quotient.mk_smul, Submodule.Quotient.eq]
      rw [Submodule.mem_smul_pointwise_iff_exists]
      refine ⟨-(s • e), trivial, ?_⟩
      rw [smul_sub, mul_smul, smul_neg, smul_comm s x e]
      abel

    have htor0b : 0 < t.length → ∃ N : ℕ, ∀ r ∈ Ideal.ofList t ^ N,
        ∀ zb : QuotSMulTop x (K 0), dBar d x 0 zb = 0 → r • zb = 0 := by
      intro ht0
      obtain ⟨N₀, h₀⟩ := htor0 (by rw [hlen]; omega)
      obtain ⟨N₁, h₁⟩ := htor 0 (by rw [hlen]; omega)
      refine ⟨N₀ + N₁, fun r hr zb hzb => ?_⟩
      refine Submodule.mul_induction_on (hIle N₀ N₁ hr) (fun s hs r hr => ?_)
        (fun a b ha hb => by rw [add_smul, ha, hb, add_zero])
      obtain ⟨b, rfl⟩ := Submodule.Quotient.mk_surjective _ zb
      have hdb : d 0 b ∈ x • (⊤ : Submodule R (K (0 + 1))) := by
        rw [← Submodule.Quotient.mk_eq_zero, ← dBar_mk]; exact hzb
      obtain ⟨c, hc⟩ := mem_smul_top hdb
      have hdc : d (0 + 1) c = 0 := reg_zero (hx _) (by rw [← map_smul, hc, hdd])
      obtain ⟨e, he⟩ := h₁ r hr c hdc
      have hda : d 0 (r • b - x • e) = 0 := by
        rw [map_sub, map_smul, map_smul, he, ← hc, smul_comm, sub_self]
      have ha0 := h₀ s hs (r • b - x • e) hda
      rw [← Submodule.Quotient.mk_smul, Submodule.Quotient.mk_eq_zero, Submodule.mem_smul_pointwise_iff_exists]
      refine ⟨s • e, trivial, ?_⟩
      rw [smul_sub, sub_eq_zero, ← mul_smul, smul_comm s x e] at ha0
      exact ha0.symm

    have IH := core t (fun i => QuotSMulTop x (K i)) (fun i => dBar d x i) hddb ht htor0b htorb

    have hinj : ∀ j : ℕ, j < t.length → ∀ w : K (j + 1), d (j + 1) w = 0 →
        x • w ∈ LinearMap.range (d j) → w ∈ LinearMap.range (d j) := by
      intro j hj w hw hxw
      obtain ⟨u, hu⟩ := hxw
      have hub : dBar d x j (Submodule.Quotient.mk u) = 0 := by
        rw [dBar_mk, hu, Submodule.Quotient.mk_eq_zero]; exact smul_mem_smul_top x w
      cases j with
      | zero =>
        have h0 := IH.1 hj (Submodule.Quotient.mk u) hub
        rw [Submodule.Quotient.mk_eq_zero] at h0
        obtain ⟨v, hv⟩ := mem_smul_top h0
        refine ⟨v, hx _ ?_⟩
        show x • d 0 v = x • w
        rw [← map_smul, hv, hu]
      | succ j' =>
        obtain ⟨vb, hvb⟩ := IH.2 j' hj (Submodule.Quotient.mk u) hub
        obtain ⟨v, rfl⟩ := Submodule.Quotient.mk_surjective _ vb
        rw [dBar_mk] at hvb
        have hvu : d j' v - u ∈ x • (⊤ : Submodule R (K (j' + 1))) := (Submodule.Quotient.eq _).mp hvb
        obtain ⟨v', hv'⟩ := mem_smul_top hvu
        refine ⟨-v', hx _ ?_⟩
        show x • d (j' + 1) (-v') = x • w
        rw [map_neg, smul_neg, ← map_smul, hv', map_sub, hdd, zero_sub, neg_neg, hu]

    refine ⟨fun h0 z hz => ?_, fun j hj z hz => ?_⟩
    · obtain ⟨N, hN⟩ := htor0 h0
      exact hxk 0 N z (hN _ (Ideal.pow_mem_pow hxI N) z hz)
    have hj' : j < t.length := by rw [hlen] at hj; omega
    obtain ⟨N, hN⟩ := htor j hj
    have hpeel : ∀ k : ℕ, x ^ k • z ∈ LinearMap.range (d j) → z ∈ LinearMap.range (d j) := by
      intro k
      induction k with
      | zero => intro h; simpa using h
      | succ k ih =>
        intro h
        rw [pow_succ', mul_smul] at h
        exact ih (hinj j hj' _ (by rw [map_smul, hz, smul_zero]) h)
    exact hpeel N (hN _ (Ideal.pow_mem_pow hxI N) z hz)

end AcyclicHelpers

theorem solution
    (R : Type u) [CommRing R] (rs : List R)
    (K : ℕ → Type u) [∀ i, AddCommGroup (K i)] [∀ i, Module R (K i)]
    (hreg : ∀ i, RingTheory.Sequence.IsWeaklyRegular (K i) rs)
    (δ : ∀ i, K i →ₗ[R] K (i + 1)) (hdd : ∀ i, δ (i + 1) ∘ₗ δ i = 0)
    (htors0 : ∃ N : ℕ, ∀ a ∈ Ideal.ofList rs ^ N, ∀ z : K 0, δ 0 z = 0 → a • z = 0)
    (htors : ∀ i, ∃ N : ℕ, ∀ a ∈ Ideal.ofList rs ^ N, ∀ z : K (i + 1), δ (i + 1) z = 0 →
      a • z ∈ LinearMap.range (δ i)) :
    (0 < rs.length → ∀ z : K 0, δ 0 z = 0 → z = 0) ∧
      ∀ i : ℕ, i + 1 < rs.length → ∀ z : K (i + 1), δ (i + 1) z = 0 → z ∈ LinearMap.range (δ i) :=
  AcyclicHelpers.core rs K δ (fun i m => by
      have h := congrArg (fun f => f m) (hdd i)
      simpa using h)
    hreg (fun _ => htors0) (fun j _ => htors j)

end S_Module_forall_eq_zero_and_mem_range_of_isWeaklyRegular_complex
end P2MW

-- merged from Theorems/Thm_Module_forall_eq_zero_and_mem_range_of_isWeaklyRegular_complex.lean
section
set_option autoImplicit false

universe u

open TensorProduct

theorem Module.forall_eq_zero_and_mem_range_of_isWeaklyRegular_complex
    (R : Type u) [CommRing R] (rs : List R)
    (K : ℕ → Type u) [∀ i, AddCommGroup (K i)] [∀ i, Module R (K i)]
    (hreg : ∀ i, RingTheory.Sequence.IsWeaklyRegular (K i) rs)
    (δ : ∀ i, K i →ₗ[R] K (i + 1)) (hdd : ∀ i, δ (i + 1) ∘ₗ δ i = 0)
    (htors0 : ∃ N : ℕ, ∀ a ∈ Ideal.ofList rs ^ N, ∀ z : K 0, δ 0 z = 0 → a • z = 0)
    (htors : ∀ i, ∃ N : ℕ, ∀ a ∈ Ideal.ofList rs ^ N, ∀ z : K (i + 1), δ (i + 1) z = 0 →
      a • z ∈ LinearMap.range (δ i)) :
    (0 < rs.length → ∀ z : K 0, δ 0 z = 0 → z = 0) ∧
      ∀ i : ℕ, i + 1 < rs.length → ∀ z : K (i + 1), δ (i + 1) z = 0 → z ∈ LinearMap.range (δ i) := by p2m_exact_reverting @_root_.P2MW.S_Module_forall_eq_zero_and_mem_range_of_isWeaklyRegular_complex.solution

end
