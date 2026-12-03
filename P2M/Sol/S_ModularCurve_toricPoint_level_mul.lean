import Definitions.Def_ModularCurve_TateSlots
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
namespace P2MW.S_ModularCurve_toricPoint_level_mul

open ModularCurve Finset

namespace S18toric

lemma coeff_ofPowerSeries_int (K : Type*) [Field K] (f : PowerSeries K) (k : ℤ) :
    (HahnSeries.ofPowerSeries ℤ K f).coeff k = if 0 ≤ k then PowerSeries.coeff k.toNat f else 0 := by
  split_ifs with hk
  · obtain ⟨n, rfl⟩ := Int.eq_ofNat_of_zero_le hk
    simp [HahnSeries.ofPowerSeries_apply_coeff]
  · rw [HahnSeries.ofPowerSeries_apply]
    refine HahnSeries.embDomain_notin_range ?_
    rintro ⟨m, rfl⟩
    exact hk (Int.natCast_nonneg m)

lemma sum_divisors_mul_reindex {K : Type*} [AddCommMonoid K] (a p k : ℕ) (ha : a ≠ 0)
    (g : ℕ → K) :
    (∑ d ∈ (a * k).divisors, if a * p ∣ d then g (a * k / d) else 0)
      = ∑ d ∈ k.divisors, if p ∣ d then g (k / d) else 0 := by
  classical
  rw [← Finset.sum_filter, ← Finset.sum_filter]
  symm
  refine Finset.sum_nbij' (fun d => a * d) (fun d => d / a) ?_ ?_ ?_ ?_ ?_
  · intro d hd
    simp only [Finset.mem_filter, Nat.mem_divisors] at hd ⊢
    obtain ⟨⟨hdk, hk⟩, hpd⟩ := hd
    exact ⟨⟨Nat.mul_dvd_mul_left a hdk, Nat.mul_ne_zero ha hk⟩, Nat.mul_dvd_mul_left a hpd⟩
  · intro d hd
    simp only [Finset.mem_filter, Nat.mem_divisors] at hd ⊢
    obtain ⟨⟨hdk, hk⟩, hpd⟩ := hd
    obtain ⟨e, rfl⟩ : a ∣ d := (Dvd.intro _ rfl : a ∣ a * p).trans hpd
    rw [Nat.mul_div_cancel_left _ (Nat.pos_of_ne_zero ha)]
    refine ⟨⟨Nat.dvd_of_mul_dvd_mul_left (Nat.pos_of_ne_zero ha) hdk, ?_⟩,
      Nat.dvd_of_mul_dvd_mul_left (Nat.pos_of_ne_zero ha) hpd⟩
    rintro rfl; exact hk (by simp)
  · intro d hd
    show a * d / a = d
    exact Nat.mul_div_cancel_left d (Nat.pos_of_ne_zero ha)
  · intro d hd
    simp only [Finset.mem_filter, Nat.mem_divisors] at hd
    obtain ⟨e, rfl⟩ : a ∣ d := (Dvd.intro _ rfl : a ∣ a * p).trans hd.2
    show a * (a * e / a) = a * e
    rw [Nat.mul_div_cancel_left _ (Nat.pos_of_ne_zero ha)]
  · intro d hd
    simp only [Finset.mem_filter, Nat.mem_divisors] at hd
    obtain ⟨⟨hdk, hk⟩, -⟩ := hd
    rw [Nat.mul_div_mul_left _ _ (Nat.pos_of_ne_zero ha)]

lemma ite_dvd_mul_reindex {K : Type*} [Zero K] (a p k : ℕ) (ha : a ≠ 0) (h : ℕ → K) :
    (if a * p ∣ a * k then h (a * k / (a * p)) else 0) = if p ∣ k then h (k / p) else 0 := by
  rcases Nat.eq_zero_or_pos p with rfl | hp
  · by_cases hk : k = 0
    · subst hk; simp
    · rw [if_neg, if_neg]
      · rintro ⟨e, he⟩; exact hk (by simpa using he)
      · rintro ⟨e, he⟩; exact hk (by simpa [ha] using he)
  · by_cases hpk : p ∣ k
    · rw [if_pos ((Nat.mul_dvd_mul_iff_left (Nat.pos_of_ne_zero ha)).mpr hpk), if_pos hpk,
        Nat.mul_div_mul_left _ _ (Nat.pos_of_ne_zero ha)]
    · rw [if_neg (fun h' => hpk ((Nat.mul_dvd_mul_iff_left (Nat.pos_of_ne_zero ha)).mp h')), if_neg hpk]

lemma ofPowerSeries_level_mul (K : Type*) [Field K] (p a : ℕ) [NeZero a] (c₀ : K)
    (g : ℕ → K) (s : K) (h : ℕ → K) :
    HahnSeries.ofPowerSeries ℤ K (PowerSeries.mk fun m =>
        if m = 0 then c₀ else (∑ d ∈ m.divisors, if a * p ∣ d then g (m / d) else 0)
          + s * (if a * p ∣ m then h (m / (a * p)) else 0))
      = qExpand K a (HahnSeries.ofPowerSeries ℤ K (PowerSeries.mk fun m =>
        if m = 0 then c₀ else (∑ d ∈ m.divisors, if p ∣ d then g (m / d) else 0)
          + s * (if p ∣ m then h (m / p) else 0))) := by
  have ha : a ≠ 0 := NeZero.ne a
  ext m
  by_cases ham : (a : ℤ) ∣ m
  · obtain ⟨k, rfl⟩ := ham
    rw [qExpand_coeff_mul, coeff_ofPowerSeries_int, coeff_ofPowerSeries_int]
    by_cases hk : 0 ≤ k
    · obtain ⟨k, rfl⟩ := Int.eq_ofNat_of_zero_le hk
      have hak : (0 : ℤ) ≤ (a : ℤ) * (k : ℕ) := by positivity
      rw [if_pos hak, if_pos hk, show ((a : ℤ) * ((k : ℕ) : ℤ)).toNat = a * k by
        rw [show ((a : ℤ) * ((k : ℕ) : ℤ) : ℤ) = ((a * k : ℕ) : ℤ) by push_cast; rfl, Int.toNat_natCast],
        Int.toNat_natCast, PowerSeries.coeff_mk, PowerSeries.coeff_mk]
      rcases Nat.eq_zero_or_pos k with rfl | hkpos
      · simp
      · rw [if_neg (Nat.mul_ne_zero ha hkpos.ne'), if_neg hkpos.ne',
          sum_divisors_mul_reindex a p k ha g, ite_dvd_mul_reindex a p k ha h]
    · have hak : ¬ (0 : ℤ) ≤ (a : ℤ) * k := by
        intro h0; apply hk
        have : (0 : ℤ) < a := by exact_mod_cast Nat.pos_of_ne_zero ha
        nlinarith
      rw [if_neg hak, if_neg hk]
  · rw [qExpand_coeff_of_not_dvd _ _ ham, coeff_ofPowerSeries_int]
    split_ifs with hm
    · obtain ⟨n, rfl⟩ := Int.eq_ofNat_of_zero_le hm
      rw [Int.toNat_natCast, PowerSeries.coeff_mk]
      have hn0 : n ≠ 0 := by rintro rfl; exact ham ⟨0, by simp⟩
      have han : ¬ a ∣ n := fun h => ham (by exact_mod_cast h)
      rw [if_neg hn0]
      have h1 : (∑ d ∈ n.divisors, if a * p ∣ d then g (n / d) else 0) = 0 := by
        refine Finset.sum_eq_zero fun d hd => ?_
        rw [if_neg]
        intro hapd
        exact han ((Dvd.intro _ rfl : a ∣ a * p).trans (hapd.trans (Nat.dvd_of_mem_divisors hd)))
      have h2 : ¬ a * p ∣ n := fun h => han ((Dvd.intro _ rfl : a ∣ a * p).trans h)
      rw [h1, if_neg h2, mul_zero, add_zero]
    · rfl

end S18toric

theorem solution (K : Type*) [Field K] (p a : ℕ) [NeZero a] (c : K) :
    toricPoint K (a * p) c = (qExpand K a (toricPoint K p c).1, qExpand K a (toricPoint K p c).2) := by
  refine Prod.ext ?_ ?_
  · simp only [toricPoint_fst]
    have := S18toric.ofPowerSeries_level_mul K p a (c / (1 - c) ^ 2)
      (fun n => ((n : ℕ) : K) * (c ^ n + c⁻¹ ^ n)) (-2) (fun n => ∑ e ∈ n.divisors, (e : K))
    convert this using 4 <;> first | (funext m; split_ifs <;> ring) | (split_ifs <;> ring)
  · simp only [toricPoint_snd]
    have := S18toric.ofPowerSeries_level_mul K p a (c ^ 2 / (1 - c) ^ 3)
      (fun n => ((n.choose 2 : ℕ) : K) * c ^ n - (((n + 1).choose 2 : ℕ) : K) * c⁻¹ ^ n) 1
      (fun n => ∑ e ∈ n.divisors, (e : K))
    convert this using 4 <;> first | (funext m; split_ifs <;> ring) | (split_ifs <;> ring)
