import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Scheme
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Limits.Sifted
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Data.FinEnum
import Mathlib.Data.Int.Star
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.ModelTheory.Order
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.WittVector.IsPoly
import Mathlib.Tactic.Linarith.NNRealPreprocessor
import Mathlib.Tactic.Monotonicity.Lemmas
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
import Mathlib.Topology.Algebra.Order.ArchimedeanDiscrete
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FiniteGrp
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
import Mathlib.Analysis.Normed.Field.Dense
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Limits.IsConnected
import Mathlib.CategoryTheory.Limits.Preserves.Bifunctor
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.Closed.Types
import Mathlib.CategoryTheory.Monoidal.CommGrp_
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
import Mathlib.MeasureTheory.Measure.FiniteMeasure
import Mathlib.ModelTheory.Complexity
import Mathlib.ModelTheory.Fraisse
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Padics.PadicNumbers
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.CountableDenseLinearOrder
import Mathlib.Order.Interval.Basic
import Mathlib.RepresentationTheory.Homological.GroupCohomology.Basic
import Mathlib.RepresentationTheory.Invariants
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Equiv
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
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_AddMonoidHom_natCard_sq_le_of_isotropic

set_option autoImplicit false

namespace IsotropicCard

universe u v w

section Hom

variable {Q : Type v} [AddCommGroup Q]

theorem nsmul_natCard_eq_zero {A : Type u} [AddCommGroup A] [Finite A] (a : A) : Nat.card A • a = 0 :=
  addOrderOf_dvd_iff_nsmul_eq_zero.1 (addOrderOf_dvd_natCard a)

theorem finite_torsion_of_encard_le {n : ℕ} (h : ({x : Q | n • x = 0} : Set Q).encard ≤ n) :
    Finite {x : Q // n • x = 0} := by
  rw [Set.encard_le_coe_iff_finite_ncard_le] at h
  rw [← Set.coe_setOf]
  exact h.1.to_subtype

theorem natCard_torsion_le_of_encard_le {n : ℕ} (h : ({x : Q | n • x = 0} : Set Q).encard ≤ n) :
    Nat.card {x : Q // n • x = 0} ≤ n := by
  rw [Set.encard_le_coe_iff_finite_ncard_le] at h
  rw [← Set.coe_setOf, Nat.card_coe_set_eq]
  exact h.2

variable (hQ : ∀ n : ℕ, n ≠ 0 → ({x : Q | n • x = 0} : Set Q).encard ≤ n)
include hQ

theorem finite_addMonoidHom (A : Type u) [AddCommGroup A] [Finite A] : Finite (A →+ Q) := by
  haveI := finite_torsion_of_encard_le (hQ (Nat.card A) Nat.card_pos.ne')
  let f : (A →+ Q) → (A → {x : Q // Nat.card A • x = 0}) :=
    fun φ a => ⟨φ a, by rw [← map_nsmul, nsmul_natCard_eq_zero, map_zero]⟩
  refine Finite.of_injective f fun φ ψ h => ?_
  ext a
  exact congrArg Subtype.val (congrFun h a)

theorem natCard_addMonoidHom_zmultiples_le {A : Type u} [AddCommGroup A] [Finite A] (a : A) :
    Nat.card (AddSubgroup.zmultiples a →+ Q) ≤ Nat.card (AddSubgroup.zmultiples a) := by
  have hn : addOrderOf a ≠ 0 := (addOrderOf_pos a).ne'
  haveI := finite_torsion_of_encard_le (hQ _ hn)
  rw [Nat.card_zmultiples]
  refine le_trans ?_ (natCard_torsion_le_of_encard_le (hQ _ hn))
  let f : (AddSubgroup.zmultiples a →+ Q) → {x : Q // addOrderOf a • x = 0} :=
    fun φ => ⟨φ ⟨a, AddSubgroup.mem_zmultiples a⟩, by
      rw [← map_nsmul]
      convert map_zero φ
      exact Subtype.ext (addOrderOf_nsmul_eq_zero a)⟩
  refine Nat.card_le_card_of_injective f fun φ ψ h => ?_
  have h1 : φ ⟨a, AddSubgroup.mem_zmultiples a⟩ = ψ ⟨a, AddSubgroup.mem_zmultiples a⟩ :=
    congrArg Subtype.val h
  ext ⟨b, hb⟩
  obtain ⟨k, rfl⟩ := AddSubgroup.mem_zmultiples_iff.1 hb
  have : (⟨k • a, hb⟩ : AddSubgroup.zmultiples a) = k • ⟨a, AddSubgroup.mem_zmultiples a⟩ := rfl
  rw [this, map_zsmul, map_zsmul, h1]

theorem natCard_addMonoidHom_le (A : Type u) [AddCommGroup A] [Finite A] :
    Nat.card (A →+ Q) ≤ Nat.card A := by
  suffices H : ∀ (n : ℕ) (A : Type u) [AddCommGroup A] [Finite A], Nat.card A = n →
      Nat.card (A →+ Q) ≤ Nat.card A from H _ A rfl
  intro n
  induction n using Nat.strong_induction_on with
  | _ n ih =>
    intro A _ _ hA
    by_cases hs : Subsingleton A
    · haveI : Subsingleton (A →+ Q) :=
        ⟨fun φ ψ => by ext x; rw [Subsingleton.elim x 0, map_zero, map_zero]⟩
      rw [Nat.card_of_subsingleton (0 : A →+ Q), Nat.card_of_subsingleton (0 : A)]
    · obtain ⟨a, ha⟩ : ∃ a : A, a ≠ 0 := by
        by_contra! h; exact hs ⟨fun x y => by rw [h x, h y]⟩
      let B := AddSubgroup.zmultiples a
      haveI : Finite (A →+ Q) := finite_addMonoidHom hQ A
      haveI : Finite (B →+ Q) := finite_addMonoidHom hQ B
      haveI : Finite (A ⧸ B →+ Q) := finite_addMonoidHom hQ (A ⧸ B)

      let res : (A →+ Q) →+ (B →+ Q) :=
        AddMonoidHom.mk' (fun φ => φ.comp B.subtype) (fun φ ψ => AddMonoidHom.add_comp φ ψ _)

      have hcard := AddSubgroup.card_eq_card_quotient_mul_card_addSubgroup res.ker
      have h1 : Nat.card ((A →+ Q) ⧸ res.ker) ≤ Nat.card (B →+ Q) := by
        rw [Nat.card_congr (QuotientAddGroup.quotientKerEquivRange res).toEquiv]
        exact Nat.card_le_card_of_injective _ Subtype.val_injective
      have h2 : Nat.card res.ker ≤ Nat.card (A ⧸ B →+ Q) := by
        let g : res.ker → (A ⧸ B →+ Q) := fun φ =>
          QuotientAddGroup.lift B φ.1 (fun b hb => by
            have := φ.2
            rw [AddMonoidHom.mem_ker] at this
            exact DFunLike.congr_fun this ⟨b, hb⟩)
        refine Nat.card_le_card_of_injective g fun φ ψ h => ?_
        apply Subtype.ext
        ext x
        have := DFunLike.congr_fun h (QuotientAddGroup.mk x)
        simpa [g] using this
      have hB : Nat.card (B →+ Q) ≤ Nat.card B := natCard_addMonoidHom_zmultiples_le hQ a
      have hAB : Nat.card (A ⧸ B →+ Q) ≤ Nat.card (A ⧸ B) := by
        refine ih (Nat.card (A ⧸ B)) ?_ (A ⧸ B) rfl
        rw [← hA, AddSubgroup.card_eq_card_quotient_mul_card_addSubgroup B]
        have hB2 : 1 < Nat.card B := by
          rw [Nat.card_zmultiples]
          have h1 := addOrderOf_pos a
          have h2 : addOrderOf a ≠ 1 := fun h => ha (AddMonoid.addOrderOf_eq_one_iff.1 h)
          omega
        have hQpos : 0 < Nat.card (A ⧸ B) := Nat.card_pos
        nlinarith
      calc Nat.card (A →+ Q) = Nat.card ((A →+ Q) ⧸ res.ker) * Nat.card res.ker := hcard
        _ ≤ Nat.card (B →+ Q) * Nat.card (A ⧸ B →+ Q) := Nat.mul_le_mul h1 h2
        _ ≤ Nat.card B * Nat.card (A ⧸ B) := Nat.mul_le_mul hB hAB
        _ = Nat.card A := by
          rw [mul_comm, ← AddSubgroup.card_eq_card_quotient_mul_card_addSubgroup B]

end Hom

section TorsionBounds

variable {Q : Type v} [AddCommGroup Q]

end TorsionBounds

section Pairing

variable {V : Type u} {Q : Type v} [AddCommGroup V] [AddCommGroup Q]

def orthogonal (β : V →+ V →+ Q) (K : AddSubgroup V) : AddSubgroup V where
  carrier := {v | ∀ k ∈ K, β k v = 0}
  zero_mem' := fun k _ => map_zero (β k)
  add_mem' := fun {a b} ha hb k hk => by rw [map_add, ha k hk, hb k hk, add_zero]
  neg_mem' := fun {a} ha k hk => by rw [map_neg, ha k hk, neg_zero]

theorem le_orthogonal_of_isotropic (β : V →+ V →+ Q) (K : AddSubgroup V)
    (hK : ∀ k ∈ K, ∀ k' ∈ K, β k k' = 0) : K ≤ orthogonal β K :=
  fun v hv k hk => hK k hk v hv

theorem natCard_le_natCard_addMonoidHom_quotient_orthogonal (β : V →+ V →+ Q)
    (hβ : ∀ v, β v = 0 → v = 0) (K : AddSubgroup V) [Finite (V ⧸ orthogonal β K →+ Q)] :
    Nat.card K ≤ Nat.card (V ⧸ orthogonal β K →+ Q) := by
  let f : K → (V ⧸ orthogonal β K →+ Q) := fun k =>
    QuotientAddGroup.lift (orthogonal β K) (β k) (fun v hv => AddMonoidHom.mem_ker.mpr (hv k k.2))
  refine Nat.card_le_card_of_injective f fun k₁ k₂ h => ?_
  apply Subtype.ext
  rw [← sub_eq_zero]
  refine hβ _ ?_
  ext v
  have := DFunLike.congr_fun h (QuotientAddGroup.mk v)
  simp only [f, QuotientAddGroup.lift_mk] at this
  rw [map_sub, AddMonoidHom.sub_apply, this, sub_self, AddMonoidHom.zero_apply]

variable [Finite V]

theorem natCard_sq_le_of_isotropic
    (hQ : ∀ n : ℕ, n ≠ 0 → ({x : Q | n • x = 0} : Set Q).encard ≤ n)
    (β : V →+ V →+ Q) (hβ : ∀ v, β v = 0 → v = 0)
    (K : AddSubgroup V) (hK : ∀ k ∈ K, ∀ k' ∈ K, β k k' = 0) :
    Nat.card K ^ 2 ≤ Nat.card V := by
  haveI : Finite (V ⧸ orthogonal β K →+ Q) := finite_addMonoidHom hQ _
  have h1 := natCard_le_natCard_addMonoidHom_quotient_orthogonal β hβ K
  have h2 : Nat.card (V ⧸ orthogonal β K →+ Q) ≤ Nat.card (V ⧸ orthogonal β K) :=
    natCard_addMonoidHom_le hQ _
  have h3 : Nat.card K ≤ Nat.card (orthogonal β K) :=
    Nat.card_le_card_of_injective _
      (AddSubgroup.inclusion_injective (le_orthogonal_of_isotropic β K hK))
  calc Nat.card K ^ 2 = Nat.card K * Nat.card K := sq _
    _ ≤ Nat.card (V ⧸ orthogonal β K) * Nat.card (orthogonal β K) := Nat.mul_le_mul (h1.trans h2) h3
    _ = Nat.card V := (AddSubgroup.card_eq_card_quotient_mul_card_addSubgroup _).symm

end Pairing

end IsotropicCard

theorem solution
    {V Q : Type*} [AddCommGroup V] [Finite V] [AddCommGroup Q]
    (β : V →+ V →+ Q) (hβ : ∀ v, β v = 0 → v = 0)
    (hQ : ∀ n : ℕ, n ≠ 0 → {x : Q | n • x = 0}.encard ≤ n)
    (K : AddSubgroup V) (hK : ∀ k ∈ K, ∀ k' ∈ K, β k k' = 0) :
    Nat.card K ^ 2 ≤ Nat.card V := by
  exact IsotropicCard.natCard_sq_le_of_isotropic hQ β hβ K hK

end S_AddMonoidHom_natCard_sq_le_of_isotropic
end P2MW

-- merged from Theorems/Thm_AddMonoidHom_natCard_sq_le_of_isotropic.lean
section
set_option autoImplicit false

theorem AddMonoidHom.natCard_sq_le_of_isotropic
    {V Q : Type*} [AddCommGroup V] [Finite V] [AddCommGroup Q]
    (β : V →+ V →+ Q) (hβ : ∀ v, β v = 0 → v = 0)
    (hQ : ∀ n : ℕ, n ≠ 0 → {x : Q | n • x = 0}.encard ≤ n)
    (K : AddSubgroup V) (hK : ∀ k ∈ K, ∀ k' ∈ K, β k k' = 0) :
    Nat.card K ^ 2 ≤ Nat.card V := by p2m_exact_reverting @_root_.P2MW.S_AddMonoidHom_natCard_sq_le_of_isotropic.solution

end
