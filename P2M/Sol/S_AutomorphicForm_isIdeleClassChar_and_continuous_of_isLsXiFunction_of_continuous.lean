import Definitions.Def_AutomorphicForm_AdelicLsXi
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.NumberTheory.LocalField.Basic
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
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
namespace P2MW.S_AutomorphicForm_isIdeleClassChar_and_continuous_of_isLsXiFunction_of_continuous

open NumberField

namespace CentralCharFromInvariance

variable (K : Type) [Field K] [NumberField K]

private theorem globalPoints_scalar (u : Kˣ) :
    AutomorphicForm.globalPoints (𝓞 K) K (Matrix.GeneralLinearGroup.scalar (Fin 2) u)
      = AutomorphicForm.centralScalar (𝓞 K) K (Units.map (algebraMap K (AdeleRing (𝓞 K) K)) u) := by
  apply Units.ext
  change (algebraMap K (AdeleRing (𝓞 K) K)).mapMatrix (Matrix.scalar (Fin 2) (u : K))
      = Matrix.scalar (Fin 2) (algebraMap K (AdeleRing (𝓞 K) K) (u : K))
  rw [RingHom.mapMatrix_apply, Matrix.scalar_apply, Matrix.scalar_apply, Matrix.diagonal_map (map_zero _)]

private theorem continuous_centralScalar :
    Continuous (AutomorphicForm.centralScalar (𝓞 K) K : (AdeleRing (𝓞 K) K)ˣ → _) := by
  have hsc : Continuous fun r : AdeleRing (𝓞 K) K => Matrix.scalar (Fin 2) r := by
    refine continuous_matrix fun i j => ?_
    by_cases h : i = j
    · subst h
      simp only [Matrix.scalar_apply, Matrix.diagonal_apply_eq]
      exact continuous_id
    · simp only [Matrix.scalar_apply, Matrix.diagonal_apply_ne _ h]
      exact continuous_const
  exact Continuous.units_map (Matrix.scalar (Fin 2) : AdeleRing (𝓞 K) K →+* _).toMonoidHom hsc

end CentralCharFromInvariance

open CentralCharFromInvariance in
theorem solution
    (K : Type) [Field K] [NumberField K]
    (χ : (⊤ : Subgroup (AdeleRing (𝓞 K) K)ˣ) →* ℂˣ)
    (φ : AutomorphicForm.AdelicGL2 (𝓞 K) K → ℂ)
    (hφ : AutomorphicForm.IsLsXiFunction (𝓞 K) K ⊤ χ φ)
    (hcont : Continuous φ)
    (hne : ∃ g, φ g ≠ 0) :
    (∀ u : Kˣ, χ ⟨Units.map (algebraMap K (AdeleRing (𝓞 K) K)) u, Subgroup.mem_top _⟩ = 1) ∧
      Continuous fun z : (AdeleRing (𝓞 K) K)ˣ => χ ⟨z, Subgroup.mem_top z⟩ := by
  obtain ⟨g₀, hg₀⟩ := hne

  have hχ : ∀ z : (AdeleRing (𝓞 K) K)ˣ,
      ((χ ⟨z, Subgroup.mem_top z⟩ : ℂˣ) : ℂ)
        = φ (AutomorphicForm.centralScalar (𝓞 K) K z * g₀) * (φ g₀)⁻¹ := by
    intro z
    have h := hφ.central_transform ⟨z, Subgroup.mem_top z⟩ g₀
    change φ (AutomorphicForm.centralScalar (𝓞 K) K z * g₀)
        = ((χ ⟨z, Subgroup.mem_top z⟩ : ℂˣ) : ℂ) * φ g₀ at h
    rw [h, mul_inv_cancel_right₀ hg₀]
  refine ⟨fun u => ?_, ?_⟩
  ·
    have h1 := hφ.left_invariant (Matrix.GeneralLinearGroup.scalar (Fin 2) u) g₀
    rw [globalPoints_scalar] at h1
    have h2 := hχ (Units.map (algebraMap K (AdeleRing (𝓞 K) K)) u)
    rw [h1, mul_inv_cancel₀ hg₀] at h2
    exact Units.val_eq_one.mp h2
  ·
    have hF : Continuous fun z : (AdeleRing (𝓞 K) K)ˣ => ((χ ⟨z, Subgroup.mem_top z⟩ : ℂˣ) : ℂ) := by
      simp_rw [hχ]
      exact ((hcont.comp ((continuous_centralScalar K).mul continuous_const)).mul continuous_const)
    refine Units.continuous_iff.2 ⟨hF, ?_⟩
    have hinv : ∀ z : (AdeleRing (𝓞 K) K)ˣ,
        (((χ ⟨z, Subgroup.mem_top z⟩)⁻¹ : ℂˣ) : ℂ) = ((χ ⟨z⁻¹, Subgroup.mem_top z⁻¹⟩ : ℂˣ) : ℂ) := by
      intro z
      rw [← map_inv]
      rfl
    simp_rw [hinv]
    exact hF.comp continuous_inv
