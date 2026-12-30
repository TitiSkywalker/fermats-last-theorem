module
public import Definitions.Def_ModularCurve_EisensteinTwoCoeff
import Mathlib.Data.ZMod.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.Ring.RingNF
import Mathlib.Tactic.Ring.Basic
import Mathlib.Tactic.TryThis
import Mathlib.Util.AtomM.Recurse
import Mathlib.Tactic.LinearCombination
import Lean.Compiler.LCNF.Main
import Lean.Data.RBTree
import Lean.Elab.AssertExists
import Lean.Elab.BinderPredicates
import Lean.Elab.BuiltinCommand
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
import Lean.Elab.BuiltinTerm
import Lean.Elab.CheckTactic
import Lean.Elab.Command.WithWeakNamespace
import Lean.Elab.ConfigEval.Builtins
import Lean.Elab.Declaration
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
import Lean.Elab.Tactic.Calc
import Lean.Elab.Tactic.Cbv
import Lean.Elab.Tactic.CbvSimproc
import Lean.Elab.Tactic.Classical
import Lean.Elab.Tactic.Congr
import Lean.Elab.Tactic.Conv.Cbv
import Lean.Elab.Tactic.Conv.Change
import Lean.Elab.Tactic.Conv.Congr
import Lean.Elab.Tactic.Conv.Delta
import Lean.Elab.Tactic.Conv.Lets
import Lean.Elab.Tactic.Conv.Pattern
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
import Lean.Elab.Tactic.Ext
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
import Lean.Elab.Tactic.Omega.Frontend
import Lean.Elab.Tactic.RCases
import Lean.Elab.Tactic.Repeat
import Lean.Elab.Tactic.Rewrites
import Lean.Elab.Tactic.Rfl
import Lean.Elab.Tactic.Show
import Lean.Elab.Tactic.ShowTerm
import Lean.Elab.Tactic.SimpArith
import Lean.Elab.Tactic.Simpa
import Lean.Elab.Tactic.Simproc
import Lean.Elab.Tactic.SolveByElim
import Lean.Elab.Tactic.Symm
import Lean.Elab.Time
import Lean.Linter.EnvLinter.Frontend
import Lean.Server.Watchdog
import Lean.Compiler.LCNF.CompilerM
import Lean.Data.FuzzyMatching
import Lean.Data.RBMap
import Lean.Elab.BuiltinDo.Basic
import Lean.Elab.BuiltinDo.Forward
import Lean.Elab.Calc
import Lean.Elab.MutualDef
import Lean.Elab.MutualInductive
import Lean.Elab.Notation
import Lean.Elab.StructInstHint
import Lean.Elab.Tactic.BVDecide.BVCheck
import Lean.Elab.Tactic.Change
import Lean.Elab.Tactic.Conv.Simp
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
import Lean.Elab.Tactic.Induction
import Lean.Elab.Tactic.Lets
import Lean.Elab.Tactic.Omega.Core
import Lean.Elab.Tactic.Unfold
import Lean.Linter.EnvLinter.Basic
import Lean.Linter.MissingDocs
import Lean.Meta.CheckTactic
import Lean.Meta.Tactic
import Lean.Meta.Tactic.Cbv.CbvSimproc
import Lean.Server.CodeActions.Attr
import Lean.Server.Completion.CompletionUtils
import Lean.Server.Logging
import Lean.Server.References
import Std.Sync.Channel
import Aesop.Frontend.Extension.Init
import Aesop.Tree.Data
import Batteries.Data.MLList.Basic
import Batteries.Tactic.OpenPrivate
import Std.Time.DateTime.PlainDateTime
import Std.Time.Zoned.TimeZone
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_ModularCurve_dvd_sub_sigmaPrimeTo_mul_of_eisenstein_eigen_mod

set_option autoImplicit false

open ModularCurve

namespace S09A1U

open Finset

variable {p : ℕ}

abbrev pdiv (p n : ℕ) : Finset ℕ := n.divisors.filter (fun d => ¬ p ∣ d)

theorem sigmaPrimeTo_eq (n : ℕ) : ModularCurve.sigmaPrimeTo p n = ∑ d ∈ pdiv p n, d := rfl

theorem sigmaPrimeTo_one (hp : p.Prime) : ModularCurve.sigmaPrimeTo p 1 = 1 := by
  rw [sigmaPrimeTo_eq]
  have : pdiv p 1 = {1} := by
    ext d
    simp only [mem_filter, Nat.mem_divisors, Nat.dvd_one, ne_eq, one_ne_zero, not_false_eq_true, and_true,
      mem_singleton]
    constructor
    · rintro ⟨rfl, -⟩; rfl
    · rintro rfl; exact ⟨rfl, fun h => hp.one_lt.ne' (Nat.dvd_one.mp h)⟩
  rw [this, sum_singleton]

theorem sigmaPrimeTo_mul_self (hp : p.Prime) {n : ℕ} (hn : n ≠ 0) :
    ModularCurve.sigmaPrimeTo p (n * p) = ModularCurve.sigmaPrimeTo p n := by
  rw [sigmaPrimeTo_eq, sigmaPrimeTo_eq]
  congr 1
  ext d
  simp only [mem_filter, Nat.mem_divisors, ne_eq, mul_eq_zero, hn, hp.ne_zero, or_self, not_false_eq_true,
    and_true]
  constructor
  · rintro ⟨hd, hpd⟩
    exact ⟨(Nat.Coprime.dvd_of_dvd_mul_right ((Nat.coprime_comm.mp ((Nat.Prime.coprime_iff_not_dvd hp).mpr hpd))) hd), hpd⟩
  · rintro ⟨hd, hpd⟩
    exact ⟨Dvd.dvd.mul_right hd p, hpd⟩

theorem pdiv_mul (hp : p.Prime) {ℓ : ℕ} (hℓ : ℓ.Prime) (hℓp : ℓ ≠ p) {n : ℕ} (hn : n ≠ 0) :
    pdiv p (n * ℓ) = pdiv p n ∪ (pdiv p n).image (fun d => ℓ * d) := by
  ext d
  simp only [mem_union, mem_image, mem_filter, Nat.mem_divisors, ne_eq, mul_eq_zero, hn, hℓ.ne_zero, or_self,
    not_false_eq_true, and_true]
  constructor
  · rintro ⟨hd, hpd⟩
    by_cases hℓd : ℓ ∣ d
    · obtain ⟨e, rfl⟩ := hℓd
      right
      refine ⟨e, ⟨?_, fun h => hpd (Dvd.dvd.mul_left h ℓ)⟩, rfl⟩
      rw [mul_comm n ℓ] at hd
      exact Nat.dvd_of_mul_dvd_mul_left hℓ.pos hd
    · left
      exact ⟨(Nat.Coprime.dvd_of_dvd_mul_right (Nat.coprime_comm.mp ((Nat.Prime.coprime_iff_not_dvd hℓ).mpr hℓd)) hd), hpd⟩
  · rintro (⟨hd, hpd⟩ | ⟨e, ⟨he, hpe⟩, rfl⟩)
    · exact ⟨Dvd.dvd.mul_right hd ℓ, hpd⟩
    · refine ⟨by rw [mul_comm n ℓ]; exact Nat.mul_dvd_mul_left ℓ he, ?_⟩
      intro h
      exact hpe ((Nat.Coprime.dvd_of_dvd_mul_left ((Nat.coprime_primes hp hℓ).mpr (Ne.symm hℓp))) h)

theorem pdiv_inter_image (hp : p.Prime) {ℓ : ℕ} (hℓ : ℓ.Prime) (hℓp : ℓ ≠ p) {n : ℕ} (hn : n ≠ 0) :
    pdiv p n ∩ (pdiv p n).image (fun d => ℓ * d)
      = if ℓ ∣ n then (pdiv p (n / ℓ)).image (fun d => ℓ * d) else ∅ := by
  ext d
  split_ifs with hℓn
  · obtain ⟨n', rfl⟩ := hℓn
    have hn' : n' ≠ 0 := by rintro rfl; simp at hn
    rw [Nat.mul_div_cancel_left n' hℓ.pos]
    simp only [mem_inter, mem_image, mem_filter, Nat.mem_divisors, ne_eq, mul_eq_zero, hℓ.ne_zero, hn', or_self,
      not_false_eq_true, and_true]
    constructor
    · rintro ⟨⟨hd, hpd⟩, e, ⟨-, -⟩, rfl⟩
      exact ⟨e, ⟨Nat.dvd_of_mul_dvd_mul_left hℓ.pos hd, fun h => hpd (Dvd.dvd.mul_left h ℓ)⟩, rfl⟩
    · rintro ⟨e, ⟨he, hpe⟩, rfl⟩
      refine ⟨⟨Nat.mul_dvd_mul_left ℓ he, ?_⟩, e, ⟨Dvd.dvd.mul_left he ℓ, hpe⟩, rfl⟩
      intro h
      exact hpe (Nat.Coprime.dvd_of_dvd_mul_left ((Nat.coprime_primes hp hℓ).mpr (Ne.symm hℓp)) h)
  · simp only [mem_inter, mem_image, mem_filter, Nat.mem_divisors, ne_eq, hn, not_false_eq_true, and_true,
      notMem_empty, iff_false, not_and, not_exists]
    rintro ⟨hd, -⟩ e ⟨-, -⟩ rfl
    exact hℓn (dvd_trans (Dvd.intro e rfl) hd)

open Finset

variable {p : ℕ}

theorem sum_image_mul (ℓ : ℕ) (hℓ : ℓ ≠ 0) (s : Finset ℕ) : ∑ d ∈ s.image (fun d => ℓ * d), d = ℓ * ∑ d ∈ s, d := by
  rw [sum_image (fun a _ b _ h => Nat.eq_of_mul_eq_mul_left (Nat.pos_of_ne_zero hℓ) h), mul_sum]

theorem sigmaPrimeTo_mul_prime (hp : p.Prime) {ℓ : ℕ} (hℓ : ℓ.Prime) (hℓp : ℓ ≠ p) {n : ℕ} (hn : n ≠ 0) :
    ModularCurve.sigmaPrimeTo p (n * ℓ) + (if ℓ ∣ n then ℓ * ModularCurve.sigmaPrimeTo p (n / ℓ) else 0)
      = (1 + ℓ) * ModularCurve.sigmaPrimeTo p n := by
  have h := sum_union_inter (s₁ := pdiv p n) (s₂ := (pdiv p n).image (fun d => ℓ * d)) (f := fun d => d)
  rw [← pdiv_mul hp hℓ hℓp hn, pdiv_inter_image hp hℓ hℓp hn, sum_image_mul ℓ hℓ.ne_zero] at h
  simp only [sigmaPrimeTo_eq]
  by_cases hℓn : ℓ ∣ n
  · rw [if_pos hℓn, sum_image_mul ℓ hℓ.ne_zero] at h
    rw [if_pos hℓn, h]; ring
  · rw [if_neg hℓn, sum_empty, add_zero] at h
    rw [if_neg hℓn, add_zero, h]; ring

theorem dvd_sub_sigmaPrimeTo_mul (hp : p.Prime) (m : ℕ) (af : ℕ → ℤ)
    (hT : ∀ ℓ : ℕ, ℓ.Prime → ℓ ≠ p → ∀ n : ℕ, n ≠ 0 →
      (m : ℤ) ∣ af (n * ℓ) + (if ℓ ∣ n then (ℓ : ℤ) * af (n / ℓ) else 0) - (1 + ℓ) * af n)
    (hU : ∀ n : ℕ, n ≠ 0 → (m : ℤ) ∣ af (n * p) - af n) :
    ∀ n : ℕ, n ≠ 0 → (m : ℤ) ∣ af n - (ModularCurve.sigmaPrimeTo p n : ℤ) * af 1 := by

  suffices H : ∀ n : ℕ, n ≠ 0 → ((af n : ℤ) : ZMod m) = (ModularCurve.sigmaPrimeTo p n : ZMod m) * (af 1 : ZMod m) by
    intro n hn
    rw [← ZMod.intCast_zmod_eq_zero_iff_dvd]
    push_cast
    rw [H n hn, sub_self]
  have hT' : ∀ ℓ : ℕ, ℓ.Prime → ℓ ≠ p → ∀ n : ℕ, n ≠ 0 →
      ((af (n * ℓ) : ℤ) : ZMod m) + (if ℓ ∣ n then (ℓ : ZMod m) * (af (n / ℓ) : ZMod m) else 0)
        = (1 + (ℓ : ZMod m)) * (af n : ZMod m) := by
    intro ℓ hℓ hℓp n hn
    have := (ZMod.intCast_zmod_eq_zero_iff_dvd _ m).mpr (hT ℓ hℓ hℓp n hn)
    push_cast at this
    split_ifs at this ⊢ with h <;> linear_combination this
  have hU' : ∀ n : ℕ, n ≠ 0 → ((af (n * p) : ℤ) : ZMod m) = (af n : ZMod m) := by
    intro n hn
    have := (ZMod.intCast_zmod_eq_zero_iff_dvd _ m).mpr (hU n hn)
    push_cast at this
    linear_combination this
  intro n
  induction n using Nat.strong_induction_on with
  | _ n ih =>
  intro hn
  rcases Nat.lt_or_ge 1 n with h1 | h1
  swap
  ·
    have : n = 1 := by omega
    subst this
    rw [sigmaPrimeTo_one hp, Nat.cast_one, one_mul]
  ·
    set ℓ := n.minFac with hℓdef
    have hℓ : ℓ.Prime := Nat.minFac_prime (by omega)
    obtain ⟨n₀, hn₀⟩ : ℓ ∣ n := Nat.minFac_dvd n
    have hn₀0 : n₀ ≠ 0 := by rintro rfl; simp at hn₀; omega
    have hn₀lt : n₀ < n := by
      rw [hn₀]; exact lt_mul_left (Nat.pos_of_ne_zero hn₀0) hℓ.one_lt
    have hn_eq : n = n₀ * ℓ := by rw [hn₀, mul_comm]
    by_cases hℓp : ℓ = p
    ·
      subst hℓp
      rw [hn_eq, hU' n₀ hn₀0, ih n₀ (by omega) hn₀0, sigmaPrimeTo_mul_self hp hn₀0]
    ·
      have hrec := hT' ℓ hℓ hℓp n₀ hn₀0
      have hsig := sigmaPrimeTo_mul_prime hp hℓ hℓp hn₀0
      have ih₀ := ih n₀ (by omega) hn₀0
      rw [hn_eq]
      by_cases hd : ℓ ∣ n₀
      · have hq0 : n₀ / ℓ ≠ 0 := Nat.div_ne_zero_iff_of_dvd hd |>.mpr ⟨hn₀0, hℓ.ne_zero⟩
        have hqlt : n₀ / ℓ < n := lt_of_le_of_lt (Nat.div_le_self _ _) (by omega)
        have ihq := ih (n₀ / ℓ) hqlt hq0
        rw [if_pos hd] at hrec hsig
        have hsig' := congrArg (Nat.cast : ℕ → ZMod m) hsig
        push_cast at hsig'
        linear_combination hrec + (1 + (ℓ : ZMod m)) * ih₀ - (ℓ : ZMod m) * ihq - (af 1 : ZMod m) * hsig'
      · rw [if_neg hd] at hrec hsig
        have hsig' := congrArg (Nat.cast : ℕ → ZMod m) hsig
        push_cast at hsig'
        linear_combination hrec + (1 + (ℓ : ZMod m)) * ih₀ - (af 1 : ZMod m) * hsig'

end S09A1U

theorem solution (p m : ℕ) [Fact p.Prime] (af : ℕ → ℤ) (hT : ∀ ℓ : ℕ, ℓ.Prime → ℓ ≠ p → ∀ n : ℕ, n ≠ 0 → (m : ℤ) ∣ af (n * ℓ) + (if ℓ ∣ n then (ℓ : ℤ) * af (n / ℓ) else 0) - (1 + ℓ) * af n) (hU : ∀ n : ℕ, n ≠ 0 → (m : ℤ) ∣ af (n * p) - af n) : ∀ n : ℕ, n ≠ 0 → (m : ℤ) ∣ af n - (sigmaPrimeTo p n : ℤ) * af 1 :=
  S09A1U.dvd_sub_sigmaPrimeTo_mul (Fact.out : p.Prime) m af hT hU
