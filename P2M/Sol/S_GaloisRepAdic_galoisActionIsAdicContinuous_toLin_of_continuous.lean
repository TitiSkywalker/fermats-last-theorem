import Mathlib.Algebra.Lie.Derivation.Basic
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.NumberTheory.NumberField.CMField
import Mathlib
import Definitions.Def_GaloisRep_Adic
import Definitions.Def_Deformations_LiftFunctor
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
namespace P2MW.S_GaloisRepAdic_galoisActionIsAdicContinuous_toLin_of_continuous

set_option autoImplicit false

open IsLocalRing

theorem solution
    {𝒪 : Type} [CommRing 𝒪] [IsLocalRing 𝒪]
    (A : Deformation.ProartinianCat 𝒪) [IsLocalRing.IsAdicTopology A]
    (ρ' : (Deformation.repnFunctor (Fin 2) (AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ) 𝒪).obj A) :
    GaloisActionIsAdicContinuous A
      ((Units.coeHom _).comp (Matrix.GeneralLinearGroup.toLin.toMonoidHom.comp ρ'.toMonoidHom)) := by

  let ρ : (AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ) →ₜ* GL (Fin 2) A := ρ'
  intro n

  set I : Ideal A := maximalIdeal A ^ n with hIdef
  have hI : IsOpen (I : Set A) := IsLocalRing.isOpen_maximalIdeal_pow'' A n

  let U : Set (Matrix (Fin 2) (Fin 2) A) := {M | ∀ i j, M i j - (1 : Matrix (Fin 2) (Fin 2) A) i j ∈ I}
  have hU : IsOpen U := by
    have hUeq : U = ⋂ i, ⋂ j,
        (fun M : Matrix (Fin 2) (Fin 2) A => M i j - (1 : Matrix (Fin 2) (Fin 2) A) i j) ⁻¹' (I : Set A) := by
      ext M
      simp only [U, Set.mem_setOf_eq, Set.mem_iInter, Set.mem_preimage, SetLike.mem_coe]
    rw [hUeq]
    refine isOpen_iInter_of_finite fun i => isOpen_iInter_of_finite fun j => hI.preimage ?_
    exact (continuous_apply_apply i j).sub continuous_const

  have hcont : Continuous fun σ : (AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ) =>
      ((ρ σ : GL (Fin 2) A) : Matrix (Fin 2) (Fin 2) A) :=
    Units.continuous_val.comp (map_continuous ρ)
  have hmem : (fun σ : (AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ) =>
      ((ρ σ : GL (Fin 2) A) : Matrix (Fin 2) (Fin 2) A)) ⁻¹' U ∈
      nhds (1 : AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ) := by
    refine (hU.preimage hcont).mem_nhds ?_
    simp only [Set.mem_preimage, U, Set.mem_setOf_eq, map_one, Units.val_one, sub_self, ρ]
    exact fun _ _ => I.zero_mem

  obtain ⟨E, hE, hEsub⟩ := (krullTopology_mem_nhds_one_iff ℚ (AlgebraicClosure ℚ) _).mp hmem
  refine ⟨E, hE, fun σ hσ v => ?_⟩
  have hσmem : σ ∈ (E.fixingSubgroup : Set (AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ)) := by
    rw [SetLike.mem_coe, IntermediateField.mem_fixingSubgroup_iff]
    exact hσ
  have hρσ : ∀ i j, ((ρ σ : GL (Fin 2) A) : Matrix (Fin 2) (Fin 2) A) i j -
      (1 : Matrix (Fin 2) (Fin 2) A) i j ∈ I := hEsub hσmem

  set M : Matrix (Fin 2) (Fin 2) A := ((ρ σ : GL (Fin 2) A) : Matrix (Fin 2) (Fin 2) A) with hM
  have hact : ((Units.coeHom _).comp
      (Matrix.GeneralLinearGroup.toLin.toMonoidHom.comp ρ'.toMonoidHom)) σ v = M.mulVec v := by
    show ((Matrix.GeneralLinearGroup.toLin (ρ σ) : LinearMap.GeneralLinearGroup A (Fin 2 → A)) :
      (Fin 2 → A) →ₗ[A] (Fin 2 → A)) v = _
    rw [Matrix.GeneralLinearGroup.coe_toLin]
    rfl
  rw [hact, show M.mulVec v - v = (M - 1).mulVec v by rw [Matrix.sub_mulVec, Matrix.one_mulVec]]

  have hcoord : ∀ i, (M - 1).mulVec v i ∈ I := by
    intro i
    rw [Matrix.mulVec, dotProduct]
    exact I.sum_mem fun j _ => I.mul_mem_right _ (by simpa [Matrix.sub_apply] using hρσ i j)
  have hdecomp : (M - 1).mulVec v = ∑ i, ((M - 1).mulVec v i) • (Pi.single i (1 : A) : Fin 2 → A) := by
    ext k
    simp [Finset.sum_apply, Pi.single_apply]
  rw [hdecomp]
  exact Submodule.sum_mem _ fun i _ => Submodule.smul_mem_smul (hcoord i) Submodule.mem_top
