module
public import Definitions.Def_CohCarrier_Level
import Lean.Compiler.LCNF.Main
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
import Lean.Compiler.LCNF.CompilerM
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
import Lean.Linter.MissingDocs
import Lean.Meta.CheckTactic
import Lean.Meta.Tactic
import Lean.Meta.Tactic.Cbv.CbvSimproc
import Lean.Server.CodeActions.Attr
import Std.Time.DateTime.Timestamp
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_CohCarrier_iDeg_diamondRaw_comm

set_option autoImplicit false

namespace CohL2
namespace S1

open CongruenceSubgroup Matrix.SpecialLinearGroup CohCarrier
open scoped MatrixGroups

theorem conjLowerMat_one' (d : ℕ) (h : (d : ℤ) ∣ (1 : SL(2, ℤ)) 1 0) : conjLowerMat d 1 h = 1 := by
  apply Matrix.SpecialLinearGroup.ext
  intro i j
  fin_cases i <;> fin_cases j <;> simp [conjLowerMat]

theorem conjLowerMat_inv (d : ℕ) (A : SL(2, ℤ)) (hA : (d : ℤ) ∣ A 1 0) (hAi : (d : ℤ) ∣ (A⁻¹ : SL(2, ℤ)) 1 0) :
    conjLowerMat d A⁻¹ hAi = (conjLowerMat d A hA)⁻¹ := by
  have h1 : (d : ℤ) ∣ (A * A⁻¹ : SL(2, ℤ)) 1 0 := by rw [mul_inv_cancel]; simp
  have hmul := conjLowerMat_mul d A A⁻¹ hA hAi h1
  have hone : conjLowerMat d (A * A⁻¹) h1 = 1 := by
    have : ∀ (h' : (d : ℤ) ∣ (1 : SL(2, ℤ)) 1 0), conjLowerMat d (A * A⁻¹) h1 = conjLowerMat d 1 h' := by
      intro h'; congr 1; exact mul_inv_cancel A
    rw [this (by simp), conjLowerMat_one']
  rw [hone] at hmul
  exact (eq_inv_of_mul_eq_one_right hmul.symm)

end CohL2.S1

open CohL2.S1 CongruenceSubgroup CohCarrier in
open scoped MatrixGroups in
theorem solution
    {M M' : ℕ} [NeZero M] [NeZero M'] {H : Subgroup (ZMod M)ˣ} {H' : Subgroup (ZMod M')ˣ} {d : ℕ} [NeZero d]
    (h : LevelLE M M' H H' d) {A : Type} [AddCommGroup A] (σ' : Gamma0 M')
    (hd : (d : ℤ) ∣ (σ' : SL(2, ℤ)) 1 0) (σ : Gamma0 M) (hσ : (σ : SL(2, ℤ)) = conjLowerMat d (σ' : SL(2, ℤ)) hd)
    (φ : H1 M H A) :
    iDeg' M M' H H' d A h (diamondRaw M H A σ φ) = diamondRaw M' H' A σ' (iDeg' M M' H H' d A h φ) := by
  refine AddMonoidHom.ext fun a => ?_
  set γ' : ↥(GammaH M' H') := Additive.toMul a with hγ'
  show φ (Additive.ofMul (conjHom M H σ (iotaDeg M M' H H' d h γ'))) =
    φ (Additive.ofMul (iotaDeg M M' H H' d h (conjHom M' H' σ' γ')))
  congr 2
  apply Subtype.ext
  show (σ : SL(2, ℤ)) * conjLowerMat d (γ' : SL(2, ℤ)) (h.dvd_entry γ') * (σ : SL(2, ℤ))⁻¹ =
    conjLowerMat d ((σ' : SL(2, ℤ)) * (γ' : SL(2, ℤ)) * (σ' : SL(2, ℤ))⁻¹) (h.dvd_entry (conjHom M' H' σ' γ'))
  have hσγ : (d : ℤ) ∣ ((σ' : SL(2, ℤ)) * (γ' : SL(2, ℤ))) 1 0 := by
    have e : ((σ' : SL(2, ℤ)) * (γ' : SL(2, ℤ))) 1 0 =
        (σ' : SL(2, ℤ)) 1 0 * (γ' : SL(2, ℤ)) 0 0 + (σ' : SL(2, ℤ)) 1 1 * (γ' : SL(2, ℤ)) 1 0 := by
      simp [Matrix.mul_apply]
    rw [e]
    exact dvd_add (dvd_mul_of_dvd_left hd _) (dvd_mul_of_dvd_right (h.dvd_entry γ') _)
  have hσi : (d : ℤ) ∣ ((σ' : SL(2, ℤ))⁻¹ : SL(2, ℤ)) 1 0 := by
    rw [Matrix.SpecialLinearGroup.SL2_inv_expl]
    simp only [Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_fin_one]
    exact (dvd_neg).mpr hd
  rw [conjLowerMat_mul d _ _ hσγ hσi, conjLowerMat_mul d _ _ hd (h.dvd_entry γ'), conjLowerMat_inv d _ hd hσi, hσ]
