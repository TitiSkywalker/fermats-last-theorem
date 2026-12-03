import Definitions.Def_ModularCurve_GenusNumerics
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
namespace P2MW.S_ModularCurve_cuspCount_mul_of_coprime

open ModularCurve

private theorem gcd_mul_gcd_of_coprime_of_dvd {M N d e : ℕ} (hMN : Nat.Coprime M N)
    (hd : d ∣ M) (he : e ∣ N) :
    Nat.gcd (d * e) (M / d * (N / e)) = Nat.gcd d (M / d) * Nat.gcd e (N / e) := by
  have hde : Nat.Coprime d e :=
    Nat.Coprime.coprime_dvd_left hd (Nat.Coprime.coprime_dvd_right he hMN)
  have hdM' : M / d ∣ M := Nat.div_dvd_of_dvd hd
  have heN' : N / e ∣ N := Nat.div_dvd_of_dvd he
  refine Nat.dvd_antisymm ?_ ?_
  · set h := Nat.gcd (d * e) (M / d * (N / e)) with hh
    have h1 : Nat.gcd h d * Nat.gcd h e = h :=
      (Nat.gcd_mul_gcd_eq_iff_dvd_mul_of_coprime hde).mpr (Nat.gcd_dvd_left _ _)
    rw [← h1]
    refine Nat.mul_dvd_mul ?_ ?_
    · refine Nat.dvd_gcd (Nat.gcd_dvd_right _ _) ?_
      have h2 : Nat.gcd h d ∣ M / d * (N / e) :=
        (Nat.gcd_dvd_left h d).trans (Nat.gcd_dvd_right _ _)
      exact Nat.Coprime.dvd_of_dvd_mul_right
        (Nat.Coprime.coprime_dvd_left ((Nat.gcd_dvd_right h d).trans hd)
          (Nat.Coprime.coprime_dvd_right heN' hMN)) h2
    · refine Nat.dvd_gcd (Nat.gcd_dvd_right _ _) ?_
      have h2 : Nat.gcd h e ∣ M / d * (N / e) :=
        (Nat.gcd_dvd_left h e).trans (Nat.gcd_dvd_right _ _)
      exact Nat.Coprime.dvd_of_dvd_mul_left
        (Nat.Coprime.coprime_dvd_left ((Nat.gcd_dvd_right h e).trans he)
          (Nat.Coprime.coprime_dvd_right hdM' hMN.symm)) h2
  · refine Nat.dvd_gcd ?_ ?_
    · exact Nat.mul_dvd_mul (Nat.gcd_dvd_left _ _) (Nat.gcd_dvd_left _ _)
    · exact Nat.mul_dvd_mul (Nat.gcd_dvd_right _ _) (Nat.gcd_dvd_right _ _)

theorem solution {M N : ℕ} (hM : M ≠ 0) (hN : N ≠ 0) (hMN : Nat.Coprime M N) :
    cuspCount (M * N) = cuspCount M * cuspCount N := by
  simp only [cuspCount]
  rw [Finset.sum_mul_sum, ← Finset.sum_product']
  refine Finset.sum_nbij' (fun k => (Nat.gcd k M, Nat.gcd k N)) (fun p => p.1 * p.2)
    ?_ ?_ ?_ ?_ ?_
  · intro k hk
    simp only [Finset.mem_product, Nat.mem_divisors]
    exact ⟨⟨Nat.gcd_dvd_right _ _, hM⟩, ⟨Nat.gcd_dvd_right _ _, hN⟩⟩
  · rintro ⟨d, e⟩ hp
    simp only [Finset.mem_product, Nat.mem_divisors] at hp
    exact Nat.mem_divisors.mpr ⟨Nat.mul_dvd_mul hp.1.1 hp.2.1, mul_ne_zero hM hN⟩
  · intro k hk
    rw [Nat.mem_divisors] at hk
    exact (Nat.gcd_mul_gcd_eq_iff_dvd_mul_of_coprime hMN).mpr hk.1
  · rintro ⟨d, e⟩ hp
    simp only [Finset.mem_product, Nat.mem_divisors] at hp
    have h1 : Nat.gcd (d * e) M = d := by
      rw [mul_comm]
      exact Nat.gcd_mul_of_coprime_of_dvd
        (Nat.Coprime.coprime_dvd_left hp.2.1 hMN.symm) hp.1.1
    have h2 : Nat.gcd (d * e) N = e :=
      Nat.gcd_mul_of_coprime_of_dvd (Nat.Coprime.coprime_dvd_left hp.1.1 hMN) hp.2.1
    simp only [h1, h2]
  · intro k hk
    rw [Nat.mem_divisors] at hk
    obtain ⟨hkdvd, -⟩ := hk
    have hd : Nat.gcd k M ∣ M := Nat.gcd_dvd_right _ _
    have he : Nat.gcd k N ∣ N := Nat.gcd_dvd_right _ _
    have hk_eq : Nat.gcd k M * Nat.gcd k N = k :=
      (Nat.gcd_mul_gcd_eq_iff_dvd_mul_of_coprime hMN).mpr hkdvd
    have hquot : M * N / (Nat.gcd k M * Nat.gcd k N) = M / Nat.gcd k M * (N / Nat.gcd k N) :=
      (Nat.div_mul_div_comm hd he).symm
    calc Nat.totient (Nat.gcd k (M * N / k))
        = Nat.totient (Nat.gcd (Nat.gcd k M * Nat.gcd k N)
            (M / Nat.gcd k M * (N / Nat.gcd k N))) := by rw [← hquot, hk_eq]
      _ = Nat.totient (Nat.gcd (Nat.gcd k M) (M / Nat.gcd k M) *
            Nat.gcd (Nat.gcd k N) (N / Nat.gcd k N)) := by
            rw [gcd_mul_gcd_of_coprime_of_dvd hMN hd he]
      _ = _ := Nat.totient_mul (Nat.Coprime.coprime_dvd_left
            ((Nat.gcd_dvd_left _ _).trans hd)
            (Nat.Coprime.coprime_dvd_right ((Nat.gcd_dvd_left _ _).trans he) hMN))
