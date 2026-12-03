import Mathlib.Data.FinEnum
import Mathlib.Data.Num.Lemmas
import Mathlib
import Definitions.Def_LaurentSeries_HeckeU
import Definitions.Def_LaurentSeries_HeckeV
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
namespace P2MW.S_LaurentSeries_eq_zero_of_heckeT_eq_smul_of_heckeU_eq_smul_of_coeff_one_eq_zero

set_option autoImplicit false

theorem solution
    (R : Type*) [CommRing R] (M k : ℕ) (θ : Nat.Primes → R) (f : LaurentSeries R)
    (hneg : ∀ n : ℤ, n ≤ 0 → f.coeff n = 0)
    (hT : ∀ ℓ : Nat.Primes, ¬ (ℓ : ℕ) ∣ M → LaurentSeries.heckeT R (ℓ : ℕ) ℓ.2.pos k f = θ ℓ • f)
    (hU : ∀ q : Nat.Primes, (q : ℕ) ∣ M → LaurentSeries.heckeU R (q : ℕ) q.2.pos f = θ q • f)
    (h1 : f.coeff 1 = 0) :
    f = 0 := by

  have key : ∀ m : ℕ, f.coeff (m : ℤ) = 0 := by
    intro m
    induction m using Nat.strong_induction_on with
    | _ m ih =>
      rcases Nat.lt_or_ge m 2 with hm | hm
      · interval_cases m
        · exact hneg 0 le_rfl
        · exact_mod_cast h1
      · obtain ⟨ℓ, hℓ, hℓm⟩ := Nat.exists_prime_and_dvd (show m ≠ 1 by omega)
        obtain ⟨m', rfl⟩ := hℓm
        have hℓpos : 0 < ℓ := hℓ.pos
        have hm' : m' < ℓ * m' := by
          have : 1 < ℓ := hℓ.one_lt
          have hm'pos : 0 < m' := Nat.pos_of_ne_zero (by rintro rfl; simp at hm)
          nlinarith
        by_cases hℓN : ℓ ∣ M
        ·
          have := congrArg (fun g : LaurentSeries R => g.coeff (m' : ℤ)) (hU ⟨ℓ, hℓ⟩ hℓN)
          simp only [LaurentSeries.coeff_heckeU, HahnSeries.coeff_smul, smul_eq_mul] at this
          rw [ih m' hm', mul_zero] at this
          exact_mod_cast this
        ·
          have := congrArg (fun g : LaurentSeries R => g.coeff (m' : ℤ)) (hT ⟨ℓ, hℓ⟩ hℓN)
          simp only [LaurentSeries.coeff_heckeT, HahnSeries.coeff_smul, smul_eq_mul] at this
          rw [ih m' hm', mul_zero] at this
          have hif : (if ((ℓ : ℕ) : ℤ) ∣ (m' : ℤ) then f.coeff ((m' : ℤ) / (ℓ : ℕ)) else 0) = 0 := by
            split_ifs with hd
            · obtain ⟨c, hc⟩ := Int.natCast_dvd_natCast.mp hd
              have hcm : c < ℓ * m' := by
                rcases Nat.eq_zero_or_pos c with rfl | hc0
                · simp at hc; subst hc; exact Nat.pos_of_ne_zero (by omega)
                · calc c ≤ ℓ * c := Nat.le_mul_of_pos_left c hℓpos
                    _ = m' := hc.symm
                    _ < ℓ * m' := hm'
              have : (m' : ℤ) / (ℓ : ℕ) = (c : ℤ) := by
                rw [hc]; push_cast; rw [Int.mul_ediv_cancel_left _ (by exact_mod_cast hℓ.ne_zero)]
              rw [this]; exact ih c hcm
            · rfl
          rw [hif, mul_zero, add_zero] at this
          exact_mod_cast this
  ext n
  rcases le_or_gt n 0 with hn | hn
  · simpa using hneg n hn
  · lift n to ℕ using hn.le
    simpa using key n
