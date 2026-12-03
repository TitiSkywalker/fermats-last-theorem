import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Limits.Shapes.ConcreteCategory
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.FinEnum
import Mathlib.Data.Int.Star
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.DoubleCoset
import Mathlib.GroupTheory.Nilpotent
import Mathlib.LinearAlgebra.RootSystem.Defs
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.ModularForms.CongruenceSubgroups
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.Semilat
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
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
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Sheaves.Presheaf
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.Category.MonCat.FilteredColimits
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.PEmptyInstances
import Mathlib.Analysis.CStarAlgebra.Module.Constructions
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.Adjunction.Unique
import Mathlib.CategoryTheory.Functor.KanExtension.Adjunction
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Limits.Shapes.Multiequalizer
import Mathlib.CategoryTheory.Limits.Types.Coproducts
import Mathlib.CategoryTheory.Limits.Types.Pullbacks
import Mathlib.CategoryTheory.Linear.LinearFunctor
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Preadditive.SingleObj
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Combinatorics.SimpleGraph.Walk.Counting
import Mathlib.Computability.Encoding
import Mathlib.Computability.TuringMachine.StackTuringMachine
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Matrix.DMatrix
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Commutator.Finite
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.Matrix.Integer
import Mathlib.LinearAlgebra.PerfectPairing.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.LinearAlgebra.Reflection
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.ModularForms.ArithmeticSubgroups
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Category.PartOrd
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.LinearMapCompletion
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Category.TopCat.Opens
import Mathlib.Topology.Separation.Connected
import Mathlib.Topology.Sheaves.Init
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_CongruenceSubgroup_index_gamma1_sup_zpowers_neg_one_eq_three_mul_natCard_doubleCoset_and_eq_two_mul

set_option autoImplicit false

open scoped MatrixGroups

namespace DCCount

section General

variable {G : Type*} [Group G] (Γ K : Subgroup G)

noncomputable def dcMap :
    DoubleCoset.Quotient (Γ : Set G) (K : Set G) × K → _root_.Quotient (QuotientGroup.rightRel Γ) :=
  fun qk => Quotient.mk'' (qk.1.out * (qk.2 : G))

theorem dcMap_apply (q : DoubleCoset.Quotient (Γ : Set G) (K : Set G)) (k : K) :
    dcMap Γ K (q, k) = Quotient.mk'' (q.out * (k : G)) := rfl

theorem dcMap_surjective : Function.Surjective (dcMap Γ K) := by
  intro x
  refine Quotient.inductionOn' x (fun g => ?_)
  obtain ⟨h, k, hh, hk, he⟩ := DoubleCoset.mk_out_eq_mul Γ K g
  refine ⟨(DoubleCoset.mk Γ K g, ⟨k⁻¹, K.inv_mem hk⟩), ?_⟩
  rw [dcMap_apply]
  refine Quotient.sound' (QuotientGroup.rightRel_apply.mpr ?_)
  rw [he]
  have : g * (h * g * k * k⁻¹)⁻¹ = h⁻¹ := by group
  rw [this]
  exact Γ.inv_mem hh

theorem dcMap_injective (hfree : ∀ g : G, ∀ k ∈ K, g * k * g⁻¹ ∈ Γ → k = 1) :
    Function.Injective (dcMap Γ K) := by
  rintro ⟨q₁, k₁⟩ ⟨q₂, k₂⟩ h
  rw [dcMap_apply, dcMap_apply] at h
  have h' : (q₂.out * (k₂ : G)) * (q₁.out * (k₁ : G))⁻¹ ∈ Γ :=
    QuotientGroup.rightRel_apply.mp (Quotient.exact' h)
  have hq : DoubleCoset.mk Γ K q₁.out = DoubleCoset.mk Γ K q₂.out :=
    (DoubleCoset.eq Γ K _ _).2 ⟨(q₂.out * (k₂ : G)) * (q₁.out * (k₁ : G))⁻¹, h', (k₁ : G) * (k₂ : G)⁻¹,
      K.mul_mem k₁.2 (K.inv_mem k₂.2), by group⟩
  rw [DoubleCoset.out_eq', DoubleCoset.out_eq'] at hq
  subst hq
  have h'' : q₁.out * ((k₂ : G) * (k₁ : G)⁻¹) * q₁.out⁻¹ ∈ Γ := by
    simpa only [mul_inv_rev, mul_assoc] using h'
  have hk : (k₂ : G) * (k₁ : G)⁻¹ = 1 := hfree q₁.out _ (K.mul_mem k₂.2 (K.inv_mem k₁.2)) h''
  rw [mul_inv_eq_one] at hk
  rw [Subtype.ext hk]

theorem index_eq_natCard_doubleCoset_mul (hfree : ∀ g : G, ∀ k ∈ K, g * k * g⁻¹ ∈ Γ → k = 1) :
    Γ.index = Nat.card (DoubleCoset.Quotient (Γ : Set G) (K : Set G)) * Nat.card K :=
  calc Γ.index = Nat.card (G ⧸ Γ) := rfl
    _ = Nat.card (_root_.Quotient (QuotientGroup.rightRel Γ)) :=
        Nat.card_congr (QuotientGroup.quotientRightRelEquivQuotientLeftRel Γ).symm
    _ = Nat.card (DoubleCoset.Quotient (Γ : Set G) (K : Set G) × K) :=
        Nat.card_congr (Equiv.ofBijective (dcMap Γ K)
          ⟨dcMap_injective Γ K hfree, dcMap_surjective Γ K⟩).symm
    _ = _ := Nat.card_prod _ _

theorem exists_pow_eq_of_mem_zpowers {x y : G} {m : ℕ} (hm : 0 < m) (hx : x ^ m = 1)
    (hy : y ∈ Subgroup.zpowers x) : ∃ r : ℕ, r < m ∧ x ^ r = y := by
  obtain ⟨k, rfl⟩ := Subgroup.mem_zpowers_iff.1 hy
  have h0 : 0 ≤ k % (m : ℤ) := Int.emod_nonneg k (by exact_mod_cast hm.ne')
  have h1 : k % (m : ℤ) < m := Int.emod_lt_of_pos k (by exact_mod_cast hm)
  refine ⟨(k % (m : ℤ)).toNat, by omega, ?_⟩
  rw [zpow_eq_zpow_emod' k hx, ← zpow_natCast, Int.toNat_of_nonneg h0]

end General

open Matrix.SpecialLinearGroup ModularGroup CongruenceSubgroup

theorem trace_conj (g k : SL(2, ℤ)) :
    Matrix.trace ((g * k * g⁻¹ : SL(2, ℤ)) : Matrix (Fin 2) (Fin 2) ℤ) =
      Matrix.trace (k : Matrix (Fin 2) (Fin 2) ℤ) := by
  rw [mul_assoc, coe_mul, Matrix.trace_mul_comm, ← coe_mul, mul_assoc, inv_mul_cancel, mul_one]

theorem trace_mod_of_mem_Gamma1 {M : ℕ} {γ : SL(2, ℤ)} (hγ : γ ∈ Gamma1 M) :
    ((Matrix.trace (γ : Matrix (Fin 2) (Fin 2) ℤ) : ℤ) : ZMod M) = 2 := by
  rw [Gamma1_mem] at hγ
  rw [Matrix.trace_fin_two, Int.cast_add, hγ.1, hγ.2.1]
  norm_num

theorem not_mem_Gamma1_of_trace {M : ℕ} (hM : 5 ≤ M) {γ : SL(2, ℤ)} (t : ℤ)
    (ht : Matrix.trace (γ : Matrix (Fin 2) (Fin 2) ℤ) = t) (ht' : t = 0 ∨ t = 1 ∨ t = -1 ∨ t = -2) :
    γ ∉ Gamma1 M := by
  intro hγ
  have h := trace_mod_of_mem_Gamma1 hγ
  rw [ht, show (2 : ZMod M) = ((2 : ℤ) : ZMod M) by norm_num, ZMod.intCast_eq_intCast_iff_dvd_sub] at h
  have hpos : (0 : ℤ) < 2 - t := by rcases ht' with rfl | rfl | rfl | rfl <;> norm_num
  have hle := Int.le_of_dvd hpos h
  have hM' : (5 : ℤ) ≤ M := by exact_mod_cast hM
  rcases ht' with rfl | rfl | rfl | rfl <;> omega

theorem neg_one_not_mem_Gamma1 {M : ℕ} (hM : 5 ≤ M) : (-1 : SL(2, ℤ)) ∉ Gamma1 M :=
  not_mem_Gamma1_of_trace hM (-2)
    (by rw [coe_neg, Matrix.SpecialLinearGroup.coe_one, Matrix.trace_neg, Matrix.trace_one, Fintype.card_fin]; norm_num)
    (by norm_num)

theorem S_sq : ModularGroup.S ^ 2 = (-1 : SL(2, ℤ)) :=
  Subtype.ext (by rw [coe_pow, pow_two, S_mul_S_eq, coe_neg, Matrix.SpecialLinearGroup.coe_one])

theorem S_pow_four : ModularGroup.S ^ 4 = (1 : SL(2, ℤ)) := by
  rw [show (4 : ℕ) = 2 * 2 from rfl, pow_mul, S_sq, neg_one_sq]

theorem coe_ST : ((ModularGroup.S * ModularGroup.T : SL(2, ℤ)) : Matrix (Fin 2) (Fin 2) ℤ) =
    !![0, -1; 1, 1] := by
  rw [coe_mul, coe_S, coe_T, Matrix.mul_fin_two]
  norm_num

theorem coe_ST_sq : (((ModularGroup.S * ModularGroup.T) ^ 2 : SL(2, ℤ)) : Matrix (Fin 2) (Fin 2) ℤ) =
    !![-1, -1; 1, 0] := by
  rw [coe_pow, coe_ST, pow_two, Matrix.mul_fin_two]
  norm_num

theorem ST_pow_three : (ModularGroup.S * ModularGroup.T) ^ 3 = (-1 : SL(2, ℤ)) := by
  apply Subtype.ext
  rw [pow_succ, coe_mul, coe_ST_sq, coe_ST, coe_neg, Matrix.SpecialLinearGroup.coe_one, Matrix.mul_fin_two, Matrix.one_fin_two]
  ext i j
  fin_cases i <;> fin_cases j <;> norm_num

theorem ST_pow_six : (ModularGroup.S * ModularGroup.T) ^ 6 = (1 : SL(2, ℤ)) := by
  rw [show (6 : ℕ) = 3 * 2 from rfl, pow_mul, ST_pow_three, neg_one_sq]

theorem mem_zpowers_neg_one_iff {x : SL(2, ℤ)} :
    x ∈ Subgroup.zpowers (-1 : SL(2, ℤ)) ↔ x = 1 ∨ x = -1 := by
  constructor
  · intro hx
    obtain ⟨r, hr, rfl⟩ := exists_pow_eq_of_mem_zpowers (m := 2) (by norm_num) neg_one_sq hx
    interval_cases r
    · exact Or.inl (pow_zero _)
    · exact Or.inr (pow_one _)
  · rintro (rfl | rfl)
    · exact Subgroup.one_mem _
    · exact Subgroup.mem_zpowers _

theorem zpowers_neg_one_normal : (Subgroup.zpowers (-1 : SL(2, ℤ))).Normal :=
  ⟨fun n hn g => by
    rw [mem_zpowers_neg_one_iff] at hn
    rw [mem_zpowers_neg_one_iff]
    rcases hn with rfl | rfl
    · exact Or.inl (by group)
    · exact Or.inr (by rw [mul_neg_one, neg_mul, mul_inv_cancel])⟩

theorem relIndex_Gamma1_sup {M : ℕ} (hM : 5 ≤ M) :
    (Gamma1 M).relIndex (Gamma1 M ⊔ Subgroup.zpowers (-1 : SL(2, ℤ))) = 2 := by
  haveI := zpowers_neg_one_normal
  rw [Subgroup.relIndex_eq_two_iff]
  refine ⟨-1, Subgroup.mem_sup_right (Subgroup.mem_zpowers _), fun b hb => ?_⟩
  rw [Subgroup.mem_sup_of_normal_right] at hb
  obtain ⟨γ, hγ, z, hz, rfl⟩ := hb
  rw [mem_zpowers_neg_one_iff] at hz
  rcases hz with rfl | rfl
  · refine Or.inr ⟨by rwa [mul_one], fun h => neg_one_not_mem_Gamma1 hM ?_⟩
    have := (Gamma1 M).mul_mem ((Gamma1 M).inv_mem hγ) h
    rwa [mul_one, inv_mul_cancel_left] at this
  · refine Or.inl ⟨by rwa [mul_neg_one, mul_neg_one, neg_neg], fun h => neg_one_not_mem_Gamma1 hM ?_⟩
    have := (Gamma1 M).mul_mem ((Gamma1 M).inv_mem hγ) h
    rwa [inv_mul_cancel_left] at this

theorem index_Gamma1_eq {M : ℕ} (hM : 5 ≤ M) :
    (Gamma1 M).index = 2 * (Gamma1 M ⊔ Subgroup.zpowers (-1 : SL(2, ℤ))).index := by
  have h := Subgroup.relIndex_mul_index (H := Gamma1 M)
    (K := Gamma1 M ⊔ Subgroup.zpowers (-1 : SL(2, ℤ))) le_sup_left
  rw [relIndex_Gamma1_sup hM] at h
  exact h.symm

theorem free_S {M : ℕ} (hM : 5 ≤ M) (g : SL(2, ℤ)) (k : SL(2, ℤ))
    (hk : k ∈ Subgroup.zpowers ModularGroup.S) (hmem : g * k * g⁻¹ ∈ Gamma1 M) : k = 1 := by
  obtain ⟨r, hr, rfl⟩ := exists_pow_eq_of_mem_zpowers (m := 4) (by norm_num) S_pow_four hk
  interval_cases r
  · exact pow_zero _
  · exact absurd hmem (not_mem_Gamma1_of_trace hM 0
      (by rw [trace_conj, pow_one, coe_S, Matrix.trace_fin_two_of]; norm_num) (by norm_num))
  · exact absurd hmem (not_mem_Gamma1_of_trace hM (-2)
      (by rw [trace_conj, S_sq, coe_neg, Matrix.SpecialLinearGroup.coe_one, Matrix.trace_neg, Matrix.trace_one, Fintype.card_fin]
          norm_num) (by norm_num))
  · exact absurd hmem (not_mem_Gamma1_of_trace hM 0
      (by rw [trace_conj, pow_succ, S_sq, neg_one_mul, coe_neg, Matrix.trace_neg, coe_S,
            Matrix.trace_fin_two_of]; norm_num) (by norm_num))

theorem free_ST {M : ℕ} (hM : 5 ≤ M) (g : SL(2, ℤ)) (k : SL(2, ℤ))
    (hk : k ∈ Subgroup.zpowers (ModularGroup.S * ModularGroup.T)) (hmem : g * k * g⁻¹ ∈ Gamma1 M) :
    k = 1 := by
  obtain ⟨r, hr, rfl⟩ := exists_pow_eq_of_mem_zpowers (m := 6) (by norm_num) ST_pow_six hk
  interval_cases r
  · exact pow_zero _
  · exact absurd hmem (not_mem_Gamma1_of_trace hM 1
      (by rw [trace_conj, pow_one, coe_ST, Matrix.trace_fin_two_of]; norm_num) (by norm_num))
  · exact absurd hmem (not_mem_Gamma1_of_trace hM (-1)
      (by rw [trace_conj, coe_ST_sq, Matrix.trace_fin_two_of]; norm_num) (by norm_num))
  · exact absurd hmem (not_mem_Gamma1_of_trace hM (-2)
      (by rw [trace_conj, ST_pow_three, coe_neg, Matrix.SpecialLinearGroup.coe_one, Matrix.trace_neg, Matrix.trace_one,
            Fintype.card_fin]; norm_num) (by norm_num))
  · exact absurd hmem (not_mem_Gamma1_of_trace hM (-1)
      (by rw [trace_conj, pow_succ, ST_pow_three, neg_one_mul, coe_neg, Matrix.trace_neg, coe_ST,
            Matrix.trace_fin_two_of]; norm_num) (by norm_num))
  · exact absurd hmem (not_mem_Gamma1_of_trace hM 1
      (by rw [trace_conj, show (5 : ℕ) = 3 + 2 from rfl, pow_add, ST_pow_three, neg_one_mul, coe_neg,
            Matrix.trace_neg, coe_ST_sq, Matrix.trace_fin_two_of]; norm_num) (by norm_num))

theorem natCard_zpowers_S : Nat.card (Subgroup.zpowers ModularGroup.S) = 4 := by
  rw [Nat.card_zpowers]
  refine (orderOf_eq_iff (by norm_num)).2 ⟨S_pow_four, fun m hm hm0 h => ?_⟩
  interval_cases m
  · have h' := congrArg (fun A : SL(2, ℤ) => (A : Matrix (Fin 2) (Fin 2) ℤ) 0 0) h
    rw [pow_one, coe_S, Matrix.SpecialLinearGroup.coe_one] at h'
    norm_num at h'
  · have h' := congrArg (fun A : SL(2, ℤ) => (A : Matrix (Fin 2) (Fin 2) ℤ) 0 0) h
    rw [S_sq, coe_neg, Matrix.SpecialLinearGroup.coe_one] at h'
    norm_num at h'
  · have h' := congrArg (fun A : SL(2, ℤ) => (A : Matrix (Fin 2) (Fin 2) ℤ) 0 0) h
    rw [pow_succ, S_sq, neg_one_mul, coe_neg, coe_S, Matrix.SpecialLinearGroup.coe_one] at h'
    norm_num at h'

theorem natCard_zpowers_ST : Nat.card (Subgroup.zpowers (ModularGroup.S * ModularGroup.T)) = 6 := by
  rw [Nat.card_zpowers]
  refine (orderOf_eq_iff (by norm_num)).2 ⟨ST_pow_six, fun m hm hm0 h => ?_⟩
  interval_cases m
  · have h' := congrArg (fun A : SL(2, ℤ) => (A : Matrix (Fin 2) (Fin 2) ℤ) 0 0) h
    rw [pow_one, coe_ST, Matrix.SpecialLinearGroup.coe_one] at h'
    norm_num at h'
  · have h' := congrArg (fun A : SL(2, ℤ) => (A : Matrix (Fin 2) (Fin 2) ℤ) 1 1) h
    rw [coe_ST_sq, Matrix.SpecialLinearGroup.coe_one] at h'
    norm_num at h'
  · have h' := congrArg (fun A : SL(2, ℤ) => (A : Matrix (Fin 2) (Fin 2) ℤ) 0 0) h
    rw [ST_pow_three, coe_neg, Matrix.SpecialLinearGroup.coe_one] at h'
    norm_num at h'
  · have h' := congrArg (fun A : SL(2, ℤ) => (A : Matrix (Fin 2) (Fin 2) ℤ) 0 0) h
    rw [pow_succ, ST_pow_three, neg_one_mul, coe_neg, coe_ST, Matrix.SpecialLinearGroup.coe_one] at h'
    norm_num at h'
  · have h' := congrArg (fun A : SL(2, ℤ) => (A : Matrix (Fin 2) (Fin 2) ℤ) 1 1) h
    rw [show (5 : ℕ) = 3 + 2 from rfl, pow_add, ST_pow_three, neg_one_mul, coe_neg, coe_ST_sq, Matrix.SpecialLinearGroup.coe_one] at h'
    norm_num at h'

end DCCount

open DCCount in
theorem solution
    (M : ℕ) [NeZero M] (hM : 5 ≤ M) :
    (CongruenceSubgroup.Gamma1 M ⊔ Subgroup.zpowers (-1 : SL(2, ℤ))).index =
        3 * Nat.card (DoubleCoset.Quotient
          (CongruenceSubgroup.Gamma1 M : Set SL(2, ℤ))
          (Subgroup.zpowers (ModularGroup.S * ModularGroup.T) : Set SL(2, ℤ))) ∧
      (CongruenceSubgroup.Gamma1 M ⊔ Subgroup.zpowers (-1 : SL(2, ℤ))).index =
        2 * Nat.card (DoubleCoset.Quotient
          (CongruenceSubgroup.Gamma1 M : Set SL(2, ℤ))
          (Subgroup.zpowers ModularGroup.S : Set SL(2, ℤ))) := by
  have h2 := index_Gamma1_eq hM
  have hST := index_eq_natCard_doubleCoset_mul (CongruenceSubgroup.Gamma1 M)
    (Subgroup.zpowers (ModularGroup.S * ModularGroup.T)) (free_ST hM)
  have hS := index_eq_natCard_doubleCoset_mul (CongruenceSubgroup.Gamma1 M)
    (Subgroup.zpowers ModularGroup.S) (free_S hM)
  rw [natCard_zpowers_ST] at hST
  rw [natCard_zpowers_S] at hS
  constructor <;> omega

end S_CongruenceSubgroup_index_gamma1_sup_zpowers_neg_one_eq_three_mul_natCard_doubleCoset_and_eq_two_mul
end P2MW

-- merged from Theorems/Thm_CongruenceSubgroup_index_gamma1_sup_zpowers_neg_one_eq_three_mul_natCard_doubleCoset_and_eq_two_mul.lean
section
set_option autoImplicit false

open scoped MatrixGroups

theorem CongruenceSubgroup.index_gamma1_sup_zpowers_neg_one_eq_three_mul_natCard_doubleCoset_and_eq_two_mul
    (M : ℕ) [NeZero M] (hM : 5 ≤ M) :
    (CongruenceSubgroup.Gamma1 M ⊔ Subgroup.zpowers (-1 : SL(2, ℤ))).index =
        3 * Nat.card (DoubleCoset.Quotient
          (CongruenceSubgroup.Gamma1 M : Set SL(2, ℤ))
          (Subgroup.zpowers (ModularGroup.S * ModularGroup.T) : Set SL(2, ℤ))) ∧
      (CongruenceSubgroup.Gamma1 M ⊔ Subgroup.zpowers (-1 : SL(2, ℤ))).index =
        2 * Nat.card (DoubleCoset.Quotient
          (CongruenceSubgroup.Gamma1 M : Set SL(2, ℤ))
          (Subgroup.zpowers ModularGroup.S : Set SL(2, ℤ))) := by p2m_exact_reverting @_root_.P2MW.S_CongruenceSubgroup_index_gamma1_sup_zpowers_neg_one_eq_three_mul_natCard_doubleCoset_and_eq_two_mul.solution

end
