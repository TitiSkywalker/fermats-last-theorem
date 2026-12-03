import Mathlib.Algebra.Ring.IsFormallyReal
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.Complex.UnitDisc.Basic
import Mathlib.NumberTheory.EulerProduct.Basic
import Mathlib.NumberTheory.Pell
import Mathlib.NumberTheory.Zsqrtd.GaussianInt
import Mathlib.RingTheory.WittVector.IsPoly
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Category.Compactum
import Mathlib
import Definitions.Def_ArtinL_EulerFactor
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
namespace P2MW.S_ArtinL_hasProd_inv_eval_eulerFactor_of_lSeriesSummable

set_option autoImplicit false

noncomputable section

open Polynomial
open scoped MatrixGroups

namespace ArtinEulerRhoProof

theorem tsum_coeff_inv_mul_eval (E : ℂ[X]) (hE : E.coeff 0 = 1) (x : ℂ)
    (hsum : Summable fun k : ℕ => ‖PowerSeries.coeff k ((E : PowerSeries ℂ)⁻¹) * x ^ k‖) :
    (∑' k : ℕ, PowerSeries.coeff k ((E : PowerSeries ℂ)⁻¹) * x ^ k) * E.eval x = 1 := by
  set c : ℕ → ℂ := fun k => PowerSeries.coeff k ((E : PowerSeries ℂ)⁻¹) * x ^ k with hc
  set a : ℕ → ℂ := fun j => E.coeff j * x ^ j with ha
  have hE0 : PowerSeries.constantCoeff (E : PowerSeries ℂ) ≠ 0 := by
    rw [Polynomial.constantCoeff_coe, hE]
    exact one_ne_zero
  have ha_zero : ∀ j ∉ Finset.range (E.natDegree + 1), a j = 0 := by
    intro j hj
    rw [Finset.mem_range, not_lt] at hj
    rw [ha]
    dsimp only
    rw [Polynomial.coeff_eq_zero_of_natDegree_lt (Nat.lt_of_succ_le hj), zero_mul]
  have ha_sum : Summable fun j => ‖a j‖ := by
    refine summable_of_ne_finset_zero (s := Finset.range (E.natDegree + 1)) fun j hj => ?_
    rw [ha_zero j hj, norm_zero]
  have heval : E.eval x = ∑' j, a j := by
    rw [tsum_eq_sum ha_zero, Polynomial.eval_eq_sum_range]
  rw [heval, tsum_mul_tsum_eq_tsum_sum_antidiagonal_of_summable_norm hsum ha_sum]
  have hinner : ∀ m : ℕ, ∑ kl ∈ Finset.HasAntidiagonal.antidiagonal m, c kl.1 * a kl.2 =
      if m = 0 then 1 else 0 := by
    intro m
    have h1 : ∑ kl ∈ Finset.HasAntidiagonal.antidiagonal m, c kl.1 * a kl.2 =
        (∑ kl ∈ Finset.HasAntidiagonal.antidiagonal m, PowerSeries.coeff kl.1 ((E : PowerSeries ℂ)⁻¹) *
          PowerSeries.coeff kl.2 (E : PowerSeries ℂ)) * x ^ m := by
      rw [Finset.sum_mul]
      refine Finset.sum_congr rfl fun kl hkl => ?_
      rw [Finset.HasAntidiagonal.mem_antidiagonal] at hkl
      rw [hc, ha]
      dsimp only
      rw [Polynomial.coeff_coe, ← hkl, pow_add]
      ring
    rw [h1, ← PowerSeries.coeff_mul, PowerSeries.inv_mul_cancel _ hE0, PowerSeries.coeff_one]
    split_ifs with hm
    · rw [hm, pow_zero, one_mul]
    · rw [zero_mul]
  rw [tsum_congr hinner]
  exact tsum_ite_eq 0 1

theorem eval_ne_zero_of_summable (E : ℂ[X]) (hE : E.coeff 0 = 1) (x : ℂ)
    (hsum : Summable fun k : ℕ => ‖PowerSeries.coeff k ((E : PowerSeries ℂ)⁻¹) * x ^ k‖) :
    E.eval x ≠ 0 := by
  intro h
  have := tsum_coeff_inv_mul_eval E hE x hsum
  rw [h, mul_zero] at this
  exact zero_ne_one this

theorem hasSum_coeff_inv (E : ℂ[X]) (hE : E.coeff 0 = 1) (x : ℂ)
    (hsum : Summable fun k : ℕ => ‖PowerSeries.coeff k ((E : PowerSeries ℂ)⁻¹) * x ^ k‖) :
    HasSum (fun k : ℕ => PowerSeries.coeff k ((E : PowerSeries ℂ)⁻¹) * x ^ k) (E.eval x)⁻¹ := by
  have h := tsum_coeff_inv_mul_eval E hE x hsum
  have hne := eval_ne_zero_of_summable E hE x hsum
  have heq : ∑' k : ℕ, PowerSeries.coeff k ((E : PowerSeries ℂ)⁻¹) * x ^ k = (E.eval x)⁻¹ :=
    eq_inv_of_mul_eq_one_left h
  rw [← heq]
  exact hsum.of_norm.hasSum

variable {n : ℕ}

local notation "Γℚ" => (AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ)

theorem coeffPrimePow_zero (ρ : Γℚ →* GL (Fin n) ℂ) (p : ℕ) : ArtinL.coeffPrimePow ρ p 0 = 1 := by
  unfold ArtinL.coeffPrimePow
  rw [PowerSeries.coeff_zero_eq_constantCoeff_apply, PowerSeries.constantCoeff_inv,
    Polynomial.constantCoeff_coe, ArtinL.coeff_eulerFactor_zero, inv_one]

theorem coeff_prime_pow (ρ : Γℚ →* GL (Fin n) ℂ) {p : ℕ} (hp : p.Prime) (k : ℕ) :
    ArtinL.coeff ρ (p ^ k) = ArtinL.coeffPrimePow ρ p k := by
  unfold ArtinL.coeff
  rw [if_neg (pow_ne_zero k hp.ne_zero), Nat.Prime.factorization_pow hp,
    Finsupp.prod_single_index (coeffPrimePow_zero ρ p)]

theorem coeff_mul_of_coprime (ρ : Γℚ →* GL (Fin n) ℂ) {a b : ℕ} (hab : Nat.Coprime a b) :
    ArtinL.coeff ρ (a * b) = ArtinL.coeff ρ a * ArtinL.coeff ρ b := by
  rcases Nat.eq_zero_or_pos a with rfl | ha
  · rw [zero_mul, ArtinL.coeff_zero, zero_mul]
  rcases Nat.eq_zero_or_pos b with rfl | hb
  · rw [mul_zero, ArtinL.coeff_zero, mul_zero]
  unfold ArtinL.coeff
  rw [if_neg (Nat.mul_ne_zero ha.ne' hb.ne'), if_neg ha.ne', if_neg hb.ne',
    Nat.factorization_mul ha.ne' hb.ne', Finsupp.prod_add_index_of_disjoint]
  rw [Nat.support_factorization, Nat.support_factorization]
  exact hab.disjoint_primeFactors

theorem natCast_pow_cpow (m e : ℕ) (z : ℂ) : (((m ^ e : ℕ)) : ℂ) ^ z = ((m : ℂ) ^ z) ^ e := by
  induction e with
  | zero => rw [pow_zero, pow_zero, Nat.cast_one, Complex.one_cpow]
  | succ e ih => rw [pow_succ, Nat.cast_mul, Complex.natCast_mul_natCast_cpow, ih, pow_succ]

theorem term_mul_of_coprime (ρ : Γℚ →* GL (Fin n) ℂ) (s : ℂ) {a b : ℕ} (hab : Nat.Coprime a b) :
    LSeries.term (ArtinL.coeff ρ) s (a * b) =
      LSeries.term (ArtinL.coeff ρ) s a * LSeries.term (ArtinL.coeff ρ) s b := by
  rcases Nat.eq_zero_or_pos a with rfl | ha
  · rw [zero_mul, LSeries.term_zero, zero_mul]
  rcases Nat.eq_zero_or_pos b with rfl | hb
  · rw [mul_zero, LSeries.term_zero, mul_zero]
  rw [LSeries.term_of_ne_zero (Nat.mul_ne_zero ha.ne' hb.ne'), LSeries.term_of_ne_zero ha.ne',
    LSeries.term_of_ne_zero hb.ne', coeff_mul_of_coprime ρ hab, Nat.cast_mul,
    Complex.natCast_mul_natCast_cpow, mul_div_mul_comm]

theorem term_one (ρ : Γℚ →* GL (Fin n) ℂ) (s : ℂ) : LSeries.term (ArtinL.coeff ρ) s 1 = 1 := by
  rw [LSeries.term_of_ne_zero one_ne_zero, ArtinL.coeff_one, Nat.cast_one, Complex.one_cpow,
    div_one]

theorem term_prime_pow (ρ : Γℚ →* GL (Fin n) ℂ) (s : ℂ) {p : ℕ} (hp : p.Prime) (k : ℕ) :
    LSeries.term (ArtinL.coeff ρ) s (p ^ k) =
      ArtinL.coeffPrimePow ρ p k * ((p : ℂ) ^ (-s)) ^ k := by
  rw [LSeries.term_of_ne_zero (pow_ne_zero k hp.ne_zero), coeff_prime_pow ρ hp, div_eq_mul_inv,
    ← Complex.cpow_neg, natCast_pow_cpow]

theorem summable_norm_coeffPrimePow (ρ : Γℚ →* GL (Fin n) ℂ) {s : ℂ}
    (hsum : LSeriesSummable (ArtinL.coeff ρ) s) {p : ℕ} (hp : p.Prime) :
    Summable fun k : ℕ =>
      ‖PowerSeries.coeff k ((ArtinL.eulerFactor ρ p : PowerSeries ℂ)⁻¹) * ((p : ℂ) ^ (-s)) ^ k‖ := by
  have h := hsum.norm.comp_injective (Nat.pow_right_injective hp.two_le)
  refine h.congr fun k => ?_
  show ‖LSeries.term (ArtinL.coeff ρ) s (p ^ k)‖ = _
  rw [term_prime_pow ρ s hp]
  rfl

theorem local_part (ρ : Γℚ →* GL (Fin n) ℂ) {s : ℂ} (hsum : LSeriesSummable (ArtinL.coeff ρ) s)
    {p : ℕ} (hp : p.Prime) :
    HasSum (fun e : ℕ => ArtinL.coeffPrimePow ρ p e * ((p : ℂ) ^ (-s)) ^ e)
        ((ArtinL.eulerFactor ρ p).eval ((p : ℂ) ^ (-s)))⁻¹ ∧
      (ArtinL.eulerFactor ρ p).eval ((p : ℂ) ^ (-s)) ≠ 0 :=
  ⟨hasSum_coeff_inv _ (ArtinL.coeff_eulerFactor_zero ρ p) _ (summable_norm_coeffPrimePow ρ hsum hp),
    eval_ne_zero_of_summable _ (ArtinL.coeff_eulerFactor_zero ρ p) _
      (summable_norm_coeffPrimePow ρ hsum hp)⟩

theorem global_part (ρ : Γℚ →* GL (Fin n) ℂ) {s : ℂ} (hsum : LSeriesSummable (ArtinL.coeff ρ) s) :
    HasProd (fun p : Nat.Primes => ((ArtinL.eulerFactor ρ p).eval ((p : ℂ) ^ (-s)))⁻¹)
      (ArtinL.LSeries ρ s) := by
  have h := EulerProduct.eulerProduct_hasProd (f := LSeries.term (ArtinL.coeff ρ) s)
    (term_one ρ s) (fun hmn => term_mul_of_coprime ρ s hmn) hsum.norm (LSeries.term_zero _ _)
  have hfun : (fun p : Nat.Primes => ∑' e : ℕ, LSeries.term (ArtinL.coeff ρ) s (p ^ e)) =
      fun p : Nat.Primes => ((ArtinL.eulerFactor ρ p).eval ((p : ℂ) ^ (-s)))⁻¹ := by
    funext p
    simp_rw [term_prime_pow ρ s p.2]
    exact (local_part ρ hsum p.2).1.tsum_eq
  rw [hfun] at h
  exact h

end ArtinEulerRhoProof

theorem solution {n : ℕ}
    (ρ : (AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ) →* GL (Fin n) ℂ)
    {s : ℂ} (hsum : LSeriesSummable (ArtinL.coeff ρ) s) :
    (∀ p : ℕ, p.Prime →
      HasSum (fun e : ℕ => ArtinL.coeffPrimePow ρ p e * ((p : ℂ) ^ (-s)) ^ e)
          ((ArtinL.eulerFactor ρ p).eval ((p : ℂ) ^ (-s)))⁻¹ ∧
        (ArtinL.eulerFactor ρ p).eval ((p : ℂ) ^ (-s)) ≠ 0) ∧
    HasProd (fun p : Nat.Primes => ((ArtinL.eulerFactor ρ p).eval ((p : ℂ) ^ (-s)))⁻¹)
      (ArtinL.LSeries ρ s) :=
  ⟨fun _ hp => ArtinEulerRhoProof.local_part ρ hsum hp, ArtinEulerRhoProof.global_part ρ hsum⟩

end
