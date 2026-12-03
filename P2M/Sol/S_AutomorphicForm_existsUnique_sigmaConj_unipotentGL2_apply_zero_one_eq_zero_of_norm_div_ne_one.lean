import Definitions.Def_AutomorphicForm_SigmaConjugacy
import Definitions.Def_AutomorphicForm_ConstantTerm
import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Quaternion
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.FinEnum
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.FieldTheory.PurelyInseparable.Exponent
import Mathlib.GroupTheory.IsPerfect
import Mathlib.ModelTheory.Basic
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.TotallySplit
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
namespace P2MW.S_AutomorphicForm_existsUnique_sigmaConj_unipotentGL2_apply_zero_one_eq_zero_of_norm_div_ne_one

set_option autoImplicit false

namespace R4HypH3

open Matrix

variable {F L : Type*} [Field F] [Field L] [Algebra F L]

theorem coe_map (σ : L →+* L) (g : GL (Fin 2) L) :
    ((Matrix.GeneralLinearGroup.map σ g : GL (Fin 2) L) : Matrix (Fin 2) (Fin 2) L)
      = (g : Matrix (Fin 2) (Fin 2) L).map σ := by
  ext i j; rfl

theorem map_unipotentGL2 (σ : L →+* L) (s : L) :
    Matrix.GeneralLinearGroup.map σ (AutomorphicForm.unipotentGL2 s)
      = AutomorphicForm.unipotentGL2 (σ s) := by
  apply Units.ext
  rw [coe_map, AutomorphicForm.unipotentGL2_coe, AutomorphicForm.unipotentGL2_coe]
  ext i j
  fin_cases i <;> fin_cases j <;> simp

theorem unipotentGL2_inv (s : L) :
    (AutomorphicForm.unipotentGL2 s)⁻¹ = AutomorphicForm.unipotentGL2 (-s) := by
  rw [inv_eq_iff_mul_eq_one, ← AutomorphicForm.unipotentGL2_add, add_neg_cancel,
    AutomorphicForm.unipotentGL2_zero]

theorem sigmaConj_unipotent_apply_zero_one (σ : L →+* L) (s : L) (γ : GL (Fin 2) L)
    (h10 : (γ : Matrix (Fin 2) (Fin 2) L) 1 0 = 0) :
    ((AutomorphicForm.sigmaConj σ (AutomorphicForm.unipotentGL2 s) γ : GL (Fin 2) L) :
        Matrix (Fin 2) (Fin 2) L) 0 1
      = (γ : Matrix (Fin 2) (Fin 2) L) 0 1 + s * (γ : Matrix (Fin 2) (Fin 2) L) 1 1
          - (γ : Matrix (Fin 2) (Fin 2) L) 0 0 * σ s := by
  unfold AutomorphicForm.sigmaConj
  rw [map_unipotentGL2, unipotentGL2_inv, Units.val_mul, Units.val_mul,
    AutomorphicForm.unipotentGL2_coe, AutomorphicForm.unipotentGL2_coe]
  simp [Matrix.mul_apply, Fin.sum_univ_two, Matrix.vecMul, dotProduct, h10]
  ring

end R4HypH3

open R4HypH3 in
theorem solution
    {F L : Type*} [Field F] [Field L] [Algebra F L] [FiniteDimensional F L]
    (σ : L ≃ₐ[F] L) (γ : Matrix.GeneralLinearGroup (Fin 2) L)
    (h10 : (γ : Matrix (Fin 2) (Fin 2) L) 1 0 = 0)
    (hN : Algebra.norm F ((γ : Matrix (Fin 2) (Fin 2) L) 0 0 / (γ : Matrix (Fin 2) (Fin 2) L) 1 1) ≠ 1) :
    ∃! s : L, ((AutomorphicForm.sigmaConj (σ : L →+* L) (AutomorphicForm.unipotentGL2 s) γ :
        Matrix.GeneralLinearGroup (Fin 2) L) : Matrix (Fin 2) (Fin 2) L) 0 1 = 0 := by
  set a : L := (γ : Matrix (Fin 2) (Fin 2) L) 0 0 with ha
  set b : L := (γ : Matrix (Fin 2) (Fin 2) L) 1 1 with hb
  set c : L := (γ : Matrix (Fin 2) (Fin 2) L) 0 1 with hc

  have hdet : (γ : Matrix (Fin 2) (Fin 2) L).det = a * b := by
    rw [Matrix.det_fin_two, h10, mul_zero, sub_zero]
  have hab : a * b ≠ 0 := hdet ▸ (Matrix.isUnits_det_units γ).ne_zero
  have ha0 : a ≠ 0 := left_ne_zero_of_mul hab
  have hb0 : b ≠ 0 := right_ne_zero_of_mul hab

  let T : L →ₗ[F] L :=
    (LinearMap.mulLeft F a).comp (σ : L ≃ₐ[F] L).toLinearMap - LinearMap.mulLeft F b
  have hT : ∀ s : L, T s = a * σ s - b * s := fun s => rfl
  have hinj : Function.Injective T := by
    rw [← LinearMap.ker_eq_bot, LinearMap.ker_eq_bot']
    intro s hs
    rw [hT, sub_eq_zero] at hs
    by_contra hs0
    have hnorm := congrArg (Algebra.norm F) hs
    rw [map_mul, map_mul, Algebra.norm_eq_of_algEquiv] at hnorm
    have hns : Algebra.norm F s ≠ 0 := Algebra.norm_ne_zero_iff.mpr hs0
    have hnab : Algebra.norm F a = Algebra.norm F b := mul_right_cancel₀ hns hnorm
    have hnb : Algebra.norm F b ≠ 0 := Algebra.norm_ne_zero_iff.mpr hb0
    have hdiv : Algebra.norm F (a / b) * Algebra.norm F b = Algebra.norm F b := by
      rw [← map_mul, div_mul_cancel₀ a hb0, hnab]
    exact hN (mul_eq_right₀ hnb |>.mp hdiv)
  have hsurj : Function.Surjective T := LinearMap.injective_iff_surjective.mp hinj
  obtain ⟨s₀, hs₀⟩ := hsurj c
  refine ⟨s₀, ?_, fun s hs => ?_⟩
  · dsimp only
    rw [sigmaConj_unipotent_apply_zero_one _ _ _ h10]
    rw [hT] at hs₀
    rw [← hc, ← ha, ← hb, RingHom.coe_coe]
    linear_combination (-1 : L) * hs₀
  · dsimp only at hs
    rw [sigmaConj_unipotent_apply_zero_one _ _ _ h10] at hs
    apply hinj
    rw [hs₀, hT]
    rw [← hc, ← ha, ← hb, RingHom.coe_coe] at hs
    linear_combination (-1 : L) * hs
