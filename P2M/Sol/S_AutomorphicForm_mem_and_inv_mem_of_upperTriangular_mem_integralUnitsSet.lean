import Definitions.Def_AutomorphicForm_LocalOrbitalBase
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
namespace P2MW.S_AutomorphicForm_mem_and_inv_mem_of_upperTriangular_mem_integralUnitsSet

set_option autoImplicit false

theorem solution
    {A : Type*} [CommRing A] (R : Set A) (hR : ∀ a ∈ R, ∀ b ∈ R, a * b ∈ R)
    (M : GL (Fin 2) A) (ζ a : Aˣ)
    (h10 : (M : Matrix (Fin 2) (Fin 2) A) 1 0 = 0) (h11 : (M : Matrix (Fin 2) (Fin 2) A) 1 1 = ζ)
    (h00 : (M : Matrix (Fin 2) (Fin 2) A) 0 0 = a * ζ)
    (hM : M ∈ AutomorphicForm.integralUnitsSet R) :
    ((ζ : A) ∈ R ∧ ((ζ⁻¹ : Aˣ) : A) ∈ R) ∧ ((a : A) ∈ R ∧ ((a⁻¹ : Aˣ) : A) ∈ R) := by
  obtain ⟨hMR, hNR⟩ := AutomorphicForm.mem_integralUnitsSet.mp hM
  set N : Matrix (Fin 2) (Fin 2) A := ((M⁻¹ : GL (Fin 2) A) : Matrix (Fin 2) (Fin 2) A) with hN
  have hMN : (M : Matrix (Fin 2) (Fin 2) A) * N = 1 := by
    rw [hN, ← Units.val_mul, mul_inv_cancel, Units.val_one]
  have hNM : N * (M : Matrix (Fin 2) (Fin 2) A) = 1 := by
    rw [hN, ← Units.val_mul, inv_mul_cancel, Units.val_one]
  have e11 : (ζ : A) * N 1 1 = 1 := by
    have h := congrFun (congrFun hMN 1) 1
    rw [Matrix.mul_apply, Fin.sum_univ_two, h10, h11, zero_mul, zero_add, Matrix.one_apply_eq] at h
    exact h
  have e00 : N 0 0 * ((a : A) * ζ) = 1 := by
    have h := congrFun (congrFun hNM 0) 0
    rw [Matrix.mul_apply, Fin.sum_univ_two, h00, h10, mul_zero, add_zero, Matrix.one_apply_eq] at h
    exact h
  have hζinv : ((ζ⁻¹ : Aˣ) : A) = N 1 1 := by
    calc ((ζ⁻¹ : Aˣ) : A) = ((ζ⁻¹ : Aˣ) : A) * ((ζ : A) * N 1 1) := by rw [e11, mul_one]
      _ = N 1 1 := by rw [← mul_assoc, Units.inv_mul, one_mul]
  have haζinv : (((a * ζ)⁻¹ : Aˣ) : A) = N 0 0 := by
    calc (((a * ζ)⁻¹ : Aˣ) : A) = N 0 0 * ((a : A) * ζ) * (((a * ζ)⁻¹ : Aˣ) : A) := by rw [e00, one_mul]
      _ = N 0 0 := by rw [← Units.val_mul, mul_assoc, Units.mul_inv, mul_one]
  have hζR : (ζ : A) ∈ R := h11 ▸ hMR 1 1
  have hζiR : ((ζ⁻¹ : Aˣ) : A) ∈ R := hζinv ▸ hNR 1 1
  have haζR : (a : A) * ζ ∈ R := h00 ▸ hMR 0 0
  have haζiR : (((a * ζ)⁻¹ : Aˣ) : A) ∈ R := haζinv ▸ hNR 0 0
  refine ⟨⟨hζR, hζiR⟩, ?_, ?_⟩
  · have h : (a : A) = (a : A) * ζ * ((ζ⁻¹ : Aˣ) : A) := by
      rw [mul_assoc, Units.mul_inv, mul_one]
    rw [h]
    exact hR _ haζR _ hζiR
  · have h : ((a⁻¹ : Aˣ) : A) = (ζ : A) * (((a * ζ)⁻¹ : Aˣ) : A) := by
      rw [← Units.val_mul]
      congr 1
      group
    rw [h]
    exact hR _ hζR _ haζiR
