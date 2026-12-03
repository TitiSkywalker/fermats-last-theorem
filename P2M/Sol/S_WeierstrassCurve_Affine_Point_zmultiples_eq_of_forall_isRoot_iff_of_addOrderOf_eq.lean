import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.MonCat.FilteredColimits
import Mathlib.Algebra.DirectSum.Internal
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.Subring.Order
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.AlgebraicGeometry.EllipticCurve.Affine.Point
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Limits.Shapes.ConcreteCategory
import Mathlib.CategoryTheory.Limits.Sifted
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.Nilpotent
import Mathlib.ModelTheory.Order
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.SuccPred.Tree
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
import Mathlib.Topology.Sheaves.Presheaf
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.DirectSum.Algebra
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.EllipticCurve.Affine.Formula
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Adjunction.Unique
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Limits.IsConnected
import Mathlib.CategoryTheory.Limits.Preserves.Bifunctor
import Mathlib.CategoryTheory.Limits.Preserves.Filtered
import Mathlib.CategoryTheory.Limits.Preserves.FunctorCategory
import Mathlib.CategoryTheory.Limits.Shapes.Multiequalizer
import Mathlib.CategoryTheory.Limits.Types.Coproducts
import Mathlib.CategoryTheory.Limits.Types.Pullbacks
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
import Mathlib.GroupTheory.Commutator.Finite
import Mathlib.LinearAlgebra.FreeModule.Norm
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
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.ClassGroup.Basic
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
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

namespace P2MW.S_WeierstrassCurve_Affine_Point_zmultiples_eq_of_forall_isRoot_iff_of_addOrderOf_eq

set_option autoImplicit false

theorem solution
    (Ω : Type) [Field Ω] [DecidableEq Ω] (W : WeierstrassCurve Ω) (M' : ℕ) [NeZero M']
    (H : AddSubgroup W.toAffine.Point) (hH : IsAddCyclic H ∧ Nat.card H = M')
    (h : ↥M'.primeFactors → Polynomial Ω) (h0 : ∀ p, h p ≠ 0)
    (hroots : ∀ (p : ↥M'.primeFactors) (x₁ : Ω),
      (h p).IsRoot x₁ ↔ ∃ (P : W.toAffine.Point) (y₁ : Ω) (h₁ : W.toAffine.Nonsingular x₁ y₁),
        P ∈ H ∧ addOrderOf P = (p : ℕ) ^ M'.factorization (p : ℕ) ∧ P = WeierstrassCurve.Affine.Point.some x₁ y₁ h₁)
    (g : W.toAffine.Point)
    (hg : addOrderOf g = M' ∧
      ∀ (p : ↥M'.primeFactors) (n : ℕ) (x₁ y₁ : Ω) (h₁ : W.toAffine.Nonsingular x₁ y₁),
        n • g = WeierstrassCurve.Affine.Point.some x₁ y₁ h₁ → addOrderOf (n • g) = (p : ℕ) ^ M'.factorization (p : ℕ) →
        (h p).IsRoot x₁) :
    AddSubgroup.zmultiples g = H := by
  classical
  obtain ⟨hord, hcut⟩ := hg
  have hM0 : M' ≠ 0 := NeZero.ne M'
  haveI hHfin : Finite H := Nat.finite_of_card_ne_zero (by rw [hH.2]; exact hM0)
  have hcardG : Nat.card (AddSubgroup.zmultiples g) = M' := by rw [Nat.card_zmultiples, hord]
  haveI hGfin : Finite (AddSubgroup.zmultiples g) := Nat.finite_of_card_ne_zero (by rw [hcardG]; exact hM0)

  have key : ∀ p : ↥M'.primeFactors,
      addOrderOf ((M' / (p : ℕ) ^ M'.factorization (p : ℕ)) • g) = (p : ℕ) ^ M'.factorization (p : ℕ) ∧
        (M' / (p : ℕ) ^ M'.factorization (p : ℕ)) • g ∈ H := by
    intro p
    have hp : (p : ℕ).Prime := Nat.prime_of_mem_primeFactors p.2
    have hpk : (p : ℕ) ^ M'.factorization (p : ℕ) ∣ M' := Nat.ordProj_dvd M' p
    have hordp : addOrderOf ((M' / (p : ℕ) ^ M'.factorization (p : ℕ)) • g) =
        (p : ℕ) ^ M'.factorization (p : ℕ) := by
      have hn0 : M' / (p : ℕ) ^ M'.factorization (p : ℕ) ≠ 0 :=
        (Nat.div_pos (Nat.le_of_dvd (Nat.pos_of_ne_zero hM0) hpk) (pow_pos hp.pos _)).ne'
      rw [addOrderOf_nsmul_of_dvd hn0 (by rw [hord]; exact Nat.div_dvd_of_dvd hpk), hord,
        Nat.div_div_self hpk hM0]
    refine ⟨hordp, ?_⟩
    have hk : 0 < M'.factorization (p : ℕ) := hp.factorization_pos_of_dvd hM0 (Nat.dvd_of_mem_primeFactors p.2)
    have hne : (M' / (p : ℕ) ^ M'.factorization (p : ℕ)) • g ≠ 0 := by
      intro h0'
      rw [h0', addOrderOf_zero] at hordp
      have : 1 < (p : ℕ) ^ M'.factorization (p : ℕ) := Nat.one_lt_pow hk.ne' hp.one_lt
      omega

    rcases hgp : (M' / (p : ℕ) ^ M'.factorization (p : ℕ)) • g with _ | @⟨x₁, y₁, h₁⟩
    · exact absurd hgp hne
    · have hroot : (h p).IsRoot x₁ := hcut p _ x₁ y₁ h₁ hgp hordp
      obtain ⟨P, y₂, h₂, hPH, -, hPeq⟩ := (hroots p x₁).mp hroot
      rcases WeierstrassCurve.Affine.Y_eq_of_X_eq h₂.left h₁.left rfl with hy | hy
      · subst hy
        rw [hPeq] at hPH
        exact hPH
      · subst hy
        have hneg : P = -WeierstrassCurve.Affine.Point.some x₁ y₁ h₁ := by
          rw [hPeq, WeierstrassCurve.Affine.Point.neg_some]
        have := H.neg_mem hPH
        rwa [hneg, neg_neg] at this

  set I : AddSubgroup W.toAffine.Point := AddSubgroup.zmultiples g ⊓ H with hI
  haveI hIfin : Finite I :=
    Finite.of_injective (AddSubgroup.inclusion (inf_le_right : I ≤ H)) (AddSubgroup.inclusion_injective _)
  have hIpos : 0 < Nat.card I := Nat.card_pos
  have hdiv : M' ∣ Nat.card I := by
    rw [← Nat.factorization_le_iff_dvd hM0 hIpos.ne', Finsupp.le_def]
    intro p
    by_cases hp : p ∈ M'.primeFactors
    · obtain ⟨hordp, hmemH⟩ := key ⟨p, hp⟩
      have hmem : (M' / p ^ M'.factorization p) • g ∈ I :=
        ⟨AddSubgroup.nsmul_mem _ (AddSubgroup.mem_zmultiples g) _, hmemH⟩
      have hd := AddSubgroup.addOrderOf_dvd_natCard I hmem
      rw [hordp] at hd
      exact ((Nat.prime_of_mem_primeFactors hp).pow_dvd_iff_le_factorization hIpos.ne').mp hd
    · rw [← Nat.support_factorization, Finsupp.notMem_support_iff] at hp
      rw [hp]; exact Nat.zero_le _
  have hIG : I = AddSubgroup.zmultiples g :=
    AddSubgroup.eq_of_le_of_card_ge inf_le_left (by rw [hcardG]; exact Nat.le_of_dvd hIpos hdiv)
  have hIH : I = H :=
    AddSubgroup.eq_of_le_of_card_ge inf_le_right (by rw [hH.2]; exact Nat.le_of_dvd hIpos hdiv)
  exact hIG.symm.trans hIH

end S_WeierstrassCurve_Affine_Point_zmultiples_eq_of_forall_isRoot_iff_of_addOrderOf_eq
end P2MW

-- merged from Theorems/Thm_WeierstrassCurve_Affine_Point_zmultiples_eq_of_forall_isRoot_iff_of_addOrderOf_eq.lean
section
set_option autoImplicit false

theorem WeierstrassCurve.Affine.Point.zmultiples_eq_of_forall_isRoot_iff_of_addOrderOf_eq
    (Ω : Type) [Field Ω] [DecidableEq Ω] (W : WeierstrassCurve Ω) (M' : ℕ) [NeZero M']
    (H : AddSubgroup W.toAffine.Point) (hH : IsAddCyclic H ∧ Nat.card H = M')
    (h : ↥M'.primeFactors → Polynomial Ω) (h0 : ∀ p, h p ≠ 0)
    (hroots : ∀ (p : ↥M'.primeFactors) (x₁ : Ω),
      (h p).IsRoot x₁ ↔ ∃ (P : W.toAffine.Point) (y₁ : Ω) (h₁ : W.toAffine.Nonsingular x₁ y₁),
        P ∈ H ∧ addOrderOf P = (p : ℕ) ^ M'.factorization (p : ℕ) ∧ P = WeierstrassCurve.Affine.Point.some x₁ y₁ h₁)
    (g : W.toAffine.Point)
    (hg : addOrderOf g = M' ∧
      ∀ (p : ↥M'.primeFactors) (n : ℕ) (x₁ y₁ : Ω) (h₁ : W.toAffine.Nonsingular x₁ y₁),
        n • g = WeierstrassCurve.Affine.Point.some x₁ y₁ h₁ → addOrderOf (n • g) = (p : ℕ) ^ M'.factorization (p : ℕ) →
        (h p).IsRoot x₁) :
    AddSubgroup.zmultiples g = H := by p2m_exact_reverting @_root_.P2MW.S_WeierstrassCurve_Affine_Point_zmultiples_eq_of_forall_isRoot_iff_of_addOrderOf_eq.solution

end
