import Definitions.Def_AdelicDock_LocalEmbedding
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
namespace P2MW.S_LanglandsTunnell_RankinSelberg_forall_mem_localLevelOne_pow_mul_eq_of_forall_mem_localLevelOne_mul_eq

set_option autoImplicit false

open IsDedekindDomain NumberField

namespace LocalLevelOnePowSol

section Generic

variable {R K : Type*} [CommRing R] [IsDedekindDomain R] [Field K] [Algebra R K] [IsFractionRing R K]

theorem isLocalLevelOne_iff_of_idealBound_eq (v : HeightOneSpectrum R) {N N' : Ideal R}
    (h : AdelicLevel.idealBound R N v = AdelicLevel.idealBound R N' v)
    (m : Matrix (Fin 2) (Fin 2) (v.adicCompletion K)) :
    AdelicDock.IsLocalLevelOne R K v N m ↔ AdelicDock.IsLocalLevelOne R K v N' m := by
  constructor
  · rintro ⟨h1, h2, h3⟩
    exact ⟨h1, h ▸ h2, h ▸ h3⟩
  · rintro ⟨h1, h2, h3⟩
    exact ⟨h1, h.symm ▸ h2, h.symm ▸ h3⟩

theorem localLevelOne_eq_of_idealBound_eq (v : HeightOneSpectrum R) {N N' : Ideal R}
    (h : AdelicLevel.idealBound R N v = AdelicLevel.idealBound R N' v) :
    AdelicDock.localLevelOne R K v N = AdelicDock.localLevelOne R K v N' := by
  ext k
  rw [AdelicDock.mem_localLevelOne_iff, AdelicDock.mem_localLevelOne_iff,
    isLocalLevelOne_iff_of_idealBound_eq v h, isLocalLevelOne_iff_of_idealBound_eq v h]

theorem count_eq_of_pow_dvd_not_pow_succ_dvd (v : HeightOneSpectrum R) {N : Ideal R} (hN : N ≠ ⊥)
    {b : ℕ} (hb : v.asIdeal ^ b ∣ N) (hb' : ¬ v.asIdeal ^ (b + 1) ∣ N) :
    ∀ [DecidableEq (Associates (Ideal R))] [∀ q : Associates (Ideal R), Decidable (Irreducible q)],
      (Associates.mk v.asIdeal).count (Associates.mk N).factors = b := by
  intro _ _
  have hN0 : Associates.mk N ≠ 0 := Associates.mk_ne_zero.mpr hN
  have hirr : Irreducible (Associates.mk v.asIdeal) := Associates.irreducible_mk.mpr v.irreducible
  refine le_antisymm ?_ ?_
  · by_contra hlt
    apply hb'
    rw [← Associates.mk_le_mk_iff_dvd, Associates.mk_pow, Associates.prime_pow_dvd_iff_le hN0 hirr]
    exact not_le.mp hlt
  · rw [← Associates.prime_pow_dvd_iff_le hN0 hirr, ← Associates.mk_pow, Associates.mk_le_mk_iff_dvd]
    exact hb

theorem idealBound_pow (v : HeightOneSpectrum R) (b : ℕ) :
    AdelicLevel.idealBound R (v.asIdeal ^ b) v = WithZero.exp (-(b : ℤ)) := by
  classical
  rw [AdelicLevel.idealBound_of_ne_bot (pow_ne_zero b v.ne_bot), Associates.mk_pow,
    Associates.count_pow (Associates.mk_ne_zero.mpr v.ne_bot) (Associates.irreducible_mk.mpr v.irreducible),
    Associates.count_self (Associates.irreducible_mk.mpr v.irreducible), mul_one]

theorem idealBound_eq_idealBound_pow (v : HeightOneSpectrum R) {N : Ideal R} {b : ℕ}
    (hNb : v.asIdeal ^ b ∣ N ∧ ¬ v.asIdeal ^ (b + 1) ∣ N) :
    AdelicLevel.idealBound R N v = AdelicLevel.idealBound R (v.asIdeal ^ b) v := by
  classical
  have hN : N ≠ ⊥ := by
    rintro rfl
    exact hNb.2 (dvd_zero _)
  rw [idealBound_pow, AdelicLevel.idealBound_of_ne_bot hN, count_eq_of_pow_dvd_not_pow_succ_dvd v hN hNb.1 hNb.2]

theorem localLevelOne_eq_localLevelOne_pow (v : HeightOneSpectrum R) {N : Ideal R} {b : ℕ}
    (hNb : v.asIdeal ^ b ∣ N ∧ ¬ v.asIdeal ^ (b + 1) ∣ N) :
    AdelicDock.localLevelOne R K v N = AdelicDock.localLevelOne R K v (v.asIdeal ^ b) :=
  localLevelOne_eq_of_idealBound_eq v (idealBound_eq_idealBound_pow v hNb)

end Generic

end LocalLevelOnePowSol

theorem solution
    (p : HeightOneSpectrum (𝓞 ℚ))
    (N : Ideal (𝓞 ℚ))
    (w₂base : GL (Fin 2) (p.adicCompletion ℚ) → ℂ)
    (hw₂K : ∀ k ∈ AdelicDock.localLevelOne (𝓞 ℚ) ℚ p N, ∀ g : GL (Fin 2) (p.adicCompletion ℚ), w₂base (g * k) = w₂base g)
    (b : ℕ)
    (hNb : p.asIdeal ^ b ∣ N ∧ ¬ p.asIdeal ^ (b + 1) ∣ N) :
    ∀ (k g : GL (Fin 2) (p.adicCompletion ℚ)),
      k ∈ AdelicDock.localLevelOne (𝓞 ℚ) ℚ p (p.asIdeal ^ b) → w₂base (g * k) = w₂base g := by
  intro k g hk
  rw [← LocalLevelOnePowSol.localLevelOne_eq_localLevelOne_pow (K := ℚ) p hNb] at hk
  exact hw₂K k hk g
