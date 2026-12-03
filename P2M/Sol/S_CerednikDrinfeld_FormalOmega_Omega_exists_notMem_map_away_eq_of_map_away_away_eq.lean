import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.AlgebraicGeometry.AffineScheme
import Mathlib
import Definitions.Def_CerednikDrinfeld_FormalUpperHalfPlaneFunctor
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
namespace P2MW.S_CerednikDrinfeld_FormalOmega_Omega_exists_notMem_map_away_eq_of_map_away_away_eq

set_option autoImplicit false

open CerednikDrinfeld CerednikDrinfeld.FormalOmega

theorem solution
    {𝒪 : Type} [CommRing 𝒪] (K₀ : Type) [Field K₀] [Algebra 𝒪 K₀] (π : 𝒪)
    (B : Type) [CommRing B] [Algebra 𝒪 B] (𝔭 : Ideal B) (h𝔭 : 𝔭.IsPrime)
    (e : B) (he : e ∉ 𝔭) (f : Localization.Away e) (hf : f ∉ Ideal.map (algebraMap B (Localization.Away e)) 𝔭)
    (P P' : (Omega K₀ π).obj B)
    (h : (Omega K₀ π).map (IsScalarTower.toAlgHom 𝒪 (Localization.Away e) (Localization.Away f))
            ((Omega K₀ π).map (IsScalarTower.toAlgHom 𝒪 B (Localization.Away e)) P)
       = (Omega K₀ π).map (IsScalarTower.toAlgHom 𝒪 (Localization.Away e) (Localization.Away f))
            ((Omega K₀ π).map (IsScalarTower.toAlgHom 𝒪 B (Localization.Away e)) P')) :
    ∃ c : B, c ∉ 𝔭 ∧ (Omega K₀ π).map (IsScalarTower.toAlgHom 𝒪 B (Localization.Away c)) P
      = (Omega K₀ π).map (IsScalarTower.toAlgHom 𝒪 B (Localization.Away c)) P' := by
  classical

  obtain ⟨k, y, hfy⟩ := IsLocalization.Away.surj e f

  have hy : y ∉ 𝔭 := by
    intro hy
    apply hf
    have hu : IsUnit (algebraMap B (Localization.Away e) e ^ k) :=
      (IsLocalization.Away.algebraMap_isUnit e).pow k
    have hf' : f = algebraMap B (Localization.Away e) y * ↑hu.unit⁻¹ := by
      rw [← hfy, mul_assoc, IsUnit.mul_val_inv, mul_one]
    rw [hf']
    exact Ideal.mul_mem_right _ _ (Ideal.mem_map_of_mem _ hy)
  refine ⟨e * y, ?_, ?_⟩
  · intro hmem
    rcases h𝔭.mem_or_mem hmem with h1 | h2
    · exact he h1
    · exact hy h2

  have hc : IsUnit (algebraMap B (Localization.Away (e * y)) (e * y)) :=
    IsLocalization.Away.algebraMap_isUnit (e * y)
  rw [map_mul] at hc
  have hce : IsUnit (algebraMap B (Localization.Away (e * y)) e) := isUnit_of_mul_isUnit_left hc
  have hcy : IsUnit (algebraMap B (Localization.Away (e * y)) y) := isUnit_of_mul_isUnit_right hc
  have hσu : ∀ m : ↥(Submonoid.powers e),
      IsUnit ((IsScalarTower.toAlgHom 𝒪 B (Localization.Away (e * y))) (m : B)) := by
    intro m
    obtain ⟨n, hn⟩ := (Submonoid.mem_powers_iff _ _).mp m.2
    rw [IsScalarTower.coe_toAlgHom', ← hn, map_pow]
    exact hce.pow n
  let σ : Localization.Away e →ₐ[𝒪] Localization.Away (e * y) :=
    IsLocalization.liftAlgHom (M := Submonoid.powers e) hσu
  have hσ : ∀ b : B, σ (algebraMap B (Localization.Away e) b) = algebraMap B (Localization.Away (e * y)) b := by
    intro b
    show IsLocalization.lift _ (algebraMap B (Localization.Away e) b) = _
    rw [IsLocalization.lift_eq]
    rfl
  have hσf : IsUnit (σ f) := by
    have hmul : σ f * σ (algebraMap B (Localization.Away e) e ^ k) = algebraMap B (Localization.Away (e * y)) y := by
      rw [← map_mul, hfy, hσ]
    have : IsUnit (σ f * σ (algebraMap B (Localization.Away e) e ^ k)) := hmul ▸ hcy
    exact isUnit_of_mul_isUnit_left this
  have hτu : ∀ m : ↥(Submonoid.powers f), IsUnit (σ (m : Localization.Away e)) := by
    intro m
    obtain ⟨n, hn⟩ := (Submonoid.mem_powers_iff _ _).mp m.2
    rw [← hn, map_pow]
    exact hσf.pow n
  let τ : Localization.Away f →ₐ[𝒪] Localization.Away (e * y) :=
    IsLocalization.liftAlgHom (M := Submonoid.powers f) hτu
  have hτ : τ.comp ((IsScalarTower.toAlgHom 𝒪 (Localization.Away e) (Localization.Away f)).comp
      (IsScalarTower.toAlgHom 𝒪 B (Localization.Away e))) =
      IsScalarTower.toAlgHom 𝒪 B (Localization.Away (e * y)) := by
    apply AlgHom.ext
    intro b
    show τ (algebraMap (Localization.Away e) (Localization.Away f) (algebraMap B (Localization.Away e) b)) =
      algebraMap B (Localization.Away (e * y)) b
    show IsLocalization.lift _ (algebraMap (Localization.Away e) (Localization.Away f) (algebraMap B (Localization.Away e) b)) = _
    rw [IsLocalization.lift_eq]
    exact hσ b
  rw [← hτ, (Omega K₀ π).map_comp, (Omega K₀ π).map_comp, (Omega K₀ π).map_comp, (Omega K₀ π).map_comp, h]
