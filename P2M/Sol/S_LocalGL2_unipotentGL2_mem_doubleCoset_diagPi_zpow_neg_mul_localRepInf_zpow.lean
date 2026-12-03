import Definitions.Def_LocalLanglands_HeckeCosetLocal
import Definitions.Def_LocalLanglands_HeckePair
import Definitions.Def_AutomorphicForm_ConstantTerm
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
namespace P2MW.S_LocalGL2_unipotentGL2_mem_doubleCoset_diagPi_zpow_neg_mul_localRepInf_zpow

set_option autoImplicit false
set_option linter.unusedVariables false
set_option linter.unusedSectionVars false
set_option linter.unnecessarySeqFocus false

open LocalGL2 HeckePair

namespace R5UnipCartan

variable {R : Type*} [CommRing R] {K : Type*} [Field K] [Algebra R K]
variable (ϖ : R) (hϖ0 : algebraMap R K ϖ ≠ 0)

theorem coe_z :
    ((diagPi ϖ hϖ0 * localRepInf ϖ hϖ0 : GL (Fin 2) K) : Matrix (Fin 2) (Fin 2) K) =
      algebraMap R K ϖ • (1 : Matrix (Fin 2) (Fin 2) K) := by
  rw [Units.val_mul, coe_diagPi, coe_localRepInf]
  ext i j
  fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_two]

theorem coe_z_pow (n : ℕ) :
    (((diagPi ϖ hϖ0 * localRepInf ϖ hϖ0) ^ n : GL (Fin 2) K) : Matrix (Fin 2) (Fin 2) K) =
      algebraMap R K ϖ ^ n • (1 : Matrix (Fin 2) (Fin 2) K) := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [pow_succ, Units.val_mul, ih, coe_z, smul_mul_smul_comm, one_mul, ← pow_succ]

theorem coe_localRepInf_pow (n : ℕ) :
    ((localRepInf ϖ hϖ0 ^ n : GL (Fin 2) K) : Matrix (Fin 2) (Fin 2) K) = !![1, 0; 0, algebraMap R K ϖ ^ n] := by
  induction n with
  | zero => simp [Matrix.one_fin_two]
  | succ n ih =>
    rw [pow_succ, Units.val_mul, ih, coe_localRepInf]
    ext i j
    fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_two, pow_succ]

theorem z_central (g : GL (Fin 2) K) :
    diagPi ϖ hϖ0 * localRepInf ϖ hϖ0 * g = g * (diagPi ϖ hϖ0 * localRepInf ϖ hϖ0) := by
  apply Units.ext
  have h := coe_z ϖ hϖ0
  rw [Units.val_mul] at h
  rw [Units.val_mul, Units.val_mul, Units.val_mul, Units.val_mul, h, Matrix.smul_mul,
    Matrix.one_mul, Matrix.mul_smul, Matrix.mul_one]

theorem commute_diagPi_localRepInf : Commute (diagPi ϖ hϖ0) (localRepInf ϖ hϖ0 : GL (Fin 2) K) := by
  show diagPi ϖ hϖ0 * localRepInf ϖ hϖ0 = localRepInf ϖ hϖ0 * diagPi ϖ hϖ0
  apply Matrix.GeneralLinearGroup.ext
  intro i j
  simp only [Units.val_mul, coe_diagPi, coe_localRepInf]
  fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_two]

theorem zpow_neg_mul_zpow_eq (r : ℕ) :
    diagPi ϖ hϖ0 ^ (-(r : ℤ)) * localRepInf ϖ hϖ0 ^ (r : ℤ) =
      (diagPi ϖ hϖ0 * localRepInf ϖ hϖ0) ^ (-(r : ℤ)) * localRepInf ϖ hϖ0 ^ (2 * r) := by
  rw [(commute_diagPi_localRepInf ϖ hϖ0).mul_zpow, mul_assoc, ← zpow_natCast, ← zpow_add]
  congr 2
  push_cast
  ring

theorem mem_doubleCoset_central_mul_iff {G : Type*} [Group G] {U : Subgroup G} {c g x : G}
    (hc : ∀ y : G, c * y = y * c) :
    x ∈ doubleCoset U (c * g) ↔ c⁻¹ * x ∈ doubleCoset U g := by
  rw [mem_doubleCoset_iff, mem_doubleCoset_iff]
  constructor
  · rintro ⟨u, hu, v, hv, rfl⟩
    refine ⟨u, hu, v, hv, ?_⟩
    rw [show u * (c * g) * v = c * (u * g * v) by rw [← mul_assoc, ← hc u]; group]
    rw [inv_mul_cancel_left]
  · rintro ⟨u, hu, v, hv, huv⟩
    refine ⟨u, hu, v, hv, ?_⟩
    rw [show u * (c * g) * v = c * (u * g * v) by rw [← mul_assoc, ← hc u]; group, huv,
      mul_inv_cancel_left]

def lowerR (c : R) : GL (Fin 2) R :=
  ⟨!![1, 0; c, 1], !![1, 0; -c, 1], by
    ext i j
    fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_two], by
    ext i j
    fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_two]⟩

def rightR (u : Rˣ) (t : R) : GL (Fin 2) R :=
  ⟨!![t, (u : R); -((u⁻¹ : Rˣ) : R), 0], !![0, -(u : R); ((u⁻¹ : Rˣ) : R), t], by
    ext i j
    fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_two, mul_comm], by
    ext i j
    fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_two, mul_comm]⟩

theorem key (u : Rˣ) (r : ℕ) :
    Matrix.GeneralLinearGroup.map (algebraMap R K) (lowerR (((u⁻¹ : Rˣ) : R) * ϖ ^ r)) *
        localRepInf ϖ hϖ0 ^ (2 * r) *
        Matrix.GeneralLinearGroup.map (algebraMap R K) (rightR u (ϖ ^ r)) =
      (diagPi ϖ hϖ0 * localRepInf ϖ hϖ0) ^ r *
        AutomorphicForm.unipotentGL2 (algebraMap R K u * ((algebraMap R K ϖ)⁻¹) ^ r) := by
  apply Matrix.GeneralLinearGroup.ext
  intro i j
  have hu0 : algebraMap R K u ≠ 0 := (Units.map (algebraMap R K : R →* K) u).ne_zero
  simp only [Units.val_mul, coe_z_pow, coe_localRepInf_pow, AutomorphicForm.unipotentGL2_coe,
    Matrix.smul_mul, Matrix.one_mul]
  fin_cases i <;> fin_cases j <;>
    simp [Matrix.mul_apply, Fin.sum_univ_two, lowerR, rightR, map_mul, map_pow, map_neg] <;>
    field_simp <;> ring

theorem unipotentGL2_algebraMap_mem (b : R) :
    AutomorphicForm.unipotentGL2 (algebraMap R K b) ∈ integralSubgroup R K := by
  refine ⟨AutomorphicForm.unipotentGL2 b, ?_⟩
  apply Matrix.GeneralLinearGroup.ext
  intro i j
  rw [Matrix.GeneralLinearGroup.map_apply, AutomorphicForm.unipotentGL2_coe, AutomorphicForm.unipotentGL2_coe]
  fin_cases i <;> fin_cases j <;> simp

theorem integral_case (b : R) :
    AutomorphicForm.unipotentGL2 (algebraMap R K b) ∈
      doubleCoset (integralSubgroup R K) (diagPi ϖ hϖ0 ^ (0 : ℤ) * localRepInf ϖ hϖ0 ^ (0 : ℤ)) := by
  rw [zpow_zero, zpow_zero, mul_one]
  exact mem_doubleCoset_iff.mpr ⟨_, unipotentGL2_algebraMap_mem b, 1, one_mem _, by rw [mul_one, mul_one]⟩

theorem polar_case (u : Rˣ) (r : ℕ) :
    AutomorphicForm.unipotentGL2 (algebraMap R K u * ((algebraMap R K ϖ)⁻¹) ^ r) ∈
      doubleCoset (integralSubgroup R K) (diagPi ϖ hϖ0 ^ (-(r : ℤ)) * localRepInf ϖ hϖ0 ^ (r : ℤ)) := by
  have hc : ∀ y : GL (Fin 2) K, (diagPi ϖ hϖ0 * localRepInf ϖ hϖ0) ^ (-(r : ℤ)) * y =
      y * (diagPi ϖ hϖ0 * localRepInf ϖ hϖ0) ^ (-(r : ℤ)) := fun y =>
    (Commute.zpow_left (show Commute (diagPi ϖ hϖ0 * localRepInf ϖ hϖ0) y from z_central ϖ hϖ0 y) _).eq
  rw [zpow_neg_mul_zpow_eq, mem_doubleCoset_central_mul_iff hc, zpow_neg, inv_inv, zpow_natCast, ← key]
  exact mem_doubleCoset_iff.mpr ⟨_, ⟨_, rfl⟩, _, ⟨_, rfl⟩, rfl⟩

end R5UnipCartan

open R5UnipCartan in
theorem solution
    {R : Type*} [CommRing R] {K : Type*} [Field K] [Algebra R K]
    (ϖ : R) (hϖ0 : algebraMap R K ϖ ≠ 0) :
    (∀ b : R, AutomorphicForm.unipotentGL2 (algebraMap R K b) ∈
        HeckePair.doubleCoset (LocalGL2.integralSubgroup R K)
          (LocalGL2.diagPi ϖ hϖ0 ^ (0 : ℤ) * LocalGL2.localRepInf ϖ hϖ0 ^ (0 : ℤ))) ∧
    ∀ (u : Rˣ) (r : ℕ),
      AutomorphicForm.unipotentGL2 (algebraMap R K u * ((algebraMap R K ϖ)⁻¹) ^ r) ∈
        HeckePair.doubleCoset (LocalGL2.integralSubgroup R K)
          (LocalGL2.diagPi ϖ hϖ0 ^ (-(r : ℤ)) * LocalGL2.localRepInf ϖ hϖ0 ^ (r : ℤ)) :=
  ⟨integral_case ϖ hϖ0, polar_case ϖ hϖ0⟩
