import Definitions.Def_GaloisRep_Residual
import Definitions.Def_TaylorWiles_Primes
import Mathlib.RingTheory.Flat.FaithfullyFlat.Algebra
import Mathlib.RingTheory.Flat.TorsionFree
import Mathlib.RingTheory.HopkinsLevitzki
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
namespace P2MW.S_exists_residualRep_descent
set_option autoImplicit false

namespace T10DescSol

variable {k : Type} [Field k] (ρbar : ResidualGaloisRep k)

private noncomputable def matAux (b : Module.Basis (Fin 2) k ρbar.V) :
    (AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ) →* Matrix (Fin 2) (Fin 2) k where
  toFun σ := LinearMap.toMatrix b b (ρbar.ρ σ)
  map_one' := by
    show LinearMap.toMatrix b b (ρbar.ρ 1) = 1
    rw [map_one]
    exact LinearMap.toMatrix_id b
  map_mul' σ τ := by
    show LinearMap.toMatrix b b (ρbar.ρ (σ * τ))
        = LinearMap.toMatrix b b (ρbar.ρ σ) * LinearMap.toMatrix b b (ρbar.ρ τ)
    rw [map_mul]
    exact LinearMap.toMatrix_mul b _ _

set_option maxHeartbeats 3200000 in

private noncomputable def liftAuxU (L₀ : IntermediateField ℚ (AlgebraicClosure ℚ))
    [Normal ℚ (↥L₀)] (b : Module.Basis (Fin 2) k ρbar.V)
    (hsurj : Function.Surjective
      (AlgEquiv.restrictNormalHom (F := ℚ) (K₁ := AlgebraicClosure ℚ) (↥L₀)))
    (hker_le : (AlgEquiv.restrictNormalHom (F := ℚ) (K₁ := AlgebraicClosure ℚ) (↥L₀)).ker
      ≤ (matAux ρbar b).toHomUnits.ker) :
    ((↥L₀) ≃ₐ[ℚ] (↥L₀)) →* (Matrix (Fin 2) (Fin 2) k)ˣ :=
  (AlgEquiv.restrictNormalHom (F := ℚ) (K₁ := AlgebraicClosure ℚ)
    (↥L₀)).liftOfSurjective hsurj ⟨(matAux ρbar b).toHomUnits, hker_le⟩

set_option maxHeartbeats 3200000 in
private theorem liftAuxU_spec (L₀ : IntermediateField ℚ (AlgebraicClosure ℚ))
    [Normal ℚ (↥L₀)] (b : Module.Basis (Fin 2) k ρbar.V)
    (hsurj : Function.Surjective
      (AlgEquiv.restrictNormalHom (F := ℚ) (K₁ := AlgebraicClosure ℚ) (↥L₀)))
    (hker_le : (AlgEquiv.restrictNormalHom (F := ℚ) (K₁ := AlgebraicClosure ℚ) (↥L₀)).ker
      ≤ (matAux ρbar b).toHomUnits.ker) (σ : AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ) :
    liftAuxU ρbar L₀ b hsurj hker_le (AlgEquiv.restrictNormalHom (↥L₀) σ)
      = (matAux ρbar b).toHomUnits σ :=
  (AlgEquiv.restrictNormalHom (F := ℚ) (K₁ := AlgebraicClosure ℚ)
    (↥L₀)).liftOfRightInverse_comp_apply _ _ ⟨(matAux ρbar b).toHomUnits, hker_le⟩ σ

end T10DescSol

open T10DescSol in
set_option maxHeartbeats 3200000 in
theorem solution {k : Type} [Field k] (ρbar : ResidualGaloisRep k)
    (L₀ : IntermediateField ℚ (AlgebraicClosure ℚ)) [FiniteDimensional ℚ L₀]
    [NumberField L₀] [IsGalois ℚ L₀]
    (hker : ∀ σ : AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ,
      (∀ x ∈ L₀, σ x = x) → ρbar.ρ σ = 1)
    (b : Module.Basis (Fin 2) k ρbar.V) :
    ∃ ρmat : TaylorWiles.ResidualRep (↥L₀) k,
      ∀ σ : AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ,
        ρmat (AlgEquiv.restrictNormalHom (↥L₀) σ)
          = LinearMap.toMatrix b b (ρbar.ρ σ) := by
  classical
  haveI hnorm : Normal ℚ (↥L₀) := IsGalois.to_normal
  have hker_le : (AlgEquiv.restrictNormalHom (F := ℚ) (K₁ := AlgebraicClosure ℚ) (↥L₀)).ker
      ≤ (matAux ρbar b).toHomUnits.ker := by
    intro σ hσ
    rw [MonoidHom.mem_ker] at hσ ⊢
    have h1 : ∀ x ∈ L₀, σ x = x := by
      intro x hx
      have h2 := @AlgEquiv.restrictNormalHom_apply ℚ _ (AlgebraicClosure ℚ) _ _ L₀ hnorm σ ⟨x, hx⟩
      have h4 := congrArg Subtype.val (AlgEquiv.ext_iff.mp hσ ⟨x, hx⟩)
      exact h2.symm.trans h4
    refine Units.ext ?_
    show LinearMap.toMatrix b b (ρbar.ρ σ) = 1
    rw [hker σ h1]
    exact LinearMap.toMatrix_id b
  haveI : Algebra.IsAlgebraic ℚ (AlgebraicClosure ℚ) := AlgebraicClosure.isAlgebraic ℚ
  haveI : IsAlgClosure ℚ (AlgebraicClosure ℚ) := ⟨inferInstance, inferInstance⟩
  haveI hnormQbar : Normal ℚ (AlgebraicClosure ℚ) := IsAlgClosure.normal ℚ (AlgebraicClosure ℚ)
  have hsurj : Function.Surjective
      (AlgEquiv.restrictNormalHom (F := ℚ) (K₁ := AlgebraicClosure ℚ) (↥L₀)) :=
    AlgEquiv.restrictNormalHom_surjective (AlgebraicClosure ℚ)
  refine ⟨(Units.coeHom (Matrix (Fin 2) (Fin 2) k)).comp (liftAuxU ρbar L₀ b hsurj hker_le),
    fun σ => ?_⟩
  show (↑(liftAuxU ρbar L₀ b hsurj hker_le (AlgEquiv.restrictNormalHom (↥L₀) σ)) :
      Matrix (Fin 2) (Fin 2) k) = LinearMap.toMatrix b b (ρbar.ρ σ)
  exact congrArg Units.val (liftAuxU_spec ρbar L₀ b hsurj hker_le σ)

