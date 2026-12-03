import Mathlib.Algebra.Module.StablyFree.Basic
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Algebra.TrivSqZeroExt.Basic
import Mathlib.LinearAlgebra.Matrix.FiniteDimensional
import Mathlib.ModelTheory.Order
import Mathlib
import Definitions.Def_GaloisRep_AdZero
import Definitions.Def_ExtEndgame_ProductionDatum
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
namespace P2MW.S_ResidualGaloisRep_finrank_invariants_adRep_eq_of_dualTwist

set_option autoImplicit false

open CategoryTheory groupCohomology TrivSqZeroExt ExtCitation

theorem solution
    {k : Type} [Field k] [Finite k] (p : ℕ) [Fact p.Prime] [CharP k p] (ρbar : ResidualGaloisRep k)
    (ρbar' : ResidualGaloisRep k) (η : ρbar'.V ≃ₗ[k] Module.Dual k ρbar.V)
    (hη : ∀ (g : AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ) (w : ρbar'.V),
      η (ρbar'.ρ g w) =
        (ZMod.castHom (dvd_refl p) k ((cycloChar p g : (ZMod p)ˣ) : ZMod p)) • ((η w) ∘ₗ (ρbar.ρ g⁻¹))) :
    Module.finrank k (Rep.res (primeLocalToGlobal (pPrime p)) (Rep.of ρbar.adRep)).ρ.invariants =
      Module.finrank k (Rep.res (primeLocalToGlobal (pPrime p)) (Rep.of ρbar'.adRep)).ρ.invariants := by
  classical

  let χ' : (AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ) → k :=
    fun g => ZMod.castHom (dvd_refl p) k ((cycloChar p g : (ZMod p)ˣ) : ZMod p)
  have hχ' : ∀ g w, η (ρbar'.ρ g w) = χ' g • ((η w) ∘ₗ (ρbar.ρ g⁻¹)) := hη
  have hχmul : ∀ g, χ' g * χ' g⁻¹ = 1 := by
    intro g
    change ZMod.castHom (dvd_refl p) k _ * ZMod.castHom (dvd_refl p) k _ = 1
    rw [← map_mul, ← Units.val_mul, ← map_mul, mul_inv_cancel, map_one, Units.val_one, map_one]

  let T : Module.End k ρbar.V →ₗ[k] Module.End k ρbar'.V :=
    (η.symm.conj : Module.End k (Module.Dual k ρbar.V) ≃ₗ[k] Module.End k ρbar'.V).toLinearMap ∘ₗ
      Module.Dual.transpose (R := k)
  have hT : ∀ (φ : Module.End k ρbar.V) (w : ρbar'.V), η (T φ w) = (η w) ∘ₗ φ := by
    intro φ w
    change η (η.symm (Module.Dual.transpose (R := k) φ (η w))) = _
    rw [LinearEquiv.apply_symm_apply, Module.Dual.transpose_apply]

  have hinter : ∀ (g : AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ) (φ : Module.End k ρbar.V),
      T (ρbar.adRep g φ) = ρbar'.adRep g (T φ) := by
    intro g φ
    apply LinearMap.ext
    intro w
    apply η.injective
    apply LinearMap.ext
    intro v
    rw [hT, ResidualGaloisRep.adRep_apply, ResidualGaloisRep.adRep_apply, Module.End.mul_apply,
      Module.End.mul_apply, hχ', LinearMap.smul_apply, LinearMap.comp_apply, hT, LinearMap.comp_apply,
      hχ', inv_inv]
    simp only [LinearMap.smul_comp, LinearMap.comp_apply, LinearMap.smul_apply, Module.End.mul_apply,
      smul_smul, hχmul, one_smul]

  have hTinj : Function.Injective T := by
    rw [← LinearMap.ker_eq_bot, Submodule.eq_bot_iff]
    intro φ hφ
    rw [LinearMap.mem_ker] at hφ
    apply LinearMap.ext
    intro v
    rw [LinearMap.zero_apply, ← Module.forall_dual_apply_eq_zero_iff k (φ v)]
    intro l
    obtain ⟨w, rfl⟩ := η.surjective l
    have := congrArg (fun ψ : Module.End k ρbar'.V => η (ψ w) v) hφ
    simpa [hT] using this
  have hdim : Module.finrank k (Module.End k ρbar.V) = Module.finrank k (Module.End k ρbar'.V) := by
    rw [Module.finrank_linearMap, Module.finrank_linearMap, ρbar.finrank_eq, ρbar'.finrank_eq]
  let Te : Module.End k ρbar.V ≃ₗ[k] Module.End k ρbar'.V := T.linearEquivOfInjective hTinj hdim
  have hTe : ∀ φ, Te φ = T φ := fun φ => LinearMap.linearEquivOfInjective_apply hTinj hdim φ

  have hres : ∀ σ, (Rep.res (primeLocalToGlobal (pPrime p)) (Rep.of ρbar.adRep)).ρ σ
      = ρbar.adRep (primeLocalToGlobal (pPrime p) σ) := fun _ => rfl
  have hres' : ∀ σ, (Rep.res (primeLocalToGlobal (pPrime p)) (Rep.of ρbar'.adRep)).ρ σ
      = ρbar'.adRep (primeLocalToGlobal (pPrime p) σ) := fun _ => rfl

  have hmap : Submodule.map (Te : Module.End k ρbar.V →ₗ[k] Module.End k ρbar'.V)
      (Rep.res (primeLocalToGlobal (pPrime p)) (Rep.of ρbar.adRep)).ρ.invariants
      = (Rep.res (primeLocalToGlobal (pPrime p)) (Rep.of ρbar'.adRep)).ρ.invariants := by
    apply le_antisymm
    · rintro _ ⟨φ, hφ, rfl⟩
      rw [SetLike.mem_coe, Representation.mem_invariants] at hφ
      rw [Representation.mem_invariants]
      intro σ
      rw [hres', LinearEquiv.coe_coe, hTe, ← hinter, ← hres σ, hφ σ]
    · intro ψ hψ
      rw [Representation.mem_invariants] at hψ
      obtain ⟨φ, rfl⟩ := Te.surjective ψ
      refine ⟨φ, ?_, rfl⟩
      rw [SetLike.mem_coe, Representation.mem_invariants]
      intro σ
      apply hTinj
      rw [hres, hinter, ← hres' σ, ← hTe]
      exact hψ σ
  exact (LinearEquiv.ofSubmodules Te _ _ hmap).finrank_eq
