import Definitions.Def_AutomorphicForm_BorelSubgroup
import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Quaternion
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
import Mathlib.Data.FinEnum
import Mathlib.ModelTheory.Basic
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.Tactic.ENatToNat
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Definitions.Def_NumberField_AdelicLevel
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
namespace P2MW.S_AutomorphicForm_existsUnique_diagOne_inv_mul_mem_scalar_sup_unipotent_of_mem_borelSubgroup

set_option autoImplicit false

open AutomorphicForm NumberField.AdelicLevel

namespace TorusC8

variable {K : Type*} [Field K]

def equalDiagBorel : Subgroup (GL (Fin 2) K) where
  carrier := {x | (x : Matrix (Fin 2) (Fin 2) K) 1 0 = 0 ∧
    (x : Matrix (Fin 2) (Fin 2) K) 0 0 = (x : Matrix (Fin 2) (Fin 2) K) 1 1}
  mul_mem' := by
    intro x y hx hy
    obtain ⟨hx1, hx2⟩ := hx
    obtain ⟨hy1, hy2⟩ := hy
    constructor
    · simp [Matrix.mul_apply, Fin.sum_univ_two, hx1, hy1]
    · simp [Matrix.mul_apply, Fin.sum_univ_two, hx1, hy1, hx2, hy2]
  one_mem' := by
    constructor <;> simp
  inv_mem' := by
    intro x hx
    obtain ⟨hx1, hx2⟩ := hx
    constructor
    · rw [Matrix.coe_units_inv, Matrix.inv_def]
      simp [Matrix.adjugate_fin_two, hx1]
    · rw [Matrix.coe_units_inv, Matrix.inv_def]
      simp [Matrix.adjugate_fin_two, hx2]

theorem scalar_le_equalDiagBorel :
    (Units.map (Matrix.scalar (Fin 2) : K →+* Matrix (Fin 2) (Fin 2) K).toMonoidHom).range ≤
      (equalDiagBorel : Subgroup (GL (Fin 2) K)) := by
  rintro _ ⟨a, rfl⟩
  constructor
  · show (Matrix.scalar (Fin 2) (a : K)) 1 0 = 0
    simp
  · show (Matrix.scalar (Fin 2) (a : K)) 0 0 = (Matrix.scalar (Fin 2) (a : K)) 1 1
    simp

theorem unipotentGL2Hom_apply (β : K) :
    unipotentGL2Hom (R := K) (Multiplicative.ofAdd β) = unipotentGL2 β := rfl

theorem unipotent_le_equalDiagBorel :
    (unipotentGL2Hom (R := K)).range ≤ (equalDiagBorel : Subgroup (GL (Fin 2) K)) := by
  rintro _ ⟨t, rfl⟩
  have ht : unipotentGL2Hom (R := K) t = unipotentGL2 t.toAdd := rfl
  rw [ht]
  constructor
  · show ((unipotentGL2 t.toAdd : GL (Fin 2) K) : Matrix (Fin 2) (Fin 2) K) 1 0 = 0
    simp [unipotentGL2_coe]
  · show ((unipotentGL2 t.toAdd : GL (Fin 2) K) : Matrix (Fin 2) (Fin 2) K) 0 0 =
      ((unipotentGL2 t.toAdd : GL (Fin 2) K) : Matrix (Fin 2) (Fin 2) K) 1 1
    simp [unipotentGL2_coe]

theorem diagOne_inv_mul_apply (a : Kˣ) (b : GL (Fin 2) K) (i j : Fin 2) :
    (((diagOne a)⁻¹ * b : GL (Fin 2) K) : Matrix (Fin 2) (Fin 2) K) i j =
      (Matrix.diagonal ![((a⁻¹ : Kˣ) : K), 1] i i) * (b : Matrix (Fin 2) (Fin 2) K) i j := by
  rw [← map_inv, Units.val_mul, Matrix.mul_apply, Fin.sum_univ_two, diagOne_coe_apply, diagOne_coe_apply]
  fin_cases i <;> simp

end TorusC8

open TorusC8 in
theorem solution
    (K : Type*) [Field K] (b : GL (Fin 2) K) (hb : b ∈ borelSubgroup K) :
    ∃! a : Kˣ, (diagOne a)⁻¹ * b ∈
      (Units.map (Matrix.scalar (Fin 2) : K →+* Matrix (Fin 2) (Fin 2) K).toMonoidHom).range ⊔
        (unipotentGL2Hom (R := K)).range := by
  have hb10 : (b : Matrix (Fin 2) (Fin 2) K) 1 0 = 0 := hb
  set d₁ : Kˣ := borelDiagFst (⟨b, hb⟩ : ↥(borelSubgroup K)) with hd₁
  set d₂ : Kˣ := borelDiagSnd (⟨b, hb⟩ : ↥(borelSubgroup K)) with hd₂
  have hd₁v : (d₁ : K) = (b : Matrix (Fin 2) (Fin 2) K) 0 0 := rfl
  have hd₂v : (d₂ : K) = (b : Matrix (Fin 2) (Fin 2) K) 1 1 := rfl
  have h00 : (b : Matrix (Fin 2) (Fin 2) K) 0 0 ≠ 0 := hd₁v ▸ d₁.ne_zero
  have h11 : (b : Matrix (Fin 2) (Fin 2) K) 1 1 ≠ 0 := hd₂v ▸ d₂.ne_zero
  refine ⟨d₁ * d₂⁻¹, ?_, ?_⟩
  ·
    have key : (diagOne (d₁ * d₂⁻¹))⁻¹ * b =
        Units.map (Matrix.scalar (Fin 2) : K →+* Matrix (Fin 2) (Fin 2) K).toMonoidHom d₂ *
          unipotentGL2Hom (R := K) (Multiplicative.ofAdd
            ((b : Matrix (Fin 2) (Fin 2) K) 0 1 / (b : Matrix (Fin 2) (Fin 2) K) 0 0)) := by
      apply Units.ext
      ext i j
      rw [diagOne_inv_mul_apply, unipotentGL2Hom_apply, Units.val_mul, Units.coe_map, unipotentGL2_coe]
      simp only [RingHom.toMonoidHom_eq_coe, MonoidHom.coe_coe, Matrix.scalar_apply]
      fin_cases i <;> fin_cases j <;>
        simp [Matrix.mul_apply, Matrix.diagonal_apply, hb10, hd₁v, hd₂v, h00]
      · field_simp
    show (diagOne (d₁ * d₂⁻¹))⁻¹ * b ∈ _
    rw [key]
    exact Subgroup.mul_mem_sup ⟨d₂, rfl⟩ ⟨_, rfl⟩
  · intro a' ha'
    have hE := (sup_le scalar_le_equalDiagBorel unipotent_le_equalDiagBorel) ha'
    obtain ⟨-, hdiag⟩ := hE
    rw [diagOne_inv_mul_apply, diagOne_inv_mul_apply] at hdiag
    simp at hdiag

    apply Units.ext
    rw [Units.val_mul, Units.val_inv_eq_inv_val, hd₁v, hd₂v]
    have ha0 : ((a' : Kˣ) : K) ≠ 0 := a'.ne_zero
    field_simp
    field_simp at hdiag
    linear_combination (-1 : K) * hdiag
