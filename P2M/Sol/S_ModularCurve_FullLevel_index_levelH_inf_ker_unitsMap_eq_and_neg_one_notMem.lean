import Mathlib.Algebra.CharP.Pi
import Mathlib.Algebra.Order.Quantale
import Mathlib
import Definitions.Def_ModularCurve_FullLevelJacobian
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
namespace P2MW.S_ModularCurve_FullLevel_index_levelH_inf_ker_unitsMap_eq_and_neg_one_notMem

set_option autoImplicit false

open ModularCurve ModularCurve.FullLevel
open scoped MatrixGroups

theorem solution
    (q : ℕ) [Fact q.Prime] (M' : ℕ) [NeZero M'] (hcop : Nat.Coprime q M')
    (ℓg : ℕ) (hℓg : ℓg.Prime) (hℓg3 : 3 ≤ ℓg) (hℓgM' : ℓg ∣ M')
    (H₁ : Subgroup (ZMod (q ^ 2 * M'))ˣ)
    (hH₁ : H₁ = ModularCurve.FullLevel.levelH q M' ⊓ (ZMod.unitsMap (Dvd.dvd.mul_left hℓgM' (q ^ 2))).ker) :
    H₁.index = Nat.totient q * (ℓg - 1) ∧ (-1 : (ZMod (q ^ 2 * M'))ˣ) ∉ H₁ := by
  have hqp : q.Prime := Fact.out
  haveI : NeZero (q ^ 2 * M') := ⟨(Nat.mul_pos (pow_pos hqp.pos 2) (Nat.pos_of_ne_zero (NeZero.ne M'))).ne'⟩
  haveI : NeZero ℓg := ⟨hℓg.ne_zero⟩
  haveI : Fact ℓg.Prime := ⟨hℓg⟩
  haveI : NeZero (q * ℓg) := ⟨(Nat.mul_pos hqp.pos hℓg.pos).ne'⟩
  have hqℓ : Nat.Coprime q ℓg := Nat.Coprime.coprime_dvd_right hℓgM' hcop
  have hdq : q ∣ q ^ 2 * M' := dvd_sq_mul q M'
  have hdℓ : ℓg ∣ q ^ 2 * M' := Dvd.dvd.mul_left hℓgM' (q ^ 2)
  have hdqℓ : q * ℓg ∣ q ^ 2 * M' := Nat.Coprime.mul_dvd_of_dvd_of_dvd hqℓ hdq hdℓ
  let f : (ZMod (q ^ 2 * M'))ˣ →* (ZMod q)ˣ × (ZMod ℓg)ˣ := (ZMod.unitsMap hdq).prod (ZMod.unitsMap hdℓ)
  have hf : ∀ u, f u = (ZMod.unitsMap hdq u, ZMod.unitsMap hdℓ u) := fun _ => rfl
  have hker : H₁ = f.ker := by
    rw [hH₁]; ext u
    rw [Subgroup.mem_inf, mem_levelH_iff, MonoidHom.mem_ker, MonoidHom.mem_ker, hf, Prod.mk_eq_one]
  have hsurj : Function.Surjective f := by
    rintro ⟨u, v⟩
    let e : ZMod (q * ℓg) ≃+* ZMod q × ZMod ℓg := ZMod.chineseRemainder hqℓ
    let w : (ZMod (q * ℓg))ˣ := Units.mapEquiv e.symm.toMulEquiv (MulEquiv.prodUnits.symm (u, v))
    obtain ⟨x, hx⟩ := ZMod.unitsMap_surjective hdqℓ w
    refine ⟨x, ?_⟩
    have hpu : ((MulEquiv.prodUnits.symm (u, v) : (ZMod q × ZMod ℓg)ˣ) : ZMod q × ZMod ℓg) = ((u : ZMod q), (v : ZMod ℓg)) := rfl
    have hw : e (w : ZMod (q * ℓg)) = ((u : ZMod q), (v : ZMod ℓg)) := by
      simp [w, hpu]
    have he1 : ∀ z : ZMod (q * ℓg), (e z).1 = (z.cast : ZMod q) := fun z => by simp [e, ZMod.chineseRemainder]
    have he2 : ∀ z : ZMod (q * ℓg), (e z).2 = (z.cast : ZMod ℓg) := fun z => by simp [e, ZMod.chineseRemainder]
    have hw1 : ((w : ZMod (q * ℓg)).cast : ZMod q) = u := by rw [← he1, hw]
    have hw2 : ((w : ZMod (q * ℓg)).cast : ZMod ℓg) = v := by rw [← he2, hw]
    have c1 : ZMod.unitsMap hdq x = u := by
      have hc : ZMod.unitsMap hdq = (ZMod.unitsMap (dvd_mul_right q ℓg)).comp (ZMod.unitsMap hdqℓ) :=
        (ZMod.unitsMap_comp _ _).symm
      rw [hc, MonoidHom.comp_apply, hx]
      ext
      rw [ZMod.unitsMap_def, Units.coe_map, MonoidHom.coe_coe, ZMod.castHom_apply, hw1]
    have c2 : ZMod.unitsMap hdℓ x = v := by
      have hc : ZMod.unitsMap hdℓ = (ZMod.unitsMap (dvd_mul_left ℓg q)).comp (ZMod.unitsMap hdqℓ) :=
        (ZMod.unitsMap_comp _ _).symm
      rw [hc, MonoidHom.comp_apply, hx]
      ext
      rw [ZMod.unitsMap_def, Units.coe_map, MonoidHom.coe_coe, ZMod.castHom_apply, hw2]
    rw [hf, c1, c2]
  constructor
  · rw [hker, Subgroup.index_ker, MonoidHom.range_eq_top.mpr hsurj, Subgroup.card_top, Nat.card_prod,
      Nat.card_eq_fintype_card, Nat.card_eq_fintype_card, ZMod.card_units_eq_totient, ZMod.card_units_eq_totient,
      Nat.totient_prime hℓg]
  · intro h
    rw [hker, MonoidHom.mem_ker, hf, Prod.mk_eq_one] at h
    have hval := congrArg (fun u : (ZMod ℓg)ˣ => (u : ZMod ℓg)) h.2
    simp only [ZMod.unitsMap_def, Units.coe_map, MonoidHom.coe_coe, Units.val_neg, Units.val_one, map_neg, map_one] at hval
    have h2 : ((2 : ℕ) : ZMod ℓg) = 0 := by
      have : (1 : ZMod ℓg) + 1 = 0 := by
        nth_rewrite 1 [← hval]; exact neg_add_cancel 1
      exact_mod_cast this
    rw [ZMod.natCast_eq_zero_iff] at h2
    have := Nat.le_of_dvd two_pos h2
    omega
