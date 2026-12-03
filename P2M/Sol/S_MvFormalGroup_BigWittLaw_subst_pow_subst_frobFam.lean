import Mathlib.RingTheory.MvPowerSeries.Expand
import Mathlib
import Definitions.Def_MvFormalGroup_BigWittLaw
import Definitions.Def_MvFormalGroup_BigWittFrobenius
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
namespace P2MW.S_MvFormalGroup_BigWittLaw_subst_pow_subst_frobFam

set_option autoImplicit false

universe u

noncomputable section

namespace Ws28K

open MvPowerSeries MvFormalGroup.BigWittLaw

variable (R : Type u) [CommRing R]

theorem hasSubst_omega :
    MvPowerSeries.HasSubst (fun m : ℕ => (PowerSeries.X : PowerSeries R) ^ (m + 1)) := by
  classical
  refine ⟨fun m => ?_, fun d => ?_⟩
  · have h0 : MvPowerSeries.constantCoeff ((PowerSeries.X : PowerSeries R) ^ (m + 1)) = 0 := by
      rw [map_pow]
      show (MvPowerSeries.constantCoeff (MvPowerSeries.X () : MvPowerSeries Unit R)) ^ (m + 1) = 0
      rw [MvPowerSeries.constantCoeff_X, zero_pow (Nat.succ_ne_zero m)]
    rw [h0]
    exact IsNilpotent.zero
  · refine (Set.finite_singleton (d () - 1)).subset fun m hm => ?_
    have h : MvPowerSeries.coeff d ((PowerSeries.X : PowerSeries R) ^ (m + 1)) ≠ 0 := hm
    have h' : MvPowerSeries.coeff d ((MvPowerSeries.X () : MvPowerSeries Unit R) ^ (m + 1)) ≠ 0 := h
    rw [MvPowerSeries.coeff_X_pow] at h'
    split_ifs at h' with hd
    · show m = d () - 1
      rw [hd, Finsupp.single_eq_same]
      omega
    · exact absurd rfl h'

theorem aeval_int_eq {A : Type*} [CommRing A] {inst : Algebra ℤ A} {σ : Type*} (g : σ → A) (P : MvPolynomial σ ℤ) :
    @MvPolynomial.aeval ℤ A σ _ _ inst g P = MvPolynomial.eval₂ (Int.castRingHom A) g P := by
  rw [MvPolynomial.aeval_def]
  congr 1
  exact RingHom.ext_int _ _

theorem subst_omega_toFam (P : MvPolynomial ℕ ℤ) :
    MvPowerSeries.subst (fun m : ℕ => (PowerSeries.X : PowerSeries R) ^ (m + 1)) (toFam R P) =
      MvPolynomial.eval₂ (Int.castRingHom (PowerSeries R)) (fun m : ℕ => (PowerSeries.X : PowerSeries R) ^ (m + 1)) P := by
  rw [toFam, MvPowerSeries.subst_coe, MvPolynomial.aeval_def, MvPolynomial.eval₂_map]
  congr 1
  exact RingHom.ext_int _ _

theorem k1b (n : ℕ) (hn : 0 < n) (G : MvPowerSeries ℕ R)
    (hG0 : MvPowerSeries.constantCoeff G = 0) :
    MvPowerSeries.subst (fun m : ℕ => (PowerSeries.X : PowerSeries R) ^ (m + 1))
        (MvPowerSeries.subst (frobFam R n) G)
      = MvPowerSeries.expand n hn.ne'
          (MvPowerSeries.subst (fun m : ℕ => (PowerSeries.X : PowerSeries R) ^ (m + 1)) G) := by
  rw [MvPowerSeries.subst_comp_subst_apply (hasSubst_frobFam R n) (hasSubst_omega R),
    MvPowerSeries.expand, MvPowerSeries.substAlgHom_apply,
    MvPowerSeries.subst_comp_subst_apply (hasSubst_omega R) (MvPowerSeries.HasSubst.X_pow hn.ne')]
  congr 1
  funext m
  rw [frobFam_apply, subst_omega_toFam]
  have h := aeval_omegaInv_frobPoly (PowerSeries.X : PowerSeries R) hn.ne' m
  rw [aeval_int_eq] at h
  rw [h, MvPowerSeries.subst_pow (MvPowerSeries.HasSubst.X_pow hn.ne')]
  show (PowerSeries.X : PowerSeries R) ^ (n * (m + 1)) =
    (MvPowerSeries.subst (fun s : Unit => (MvPowerSeries.X s : MvPowerSeries Unit R) ^ n) (MvPowerSeries.X ())) ^ (m + 1)
  rw [MvPowerSeries.subst_X (MvPowerSeries.HasSubst.X_pow hn.ne'), ← pow_mul]
  rfl

end Ws28K

end

theorem solution
    (R : Type u) [CommRing R] (n : ℕ) (hn : 0 < n) (G : MvPowerSeries ℕ R)
    (hG0 : MvPowerSeries.constantCoeff G = 0) :
    MvPowerSeries.subst (fun m : ℕ => (PowerSeries.X : PowerSeries R) ^ (m + 1))
        (MvPowerSeries.subst (MvFormalGroup.BigWittLaw.frobFam R n) G)
      = MvPowerSeries.expand n hn.ne'
          (MvPowerSeries.subst (fun m : ℕ => (PowerSeries.X : PowerSeries R) ^ (m + 1)) G) :=
  Ws28K.k1b R n hn G hG0
