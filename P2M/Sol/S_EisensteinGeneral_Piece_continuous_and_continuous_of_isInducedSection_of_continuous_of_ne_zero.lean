import Definitions.Def_AutomorphicForm_InducedSection
import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.AlgebraicGeometry.FunctionField
import Mathlib.NumberTheory.LocalField.Basic
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Definitions.Def_AutomorphicForm_EtaFamily
import Definitions.Def_NumberField_AdelicHaar
import Definitions.Def_NumberField_AdelicBox
import Definitions.Def_NumberField_AdelicFourier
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
namespace P2MW.S_EisensteinGeneral_Piece_continuous_and_continuous_of_isInducedSection_of_continuous_of_ne_zero

set_option autoImplicit false

section Part1

open MeasureTheory NumberField NumberField.InfinitePlace NumberField.AdelicBox NumberField.AdelicFourier NumberField.AdelicHaar IsDedekindDomain AutomorphicForm

open scoped NNReal
attribute [local instance] NumberField.AdelicHaar.adeleBorel NumberField.AdelicHaar.borelSpace_adeleBorel

namespace EgenPiece

section Helpers4

variable {F : Type} [Field F] [NumberField F]

private noncomputable def pc_diag (t₁ t₂ : (AdeleRing (𝓞 F) F)ˣ) : AdelicGL2 (𝓞 F) F :=
  ⟨Matrix.diagonal (fun i : Fin 2 => if i = 0 then (t₁ : AdeleRing (𝓞 F) F) else (t₂ : AdeleRing (𝓞 F) F)),
    Matrix.diagonal (fun i : Fin 2 =>
      if i = 0 then ((t₁⁻¹ : (AdeleRing (𝓞 F) F)ˣ) : AdeleRing (𝓞 F) F)
      else ((t₂⁻¹ : (AdeleRing (𝓞 F) F)ˣ) : AdeleRing (𝓞 F) F)),
    by
      rw [Matrix.diagonal_mul_diagonal, ← Matrix.diagonal_one]
      congr 1
      funext i
      by_cases hi : i = 0 <;> simp [hi],
    by
      rw [Matrix.diagonal_mul_diagonal, ← Matrix.diagonal_one]
      congr 1
      funext i
      by_cases hi : i = 0 <;> simp [hi]⟩

private theorem pc_diag_mem (t₁ t₂ : (AdeleRing (𝓞 F) F)ˣ) : pc_diag t₁ t₂ ∈ adelicBorel (𝓞 F) F := by
  show (Matrix.diagonal (fun i : Fin 2 =>
      if i = 0 then (t₁ : AdeleRing (𝓞 F) F) else (t₂ : AdeleRing (𝓞 F) F)) :
        Matrix (Fin 2) (Fin 2) (AdeleRing (𝓞 F) F)) 1 0 = 0
  exact Matrix.diagonal_apply_ne _ (by decide)

private theorem pc_borelDiagFst_diag (t₁ t₂ : (AdeleRing (𝓞 F) F)ˣ) :
    borelDiagFst (⟨pc_diag t₁ t₂, pc_diag_mem t₁ t₂⟩ : ↥(adelicBorel (𝓞 F) F)) = t₁ := by
  apply Units.ext
  show (Matrix.diagonal (fun i : Fin 2 =>
      if i = 0 then (t₁ : AdeleRing (𝓞 F) F) else (t₂ : AdeleRing (𝓞 F) F)) :
        Matrix (Fin 2) (Fin 2) (AdeleRing (𝓞 F) F)) 0 0 = (t₁ : AdeleRing (𝓞 F) F)
  rw [Matrix.diagonal_apply_eq]
  simp

private theorem pc_borelDiagSnd_diag (t₁ t₂ : (AdeleRing (𝓞 F) F)ˣ) :
    borelDiagSnd (⟨pc_diag t₁ t₂, pc_diag_mem t₁ t₂⟩ : ↥(adelicBorel (𝓞 F) F)) = t₂ := by
  apply Units.ext
  show (Matrix.diagonal (fun i : Fin 2 =>
      if i = 0 then (t₁ : AdeleRing (𝓞 F) F) else (t₂ : AdeleRing (𝓞 F) F)) :
        Matrix (Fin 2) (Fin 2) (AdeleRing (𝓞 F) F)) 1 1 = (t₂ : AdeleRing (𝓞 F) F)
  rw [Matrix.diagonal_apply_eq]
  simp

private theorem pc_continuous_diagonal {X : Type} [TopologicalSpace X] (u₁ u₂ : X → AdeleRing (𝓞 F) F)
    (h₁ : Continuous u₁) (h₂ : Continuous u₂) :
    Continuous fun x => (Matrix.diagonal (fun i : Fin 2 => if i = 0 then u₁ x else u₂ x) :
      Matrix (Fin 2) (Fin 2) (AdeleRing (𝓞 F) F)) := by
  refine Continuous.matrix_diagonal (continuous_pi fun i => ?_)
  by_cases hi : i = 0
  · simp only [if_pos hi]
    exact h₁
  · simp only [if_neg hi]
    exact h₂

private theorem pc_continuous_diag_mul (f₁ f₂ : (AdeleRing (𝓞 F) F)ˣ → (AdeleRing (𝓞 F) F)ˣ)
    (hf₁ : Continuous f₁) (hf₂ : Continuous f₂) (g₀ : AdelicGL2 (𝓞 F) F) :
    Continuous fun t => pc_diag (f₁ t) (f₂ t) * g₀ := by
  refine Units.continuous_iff.2 ⟨?_, ?_⟩
  · show Continuous fun t => (Matrix.diagonal (fun i : Fin 2 =>
        if i = 0 then ((f₁ t : (AdeleRing (𝓞 F) F)ˣ) : AdeleRing (𝓞 F) F)
        else ((f₂ t : (AdeleRing (𝓞 F) F)ˣ) : AdeleRing (𝓞 F) F)) : Matrix (Fin 2) (Fin 2) (AdeleRing (𝓞 F) F))
      * ((g₀ : AdelicGL2 (𝓞 F) F) : Matrix (Fin 2) (Fin 2) (AdeleRing (𝓞 F) F))
    exact (pc_continuous_diagonal _ _ (Units.continuous_val.comp hf₁) (Units.continuous_val.comp hf₂)).mul
      continuous_const
  · show Continuous fun t => ((g₀⁻¹ : AdelicGL2 (𝓞 F) F) : Matrix (Fin 2) (Fin 2) (AdeleRing (𝓞 F) F))
      * (Matrix.diagonal (fun i : Fin 2 =>
        if i = 0 then (((f₁ t)⁻¹ : (AdeleRing (𝓞 F) F)ˣ) : AdeleRing (𝓞 F) F)
        else (((f₂ t)⁻¹ : (AdeleRing (𝓞 F) F)ˣ) : AdeleRing (𝓞 F) F)) : Matrix (Fin 2) (Fin 2) (AdeleRing (𝓞 F) F))
    exact continuous_const.mul
      (pc_continuous_diagonal _ _ (Units.continuous_coe_inv.comp hf₁) (Units.continuous_coe_inv.comp hf₂))

end Helpers4

end EgenPiece

end Part1

section Solution

open NumberField AutomorphicForm
open MeasureTheory NumberField NumberField.InfinitePlace NumberField.AdelicBox NumberField.AdelicFourier NumberField.AdelicHaar IsDedekindDomain AutomorphicForm

open scoped NNReal
attribute [local instance] NumberField.AdelicHaar.adeleBorel NumberField.AdelicHaar.borelSpace_adeleBorel

open EgenPiece in

theorem solution
    (F : Type) [Field F]
    [NumberField F] (α : (AdeleRing (𝓞 F) F)ˣ →* ℝˣ) (hα : ∀ x, 0 < ((α x : ℝˣ) : ℝ))
    (hαc : Continuous fun x : (AdeleRing (𝓞 F) F)ˣ => ((α x : ℝˣ) : ℝ))
    (μ ν : (AdeleRing (𝓞 F) F)ˣ →* ℂˣ) (s₀ : ℂ) (φ₀ : AdelicGL2 (𝓞 F) F → ℂ)
    (hφ₀ : IsInducedSection (𝓞 F) F (etaFst μ α hα s₀) (etaSnd ν α hα s₀) φ₀) (hφ₀c : Continuous φ₀)
    (g₀ : AdelicGL2 (𝓞 F) F) (hne : φ₀ g₀ ≠ 0) :
    Continuous μ ∧ Continuous ν := by

  have hlaw : ∀ t₁ t₂ : (AdeleRing (𝓞 F) F)ˣ, φ₀ (pc_diag t₁ t₂ * g₀)
      = ((etaFst μ α hα s₀ t₁ : ℂˣ) : ℂ) * ((etaSnd ν α hα s₀ t₂ : ℂˣ) : ℂ) * φ₀ g₀ := by
    intro t₁ t₂
    have h := hφ₀ (pc_diag t₁ t₂) (pc_diag_mem t₁ t₂) g₀
    rw [pc_borelDiagFst_diag, pc_borelDiagSnd_diag] at h
    exact h
  have hαpow : ∀ w : ℂ, Continuous fun t : (AdeleRing (𝓞 F) F)ˣ => ((((α t : ℝˣ) : ℝ) : ℂ)) ^ w :=
    fun w => (Complex.continuous_ofReal.comp hαc).cpow continuous_const
      fun t => Complex.ofReal_mem_slitPlane.2 (hα t)
  have hαne : ∀ (w : ℂ) (t : (AdeleRing (𝓞 F) F)ˣ), ((((α t : ℝˣ) : ℝ) : ℂ)) ^ w ≠ 0 :=
    fun w t => Complex.cpow_ne_zero_iff.mpr (Or.inl (Complex.ofReal_ne_zero.mpr (hα t).ne'))

  have hμval : ∀ t : (AdeleRing (𝓞 F) F)ˣ, ((μ t : ℂˣ) : ℂ)
      = φ₀ (pc_diag t 1 * g₀) * ((φ₀ g₀)⁻¹ * (((((α t : ℝˣ) : ℝ) : ℂ)) ^ (s₀ + 1 / 2))⁻¹) := by
    intro t
    have h := hlaw t 1
    rw [map_one, Units.val_one, mul_one, etaFst_apply, Units.val_mul, cpowChar_apply_val] at h
    calc ((μ t : ℂˣ) : ℂ)
        = ((μ t : ℂˣ) : ℂ) * (φ₀ g₀ * ((((α t : ℝˣ) : ℝ) : ℂ)) ^ (s₀ + 1 / 2))
            * (φ₀ g₀ * ((((α t : ℝˣ) : ℝ) : ℂ)) ^ (s₀ + 1 / 2))⁻¹ :=
          (mul_inv_cancel_right₀ (mul_ne_zero hne (hαne _ t)) _).symm
      _ = φ₀ (pc_diag t 1 * g₀) * ((φ₀ g₀)⁻¹ * (((((α t : ℝˣ) : ℝ) : ℂ)) ^ (s₀ + 1 / 2))⁻¹) := by
          rw [h, mul_inv]
          ring
  have hμc : Continuous fun t : (AdeleRing (𝓞 F) F)ˣ => ((μ t : ℂˣ) : ℂ) := by
    rw [show (fun t : (AdeleRing (𝓞 F) F)ˣ => ((μ t : ℂˣ) : ℂ))
        = fun t => φ₀ (pc_diag t 1 * g₀) * ((φ₀ g₀)⁻¹ * (((((α t : ℝˣ) : ℝ) : ℂ)) ^ (s₀ + 1 / 2))⁻¹)
        from funext hμval]
    exact (hφ₀c.comp (pc_continuous_diag_mul (fun t => t) (fun _ => 1) continuous_id continuous_const g₀)).mul
      (continuous_const.mul ((hαpow _).inv₀ (hαne _)))

  have hνval : ∀ t : (AdeleRing (𝓞 F) F)ˣ, ((ν t : ℂˣ) : ℂ)
      = φ₀ (pc_diag 1 t * g₀) * ((φ₀ g₀)⁻¹ * (((((α t : ℝˣ) : ℝ) : ℂ)) ^ (-(s₀ + 1 / 2)))⁻¹) := by
    intro t
    have h := hlaw 1 t
    rw [map_one, Units.val_one, one_mul, etaSnd_apply, Units.val_mul, cpowChar_apply_val] at h
    calc ((ν t : ℂˣ) : ℂ)
        = ((ν t : ℂˣ) : ℂ) * (φ₀ g₀ * ((((α t : ℝˣ) : ℝ) : ℂ)) ^ (-(s₀ + 1 / 2)))
            * (φ₀ g₀ * ((((α t : ℝˣ) : ℝ) : ℂ)) ^ (-(s₀ + 1 / 2)))⁻¹ :=
          (mul_inv_cancel_right₀ (mul_ne_zero hne (hαne _ t)) _).symm
      _ = φ₀ (pc_diag 1 t * g₀) * ((φ₀ g₀)⁻¹ * (((((α t : ℝˣ) : ℝ) : ℂ)) ^ (-(s₀ + 1 / 2)))⁻¹) := by
          rw [h, mul_inv]
          ring
  have hνc : Continuous fun t : (AdeleRing (𝓞 F) F)ˣ => ((ν t : ℂˣ) : ℂ) := by
    rw [show (fun t : (AdeleRing (𝓞 F) F)ˣ => ((ν t : ℂˣ) : ℂ))
        = fun t => φ₀ (pc_diag 1 t * g₀) * ((φ₀ g₀)⁻¹ * (((((α t : ℝˣ) : ℝ) : ℂ)) ^ (-(s₀ + 1 / 2)))⁻¹)
        from funext hνval]
    exact (hφ₀c.comp (pc_continuous_diag_mul (fun _ => 1) (fun t => t) continuous_const continuous_id g₀)).mul
      (continuous_const.mul ((hαpow _).inv₀ (hαne _)))

  refine ⟨Units.continuous_iff.2 ⟨hμc, ?_⟩, Units.continuous_iff.2 ⟨hνc, ?_⟩⟩
  · simp only [Units.val_inv_eq_inv_val]
    exact hμc.inv₀ fun t => (μ t).ne_zero
  · simp only [Units.val_inv_eq_inv_val]
    exact hνc.inv₀ fun t => (ν t).ne_zero

end Solution

