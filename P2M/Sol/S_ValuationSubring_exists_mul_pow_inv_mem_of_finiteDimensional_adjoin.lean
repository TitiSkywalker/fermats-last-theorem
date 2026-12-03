import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Order.Sub.Prod
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.IsFormallyReal
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Basic
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.Category.Semilat
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.SuccPred.Tree
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.Valuation.LocalSubring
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
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Tactic.ReduceModChar
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.PEmptyInstances
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.AlgebraicGeometry.Limits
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
import Mathlib.CategoryTheory.Category.Bipointed
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Types.Basic
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.Lean.Elab.Tactic.Basic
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
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.LocalRing.LocalSubring
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.Valuation.Integral
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.LinearMapCompletion
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_ValuationSubring_exists_mul_pow_inv_mem_of_finiteDimensional_adjoin

set_option autoImplicit false
set_option maxHeartbeats 8000000

open Polynomial

theorem solution
    {L : Type*} [Field L] {F : Type*} [Field F] [Algebra L F]
    (f : F) [FiniteDimensional (IntermediateField.adjoin L ({f} : Set F)) F]
    (u : F)
    (h₁ : ∀ V : ValuationSubring F, (∀ a : L, algebraMap L F a ∈ V) → f ∈ V → u ∈ V) :
    ∃ m : ℕ, ∀ V : ValuationSubring F, (∀ a : L, algebraMap L F a ∈ V) → f ∉ V →
      u * (f ^ m)⁻¹ ∈ V := by
  classical

  set s : Set F := Set.range (algebraMap L F) ∪ {f} with hs
  have hint : IsIntegral (Algebra.adjoin L ({f} : Set F)) u := by
    have h := iInf_valuationSubring_superset (s := s)
    have hmem : u ∈ (integralClosure (Subring.closure s) F).toSubring := by
      rw [← h]
      simp only [Subring.mem_iInf]
      rintro ⟨V, hV⟩
      exact h₁ V (fun c => hV (Or.inl ⟨c, rfl⟩)) (hV (Or.inr rfl))
    have hint0 : IsIntegral (Subring.closure s) u := hmem
    have hcl : Subring.closure s = (Algebra.adjoin L ({f} : Set F)).toSubring :=
      (Algebra.adjoin_eq_ring_closure _).symm
    refine hint0.map_of_comp_eq (Subring.inclusion hcl.le) (RingHom.id F) ?_
    ext a; exact (Subring.coe_inclusion hcl.le a).symm

  obtain ⟨p, hpmon, hpev⟩ := hint
  set pF : Polynomial F := p.map (algebraMap (Algebra.adjoin L ({f} : Set F)) F) with hpF
  have hpFmon : pF.Monic := hpmon.map _
  have hpFev : pF.eval u = 0 := by rw [hpF, Polynomial.eval_map]; exact hpev

  have hrange : ∀ j, ∃ qj : Polynomial L, Polynomial.aeval f qj = (p.coeff j : F) := by
    intro j
    have hmem : (↑(p.coeff j) : F) ∈ (Polynomial.aeval (R := L) f).range := by
      rw [← Algebra.adjoin_singleton_eq_range_aeval]; exact (p.coeff j).2
    exact hmem
  choose qfn hqfn using hrange
  set n := pF.natDegree with hn
  have hnpn : p.natDegree = n := (hpmon.natDegree_map _).symm
  set m : ℕ := (Finset.range (n + 1)).sup (fun j => (qfn j).natDegree) with hm
  refine ⟨m, fun V hL hfV => ?_⟩
  have hf0 : f ≠ 0 := fun h0 => hfV (h0 ▸ V.zero_mem)
  have hfinv : f⁻¹ ∈ V := (V.mem_or_inv_mem f).resolve_left hfV
  set r : F := (f ^ m)⁻¹ with hr
  set qF : Polynomial F := scaleRoots pF r with hqF
  have hndqF : qF.natDegree = n := by rw [hqF, Polynomial.natDegree_scaleRoots, ← hn]
  have hqFmon : qF.Monic := by
    rw [Polynomial.Monic, Polynomial.leadingCoeff, hndqF, hqF, coeff_scaleRoots,
      ← hn, tsub_self, pow_zero, mul_one, hn, ← Polynomial.leadingCoeff]
    exact hpFmon
  have hqFev : qF.eval (r * u) = 0 := by
    have h := Polynomial.scaleRoots_eval₂_mul (RingHom.id F) u r (p := pF)
    simp only [eval₂_id, RingHom.id_apply] at h
    rw [hqF, h, hpFev, mul_zero]

  set s' : Set F := Set.range (algebraMap L F) ∪ {f⁻¹} with hs'
  set S' : Subring F := Subring.closure s' with hS'
  have hLS' : ∀ c : L, algebraMap L F c ∈ S' := fun c =>
    Subring.subset_closure (Or.inl ⟨c, rfl⟩)
  have hfinvS' : f⁻¹ ∈ S' := Subring.subset_closure (Or.inr rfl)
  have hqFcoeff : ∀ j, qF.coeff j ∈ S' := by
    intro j
    rw [hqF, coeff_scaleRoots, ← hn]
    rcases lt_trichotomy j n with hjn | rfl | hjn
    · have halg : (algebraMap (Algebra.adjoin L ({f} : Set F)) F) (p.coeff j) =
          aeval f (qfn j) := (hqfn j).symm
      rw [hpF, coeff_map, halg, hr, inv_pow, ← pow_mul]
      set M := m * (n - j)
      have hjr : j ∈ Finset.range (n + 1) := Finset.mem_range.mpr (by omega)
      have hdeg : (qfn j).natDegree ≤ M := by
        have h1 : (qfn j).natDegree ≤ m :=
          Finset.le_sup (f := fun j => (qfn j).natDegree) hjr
        have h2 : 1 ≤ n - j := by omega
        calc (qfn j).natDegree ≤ m := h1
          _ = m * 1 := (mul_one m).symm
          _ ≤ m * (n - j) := Nat.mul_le_mul_left m h2
      rw [aeval_eq_sum_range, Finset.sum_mul]
      refine Subring.sum_mem _ ?_
      intro ℓ hℓ
      have hℓM : ℓ ≤ M := (Nat.lt_succ_iff.mp (Finset.mem_range.mp hℓ)).trans hdeg
      rw [Algebra.smul_def, mul_assoc]
      refine mul_mem (hLS' _) ?_
      rw [show f ^ ℓ * (f ^ M)⁻¹ = (f⁻¹) ^ (M - ℓ) from ?_]
      · exact pow_mem hfinvS' _
      · conv_lhs => rw [show (M : ℕ) = ℓ + (M - ℓ) from (Nat.add_sub_cancel' hℓM).symm,
          pow_add, mul_inv, ← mul_assoc, mul_inv_cancel₀ (pow_ne_zero ℓ hf0), one_mul, ← inv_pow]
    · rw [tsub_self, pow_zero, mul_one,
        show pF.coeff n = 1 from hn ▸ hpFmon]
      exact S'.one_mem
    · rw [pF.coeff_eq_zero_of_natDegree_lt (hn ▸ hjn), zero_mul]
      exact S'.zero_mem

  have hint2 : u * (f^m)⁻¹ ∈ (integralClosure S' F).toSubring := by
    rw [show u * (f^m)⁻¹ = r * u from by rw [hr]; ring]
    have hsub : ↑qF.coeffs ⊆ (S' : Set F) := by
      intro c hc
      obtain ⟨j, _, rfl⟩ := Polynomial.mem_coeffs_iff.mp hc
      exact hqFcoeff j
    refine ⟨qF.toSubring S' hsub, ?_, ?_⟩
    · exact (Polynomial.monic_toSubring _ _ _).mpr hqFmon
    · have hmap : (algebraMap (↥S') F : ↥S' →+* F) = S'.subtype := rfl
      rw [Polynomial.eval₂_eq_eval_map, hmap, Polynomial.map_toSubring _ _ hsub]
      exact hqFev
  rw [← iInf_valuationSubring_superset (s := s')] at hint2
  simp only [Subring.mem_iInf] at hint2
  exact hint2 ⟨V, fun x hx => hx.elim (fun ⟨c, hc⟩ => hc ▸ hL c) (fun hx => hx ▸ hfinv)⟩

end S_ValuationSubring_exists_mul_pow_inv_mem_of_finiteDimensional_adjoin
end P2MW

-- merged from Theorems/Thm_ValuationSubring_exists_mul_pow_inv_mem_of_finiteDimensional_adjoin.lean
section
theorem ValuationSubring.exists_mul_pow_inv_mem_of_finiteDimensional_adjoin
    {L : Type*} [Field L] {F : Type*} [Field F] [Algebra L F]
    (f : F) [FiniteDimensional (IntermediateField.adjoin L ({f} : Set F)) F]
    (u : F)
    (h₁ : ∀ V : ValuationSubring F, (∀ a : L, algebraMap L F a ∈ V) → f ∈ V → u ∈ V) :
    ∃ m : ℕ, ∀ V : ValuationSubring F, (∀ a : L, algebraMap L F a ∈ V) → f ∉ V →
      u * (f ^ m)⁻¹ ∈ V := by p2m_exact_reverting @_root_.P2MW.S_ValuationSubring_exists_mul_pow_inv_mem_of_finiteDimensional_adjoin.solution

end
