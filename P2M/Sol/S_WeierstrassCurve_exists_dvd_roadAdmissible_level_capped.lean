import Definitions.Def_FLTPrelim_Modularity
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
namespace P2MW.S_WeierstrassCurve_exists_dvd_roadAdmissible_level_capped

private lemma roadLevelCapped_aux (e p : ℕ) (hp : p.Prime)
    (S : Finset ℕ) (hS : ∀ q ∈ S, q.Prime) (hpS : p ∈ S)
    (M : ℕ) (hM0 : M ≠ 0) (hMS : ∀ q : ℕ, q.Prime → q ∣ M → q ∈ S)
    (ε : ℕ) (hεM : M.factorization p ≤ ε) :
    ∃ N : ℕ, M ∣ N ∧ N ≠ 0 ∧ (∀ q : ℕ, q.Prime → q ∣ N → q ∈ S) ∧
      (∀ q ∈ S, q ≠ p → q ^ e ∣ N) ∧
      (∀ q ∈ S, q ≠ p → N.factorization q = max e (M.factorization q)) ∧ N.factorization p = ε := by
  classical
  set m : ℕ → ℕ := fun q => max e (M.factorization q) with hm
  have hprime_of_mem : ∀ q ∈ S.erase p, q.Prime :=
    fun q hq => hS q (Finset.mem_of_mem_erase hq)
  have hP0 : (∏ q ∈ S.erase p, q ^ m q) ≠ 0 :=
    Finset.prod_ne_zero_iff.mpr fun q hq => pow_ne_zero _ (hprime_of_mem q hq).ne_zero
  have hN0 : p ^ ε * ∏ q ∈ S.erase p, q ^ m q ≠ 0 :=
    mul_ne_zero (pow_ne_zero _ hp.ne_zero) hP0
  have hfact : ∀ r : ℕ,
      (p ^ ε * ∏ q ∈ S.erase p, q ^ m q).factorization r
        = (if p = r then ε else 0) + (if r ∈ S.erase p then m r else 0) := by
    intro r
    rw [Nat.factorization_mul (pow_ne_zero _ hp.ne_zero) hP0, hp.factorization_pow,
      Nat.factorization_prod fun q hq => pow_ne_zero _ (hprime_of_mem q hq).ne_zero]
    have hsum : (∑ q ∈ S.erase p, (q ^ m q).factorization) r
        = ∑ q ∈ S.erase p, (if q = r then m q else 0) := by
      rw [Finsupp.finsetSum_apply]
      exact Finset.sum_congr rfl fun q hq => by
        rw [(hprime_of_mem q hq).factorization_pow, Finsupp.single_apply]
    simp only [Finsupp.coe_add, Pi.add_apply, Finsupp.single_apply, hsum,
      Finset.sum_ite_eq' (S.erase p) r m]
  refine ⟨p ^ ε * ∏ q ∈ S.erase p, q ^ m q, ?_, hN0, ?_, ?_, ?_, ?_⟩
  · rw [← Nat.factorization_le_iff_dvd hM0 hN0, Finsupp.le_def]
    intro r
    by_cases hr0 : M.factorization r = 0
    · simp [hr0]
    · have hrsupp : r ∈ M.factorization.support := Finsupp.mem_support_iff.mpr hr0
      rw [Nat.support_factorization] at hrsupp
      have hrS : r ∈ S :=
        hMS r (Nat.prime_of_mem_primeFactors hrsupp) (Nat.dvd_of_mem_primeFactors hrsupp)
      rw [hfact r]
      by_cases hrp : r = p
      · subst hrp
        simpa using hεM
      · have hrme : r ∈ S.erase p := Finset.mem_erase.mpr ⟨hrp, hrS⟩
        rw [if_neg (fun h : p = r => hrp h.symm), if_pos hrme, zero_add]
        exact le_max_right _ _
  · intro q hq hqN
    by_contra hqS
    have h1 : 1 ≤ (p ^ ε * ∏ q ∈ S.erase p, q ^ m q).factorization q := by
      rw [← hq.pow_dvd_iff_le_factorization hN0, pow_one]
      exact hqN
    rw [hfact q, if_neg (fun h : p = q => hqS (h ▸ hpS)),
      if_neg (fun h => hqS (Finset.mem_of_mem_erase h))] at h1
    omega
  · intro q hqS hqp
    have hq : q ∈ S.erase p := Finset.mem_erase.mpr ⟨hqp, hqS⟩
    rw [(hS q hqS).pow_dvd_iff_le_factorization hN0, hfact q, if_pos hq]
    exact le_add_left (le_max_left _ _)
  · intro q hqS hqp
    have hq : q ∈ S.erase p := Finset.mem_erase.mpr ⟨hqp, hqS⟩
    rw [hfact q, if_neg (fun h : p = q => hqp h.symm), if_pos hq, zero_add]
  · rw [hfact p, if_pos rfl, if_neg (Finset.notMem_erase p S), add_zero]

theorem solution (e : ℕ) (p : ℕ) (W : WeierstrassCurve ℤ)
    (S : Finset ℕ) (hS : ∀ q ∈ S, q.Prime) (hpS : p ∈ S)
    (hbadS : ∀ q : ℕ, q.Prime → (q : ℤ) ∣ W.Δ → q ∈ S)
    (M : ℕ) (hM : NeZero M) (hMS : ∀ q : ℕ, q.Prime → q ∣ M → q ∈ S)
    (hMe : ∀ q ∈ S, q ≠ p → ¬ q ^ (e + 1) ∣ M)
    (hMp_ord : (¬ W.IsGoodPrimeFor p ∨ ¬ (p : ℤ) ∣ W.apOfModel p) → ¬ p ^ 2 ∣ M)
    (hMp_flat : W.IsGoodPrimeFor p → (p : ℤ) ∣ W.apOfModel p → ¬ p ∣ M) :
    ∃ N : ℕ, M ∣ N ∧ N ≠ 0 ∧
      (∀ q ∈ S, q.Prime) ∧ p ∈ S ∧
      (∀ q : ℕ, q.Prime → (q : ℤ) ∣ W.Δ → q ∈ S) ∧
      (∀ q : ℕ, q.Prime → q ∣ N → q ∈ S) ∧
      (∀ q ∈ S, q ≠ p → q ^ e ∣ N) ∧
      (∀ q ∈ S, q ≠ p → ¬ q ^ (e + 1) ∣ N) ∧
      ((¬ W.IsGoodPrimeFor p ∨ ¬ (p : ℤ) ∣ W.apOfModel p) → p ∣ N ∧ ¬ p ^ 2 ∣ N) ∧
      (W.IsGoodPrimeFor p → (p : ℤ) ∣ W.apOfModel p → ¬ p ∣ N) := by
  have hp : p.Prime := hS p hpS
  have hM0 : M ≠ 0 := hM.out

  have hcap : ∀ N : ℕ, N ≠ 0 → (∀ q ∈ S, q ≠ p → N.factorization q = max e (M.factorization q)) →
      ∀ q ∈ S, q ≠ p → ¬ q ^ (e + 1) ∣ N := by
    intro N hN0 hNfac q hqS hqp h
    have hq : q.Prime := hS q hqS
    have h1 : e + 1 ≤ N.factorization q := (hq.pow_dvd_iff_le_factorization hN0).mp h
    have h2 : M.factorization q ≤ e := by
      by_contra h'
      exact hMe q hqS hqp ((hq.pow_dvd_iff_le_factorization hM0).mpr (by omega))
    have h3 : max e (M.factorization q) ≤ e := max_le le_rfl h2
    rw [hNfac q hqS hqp] at h1
    omega
  by_cases hflat : W.IsGoodPrimeFor p ∧ (p : ℤ) ∣ W.apOfModel p
  · have hpM : ¬ p ∣ M := hMp_flat hflat.1 hflat.2
    obtain ⟨N, hMN, hN0, hNsupp, hNe, hNfac, hNp⟩ :=
      roadLevelCapped_aux e p hp S hS hpS M hM0 hMS 0
        (le_of_eq (Nat.factorization_eq_zero_of_not_dvd hpM))
    refine ⟨N, hMN, hN0, hS, hpS, hbadS, hNsupp, hNe, hcap N hN0 hNfac, ?_, ?_⟩
    · intro h
      rcases h with h | h
      · exact absurd hflat.1 h
      · exact absurd hflat.2 h
    · intro _ _ hpN
      have h1 : 1 ≤ N.factorization p := by
        rw [← hp.pow_dvd_iff_le_factorization hN0, pow_one]
        exact hpN
      omega
  · have hord : ¬ W.IsGoodPrimeFor p ∨ ¬ (p : ℤ) ∣ W.apOfModel p := not_and_or.mp hflat
    have hp2M : ¬ p ^ 2 ∣ M := hMp_ord hord
    have heps : M.factorization p ≤ 1 := by
      by_contra h
      exact hp2M (hp.pow_dvd_iff_le_factorization hM0 |>.mpr (by omega))
    obtain ⟨N, hMN, hN0, hNsupp, hNe, hNfac, hNp⟩ :=
      roadLevelCapped_aux e p hp S hS hpS M hM0 hMS 1 heps
    refine ⟨N, hMN, hN0, hS, hpS, hbadS, hNsupp, hNe, hcap N hN0 hNfac, ?_, ?_⟩
    · intro _
      constructor
      · rw [← pow_one p]
        exact (hp.pow_dvd_iff_le_factorization hN0).mpr (le_of_eq hNp.symm)
      · intro hp2N
        have h2 : 2 ≤ N.factorization p :=
          (hp.pow_dvd_iff_le_factorization hN0).mp hp2N
        omega
    · intro hGood hap
      exact absurd ⟨hGood, hap⟩ hflat
