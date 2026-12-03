import Definitions.Def_CerednikDrinfeld_DrinfeldHolomorphic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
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
namespace P2MW.S_CerednikDrinfeld_Omega_RatPair_exists_isPoleFreeOn_le_and_degree_lt_and_evalAt_eq_add

set_option autoImplicit false

open CerednikDrinfeld.Omega Polynomial

theorem solution
    (K : Type) [Field K] {Γ₀ : Type} [LinearOrderedCommGroupWithZero Γ₀] [Valued K Γ₀] [IsAlgClosed K]
    (Q : RatPair K) (t₀ π₀ : K) (hπ₀ : π₀ ≠ 0) :
    ∃ A B : RatPair K,
      A.IsPoleFreeOn ({z | Q.den.eval z ≠ 0} ∪ {z | Valued.v π₀ ≤ Valued.v (z - t₀)}) ∧
      A.num.degree < A.den.degree ∧
      B.IsPoleFreeOn ({z | Q.den.eval z ≠ 0} ∪ {z | Valued.v (z - t₀) < Valued.v π₀}) ∧
      ∀ z : K, Q.den.eval z ≠ 0 → Q.evalAt z = A.evalAt z + B.evalAt z := by
  classical
  by_cases hden : Q.den = 0
  · refine ⟨RatPair.const 0, RatPair.const 0, RatPair.isPoleFreeOn_const _ _, ?_,
      RatPair.isPoleFreeOn_const _ _, ?_⟩
    · show (Polynomial.C (0 : K)).degree < (1 : K[X]).degree
      rw [map_zero, degree_zero, degree_one]; exact WithBot.bot_lt_coe 0
    · intro z hz
      exact absurd (by rw [hden, eval_zero]) hz

  obtain ⟨Din, hDin⟩ : ∃ Din : K[X],
      Din = ((Q.den.roots.filter fun c => Valued.v (c - t₀) < Valued.v π₀).map fun a => X - C a).prod := ⟨_, rfl⟩
  obtain ⟨Dout, hDout⟩ : ∃ Dout : K[X],
      Dout = C Q.den.leadingCoeff *
        ((Q.den.roots.filter fun c => ¬ Valued.v (c - t₀) < Valued.v π₀).map fun a => X - C a).prod := ⟨_, rfl⟩
  have hD : Q.den = Din * Dout := by
    have h := C_leadingCoeff_mul_prod_multiset_X_sub_C (IsAlgClosed.card_roots_eq_natDegree (p := Q.den))
    rw [← Multiset.filter_add_not (fun c => Valued.v (c - t₀) < Valued.v π₀) Q.den.roots, Multiset.map_add,
      Multiset.prod_add] at h
    rw [hDin, hDout]
    calc Q.den = C Q.den.leadingCoeff *
          (((Q.den.roots.filter fun c => Valued.v (c - t₀) < Valued.v π₀).map fun a => X - C a).prod *
            ((Q.den.roots.filter fun a => ¬ Valued.v (a - t₀) < Valued.v π₀).map fun a => X - C a).prod) := h.symm
      _ = _ := by ring
  have hDin_monic : Din.Monic := by rw [hDin]; exact monic_multisetProd_X_sub_C _
  have hlc : Q.den.leadingCoeff ≠ 0 := leadingCoeff_ne_zero.mpr hden
  have evprod : ∀ (s : Multiset K) (z : K), ((s.map fun a => X - C a).prod).eval z = (s.map fun a => z - a).prod := by
    intro s z
    rw [eval_multiset_prod, Multiset.map_map]
    congr 1
    apply Multiset.map_congr rfl
    intro a _
    simp
  have hDin_ne : ∀ z : K, Valued.v π₀ ≤ Valued.v (z - t₀) → Din.eval z ≠ 0 := by
    intro z hz
    rw [hDin, evprod, Ne, Multiset.prod_eq_zero_iff, Multiset.mem_map]
    rintro ⟨a, ha, h0⟩
    rw [Multiset.mem_filter] at ha
    have hza : z = a := (sub_eq_zero.mp h0)
    subst hza
    exact absurd ha.2 (not_lt.mpr hz)
  have hDout_ne : ∀ z : K, Valued.v (z - t₀) < Valued.v π₀ → Dout.eval z ≠ 0 := by
    intro z hz
    rw [hDout, eval_mul, eval_C, evprod]
    refine mul_ne_zero hlc ?_
    rw [Ne, Multiset.prod_eq_zero_iff, Multiset.mem_map]
    rintro ⟨a, ha, h0⟩
    rw [Multiset.mem_filter] at ha
    have hza : z = a := (sub_eq_zero.mp h0)
    subst hza
    exact ha.2 hz
  have hD_ne : ∀ z : K, Q.den.eval z ≠ 0 → Din.eval z ≠ 0 ∧ Dout.eval z ≠ 0 := by
    intro z h
    rw [hD, eval_mul] at h
    exact ⟨left_ne_zero_of_mul h, right_ne_zero_of_mul h⟩

  have hcop : IsCoprime Din Dout := by
    rw [Polynomial.isCoprime_iff_aeval_ne_zero_of_isAlgClosed (k := K) (K := K)]
    intro a
    simp only [coe_aeval_eq_eval]
    by_cases ha : Valued.v (a - t₀) < Valued.v π₀
    · exact Or.inr (hDout_ne a ha)
    · exact Or.inl (hDin_ne a (not_lt.mp ha))
  obtain ⟨U, W, hUW⟩ := hcop
  have hρq : (Q.num * W) %ₘ Din + Din * ((Q.num * W) /ₘ Din) = Q.num * W := modByMonic_add_div _ _
  refine ⟨⟨(Q.num * W) %ₘ Din, Din⟩, ⟨Q.num * U + (Q.num * W) /ₘ Din * Dout, Dout⟩, ?_, ?_, ?_, ?_⟩
  · rintro z (hz | hz)
    · exact (hD_ne z hz).1
    · exact hDin_ne z hz
  · exact degree_modByMonic_lt _ hDin_monic
  · rintro z (hz | hz)
    · exact (hD_ne z hz).2
    · exact hDout_ne z hz
  · intro z hz
    obtain ⟨h1, h2⟩ := hD_ne z hz
    have key : (Q.num * W) %ₘ Din * Dout + (Q.num * U + (Q.num * W) /ₘ Din * Dout) * Din = Q.num := by
      calc (Q.num * W) %ₘ Din * Dout + (Q.num * U + (Q.num * W) /ₘ Din * Dout) * Din
          = Dout * ((Q.num * W) %ₘ Din + Din * ((Q.num * W) /ₘ Din)) + Q.num * (U * Din) := by ring
        _ = Dout * (Q.num * W) + Q.num * (U * Din) := by rw [hρq]
        _ = Q.num * (U * Din + W * Dout) := by ring
        _ = Q.num := by rw [hUW, mul_one]
    have keyz := congrArg (eval z) key
    simp only [eval_add, eval_mul] at keyz
    have hdz : Q.den.eval z = Din.eval z * Dout.eval z := by rw [hD, eval_mul]
    simp only [RatPair.evalAt]
    rw [hdz, div_add_div _ _ h1 h2, div_eq_div_iff (mul_ne_zero h1 h2) (mul_ne_zero h1 h2)]
    simp only [eval_add, eval_mul]
    linear_combination (-(Din.eval z * Dout.eval z)) * keyz
