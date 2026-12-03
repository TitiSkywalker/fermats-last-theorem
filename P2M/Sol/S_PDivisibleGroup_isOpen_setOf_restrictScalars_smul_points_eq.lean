import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Topology.Category.Compactum
import Mathlib.Topology.Category.LightProfinite.Basic
import Mathlib
import Definitions.Def_PDivisibleGroup_Points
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
namespace P2MW.S_PDivisibleGroup_isOpen_setOf_restrictScalars_smul_points_eq

set_option autoImplicit false

namespace HTCONT

variable {R : Type} [CommRing R] {p h : ℕ} (G : PDivisibleGroup R p h)
variable (K L : Type) [Field K] [Field L] [Algebra R K] [Algebra R L] [Algebra K L]
variable [IsScalarTower R K L]

theorem restrictScalars_mul (σ τ : L ≃ₐ[K] L) :
    (σ * τ).restrictScalars R = σ.restrictScalars R * τ.restrictScalars R :=
  AlgEquiv.ext fun _ => rfl

variable {G K L}

theorem pointMap_eq_of_forall {v : ℕ} (f : G.Point L v) (τ : L ≃ₐ[K] L)
    {ι : Type*} (b : Module.Basis ι R (G.level v))
    (hτ : ∀ i, τ (PDivisibleGroup.Point.toAlgHom f (b i)) = PDivisibleGroup.Point.toAlgHom f (b i)) :
    G.pointMap ((τ.restrictScalars R : L ≃ₐ[R] L) : L →ₐ[R] L) v f = f := by
  refine PDivisibleGroup.Point.ext fun a => ?_
  rw [PDivisibleGroup.toAlgHom_pointMap, AlgHom.comp_apply]
  change τ (PDivisibleGroup.Point.toAlgHom f a) = PDivisibleGroup.Point.toAlgHom f a

  set φ : G.level v →ₗ[R] L := (PDivisibleGroup.Point.toAlgHom f).toLinearMap with hφ
  set ψ : G.level v →ₗ[R] L :=
    ((τ.restrictScalars R : L ≃ₐ[R] L) : L →ₐ[R] L).toLinearMap ∘ₗ φ with hψ
  have hψφ : ψ = φ := b.ext fun i => by
    simp only [hψ, hφ, LinearMap.coe_comp, Function.comp_apply, AlgHom.toLinearMap_apply]
    exact hτ i
  have := LinearMap.congr_fun hψφ a
  simp only [hψ, hφ, LinearMap.coe_comp, Function.comp_apply, AlgHom.toLinearMap_apply] at this
  exact this

end HTCONT

theorem solution
    {R : Type} [CommRing R] {p h : ℕ} (G : PDivisibleGroup R p h)
    (K L : Type) [Field K] [Field L] [Algebra R K] [Algebra R L] [Algebra K L]
    [IsScalarTower R K L] [Algebra.IsAlgebraic K L] (z : G.Points L) :
    IsOpen {σ : L ≃ₐ[K] L | σ.restrictScalars R • z = z} := by
  classical

  obtain ⟨v, f, rfl⟩ := PDivisibleGroup.Points.exists_mkAdd (G := G) (L := L) z

  let b := Module.Free.chooseBasis R (G.level v)
  let S : Set L := Set.range fun i => PDivisibleGroup.Point.toAlgHom f (b i)
  haveI : Finite S := (Set.finite_range _).to_subtype
  let E : IntermediateField K L := IntermediateField.adjoin K S
  haveI : FiniteDimensional K E :=
    IntermediateField.finiteDimensional_adjoin fun x _ => (Algebra.IsAlgebraic.isAlgebraic x).isIntegral

  have hfix : ∀ τ : L ≃ₐ[K] L, τ ∈ E.fixingSubgroup →
      τ.restrictScalars R • G.pointsMkAdd L v (Additive.ofMul f) =
        G.pointsMkAdd L v (Additive.ofMul f) := by
    intro τ hτ
    rw [PDivisibleGroup.Points.smul_pointsMkAdd]
    congr 2
    refine HTCONT.pointMap_eq_of_forall f τ b fun i => ?_
    exact (IntermediateField.mem_fixingSubgroup_iff _ _).1 hτ _
      (IntermediateField.subset_adjoin _ _ ⟨i, rfl⟩)

  rw [isOpen_iff_forall_mem_open]
  intro σ₀ hσ₀
  refine ⟨(fun τ => σ₀⁻¹ * τ) ⁻¹' (E.fixingSubgroup : Set (L ≃ₐ[K] L)), ?_, ?_, ?_⟩
  · intro σ hσ
    have hσ' : σ₀⁻¹ * σ ∈ E.fixingSubgroup := hσ
    have hσ₀' : σ₀.restrictScalars R • G.pointsMkAdd L v (Additive.ofMul f) =
        G.pointsMkAdd L v (Additive.ofMul f) := hσ₀
    show σ.restrictScalars R • G.pointsMkAdd L v (Additive.ofMul f) =
      G.pointsMkAdd L v (Additive.ofMul f)
    conv_lhs => rw [← mul_inv_cancel_left σ₀ σ, HTCONT.restrictScalars_mul, mul_smul,
      hfix _ hσ', hσ₀']
  · exact E.fixingSubgroup_isOpen.preimage (continuous_const_mul σ₀⁻¹)
  · show σ₀⁻¹ * σ₀ ∈ E.fixingSubgroup
    rw [inv_mul_cancel]
    exact Subgroup.one_mem _
