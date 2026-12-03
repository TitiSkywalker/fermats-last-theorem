import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Analysis.Complex.UnitDisc.Basic
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.NumberTheory.NumberField.InfinitePlace.TotallyRealComplex
import Mathlib.NumberTheory.Pell
import Mathlib.NumberTheory.Zsqrtd.GaussianInt
import Mathlib
import Definitions.Def_GaloisRep_ModThreeCyclotomic
import Definitions.Def_GaloisRep_ComplexConjugation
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
namespace P2MW.S_GaloisRep_isTotallyComplex_of_fixingSubgroup_le_ker_of_det_eq_modThreeCyclotomicChar

namespace S18
namespace Parity

theorem modThreeCyclotomicChar_complexConjugation :
    WeierstrassCurve.modThreeCyclotomicChar complexConjugation = -1 := by
  rw [WeierstrassCurve.modThreeCyclotomicChar_apply]
  have hinj : Function.Injective (complexEmbedding : AlgebraicClosure ℚ → ℂ) :=
    (complexEmbedding : AlgebraicClosure ℚ →ₐ[ℚ] ℂ).injective
  have hinv : ∀ t : (AlgebraicClosure ℚ)ˣ, t ∈ rootsOfUnity 3 (AlgebraicClosure ℚ) →
      complexConjugation (t : AlgebraicClosure ℚ) = ((t⁻¹ : (AlgebraicClosure ℚ)ˣ) : _) := by
    intro t ht
    apply hinj
    rw [complexEmbedding_complexConjugation]
    have htC : (Units.map (complexEmbedding : AlgebraicClosure ℚ →* ℂ) t) ∈ rootsOfUnity 3 ℂ := by
      rw [mem_rootsOfUnity] at ht ⊢
      rw [← map_pow, ht, map_one]
    have hnorm : ‖((Units.map (complexEmbedding : AlgebraicClosure ℚ →* ℂ) t : ℂˣ) : ℂ)‖ = 1 :=
      Complex.norm_eq_one_of_mem_rootsOfUnity htC
    calc starRingEnd ℂ (complexEmbedding (t : AlgebraicClosure ℚ))
        = starRingEnd ℂ ((Units.map (complexEmbedding : AlgebraicClosure ℚ →* ℂ) t : ℂˣ) : ℂ) := rfl
      _ = (((Units.map (complexEmbedding : AlgebraicClosure ℚ →* ℂ) t : ℂˣ) : ℂ))⁻¹ :=
          (Complex.inv_eq_conj hnorm).symm
      _ = (((Units.map (complexEmbedding : AlgebraicClosure ℚ →* ℂ) t)⁻¹ : ℂˣ) : ℂ) := by
          rw [← Units.val_inv_eq_inv_val]
      _ = complexEmbedding ((t⁻¹ : (AlgebraicClosure ℚ)ˣ) : AlgebraicClosure ℚ) := by
          rw [← map_inv]; rfl
  have key : (-1 : ZMod 3) = (modularCyclotomicCharacter (AlgebraicClosure ℚ)
      (IsAlgClosed.card_rootsOfUnity_eq (AlgebraicClosure ℚ) 3)
      (complexConjugation : AlgebraicClosure ℚ ≃+* AlgebraicClosure ℚ) : ZMod 3) := by
    refine modularCyclotomicCharacter.unique _ _ _ fun t ht => ?_
    show complexConjugation (t : AlgebraicClosure ℚ) = _
    rw [hinv t ht]
    have hrw : (t⁻¹ : (AlgebraicClosure ℚ)ˣ) = t ^ (3 - 1) := by
      rw [eq_comm, ← mul_eq_one_iff_eq_inv, ← pow_succ, (mem_rootsOfUnity 3 t).mp ht]
    rw [hrw, Units.val_pow_eq_pow_val]
    congr 1
  exact Units.ext (by rw [Units.val_neg, Units.val_one]; exact key.symm)

end S18.Parity

theorem solution
    (ρ : (AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ) →* Matrix.GeneralLinearGroup (Fin 2) (ZMod 3))
    (F : IntermediateField ℚ (AlgebraicClosure ℚ)) [FiniteDimensional ℚ F] [IsGalois ℚ F]
    (hfix : F.fixingSubgroup ≤ ρ.ker)
    (hdet : Matrix.GeneralLinearGroup.det.comp ρ = WeierstrassCurve.modThreeCyclotomicChar) :
    NumberField.IsTotallyComplex F := by
  classical

  have hχ : WeierstrassCurve.modThreeCyclotomicChar complexConjugation = -1 :=
    S18.Parity.modThreeCyclotomicChar_complexConjugation
  have hρc : ρ complexConjugation ≠ 1 := by
    intro h
    have h2 : Matrix.GeneralLinearGroup.det (ρ complexConjugation) =
        WeierstrassCurve.modThreeCyclotomicChar complexConjugation := by
      rw [← MonoidHom.comp_apply, hdet]
    rw [h, map_one, hχ] at h2
    exact absurd h2 (by decide)
  have hc : complexConjugation ∉ F.fixingSubgroup := fun h => hρc (MonoidHom.mem_ker.mp (hfix h))
  obtain ⟨x, hxF, hx⟩ : ∃ x ∈ F, complexConjugation x ≠ x := by
    by_contra hall
    push Not at hall
    exact hc ((IntermediateField.mem_fixingSubgroup_iff F _).mpr hall)

  let ψ : F →+* ℂ := complexEmbedding.toRingHom.comp (algebraMap F (AlgebraicClosure ℚ))
  have hψ : ¬ NumberField.ComplexEmbedding.IsReal ψ := by
    intro hreal
    rw [NumberField.ComplexEmbedding.isReal_iff] at hreal
    have h1 := RingHom.congr_fun hreal ⟨x, hxF⟩
    rw [NumberField.ComplexEmbedding.conjugate_coe_eq] at h1
    change starRingEnd ℂ (complexEmbedding x) = complexEmbedding x at h1
    rw [← complexEmbedding_complexConjugation] at h1
    exact hx (complexEmbedding.toRingHom.injective h1)

  refine ⟨fun w => ?_⟩
  rw [← NumberField.InfinitePlace.not_isReal_iff_isComplex, NumberField.InfinitePlace.isReal_iff]
  intro hreal
  obtain ⟨σ, hσ⟩ := NumberField.ComplexEmbedding.exists_comp_symm_eq_of_comp_eq (k := ℚ)
    w.embedding ψ (Subsingleton.elim _ _)
  apply hψ
  rw [← hσ]
  exact hreal.comp _
