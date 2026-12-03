import Definitions.Def_AutomorphicForm_FactorizableTestFn
import Definitions.Def_AutomorphicForm_ConstantTerm
import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.CategoryTheory.Countable
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Computability.Primrec.Basic
import Mathlib.Data.FinEnum
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.GroupTheory.IsPerfect
import Mathlib.NumberTheory.LocalField.Basic
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.Grade
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Nonarchimedean.TotallyDisconnected
import Mathlib.Topology.Category.Compactum
import Mathlib.Topology.Compactness.Paracompact
import Mathlib.Topology.ExtremallyDisconnected
import Mathlib.Topology.MetricSpace.Ultra.TotallySeparated
import Mathlib.Topology.Order.Priestley
import Mathlib.Topology.Separation.AlexandrovDiscrete
import Mathlib.Topology.Separation.Lemmas
import Mathlib.Topology.Separation.LinearUpperLowerSetTopology
import Mathlib.Topology.UniformSpace.Uniformizable
import Definitions.Def_NumberField_AdelicFourier
import Definitions.Def_NumberField_AdelicBox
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
namespace P2MW.S_AutomorphicForm_IsFactorizableTestFn_comp_mul_unipotentGL2_mul_mem_pureTensorSet

set_option autoImplicit false
set_option maxSynthPendingDepth 3

open NumberField IsDedekindDomain AutomorphicForm NumberField.AdelicBox NumberField.AdelicFourier
open scoped SchwartzMap Classical

noncomputable section

namespace M4aP3B
namespace Rows
namespace SliceTensor

section Generic

variable {A : Type*} [CommRing A]

theorem mul_unipotent_mul_apply (M₁ M₂ : Matrix (Fin 2) (Fin 2) A) (τ : A) (i j : Fin 2) :
    (M₁ * !![1, τ; 0, 1] * M₂) i j = (M₁ * M₂) i j + M₁ i 0 * τ * M₂ 1 j := by
  fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_two] <;> ring

theorem coe_mul_unipotentGL2_mul (G₁ G₂ : GL (Fin 2) A) (τ : A) :
    ((G₁ * unipotentGL2 τ * G₂ : GL (Fin 2) A) : Matrix (Fin 2) (Fin 2) A)
      = (G₁ : Matrix (Fin 2) (Fin 2) A) * !![1, τ; 0, 1] * (G₂ : Matrix (Fin 2) (Fin 2) A) := by
  rw [Units.val_mul, Units.val_mul, unipotentGL2_coe]

theorem retract_apply (G₁ G₂ : GL (Fin 2) A) (τ : A) :
    ((G₁⁻¹ * (G₁ * unipotentGL2 τ * G₂) * G₂⁻¹ : GL (Fin 2) A) : Matrix (Fin 2) (Fin 2) A) 0 1 = τ := by
  have h : G₁⁻¹ * (G₁ * unipotentGL2 τ * G₂) * G₂⁻¹ = unipotentGL2 τ := by group
  rw [h, unipotentGL2_coe]
  rfl

variable [TopologicalSpace A] [IsTopologicalRing A]

theorem continuous_unipotentGL2 : Continuous (unipotentGL2 : A → GL (Fin 2) A) := by
  refine Units.continuous_iff.2 ⟨?_, ?_⟩
  · show Continuous fun τ : A => ((unipotentGL2 τ : GL (Fin 2) A) : Matrix (Fin 2) (Fin 2) A)
    simp only [unipotentGL2_coe]
    refine continuous_matrix fun i j => ?_
    fin_cases i <;> fin_cases j <;> simp <;> fun_prop
  · show Continuous fun τ : A => (((unipotentGL2 τ)⁻¹ : GL (Fin 2) A) : Matrix (Fin 2) (Fin 2) A)
    have h : (fun τ : A => (((unipotentGL2 τ)⁻¹ : GL (Fin 2) A) : Matrix (Fin 2) (Fin 2) A))
        = fun τ => !![1, -τ; 0, 1] := rfl
    rw [h]
    refine continuous_matrix fun i j => ?_
    fin_cases i <;> fin_cases j <;> simp <;> fun_prop

theorem continuous_mul_unipotentGL2_mul (G₁ G₂ : GL (Fin 2) A) :
    Continuous fun τ : A => G₁ * unipotentGL2 τ * G₂ :=
  (continuous_const.mul continuous_unipotentGL2).mul continuous_const

theorem continuous_retract (G₁ G₂ : GL (Fin 2) A) :
    Continuous fun M : GL (Fin 2) A => ((G₁⁻¹ * M * G₂⁻¹ : GL (Fin 2) A) : Matrix (Fin 2) (Fin 2) A) 0 1 :=
  (Units.continuous_val.comp ((continuous_const.mul continuous_id).mul continuous_const)).matrix_elem 0 1

theorem hasCompactSupport_comp_mul_unipotentGL2_mul [T2Space A] {φ : GL (Fin 2) A → ℂ}
    (hφ : HasCompactSupport φ) (G₁ G₂ : GL (Fin 2) A) :
    HasCompactSupport fun τ : A => φ (G₁ * unipotentGL2 τ * G₂) := by
  refine HasCompactSupport.intro
    ((hφ.isCompact).image (continuous_retract G₁ G₂)) fun τ hτ => ?_
  by_contra hne
  refine hτ ⟨G₁ * unipotentGL2 τ * G₂, subset_tsupport _ (Function.mem_support.2 hne), ?_⟩
  exact retract_apply G₁ G₂ τ

end Generic

variable (F : Type) [Field F] [NumberField F]

local notation "𝔸" => AdeleRing (𝓞 F) F
local notation "e" => InfiniteAdeleRing.ringEquiv_mixedSpace F

theorem glArch_unipotentGL2 (s : 𝔸) :
    AdelicLevel.glArch (𝓞 F) F (unipotentGL2 s) = unipotentGL2 s.1 := by
  apply Units.ext
  ext i j
  rw [AdelicLevel.glArch_apply, unipotentGL2_coe, unipotentGL2_coe]
  fin_cases i <;> fin_cases j <;> rfl

theorem glFin_unipotentGL2 (s : 𝔸) :
    AdelicLevel.glFin (𝓞 F) F (unipotentGL2 s) = unipotentGL2 s.2 := by
  apply Units.ext
  ext i j
  rw [AdelicLevel.glFin_apply, unipotentGL2_coe, unipotentGL2_coe]
  fin_cases i <;> fin_cases j <;> rfl

omit [NumberField F] in

theorem archEntries_mul_unipotentGL2_mul (G₁ G₂ : GL (Fin 2) (InfiniteAdeleRing F))
    (σ : mixedEmbedding.mixedSpace F) :
    archEntries F (G₁ * unipotentGL2 ((e).symm σ) * G₂)
      = fun i j => e (((G₁ : Matrix (Fin 2) (Fin 2) (InfiniteAdeleRing F))
            * (G₂ : Matrix (Fin 2) (Fin 2) (InfiniteAdeleRing F))) i j)
          + e ((G₁ : Matrix (Fin 2) (Fin 2) (InfiniteAdeleRing F)) i 0) * σ
            * e ((G₂ : Matrix (Fin 2) (Fin 2) (InfiniteAdeleRing F)) 1 j) := by
  funext i j
  rw [archEntries_apply, coe_mul_unipotentGL2_mul, mul_unipotent_mul_apply, map_add, map_mul, map_mul,
    RingEquiv.apply_symm_apply]

theorem contDiff_archFactor {fa : GL (Fin 2) (InfiniteAdeleRing F) → ℂ} (hfa : IsArchTestFactor F fa)
    (G₁ G₂ : GL (Fin 2) (InfiniteAdeleRing F)) :
    ContDiff ℝ (⊤ : ℕ∞) fun σ : mixedEmbedding.mixedSpace F => fa (G₁ * unipotentGL2 ((e).symm σ) * G₂) := by
  obtain ⟨⟨Φ, hΦ, hfaΦ⟩, -⟩ := hfa
  have h : (fun σ : mixedEmbedding.mixedSpace F => fa (G₁ * unipotentGL2 ((e).symm σ) * G₂))
      = Φ ∘ fun σ => fun i j => e (((G₁ : Matrix (Fin 2) (Fin 2) (InfiniteAdeleRing F))
            * (G₂ : Matrix (Fin 2) (Fin 2) (InfiniteAdeleRing F))) i j)
          + e ((G₁ : Matrix (Fin 2) (Fin 2) (InfiniteAdeleRing F)) i 0) * σ
            * e ((G₂ : Matrix (Fin 2) (Fin 2) (InfiniteAdeleRing F)) 1 j) := by
    funext σ
    rw [hfaΦ, archEntries_mul_unipotentGL2_mul]
    rfl
  rw [h]
  refine hΦ.comp ?_
  refine contDiff_pi.2 fun i => contDiff_pi.2 fun j => ?_
  exact contDiff_const.add ((contDiff_const.mul contDiff_id).mul contDiff_const)

theorem hasCompactSupport_archFactor {fa : GL (Fin 2) (InfiniteAdeleRing F) → ℂ}
    (hfa : IsArchTestFactor F fa) (G₁ G₂ : GL (Fin 2) (InfiniteAdeleRing F)) :
    HasCompactSupport fun σ : mixedEmbedding.mixedSpace F => fa (G₁ * unipotentGL2 ((e).symm σ) * G₂) := by

  have h1 : HasCompactSupport fun τ : InfiniteAdeleRing F => fa (G₁ * unipotentGL2 τ * G₂) :=
    hasCompactSupport_comp_mul_unipotentGL2_mul hfa.2 G₁ G₂
  refine HasCompactSupport.intro ((h1.isCompact).image (continuous_ringEquiv_mixedSpace F)) fun σ hσ => ?_
  by_contra hne
  refine hσ ⟨(e).symm σ, subset_tsupport _ (Function.mem_support.2 hne), ?_⟩
  exact RingEquiv.apply_symm_apply _ _

def archFactorSchwartz {fa : GL (Fin 2) (InfiniteAdeleRing F) → ℂ} (hfa : IsArchTestFactor F fa)
    (G₁ G₂ : GL (Fin 2) (InfiniteAdeleRing F)) : 𝓢(mixedEmbedding.mixedSpace F, ℂ) :=
  (hasCompactSupport_archFactor F hfa G₁ G₂).toSchwartzMap (contDiff_archFactor F hfa G₁ G₂)

theorem archFactorSchwartz_apply {fa : GL (Fin 2) (InfiniteAdeleRing F) → ℂ} (hfa : IsArchTestFactor F fa)
    (G₁ G₂ : GL (Fin 2) (InfiniteAdeleRing F)) (σ : mixedEmbedding.mixedSpace F) :
    archFactorSchwartz F hfa G₁ G₂ σ = fa (G₁ * unipotentGL2 ((e).symm σ) * G₂) := rfl

theorem isLocallyConstant_finFactor {ff : GL (Fin 2) (FiniteAdeleRing (𝓞 F) F) → ℂ}
    (hff : IsFinTestFactor F ff) (G₁ G₂ : GL (Fin 2) (FiniteAdeleRing (𝓞 F) F)) :
    IsLocallyConstant fun τ : FiniteAdeleRing (𝓞 F) F => ff (G₁ * unipotentGL2 τ * G₂) :=
  hff.1.comp_continuous (continuous_mul_unipotentGL2_mul G₁ G₂)

theorem hasCompactSupport_finFactor {ff : GL (Fin 2) (FiniteAdeleRing (𝓞 F) F) → ℂ}
    (hff : IsFinTestFactor F ff) (G₁ G₂ : GL (Fin 2) (FiniteAdeleRing (𝓞 F) F)) :
    HasCompactSupport fun τ : FiniteAdeleRing (𝓞 F) F => ff (G₁ * unipotentGL2 τ * G₂) :=
  hasCompactSupport_comp_mul_unipotentGL2_mul hff.2 G₁ G₂

theorem comp_mul_unipotentGL2_mul_mem_pureTensorSet_impl (F : Type) [Field F] [NumberField F]
    {f : Matrix.GeneralLinearGroup (Fin 2) (NumberField.AdeleRing (NumberField.RingOfIntegers F) F) → ℂ}
    (hf : AutomorphicForm.IsFactorizableTestFn F f)
    (g₁ g₂ : Matrix.GeneralLinearGroup (Fin 2) (NumberField.AdeleRing (NumberField.RingOfIntegers F) F)) :
    (fun s => f (g₁ * AutomorphicForm.unipotentGL2 s * g₂)) ∈ NumberField.AdelicFourier.pureTensorSet F := by
  classical
  obtain ⟨fa, ff, hfa, hff, hprod⟩ := hf
  refine ⟨archFactorSchwartz F hfa (AdelicLevel.glArch (𝓞 F) F g₁) (AdelicLevel.glArch (𝓞 F) F g₂),
    fun τ => ff (AdelicLevel.glFin (𝓞 F) F g₁ * unipotentGL2 τ * AdelicLevel.glFin (𝓞 F) F g₂),
    isLocallyConstant_finFactor F hff _ _, hasCompactSupport_finFactor F hff _ _, ?_⟩
  funext s
  rw [hprod, map_mul, map_mul, map_mul, map_mul, glArch_unipotentGL2, glFin_unipotentGL2,
    archFactorSchwartz_apply, RingEquiv.symm_apply_apply]

end M4aP3B.Rows.SliceTensor

end

theorem solution
    (F : Type) [Field F] [NumberField F]
    {f : Matrix.GeneralLinearGroup (Fin 2) (NumberField.AdeleRing (NumberField.RingOfIntegers F) F) → ℂ}
    (hf : AutomorphicForm.IsFactorizableTestFn F f)
    (g₁ g₂ : Matrix.GeneralLinearGroup (Fin 2) (NumberField.AdeleRing (NumberField.RingOfIntegers F) F)) :
    (fun s => f (g₁ * AutomorphicForm.unipotentGL2 s * g₂)) ∈ NumberField.AdelicFourier.pureTensorSet F := by
  first
    | exact M4aP3B.Rows.SliceTensor.comp_mul_unipotentGL2_mul_mem_pureTensorSet_impl F hf g₁ g₂
    | (apply M4aP3B.Rows.SliceTensor.comp_mul_unipotentGL2_mul_mem_pureTensorSet_impl <;> assumption)
