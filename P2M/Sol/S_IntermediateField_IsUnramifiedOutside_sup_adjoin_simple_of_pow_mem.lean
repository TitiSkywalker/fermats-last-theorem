import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Ring.IsFormallyReal
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Geometry.Manifold.Sheaf.LocallyRingedSpace
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Tactic.Monotonicity.Lemmas
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Tactic.ReduceModChar
import Mathlib
import Definitions.Def_GroupCohomology_ContinuousUnramified
import Lean.Compiler.LCNF.Main
import Lean.Elab.BinderPredicates
import Lean.Elab.BuiltinDo.For
import Lean.Elab.BuiltinDo.If
import Lean.Elab.BuiltinDo.Jump
import Lean.Elab.BuiltinDo.Let
import Lean.Elab.BuiltinDo.Match
import Lean.Elab.BuiltinDo.MatchExpr
import Lean.Elab.BuiltinDo.Misc
import Lean.Elab.BuiltinDo.Repeat
import Lean.Elab.BuiltinDo.TryCatch
import Lean.Elab.BuiltinEvalCommand
import Lean.Elab.CheckTactic
import Lean.Elab.Command.WithWeakNamespace
import Lean.Elab.ConfigEval.Builtins
import Lean.Elab.DocString
import Lean.Elab.ErrorExplanation
import Lean.Elab.Extra
import Lean.Elab.GenInjective
import Lean.Elab.GuardMsgs
import Lean.Elab.Idbg
import Lean.Elab.Inductive
import Lean.Elab.InfoTrees
import Lean.Elab.InheritDoc
import Lean.Elab.LetRec
import Lean.Elab.Macro
import Lean.Elab.MacroRules
import Lean.Elab.MatchExpr
import Lean.Elab.Mixfix
import Lean.Elab.Print
import Lean.Elab.Quotation
import Lean.Elab.RecommendedSpelling
import Lean.Elab.StructInst
import Lean.Elab.Structure
import Lean.Elab.Tactic.AsAuxLemma
import Lean.Elab.Tactic.BVDecide.BVTrace
import Lean.Elab.Tactic.BVDecide.Normalize
import Lean.Elab.Tactic.Cbv
import Lean.Elab.Tactic.CbvSimproc
import Lean.Elab.Tactic.Congr
import Lean.Elab.Tactic.Conv.Cbv
import Lean.Elab.Tactic.Conv.Change
import Lean.Elab.Tactic.Conv.Congr
import Lean.Elab.Tactic.Conv.Delta
import Lean.Elab.Tactic.Conv.Lets
import Lean.Elab.Tactic.Conv.Rewrite
import Lean.Elab.Tactic.Conv.Unfold
import Lean.Elab.Tactic.Decide
import Lean.Elab.Tactic.DiscrTreeKey
import Lean.Elab.Tactic.Do.Internal.VCGen.Frontend
import Lean.Elab.Tactic.Do.ProofMode.Cases
import Lean.Elab.Tactic.Do.ProofMode.Clear
import Lean.Elab.Tactic.Do.ProofMode.Constructor
import Lean.Elab.Tactic.Do.ProofMode.Delab
import Lean.Elab.Tactic.Do.ProofMode.Exfalso
import Lean.Elab.Tactic.Do.ProofMode.Have
import Lean.Elab.Tactic.Do.ProofMode.LeftRight
import Lean.Elab.Tactic.Do.ProofMode.Refine
import Lean.Elab.Tactic.Do.ProofMode.RenameI
import Lean.Elab.Tactic.Do.ProofMode.Revert
import Lean.Elab.Tactic.Do.ProofMode.Specialize
import Lean.Elab.Tactic.Do.Spec
import Lean.Elab.Tactic.Do.Syntax
import Lean.Elab.Tactic.ExposeNames
import Lean.Elab.Tactic.Generalize
import Lean.Elab.Tactic.Grind.BuiltinTactic
import Lean.Elab.Tactic.Grind.Cbv
import Lean.Elab.Tactic.Grind.DSimp
import Lean.Elab.Tactic.Grind.DSimprocDSLBuiltin
import Lean.Elab.Tactic.Grind.Have
import Lean.Elab.Tactic.Grind.Lint
import Lean.Elab.Tactic.Grind.RegisterSymDSimp
import Lean.Elab.Tactic.Grind.RegisterSymSimp
import Lean.Elab.Tactic.Grind.Rewrite
import Lean.Elab.Tactic.Grind.ShowState
import Lean.Elab.Tactic.Grind.SimprocDSLBuiltin
import Lean.Elab.Tactic.Grind.Sym
import Lean.Elab.Tactic.Grind.Trace
import Lean.Elab.Tactic.Guard
import Lean.Elab.Tactic.Impossible
import Lean.Elab.Tactic.Injection
import Lean.Elab.Tactic.Match
import Lean.Elab.Tactic.NormCast
import Lean.Elab.Tactic.Repeat
import Lean.Elab.Tactic.Rewrites
import Lean.Elab.Tactic.Rfl
import Lean.Elab.Tactic.Show
import Lean.Elab.Tactic.ShowTerm
import Lean.Elab.Tactic.SimpArith
import Lean.Elab.Tactic.Simpa
import Lean.Elab.Tactic.Simproc
import Lean.Elab.Tactic.Symm
import Lean.Elab.Time
import Lean.Compiler.LCNF.CompilerM
import Lean.Elab.BuiltinDo.Basic
import Lean.Elab.BuiltinDo.Forward
import Lean.Elab.Notation
import Lean.Elab.StructInstHint
import Lean.Elab.Tactic.BVDecide.BVCheck
import Lean.Elab.Tactic.Change
import Lean.Elab.Tactic.Delta
import Lean.Elab.Tactic.Do.Internal.VCGen.Driver
import Lean.Elab.Tactic.Do.Internal.VCGen.FrameProcAttr
import Lean.Elab.Tactic.Do.ProofMode.Assumption
import Lean.Elab.Tactic.Do.ProofMode.Frame
import Lean.Elab.Tactic.Do.ProofMode.Intro
import Lean.Elab.Tactic.Do.ProofMode.Pure
import Lean.Elab.Tactic.Do.VCGen
import Lean.Elab.Tactic.Do.VCGen.SuggestInvariant
import Lean.Elab.Tactic.Grind.Filter
import Lean.Elab.Tactic.Lets
import Lean.Elab.Tactic.Unfold
import Lean.Linter.MissingDocs
import Lean.Meta.CheckTactic
import Lean.Meta.Tactic
import Lean.Meta.Tactic.Cbv.CbvSimproc
namespace P2MW.S_IntermediateField_IsUnramifiedOutside_sup_adjoin_simple_of_pow_mem

set_option autoImplicit false
set_option linter.unusedSectionVars false

local instance isAlgebraicQbar_kf : Algebra.IsAlgebraic ℚ (AlgebraicClosure ℚ) := AlgebraicClosure.isAlgebraic ℚ

namespace P2MKfield

open ValuationSubring
open scoped Pointwise

local notation "ℚb" => (AlgebraicClosure ℚ)
local notation "Γ" => (AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ)

lemma val_mul_lt_one (A : ValuationSubring ℚb) {x y : ℚb} (hx : A.valuation x ≤ 1) (hy : A.valuation y < 1) :
    A.valuation (x * y) < 1 := by
  rw [map_mul]
  exact (mul_le_of_le_one_left' hx).trans_lt hy

lemma not_liesOverPrime_of_ne (A : ValuationSubring ℚb) {q q' : ℕ} (hq : q.Prime) (hq' : q'.Prime) (hne : q ≠ q')
    (h : A.LiesOverPrime q) : ¬ A.LiesOverPrime q' := by
  intro h'
  obtain ⟨a, b, hab⟩ := ((Nat.coprime_primes hq hq').2 hne).isCoprime
  have hab' : (a : ℚb) * q + (b : ℚb) * q' = 1 := by exact_mod_cast congrArg (fun z : ℤ => (z : ℚb)) hab
  have hlt : A.valuation ((a : ℚb) * q + (b : ℚb) * q') < 1 :=
    Valuation.map_add_lt _ (val_mul_lt_one A ((A.valuation_le_one_iff _).2 (intCast_mem A a)) h)
      (val_mul_lt_one A ((A.valuation_le_one_iff _).2 (intCast_mem A b)) h')
  rw [hab', map_one] at hlt
  exact lt_irrefl _ hlt

lemma val_sub_lt_one_of_mem_inertia (A : ValuationSubring ℚb) {σ : Γ} (hσ : σ ∈ A.inertiaSubgroupIn ℚ) {a : ℚb}
    (ha : a ∈ A) : A.valuation (σ a - a) < 1 := by
  obtain ⟨τ, hτ, rfl⟩ := Subgroup.mem_map.1 hσ
  rw [ValuationSubring.inertiaSubgroup, MonoidHom.mem_ker] at hτ
  have h1 := RingEquiv.congr_fun hτ (IsLocalRing.residue A ⟨a, ha⟩)
  rw [MulSemiringAction.toRingAut_apply, MulSemiringAction.toRingEquiv_apply, RingAut.one_apply,
    ← IsLocalRing.ResidueField.residue_smul] at h1
  have h1' : τ • (⟨a, ha⟩ : A) - ⟨a, ha⟩ ∈ IsLocalRing.maximalIdeal A := Ideal.Quotient.eq.1 h1
  exact (A.coe_mem_nonunits_iff).2 h1'

lemma smul_mem_of_mem_inertia (A : ValuationSubring ℚb) {σ : Γ} (hσ : σ ∈ A.inertiaSubgroupIn ℚ) {a : ℚb} (ha : a ∈ A) :
    σ a ∈ A := by
  obtain ⟨τ, _, rfl⟩ := Subgroup.mem_map.1 hσ
  have hτA : (τ : Γ) • A = A := τ.2
  have : (τ : Γ) • a ∈ (τ : Γ) • A := smul_mem_pointwise_smul _ _ _ ha
  rw [hτA] at this
  exact this

lemma mem_fixingSubgroup_adjoin_of_apply_eq {σ : Γ} {α : ℚb} (h : σ α = α) :
    σ ∈ (IntermediateField.adjoin ℚ {α}).fixingSubgroup := by
  rw [IntermediateField.mem_fixingSubgroup_iff]
  intro x hx
  have hle : IntermediateField.adjoin ℚ {α} ≤ IntermediateField.fixedField (Subgroup.zpowers σ) := by
    rw [IntermediateField.adjoin_simple_le_iff, IntermediateField.mem_fixedField_iff]
    intro f hf
    have hst : Subgroup.zpowers σ ≤ MulAction.stabilizer Γ α := by
      rw [Subgroup.zpowers_le, MulAction.mem_stabilizer_iff]; exact h
    exact hst hf
  exact (IntermediateField.mem_fixedField_iff _ _).1 (hle hx) σ (Subgroup.mem_zpowers σ)

end P2MKfield

open P2MKfield in
theorem solution
    (S : Finset Nat.Primes) {p : ℕ} (hp : p.Prime) (hpS : (⟨p, hp⟩ : Nat.Primes) ∈ S)
    {F : IntermediateField ℚ (AlgebraicClosure ℚ)} (hF : F.IsUnramifiedOutside S)
    {α : AlgebraicClosure ℚ} (hα : α ^ p ∈ F)
    (hαS : ∀ A : ValuationSubring (AlgebraicClosure ℚ), (∀ q ∈ S, ¬ A.LiesOverPrime ((q : Nat.Primes) : ℕ)) →
      α ^ p ∈ A ∧ (α ^ p)⁻¹ ∈ A) :
    (F ⊔ IntermediateField.adjoin ℚ {α}).IsUnramifiedOutside S := by
  haveI := hF.1
  refine ⟨?_, fun q hq A hA σ hσ => ?_⟩
  ·
    have h1 : FiniteDimensional ℚ (IntermediateField.adjoin ℚ {α}) := by
      have := IntermediateField.adjoin.finiteDimensional ((Algebra.IsAlgebraic.isAlgebraic (R := ℚ) α).isIntegral)
      convert this
    have := @IntermediateField.finiteDimensional_sup ℚ (AlgebraicClosure ℚ) _ _ _ F (IntermediateField.adjoin ℚ {α})
      (by convert hF.1) (by convert h1)
    convert this
  · rw [IntermediateField.fixingSubgroup_sup, Subgroup.mem_inf]
    have hσF : σ ∈ F.fixingSubgroup := hF.2 q hq A hA hσ
    refine ⟨hσF, mem_fixingSubgroup_adjoin_of_apply_eq ?_⟩

    have hAS : ∀ q' ∈ S, ¬ A.LiesOverPrime ((q' : Nat.Primes) : ℕ) := by
      intro q' hq'S
      refine not_liesOverPrime_of_ne A q.2 q'.2 (fun h => hq ?_) hA
      have : q = q' := Subtype.ext h
      rwa [this]
    have hAp : ¬ A.LiesOverPrime p := hAS ⟨p, hp⟩ hpS
    obtain ⟨huA, huA'⟩ := hαS A hAS
    have hσu : σ (α ^ p) = α ^ p := (IntermediateField.mem_fixingSubgroup_iff _ _).1 hσF _ hα
    by_cases hα0 : α = 0
    · rw [hα0, map_zero]

    have hp0 : p ≠ 0 := hp.ne_zero
    have hvα : A.valuation α = 1 := by
      have hu1 : A.valuation (α ^ p) ≤ 1 := (A.valuation_le_one_iff _).2 huA
      have hu2 : A.valuation (α ^ p)⁻¹ ≤ 1 := (A.valuation_le_one_iff _).2 huA'
      have hu0 : A.valuation (α ^ p) ≠ 0 := by
        rw [Valuation.ne_zero_iff]; exact pow_ne_zero _ hα0
      rw [map_inv₀, inv_le_one₀ (zero_lt_iff.2 hu0)] at hu2
      have hu : A.valuation (α ^ p) = 1 := le_antisymm hu1 hu2
      rw [map_pow] at hu
      rcases lt_trichotomy (A.valuation α) 1 with h | h | h
      · exact absurd hu (pow_lt_one₀ zero_le' h hp0).ne
      · exact h
      · exact absurd hu (one_lt_pow₀ h hp0).ne'
    have hαA : α ∈ A := (A.valuation_le_one_iff _).1 hvα.le
    have hαA' : α⁻¹ ∈ A := (A.valuation_le_one_iff _).1 (by rw [map_inv₀, hvα, inv_one])

    set ξ : AlgebraicClosure ℚ := σ α * α⁻¹ with hξ
    have hσα : σ α = ξ * α := by rw [hξ, inv_mul_cancel_right₀ hα0]
    have hξp : ξ ^ p = 1 := by
      rw [hξ, mul_pow, ← map_pow, hσu, inv_pow, mul_inv_cancel₀ (pow_ne_zero _ hα0)]
    have hξA : ξ ∈ A := A.mul_mem _ _ (smul_mem_of_mem_inertia A hσ hαA) hαA'
    have hvξ : A.valuation ξ ≤ 1 := (A.valuation_le_one_iff _).2 hξA

    have hv1 : A.valuation (ξ - 1) < 1 := by
      have h := val_sub_lt_one_of_mem_inertia A hσ hαA
      rw [hσα, ← sub_one_mul, map_mul, hvα, mul_one] at h
      exact h

    have hvi : ∀ i : ℕ, A.valuation (ξ ^ i - 1) < 1 := by
      intro i
      rw [← geom_sum_mul, map_mul]
      refine (mul_le_of_le_one_left' ?_).trans_lt hv1
      refine Valuation.map_sum_le _ fun j _ => ?_
      rw [map_pow]; exact pow_le_one₀ zero_le' hvξ

    have hs : (∑ i ∈ Finset.range p, ξ ^ i) ≠ 0 := by
      intro hs0
      have hlt : A.valuation (∑ i ∈ Finset.range p, (ξ ^ i - 1)) < 1 :=
        Valuation.map_sum_lt _ one_ne_zero fun i _ => hvi i
      rw [Finset.sum_sub_distrib, hs0, Finset.sum_const, Finset.card_range, zero_sub, Valuation.map_neg,
        nsmul_eq_mul, mul_one] at hlt
      exact hAp hlt

    have hzero : (∑ i ∈ Finset.range p, ξ ^ i) * (ξ - 1) = 0 := by rw [geom_sum_mul, hξp, sub_self]
    rcases mul_eq_zero.1 hzero with h | h
    · exact absurd h hs
    · rw [sub_eq_zero] at h
      rw [hσα, h, one_mul]
