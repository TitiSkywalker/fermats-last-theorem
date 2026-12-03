import Mathlib.Algebra.Lie.Derivation.Basic
import Mathlib.Algebra.Quandle
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Analysis.Normed.Algebra.TrivSqZeroExt
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.LinearAlgebra.Matrix.DualNumber
import Mathlib.ModelTheory.Basic
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.DualNumber
import Mathlib.Topology.Category.Compactum
import Mathlib
import Definitions.Def_GaloisRep_Adic
import Definitions.Def_GroupCohomology_TangentSpace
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
namespace P2MW.S_GaloisRepAdic_isLocallyConstant_dualLiftToCochain_and_eq_zero_of_isUnramifiedAt

set_option autoImplicit false

open groupCohomology TrivSqZeroExt
open scoped Pointwise

namespace P2mK4NAdm

variable {k : Type} [Field k]

local notation "Γℚ" => (AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ)

theorem maximalIdeal_dualNumber_sq :
    IsLocalRing.maximalIdeal (DualNumber k) ^ 2 = ⊥ := by
  rw [DualNumber.maximalIdeal_eq_span_singleton_eps, Ideal.span_singleton_pow,
    Ideal.span_singleton_eq_bot, pow_two, DualNumber.eps_mul_eps]

theorem exists_level (ρA : GaloisRepAdic (DualNumber k)) :
    ∃ L : IntermediateField ℚ (AlgebraicClosure ℚ), FiniteDimensional ℚ L ∧
      ∀ σ : Γℚ, (∀ x ∈ L, σ x = x) → ρA.ρ σ = 1 := by
  obtain ⟨L, hL, h⟩ := ρA.isAdicContinuous 2
  refine ⟨L, hL, fun σ hσ => ?_⟩
  apply LinearMap.ext
  intro v
  have := h σ hσ v
  rw [maximalIdeal_dualNumber_sq, Submodule.bot_smul, Submodule.mem_bot, sub_eq_zero] at this
  simpa using this

variable (ρbar : ResidualGaloisRep k) (ρA : GaloisRepAdic (DualNumber k))
  (ρd : Γℚ →* (DualNumber (Module.End k ρbar.V))ˣ)
  (b : Module.Basis (Fin 2) (DualNumber k) ρA.V) (bbar : Module.Basis (Fin 2) k ρbar.V)
  (hfr : ∀ σ, LinearMap.toMatrix b b (ρA.ρ σ) =
      Matrix.dualNumberEquiv.symm
        ⟨LinearMap.toMatrix bbar bbar ((ρd σ : DualNumber (Module.End k ρbar.V)).fst),
          LinearMap.toMatrix bbar bbar ((ρd σ : DualNumber (Module.End k ρbar.V)).snd)⟩)

include hfr

theorem fst_eq_one_and_snd_eq_zero {σ : Γℚ} (h : ρA.ρ σ = 1) :
    (ρd σ : DualNumber (Module.End k ρbar.V)).fst = 1 ∧
      (ρd σ : DualNumber (Module.End k ρbar.V)).snd = 0 := by
  classical
  have hσ := hfr σ
  rw [h, LinearMap.toMatrix_one] at hσ
  have h2 := congrArg Matrix.dualNumberEquiv hσ
  rw [AlgEquiv.apply_symm_apply, map_one] at h2

  have hF : LinearMap.toMatrix bbar bbar ((ρd σ : DualNumber (Module.End k ρbar.V)).fst) = 1 := by
    have := congrArg TrivSqZeroExt.fst h2
    rw [TrivSqZeroExt.fst_one] at this
    exact this.symm
  have hS : LinearMap.toMatrix bbar bbar ((ρd σ : DualNumber (Module.End k ρbar.V)).snd) = 0 := by
    have := congrArg TrivSqZeroExt.snd h2
    rw [TrivSqZeroExt.snd_one] at this
    exact this.symm
  constructor
  · apply (LinearMap.toMatrix bbar bbar).injective
    rw [hF, LinearMap.toMatrix_one]
  · apply (LinearMap.toMatrix bbar bbar).injective
    rw [hS, map_zero]

theorem ρd_eq_one {σ : Γℚ} (h : ρA.ρ σ = 1) : ρd σ = 1 := by
  obtain ⟨h1, h2⟩ := fst_eq_one_and_snd_eq_zero ρbar ρA ρd b bbar hfr h
  apply Units.ext
  exact TrivSqZeroExt.ext h1 h2

theorem cochain_eq_zero {σ : Γℚ} (h : ρA.ρ σ = 1) :
    dualLiftToCochain ρbar.ρ.toHomUnits ρd σ = 0 := by
  unfold dualLiftToCochain
  rw [(fst_eq_one_and_snd_eq_zero ρbar ρA ρd b bbar hfr h).2, zero_mul]

theorem cochain_eq_zero_of_isUnramifiedAt (q : ℕ) (hq : ρA.IsUnramifiedAt q)
    (P : ValuationSubring (AlgebraicClosure ℚ)) (hP : P.LiesOverPrime q)
    (σ : Γℚ) (hσ : σ ∈ P.inertiaSubgroupIn ℚ) :
    dualLiftToCochain ρbar.ρ.toHomUnits ρd σ = 0 :=
  cochain_eq_zero ρbar ρA ρd b bbar hfr (hq P hP σ hσ)

theorem isLocallyConstant_cochain (hd : IsDualLift ρbar.ρ.toHomUnits ρd) :
    IsLocallyConstant (dualLiftToCochain ρbar.ρ.toHomUnits ρd) := by
  obtain ⟨L, hL, hlev⟩ := exists_level ρA
  haveI := hL
  rw [IsLocallyConstant.iff_exists_open]
  intro g
  refine ⟨g • (L.fixingSubgroup : Set Γℚ), L.fixingSubgroup_isOpen.leftCoset g, ?_, ?_⟩
  · exact ⟨1, L.fixingSubgroup.one_mem, by simp⟩
  · rintro x ⟨s, hs, rfl⟩
    have hs' : ∀ x ∈ L, s x = x := (IntermediateField.mem_fixingSubgroup_iff L s).mp hs
    have hρA : ρA.ρ s = 1 := hlev s hs'
    have hρd : ρd s = 1 := ρd_eq_one ρbar ρA ρd b bbar hfr hρA
    have hfst := (fst_eq_one_and_snd_eq_zero ρbar ρA ρd b bbar hfr hρA).1
    have hρbar : ρbar.ρ.toHomUnits s = 1 := by
      have hval : ((ρbar.ρ.toHomUnits s : (Module.End k ρbar.V)ˣ) : Module.End k ρbar.V) = 1 := by
        rw [← hd s, hfst]
      exact Units.val_eq_one.mp hval
    change dualLiftToCochain ρbar.ρ.toHomUnits ρd (g * s) = dualLiftToCochain ρbar.ρ.toHomUnits ρd g
    unfold dualLiftToCochain
    rw [map_mul, map_mul, hρd, hρbar, mul_one, mul_one]

theorem level_props (hd : IsDualLift ρbar.ρ.toHomUnits ρd)
    (L : IntermediateField ℚ (AlgebraicClosure ℚ))
    (hlev : ∀ σ : Γℚ, (∀ x ∈ L, σ x = x) → ρA.ρ σ = 1) :
    (∀ σ : Γℚ, (∀ x ∈ L, σ x = x) → dualLiftToCochain ρbar.ρ.toHomUnits ρd σ = 0) ∧
    (∀ g s : Γℚ, (∀ x ∈ L, s x = x) →
      dualLiftToCochain ρbar.ρ.toHomUnits ρd (g * s) = dualLiftToCochain ρbar.ρ.toHomUnits ρd g) := by
  refine ⟨fun σ hσ => cochain_eq_zero ρbar ρA ρd b bbar hfr (hlev σ hσ), fun g s hs => ?_⟩
  have hρA : ρA.ρ s = 1 := hlev s hs
  have hρd : ρd s = 1 := ρd_eq_one ρbar ρA ρd b bbar hfr hρA
  have hfst := (fst_eq_one_and_snd_eq_zero ρbar ρA ρd b bbar hfr hρA).1
  have hρbar : ρbar.ρ.toHomUnits s = 1 := by
    have hval : ((ρbar.ρ.toHomUnits s : (Module.End k ρbar.V)ˣ) : Module.End k ρbar.V) = 1 := by
      rw [← hd s, hfst]
    exact Units.val_eq_one.mp hval
  unfold dualLiftToCochain
  rw [map_mul, map_mul, hρd, hρbar, mul_one, mul_one]

end P2mK4NAdm

theorem solution
    {k : Type} [Field k] (ρbar : ResidualGaloisRep k) (ρA : GaloisRepAdic (DualNumber k))
    (ρd : (AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ) →* (DualNumber (Module.End k ρbar.V))ˣ)
    (hd : IsDualLift ρbar.ρ.toHomUnits ρd)
    (b : Module.Basis (Fin 2) (DualNumber k) ρA.V) (bbar : Module.Basis (Fin 2) k ρbar.V)
    (hfr : ∀ σ, LinearMap.toMatrix b b (ρA.ρ σ) =
      Matrix.dualNumberEquiv.symm
        ⟨LinearMap.toMatrix bbar bbar ((ρd σ : DualNumber (Module.End k ρbar.V)).fst),
          LinearMap.toMatrix bbar bbar ((ρd σ : DualNumber (Module.End k ρbar.V)).snd)⟩) :
    IsLocallyConstant (dualLiftToCochain ρbar.ρ.toHomUnits ρd) ∧
    (∃ F : IntermediateField ℚ (AlgebraicClosure ℚ), FiniteDimensional ℚ F ∧
      (∀ σ : AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ, (∀ x ∈ F, σ x = x) →
        dualLiftToCochain ρbar.ρ.toHomUnits ρd σ = 0) ∧
      (∀ g s : AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ, (∀ x ∈ F, s x = x) →
        dualLiftToCochain ρbar.ρ.toHomUnits ρd (g * s) =
          dualLiftToCochain ρbar.ρ.toHomUnits ρd g)) ∧
    ∀ q : ℕ, ρA.IsUnramifiedAt q →
      ∀ P : ValuationSubring (AlgebraicClosure ℚ), P.LiesOverPrime q →
        ∀ σ ∈ P.inertiaSubgroupIn ℚ, dualLiftToCochain ρbar.ρ.toHomUnits ρd σ = 0 := by
  refine ⟨P2mK4NAdm.isLocallyConstant_cochain ρbar ρA ρd b bbar hfr hd, ?_,
    P2mK4NAdm.cochain_eq_zero_of_isUnramifiedAt ρbar ρA ρd b bbar hfr⟩
  obtain ⟨L, hL, hlev⟩ := P2mK4NAdm.exists_level ρA
  exact ⟨L, hL, P2mK4NAdm.level_props ρbar ρA ρd b bbar hfr hd L hlev⟩
