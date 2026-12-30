module
public import Definitions.Def_WeierstrassCurve_ProjModel_AddFormulas
public import Mathlib.AlgebraicGeometry.EllipticCurve.Projective.Formula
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
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_WeierstrassProjModel_kw_a2_checks_addXYZ_crossXZ

open WeierstrassProjModel WeierstrassCurve MvPolynomial

set_option autoImplicit false
set_option Elab.async false
set_option Elab.async true

noncomputable section

universe u

variable {R : Type u} [CommRing R] (W : WeierstrassCurve R)
variable (F : Type u) [Field F] [Algebra R F]

set_option quotPrecheck false in
local notation "W_F" => (W.baseChange F).toProjective

section Coeff

theorem kw_lrApt_WF_a₁ : (W_F).a₁ = algebraMap R F W.a₁ := rfl
theorem kw_lrApt_WF_a₂ : (W_F).a₂ = algebraMap R F W.a₂ := rfl
theorem kw_lrApt_WF_a₃ : (W_F).a₃ = algebraMap R F W.a₃ := rfl
theorem kw_lrApt_WF_a₄ : (W_F).a₄ = algebraMap R F W.a₄ := rfl
theorem kw_lrApt_WF_a₆ : (W_F).a₆ = algebraMap R F W.a₆ := rfl

end Coeff
section Check1

local macro "simp_check1" : tactic =>
  `(tactic| simp only [kw_lrAdd_X, kw_lrAdd_Y, kw_lrAdd_Z, kw_lrAdd_starX,
      kw_lrAdd_starY, kw_lrAdd_starZ, kw_lrAdd_c₁₂, kw_lrAdd_c₂₁,
      Projective.addX, Projective.addY, Projective.addZ, Projective.negAddY, Projective.negY,
      kw_lrApt_WF_a₁, kw_lrApt_WF_a₂, kw_lrApt_WF_a₃, kw_lrApt_WF_a₄, kw_lrApt_WF_a₆,
      map_add, map_sub, map_neg, map_mul, map_pow, map_ofNat, aeval_X, aeval_C,
      Sum.elim_inl, Sum.elim_inr, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.head_cons,
      Matrix.cons_val_fin_one])

private theorem kw_lrApt_aeval_lrAdd_X (P Q : Fin 3 → F) :
    aeval (Sum.elim P Q) (kw_lrAdd_X W) = -(W_F).addX P Q := by
  simp_check1
  ring

private theorem kw_lrApt_aeval_lrAdd_Y (P Q : Fin 3 → F) :
    aeval (Sum.elim P Q) (kw_lrAdd_Y W) = -(W_F).addY P Q := by
  rw [show (W_F).addY P Q
      = -(W_F).negAddY P Q - (W_F).a₁ * (W_F).addX P Q - (W_F).a₃ * (W_F).addZ P Q from
    (W_F).negY_eq _ _ _]
  simp only [kw_lrAdd_Y, kw_lrAdd_starY, kw_lrAdd_starX, kw_lrAdd_starZ,
    kw_lrAdd_c₁₂, kw_lrAdd_c₂₁, Projective.negAddY, Projective.addX, Projective.addZ,
    kw_lrApt_WF_a₁, kw_lrApt_WF_a₂, kw_lrApt_WF_a₃, kw_lrApt_WF_a₄, kw_lrApt_WF_a₆,
    map_add, map_sub, map_neg, map_mul, map_pow, map_ofNat, aeval_X, aeval_C,
    Sum.elim_inl, Sum.elim_inr]
  ring

private theorem kw_lrApt_aeval_lrAdd_Z (P Q : Fin 3 → F) :
    aeval (Sum.elim P Q) (kw_lrAdd_Z W) = -(W_F).addZ P Q := by
  simp_check1
  ring

end Check1
section Check2b

set_option maxHeartbeats 0 in

private theorem kw_lrApt_aeval_lrSym_cross_XZ {P : Fin 3 → F} (hP : (W_F).Equation P) :
    aeval (Sum.elim P P) (kw_lrSym_X W) * (W_F).dblZ P
      = aeval (Sum.elim P P) (kw_lrSym_Z W) * (W_F).dblX P := by
  have heq := (Projective.equation_iff P).mp hP
  simp only [kw_lrApt_WF_a₁, kw_lrApt_WF_a₂, kw_lrApt_WF_a₃, kw_lrApt_WF_a₄,
    kw_lrApt_WF_a₆] at heq
  linear_combination (norm :=
    (simp only [kw_lrSym_X, kw_lrSym_Z, Projective.dblZ, Projective.dblX, Projective.negY,
      kw_lrApt_WF_a₁, kw_lrApt_WF_a₂, kw_lrApt_WF_a₃, kw_lrApt_WF_a₄, kw_lrApt_WF_a₆,
      map_add, map_sub, map_neg, map_mul, map_pow, map_ofNat, aeval_X, aeval_C,
      Sum.elim_inl, Sum.elim_inr]; ring1))
    ((6:F) * P 0 ^ 5 * (algebraMap R F W.a₁) ^ 4
        + (18:F) * P 0 ^ 5 * (algebraMap R F W.a₁) ^ 2 * (algebraMap R F W.a₂)
        + (54:F) * P 0 ^ 5 * (algebraMap R F W.a₁) * (algebraMap R F W.a₃)
        + (30:F) * P 0 ^ 4 * P 1 * (algebraMap R F W.a₁) ^ 3
        + (72:F) * P 0 ^ 4 * P 1 * (algebraMap R F W.a₁) * (algebraMap R F W.a₂)
        + (108:F) * P 0 ^ 4 * P 1 * (algebraMap R F W.a₃)
        + (2:F) * P 0 ^ 4 * P 2 * (algebraMap R F W.a₁) ^ 6
        + (14:F) * P 0 ^ 4 * P 2 * (algebraMap R F W.a₁) ^ 4 * (algebraMap R F W.a₂)
        + (24:F) * P 0 ^ 4 * P 2 * (algebraMap R F W.a₁) ^ 3 * (algebraMap R F W.a₃)
        + (24:F) * P 0 ^ 4 * P 2 * (algebraMap R F W.a₁) ^ 2 * (algebraMap R F W.a₂) ^ 2
        - ((18:F)) * P 0 ^ 4 * P 2 * (algebraMap R F W.a₁) ^ 2 * (algebraMap R F W.a₄)
        + (90:F) * P 0 ^ 4 * P 2 * (algebraMap R F W.a₁) * (algebraMap R F W.a₂) * (algebraMap R F W.a₃)
        + (54:F) * P 0 ^ 4 * P 2 * (algebraMap R F W.a₃) ^ 2
        + (54:F) * P 0 ^ 3 * P 1 ^ 2 * (algebraMap R F W.a₁) ^ 2
        + (72:F) * P 0 ^ 3 * P 1 ^ 2 * (algebraMap R F W.a₂)
        + (10:F) * P 0 ^ 3 * P 1 * P 2 * (algebraMap R F W.a₁) ^ 5
        + (64:F) * P 0 ^ 3 * P 1 * P 2 * (algebraMap R F W.a₁) ^ 3 * (algebraMap R F W.a₂)
        + (72:F) * P 0 ^ 3 * P 1 * P 2 * (algebraMap R F W.a₁) ^ 2 * (algebraMap R F W.a₃)
        + (96:F) * P 0 ^ 3 * P 1 * P 2 * (algebraMap R F W.a₁) * (algebraMap R F W.a₂) ^ 2
        - ((72:F)) * P 0 ^ 3 * P 1 * P 2 * (algebraMap R F W.a₁) * (algebraMap R F W.a₄)
        + (180:F) * P 0 ^ 3 * P 1 * P 2 * (algebraMap R F W.a₂) * (algebraMap R F W.a₃)
        + (8:F) * P 0 ^ 3 * P 2 ^ 2 * (algebraMap R F W.a₁) ^ 5 * (algebraMap R F W.a₃)
        + (6:F) * P 0 ^ 3 * P 2 ^ 2 * (algebraMap R F W.a₁) ^ 4 * (algebraMap R F W.a₄)
        + (44:F) * P 0 ^ 3 * P 2 ^ 2 * (algebraMap R F W.a₁) ^ 3 * (algebraMap R F W.a₂) * (algebraMap R F W.a₃)
        + (24:F) * P 0 ^ 3 * P 2 ^ 2 * (algebraMap R F W.a₁) ^ 2 * (algebraMap R F W.a₂) * (algebraMap R F W.a₄)
        + (36:F) * P 0 ^ 3 * P 2 ^ 2 * (algebraMap R F W.a₁) ^ 2 * (algebraMap R F W.a₃) ^ 2
        - ((54:F)) * P 0 ^ 3 * P 2 ^ 2 * (algebraMap R F W.a₁) ^ 2 * (algebraMap R F W.a₆)
        + (48:F) * P 0 ^ 3 * P 2 ^ 2 * (algebraMap R F W.a₁) * (algebraMap R F W.a₂) ^ 2 * (algebraMap R F W.a₃)
        + (18:F) * P 0 ^ 3 * P 2 ^ 2 * (algebraMap R F W.a₁) * (algebraMap R F W.a₃) * (algebraMap R F W.a₄)
        + (72:F) * P 0 ^ 3 * P 2 ^ 2 * (algebraMap R F W.a₂) * (algebraMap R F W.a₃) ^ 2
        + (48:F) * P 0 ^ 2 * P 1 ^ 3 * (algebraMap R F W.a₁)
        + (18:F) * P 0 ^ 2 * P 1 ^ 2 * P 2 * (algebraMap R F W.a₁) ^ 4
        + (96:F) * P 0 ^ 2 * P 1 ^ 2 * P 2 * (algebraMap R F W.a₁) ^ 2 * (algebraMap R F W.a₂)
        + (90:F) * P 0 ^ 2 * P 1 ^ 2 * P 2 * (algebraMap R F W.a₁) * (algebraMap R F W.a₃)
        + (96:F) * P 0 ^ 2 * P 1 ^ 2 * P 2 * (algebraMap R F W.a₂) ^ 2
        - ((72:F)) * P 0 ^ 2 * P 1 ^ 2 * P 2 * (algebraMap R F W.a₄)
        + (30:F) * P 0 ^ 2 * P 1 * P 2 ^ 2 * (algebraMap R F W.a₁) ^ 4 * (algebraMap R F W.a₃)
        + (24:F) * P 0 ^ 2 * P 1 * P 2 ^ 2 * (algebraMap R F W.a₁) ^ 3 * (algebraMap R F W.a₄)
        + (144:F) * P 0 ^ 2 * P 1 * P 2 ^ 2 * (algebraMap R F W.a₁) ^ 2 * (algebraMap R F W.a₂) * (algebraMap R F W.a₃)
        + (96:F) * P 0 ^ 2 * P 1 * P 2 ^ 2 * (algebraMap R F W.a₁) * (algebraMap R F W.a₂) * (algebraMap R F W.a₄)
        + (54:F) * P 0 ^ 2 * P 1 * P 2 ^ 2 * (algebraMap R F W.a₁) * (algebraMap R F W.a₃) ^ 2
        - ((216:F)) * P 0 ^ 2 * P 1 * P 2 ^ 2 * (algebraMap R F W.a₁) * (algebraMap R F W.a₆)
        + (96:F) * P 0 ^ 2 * P 1 * P 2 ^ 2 * (algebraMap R F W.a₂) ^ 2 * (algebraMap R F W.a₃)
        + (36:F) * P 0 ^ 2 * P 1 * P 2 ^ 2 * (algebraMap R F W.a₃) * (algebraMap R F W.a₄)
        + (12:F) * P 0 ^ 2 * P 2 ^ 3 * (algebraMap R F W.a₁) ^ 4 * (algebraMap R F W.a₃) ^ 2
        + (18:F) * P 0 ^ 2 * P 2 ^ 3 * (algebraMap R F W.a₁) ^ 3 * (algebraMap R F W.a₃) * (algebraMap R F W.a₄)
        + (48:F) * P 0 ^ 2 * P 2 ^ 3 * (algebraMap R F W.a₁) ^ 2 * (algebraMap R F W.a₂) * (algebraMap R F W.a₃) ^ 2
        + (6:F) * P 0 ^ 2 * P 2 ^ 3 * (algebraMap R F W.a₁) ^ 2 * (algebraMap R F W.a₄) ^ 2
        + (48:F) * P 0 ^ 2 * P 2 ^ 3 * (algebraMap R F W.a₁) * (algebraMap R F W.a₂) * (algebraMap R F W.a₃) * (algebraMap R F W.a₄)
        + (24:F) * P 0 ^ 2 * P 2 ^ 3 * (algebraMap R F W.a₁) * (algebraMap R F W.a₃) ^ 3
        - ((54:F)) * P 0 ^ 2 * P 2 ^ 3 * (algebraMap R F W.a₁) * (algebraMap R F W.a₃) * (algebraMap R F W.a₆)
        + (24:F) * P 0 ^ 2 * P 2 ^ 3 * (algebraMap R F W.a₂) ^ 2 * (algebraMap R F W.a₃) ^ 2
        + (36:F) * P 0 ^ 2 * P 2 ^ 3 * (algebraMap R F W.a₃) ^ 2 * (algebraMap R F W.a₄)
        + (24:F) * P 0 * P 1 ^ 4
        + (16:F) * P 0 * P 1 ^ 3 * P 2 * (algebraMap R F W.a₁) ^ 3
        + (64:F) * P 0 * P 1 ^ 3 * P 2 * (algebraMap R F W.a₁) * (algebraMap R F W.a₂)
        + (84:F) * P 0 * P 1 ^ 3 * P 2 * (algebraMap R F W.a₃)
        + (36:F) * P 0 * P 1 ^ 2 * P 2 ^ 2 * (algebraMap R F W.a₁) ^ 3 * (algebraMap R F W.a₃)
        + (24:F) * P 0 * P 1 ^ 2 * P 2 ^ 2 * (algebraMap R F W.a₁) ^ 2 * (algebraMap R F W.a₄)
        + (144:F) * P 0 * P 1 ^ 2 * P 2 ^ 2 * (algebraMap R F W.a₁) * (algebraMap R F W.a₂) * (algebraMap R F W.a₃)
        + (96:F) * P 0 * P 1 ^ 2 * P 2 ^ 2 * (algebraMap R F W.a₂) * (algebraMap R F W.a₄)
        + (36:F) * P 0 * P 1 ^ 2 * P 2 ^ 2 * (algebraMap R F W.a₃) ^ 2
        - ((216:F)) * P 0 * P 1 ^ 2 * P 2 ^ 2 * (algebraMap R F W.a₆)
        + (30:F) * P 0 * P 1 * P 2 ^ 3 * (algebraMap R F W.a₁) ^ 3 * (algebraMap R F W.a₃) ^ 2
        + (48:F) * P 0 * P 1 * P 2 ^ 3 * (algebraMap R F W.a₁) ^ 2 * (algebraMap R F W.a₃) * (algebraMap R F W.a₄)
        + (96:F) * P 0 * P 1 * P 2 ^ 3 * (algebraMap R F W.a₁) * (algebraMap R F W.a₂) * (algebraMap R F W.a₃) ^ 2
        + (24:F) * P 0 * P 1 * P 2 ^ 3 * (algebraMap R F W.a₁) * (algebraMap R F W.a₄) ^ 2
        + (96:F) * P 0 * P 1 * P 2 ^ 3 * (algebraMap R F W.a₂) * (algebraMap R F W.a₃) * (algebraMap R F W.a₄)
        + (12:F) * P 0 * P 1 * P 2 ^ 3 * (algebraMap R F W.a₃) ^ 3
        - ((108:F)) * P 0 * P 1 * P 2 ^ 3 * (algebraMap R F W.a₃) * (algebraMap R F W.a₆)
        + (8:F) * P 0 * P 2 ^ 4 * (algebraMap R F W.a₁) ^ 3 * (algebraMap R F W.a₃) ^ 3
        + (18:F) * P 0 * P 2 ^ 4 * (algebraMap R F W.a₁) ^ 2 * (algebraMap R F W.a₃) ^ 2 * (algebraMap R F W.a₄)
        + (20:F) * P 0 * P 2 ^ 4 * (algebraMap R F W.a₁) * (algebraMap R F W.a₂) * (algebraMap R F W.a₃) ^ 3
        + (12:F) * P 0 * P 2 ^ 4 * (algebraMap R F W.a₁) * (algebraMap R F W.a₃) * (algebraMap R F W.a₄) ^ 2
        + (24:F) * P 0 * P 2 ^ 4 * (algebraMap R F W.a₂) * (algebraMap R F W.a₃) ^ 2 * (algebraMap R F W.a₄)
        + (6:F) * P 0 * P 2 ^ 4 * (algebraMap R F W.a₃) ^ 4
        + (8:F) * P 1 ^ 4 * P 2 * (algebraMap R F W.a₁) ^ 2
        + (32:F) * P 1 ^ 4 * P 2 * (algebraMap R F W.a₂)
        + (16:F) * P 1 ^ 3 * P 2 ^ 2 * (algebraMap R F W.a₁) ^ 2 * (algebraMap R F W.a₃)
        + (64:F) * P 1 ^ 3 * P 2 ^ 2 * (algebraMap R F W.a₂) * (algebraMap R F W.a₃)
        + (18:F) * P 1 ^ 2 * P 2 ^ 3 * (algebraMap R F W.a₁) ^ 2 * (algebraMap R F W.a₃) ^ 2
        + (24:F) * P 1 ^ 2 * P 2 ^ 3 * (algebraMap R F W.a₁) * (algebraMap R F W.a₃) * (algebraMap R F W.a₄)
        + (48:F) * P 1 ^ 2 * P 2 ^ 3 * (algebraMap R F W.a₂) * (algebraMap R F W.a₃) ^ 2
        + (24:F) * P 1 ^ 2 * P 2 ^ 3 * (algebraMap R F W.a₄) ^ 2
        + (10:F) * P 1 * P 2 ^ 4 * (algebraMap R F W.a₁) ^ 2 * (algebraMap R F W.a₃) ^ 3
        + (24:F) * P 1 * P 2 ^ 4 * (algebraMap R F W.a₁) * (algebraMap R F W.a₃) ^ 2 * (algebraMap R F W.a₄)
        + (16:F) * P 1 * P 2 ^ 4 * (algebraMap R F W.a₂) * (algebraMap R F W.a₃) ^ 3
        + (24:F) * P 1 * P 2 ^ 4 * (algebraMap R F W.a₃) * (algebraMap R F W.a₄) ^ 2
        + (2:F) * P 2 ^ 5 * (algebraMap R F W.a₁) ^ 2 * (algebraMap R F W.a₃) ^ 4
        + (6:F) * P 2 ^ 5 * (algebraMap R F W.a₁) * (algebraMap R F W.a₃) ^ 3 * (algebraMap R F W.a₄)
        + (2:F) * P 2 ^ 5 * (algebraMap R F W.a₂) * (algebraMap R F W.a₃) ^ 4
        + (6:F) * P 2 ^ 5 * (algebraMap R F W.a₃) ^ 2 * (algebraMap R F W.a₄) ^ 2) * heq

end Check2b

end

set_option maxHeartbeats 6400000 in
theorem solution.{u} {R : Type u} [CommRing R] (W : WeierstrassCurve R)
    (F : Type u) [Field F] [Algebra R F] :
    (∀ P Q : Fin 3 → F, MvPolynomial.aeval (Sum.elim P Q) (kw_lrAdd_X W) = -((W.baseChange F).toProjective).addX P Q)
    ∧ (∀ P Q : Fin 3 → F, MvPolynomial.aeval (Sum.elim P Q) (kw_lrAdd_Y W) = -((W.baseChange F).toProjective).addY P Q)
    ∧ (∀ P Q : Fin 3 → F, MvPolynomial.aeval (Sum.elim P Q) (kw_lrAdd_Z W) = -((W.baseChange F).toProjective).addZ P Q)
    ∧ (∀ P : Fin 3 → F, ((W.baseChange F).toProjective).Equation P →
      MvPolynomial.aeval (Sum.elim P P) (kw_lrSym_X W) * ((W.baseChange F).toProjective).dblZ P
      = MvPolynomial.aeval (Sum.elim P P) (kw_lrSym_Z W) * ((W.baseChange F).toProjective).dblX P) :=
  ⟨fun P Q => kw_lrApt_aeval_lrAdd_X W F P Q,
   fun P Q => kw_lrApt_aeval_lrAdd_Y W F P Q,
   fun P Q => kw_lrApt_aeval_lrAdd_Z W F P Q,
   fun P hP => kw_lrApt_aeval_lrSym_cross_XZ W F (P := P) hP⟩
