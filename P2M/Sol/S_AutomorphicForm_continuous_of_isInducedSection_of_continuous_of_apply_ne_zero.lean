import Definitions.Def_AutomorphicForm_InducedSection
import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
import Mathlib.NumberTheory.LocalField.Basic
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
namespace P2MW.S_AutomorphicForm_continuous_of_isInducedSection_of_continuous_of_apply_ne_zero

set_option autoImplicit false

open NumberField NumberField.AdelicLevel AutomorphicForm

namespace T1Helpers

section B1

variable (R K : Type*) [CommRing R] [IsDedekindDomain R] [Field K] [Algebra R K] [IsFractionRing R K]

private theorem diagOne_val {A : Type*} [CommRing A] (a : Aˣ) :
    ((diagOne a : GL (Fin 2) A) : Matrix (Fin 2) (Fin 2) A) = !![(a : A), 0; 0, 1] := by
  ext i j
  rw [diagOne_coe_apply]
  fin_cases i <;> fin_cases j <;> simp

private theorem diagOne_inv_val {A : Type*} [CommRing A] (a : Aˣ) :
    (((diagOne a)⁻¹ : GL (Fin 2) A) : Matrix (Fin 2) (Fin 2) A) = !![((a⁻¹ : Aˣ) : A), 0; 0, 1] := by
  rw [← map_inv, diagOne_val]

private theorem centralScalar_val (z : (AdeleRing R K)ˣ) :
    ((centralScalar R K z : AdelicGL2 R K) : Matrix (Fin 2) (Fin 2) (AdeleRing R K))
      = !![(z : AdeleRing R K), 0; 0, (z : AdeleRing R K)] := by
  change Matrix.scalar (Fin 2) (z : AdeleRing R K) = _
  ext i j
  rw [Matrix.scalar_apply]
  fin_cases i <;> fin_cases j <;> simp

private theorem diagOne_mem_adelicBorel (y : (AdeleRing R K)ˣ) : (diagOne y : AdelicGL2 R K) ∈ adelicBorel R K := by
  show ((diagOne y : AdelicGL2 R K) : Matrix (Fin 2) (Fin 2) (AdeleRing R K)) 1 0 = 0
  rw [diagOne_val]
  simp

end B1

end T1Helpers

section TorusChi

open NumberField NumberField.AdelicLevel AutomorphicForm

variable (F : Type) [Field F] [NumberField F]

private theorem T1U_continuous_diagOne : Continuous fun y : (AdeleRing (𝓞 F) F)ˣ => (diagOne y : AdelicGL2 (𝓞 F) F) := by
  refine Units.continuous_iff.2 ⟨?_, ?_⟩
  · have h : ∀ y : (AdeleRing (𝓞 F) F)ˣ, ((diagOne y : AdelicGL2 (𝓞 F) F) : Matrix (Fin 2) (Fin 2) (AdeleRing (𝓞 F) F))
        = !![(y : AdeleRing (𝓞 F) F), 0; 0, 1] := fun y => T1Helpers.diagOne_val y
    show Continuous fun y : (AdeleRing (𝓞 F) F)ˣ => ((diagOne y : AdelicGL2 (𝓞 F) F) : Matrix (Fin 2) (Fin 2) (AdeleRing (𝓞 F) F))
    simp_rw [h]
    refine continuous_matrix fun i j => ?_
    fin_cases i <;> fin_cases j
    · exact Units.continuous_val
    · exact continuous_const
    · exact continuous_const
    · exact continuous_const
  · have h : ∀ y : (AdeleRing (𝓞 F) F)ˣ, (((diagOne y)⁻¹ : AdelicGL2 (𝓞 F) F) : Matrix (Fin 2) (Fin 2) (AdeleRing (𝓞 F) F))
        = !![((y⁻¹ : (AdeleRing (𝓞 F) F)ˣ) : AdeleRing (𝓞 F) F), 0; 0, 1] := fun y => T1Helpers.diagOne_inv_val y
    show Continuous fun y : (AdeleRing (𝓞 F) F)ˣ => (((diagOne y)⁻¹ : AdelicGL2 (𝓞 F) F) : Matrix (Fin 2) (Fin 2) (AdeleRing (𝓞 F) F))
    simp_rw [h]
    refine continuous_matrix fun i j => ?_
    fin_cases i <;> fin_cases j
    · exact Units.continuous_coe_inv
    · exact continuous_const
    · exact continuous_const
    · exact continuous_const

private theorem T1U_continuous_centralScalar :
    Continuous fun y : (AdeleRing (𝓞 F) F)ˣ => (centralScalar (𝓞 F) F y : AdelicGL2 (𝓞 F) F) := by
  refine Units.continuous_iff.2 ⟨?_, ?_⟩
  · have h : ∀ y : (AdeleRing (𝓞 F) F)ˣ, ((centralScalar (𝓞 F) F y : AdelicGL2 (𝓞 F) F) : Matrix (Fin 2) (Fin 2) (AdeleRing (𝓞 F) F))
        = !![(y : AdeleRing (𝓞 F) F), 0; 0, (y : AdeleRing (𝓞 F) F)] := fun y => T1Helpers.centralScalar_val (𝓞 F) F y
    show Continuous fun y : (AdeleRing (𝓞 F) F)ˣ => ((centralScalar (𝓞 F) F y : AdelicGL2 (𝓞 F) F) : Matrix (Fin 2) (Fin 2) (AdeleRing (𝓞 F) F))
    simp_rw [h]
    refine continuous_matrix fun i j => ?_
    fin_cases i <;> fin_cases j
    · exact Units.continuous_val
    · exact continuous_const
    · exact continuous_const
    · exact Units.continuous_val
  · have h : ∀ y : (AdeleRing (𝓞 F) F)ˣ, (((centralScalar (𝓞 F) F y)⁻¹ : AdelicGL2 (𝓞 F) F) : Matrix (Fin 2) (Fin 2) (AdeleRing (𝓞 F) F))
        = !![((y⁻¹ : (AdeleRing (𝓞 F) F)ˣ) : AdeleRing (𝓞 F) F), 0; 0, ((y⁻¹ : (AdeleRing (𝓞 F) F)ˣ) : AdeleRing (𝓞 F) F)] :=
      fun y => by rw [← map_inv]; exact T1Helpers.centralScalar_val (𝓞 F) F y⁻¹
    show Continuous fun y : (AdeleRing (𝓞 F) F)ˣ => (((centralScalar (𝓞 F) F y)⁻¹ : AdelicGL2 (𝓞 F) F) : Matrix (Fin 2) (Fin 2) (AdeleRing (𝓞 F) F))
    simp_rw [h]
    refine continuous_matrix fun i j => ?_
    fin_cases i <;> fin_cases j
    · exact Units.continuous_coe_inv
    · exact continuous_const
    · exact continuous_const
    · exact Units.continuous_coe_inv

private theorem T1U_borelDiagFst_diagOne (y : (AdeleRing (𝓞 F) F)ˣ) :
    borelDiagFst (⟨diagOne y, T1Helpers.diagOne_mem_adelicBorel (𝓞 F) F y⟩ : ↥(adelicBorel (𝓞 F) F)) = y := by
  apply Units.ext
  rw [borelDiagFst_apply_val]
  show ((diagOne y : AdelicGL2 (𝓞 F) F) : Matrix (Fin 2) (Fin 2) (AdeleRing (𝓞 F) F)) 0 0 = y
  rw [T1Helpers.diagOne_val]
  simp

private theorem T1U_borelDiagSnd_diagOne (y : (AdeleRing (𝓞 F) F)ˣ) :
    borelDiagSnd (⟨diagOne y, T1Helpers.diagOne_mem_adelicBorel (𝓞 F) F y⟩ : ↥(adelicBorel (𝓞 F) F)) = 1 := by
  apply Units.ext
  rw [borelDiagSnd_apply_val]
  show ((diagOne y : AdelicGL2 (𝓞 F) F) : Matrix (Fin 2) (Fin 2) (AdeleRing (𝓞 F) F)) 1 1 = 1
  rw [T1Helpers.diagOne_val]
  simp

private theorem T1U_borelDiagFst_centralScalar (y : (AdeleRing (𝓞 F) F)ˣ) :
    borelDiagFst (⟨centralScalar (𝓞 F) F y, centralScalar_mem_adelicBorel (𝓞 F) F y⟩ : ↥(adelicBorel (𝓞 F) F)) = y := by
  apply Units.ext
  rw [borelDiagFst_apply_val]
  show ((centralScalar (𝓞 F) F y : AdelicGL2 (𝓞 F) F) : Matrix (Fin 2) (Fin 2) (AdeleRing (𝓞 F) F)) 0 0 = y
  rw [T1Helpers.centralScalar_val]
  simp

private theorem T1U_borelDiagSnd_centralScalar (y : (AdeleRing (𝓞 F) F)ˣ) :
    borelDiagSnd (⟨centralScalar (𝓞 F) F y, centralScalar_mem_adelicBorel (𝓞 F) F y⟩ : ↥(adelicBorel (𝓞 F) F)) = y := by
  apply Units.ext
  rw [borelDiagSnd_apply_val]
  show ((centralScalar (𝓞 F) F y : AdelicGL2 (𝓞 F) F) : Matrix (Fin 2) (Fin 2) (AdeleRing (𝓞 F) F)) 1 1 = y
  rw [T1Helpers.centralScalar_val]
  simp

private theorem T1U_continuous_monoidHom_units_of_continuous_val (χ : (AdeleRing (𝓞 F) F)ˣ →* ℂˣ)
    (h : Continuous fun y => ((χ y : ℂˣ) : ℂ)) : Continuous χ := by
  refine Units.continuous_iff.2 ⟨h, ?_⟩
  show Continuous fun y : (AdeleRing (𝓞 F) F)ˣ => (((χ y)⁻¹ : ℂˣ) : ℂ)
  simp_rw [← map_inv]
  exact h.comp continuous_inv

end TorusChi

theorem solution
    (F : Type) [Field F] [NumberField F]
    (χ₁ χ₂ : (AdeleRing (𝓞 F) F)ˣ →* ℂˣ) (φ : AdelicGL2 (𝓞 F) F → ℂ)
    (_hφ : IsInducedSection (𝓞 F) F χ₁ χ₂ φ) (_hφc : Continuous φ)
    (_hne : ∃ g : AdelicGL2 (𝓞 F) F, φ g ≠ 0) :
    Continuous χ₁ ∧ Continuous χ₂ := by
  obtain ⟨g₀, h0⟩ := _hne

  have h1val : ∀ y : (AdeleRing (𝓞 F) F)ˣ, ((χ₁ y : ℂˣ) : ℂ) = φ (diagOne y * g₀) / φ g₀ := by
    intro y
    have h := _hφ _ (T1Helpers.diagOne_mem_adelicBorel (𝓞 F) F y) g₀
    rw [T1U_borelDiagFst_diagOne, T1U_borelDiagSnd_diagOne, map_one, Units.val_one, mul_one] at h
    rw [h, mul_div_cancel_right₀ _ h0]
  have h1c : Continuous fun y : (AdeleRing (𝓞 F) F)ˣ => ((χ₁ y : ℂˣ) : ℂ) := by
    simp_rw [h1val]
    exact (_hφc.comp ((T1U_continuous_diagOne F).mul continuous_const)).div_const _

  have h2val : ∀ y : (AdeleRing (𝓞 F) F)ˣ, ((χ₂ y : ℂˣ) : ℂ)
      = φ (centralScalar (𝓞 F) F y * g₀) / (((χ₁ y : ℂˣ) : ℂ) * φ g₀) := by
    intro y
    have h := _hφ _ (centralScalar_mem_adelicBorel (𝓞 F) F y) g₀
    rw [T1U_borelDiagFst_centralScalar, T1U_borelDiagSnd_centralScalar] at h
    rw [h, eq_div_iff (mul_ne_zero (χ₁ y).ne_zero h0)]
    ring
  have h2c : Continuous fun y : (AdeleRing (𝓞 F) F)ˣ => ((χ₂ y : ℂˣ) : ℂ) := by
    simp_rw [h2val]
    refine (_hφc.comp ((T1U_continuous_centralScalar F).mul continuous_const)).div
      (h1c.mul continuous_const) fun y => mul_ne_zero (χ₁ y).ne_zero h0
  exact ⟨T1U_continuous_monoidHom_units_of_continuous_val F χ₁ h1c,
    T1U_continuous_monoidHom_units_of_continuous_val F χ₂ h2c⟩
