import Mathlib.Computability.TuringMachine.Computable
import Mathlib.GroupTheory.SpecificGroups.KleinFour
import Mathlib.LinearAlgebra.TensorProduct.Graded.External
import Mathlib
import Definitions.Def_Deformations_LiftFunctor
import Definitions.Def_GaloisRep_Adic
import Definitions.Def_CategoryTheory_Subfunctor_OfIsTerminal
import Definitions.Def_Deformations_ProartinianCat
import Definitions.Def_GaloisRep_ResidualEquiv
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
namespace P2MW.S_GaloisRep_residual_framed_isEquiv_baseChangeAlong

set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits IsLocalRing Deformation Deformation.ProartinianCat

private lemma equiv_toLin_comm {S : Type} [CommRing S] {V₁ V₂ : Type}
    [AddCommGroup V₁] [Module S V₁] [AddCommGroup V₂] [Module S V₂]
    {ι : Type} [Fintype ι] [DecidableEq ι]
    (c₁ : Module.Basis ι S V₁) (c₂ : Module.Basis ι S V₂) (N : Matrix ι ι S) (x : V₁) :
    (c₁.equiv c₂ (Equiv.refl ι)) (Matrix.toLin c₁ c₁ N x)
      = Matrix.toLin c₂ c₂ N ((c₁.equiv c₂ (Equiv.refl ι)) x) := by
  have h : ((c₁.equiv c₂ (Equiv.refl ι)).toLinearMap.comp (Matrix.toLin c₁ c₁ N))
      = (Matrix.toLin c₂ c₂ N).comp (c₁.equiv c₂ (Equiv.refl ι)).toLinearMap := by
    apply c₁.ext
    intro j
    simp [LinearMap.coe_comp, Function.comp_apply, LinearEquiv.coe_coe, Matrix.toLin_self,
      map_sum, map_smul, Module.Basis.equiv_apply, Equiv.refl_apply]
  exact LinearMap.congr_fun h x

set_option maxHeartbeats 4000000 in
theorem solution
    (𝒪 : Type) [CommRing 𝒪] [IsLocalRing 𝒪]
    (ρbar : ResidualGaloisRep (IsLocalRing.ResidueField 𝒪))
    (ρ₀ : (AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ) →ₜ* GL (Fin 2) (Deformation.ProartinianCat.residueField (𝓞 := 𝒪)))
    (b : Module.Basis (Fin 2) (IsLocalRing.ResidueField 𝒪) ρbar.V)
    (hρ₀ : ∀ σ, (ρ₀ σ).val = LinearMap.toMatrix b b (ρbar.ρ σ))
    {R : Deformation.ProartinianCat 𝒪}
    (ρu : (AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ) →ₜ* GL (Fin 2) R)
    (hρu : ρu ∈ (Deformation.liftFunctor (Fin 2) (AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ) 𝒪 ρ₀).obj R)
    (hcont : GaloisActionIsAdicContinuous R
      ((Units.coeHom _).comp (Matrix.GeneralLinearGroup.toLin.toMonoidHom.comp ρu.toMonoidHom))) :
    ({ V := Fin 2 → R, finrank_eq := by simp,
       ρ := (Units.coeHom _).comp (Matrix.GeneralLinearGroup.toLin.toMonoidHom.comp ρu.toMonoidHom),
       isAdicContinuous := hcont } : GaloisRepAdic R).residual.IsEquiv
      (ρbar.baseChangeAlong (IsLocalRing.ResidueField.map (algebraMap 𝒪 R))) := by
  classical

  letI : Algebra (IsLocalRing.ResidueField 𝒪) (IsLocalRing.ResidueField R) :=
    (IsLocalRing.ResidueField.map (algebraMap 𝒪 R)).toAlgebra

  have hρu' : @Eq ((AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ) →ₜ*
        GL (Fin 2) (Deformation.ProartinianCat.residueField (𝓞 := 𝒪)))
      ((Deformation.repnFunctor (Fin 2) (AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ) 𝒪).map
        (isTerminalResidueField.from R) ρu) ρ₀ := hρu

  have hkey : ∀ r : R, IsLocalRing.ResidueField.map (algebraMap 𝒪 R)
      ((isTerminalResidueField.from R).hom r) = IsLocalRing.residue R r := by
    intro r
    rw [ProartinianCat.to_residueField_apply (isTerminalResidueField.from R) r,
      IsLocalRing.ResidueField.map_residue, IsResidueAlgebra.residue_preimage]

  have hmat : ∀ σ, ((ρu σ).val).map (IsLocalRing.residue R)
      = (LinearMap.toMatrix b b (ρbar.ρ σ)).map
          (IsLocalRing.ResidueField.map (algebraMap 𝒪 R)) := by
    intro σ
    have h5 : ((ρu σ).val).map (isTerminalResidueField.from R).hom.toRingHom
        = LinearMap.toMatrix b b (ρbar.ρ σ) := by
      have h4 := congrArg Units.val (DFunLike.congr_fun hρu' σ)
      rw [hρ₀ σ] at h4
      exact h4
    ext i j
    simp only [Matrix.map_apply]
    rw [← h5]
    simp only [Matrix.map_apply]
    exact (hkey ((ρu σ).val i j)).symm

  have hA : ∀ σ, LinearMap.toMatrix
      (Algebra.TensorProduct.basis (IsLocalRing.ResidueField R) (Pi.basisFun R (Fin 2)))
      (Algebra.TensorProduct.basis (IsLocalRing.ResidueField R) (Pi.basisFun R (Fin 2)))
      (((((Units.coeHom _).comp
          (Matrix.GeneralLinearGroup.toLin.toMonoidHom.comp ρu.toMonoidHom)) σ)).baseChange
        (IsLocalRing.ResidueField R))
      = (LinearMap.toMatrix b b (ρbar.ρ σ)).map
          (IsLocalRing.ResidueField.map (algebraMap 𝒪 R)) := by
    intro σ
    rw [LinearMap.toMatrix_baseChange, ← hmat σ, IsLocalRing.ResidueField.algebraMap_eq]
    congr 1
    ext i j
    simp [Units.coeHom_apply]

  have hB : ∀ σ, LinearMap.toMatrix
      (Algebra.TensorProduct.basis (IsLocalRing.ResidueField R) b)
      (Algebra.TensorProduct.basis (IsLocalRing.ResidueField R) b)
      ((ρbar.ρ σ).baseChange (IsLocalRing.ResidueField R))
      = (LinearMap.toMatrix b b (ρbar.ρ σ)).map
          (IsLocalRing.ResidueField.map (algebraMap 𝒪 R)) := by
    intro σ
    rw [LinearMap.toMatrix_baseChange]
    rfl

  refine ⟨⟨(Algebra.TensorProduct.basis (IsLocalRing.ResidueField R) (Pi.basisFun R (Fin 2))).equiv
      (Algebra.TensorProduct.basis (IsLocalRing.ResidueField R) b) (Equiv.refl _), ?_⟩⟩
  intro σ x
  show (Algebra.TensorProduct.basis (IsLocalRing.ResidueField R) (Pi.basisFun R (Fin 2))).equiv
      (Algebra.TensorProduct.basis (IsLocalRing.ResidueField R) b) (Equiv.refl _)
      ((((((Units.coeHom _).comp
          (Matrix.GeneralLinearGroup.toLin.toMonoidHom.comp ρu.toMonoidHom)) σ)).baseChange
        (IsLocalRing.ResidueField R)) x)
    = ((ρbar.ρ σ).baseChange (IsLocalRing.ResidueField R))
      ((Algebra.TensorProduct.basis (IsLocalRing.ResidueField R) (Pi.basisFun R (Fin 2))).equiv
        (Algebra.TensorProduct.basis (IsLocalRing.ResidueField R) b) (Equiv.refl _) x)
  have e1 : (((((Units.coeHom _).comp
      (Matrix.GeneralLinearGroup.toLin.toMonoidHom.comp ρu.toMonoidHom)) σ)).baseChange
        (IsLocalRing.ResidueField R))
      = Matrix.toLin
          (Algebra.TensorProduct.basis (IsLocalRing.ResidueField R) (Pi.basisFun R (Fin 2)))
          (Algebra.TensorProduct.basis (IsLocalRing.ResidueField R) (Pi.basisFun R (Fin 2)))
          ((LinearMap.toMatrix b b (ρbar.ρ σ)).map
            (IsLocalRing.ResidueField.map (algebraMap 𝒪 R))) := by
    rw [← hA σ, Matrix.toLin_toMatrix]
  have e2 : ((ρbar.ρ σ).baseChange (IsLocalRing.ResidueField R))
      = Matrix.toLin
          (Algebra.TensorProduct.basis (IsLocalRing.ResidueField R) b)
          (Algebra.TensorProduct.basis (IsLocalRing.ResidueField R) b)
          ((LinearMap.toMatrix b b (ρbar.ρ σ)).map
            (IsLocalRing.ResidueField.map (algebraMap 𝒪 R))) := by
    rw [← hB σ, Matrix.toLin_toMatrix]
  rw [e1, e2]
  exact equiv_toLin_comm _ _ _ x

