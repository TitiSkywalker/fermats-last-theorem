import Definitions.Def_ModularCurve_FullLevelCuspidalSpecialization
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
namespace P2MW.S_ModularCurve_FullLevel_ratCoord_comp_baseChange_tateGL2_redQ_eq_rationalGaloisRep_levelAutBar_comp

set_option autoImplicit false

open scoped TensorProduct MatrixGroups
open ModularCurve ModularCurve.FullLevel

namespace CoordLevel

set_option maxHeartbeats 3200000 in

theorem tateEnd_levelOp_apply (q : ℕ) [Fact q.Prime] (M' : ℕ) (lam : ℕ) [Fact lam.Prime]
    (ζ : Idx q) (γ : SL(2, ℤ)) (y : TateModule lam (jacComp q M')) :
    JH.tateEnd (q ^ 2 * M') (levelH q M') lam (levelOp q M' ζ γ) y =
      TateModule.rep lam (AlgebraicCurve.Pic0 (AlgebraicClosure ℚ) ↥(fieldBar q M'))
        (AlgebraicCurve.SemilinearAut (AlgebraicClosure ℚ) ↥(fieldBar q M'))
        (AlgebraicCurve.SemilinearAut.ofAlgAut (levelAutBar q M' ζ γ)) y :=
  Subtype.ext (funext fun n => by
    rw [JH.tateEnd_apply_coe, TateModule.rep_apply]
    exact levelOp_apply q M' ζ γ _)

set_option maxHeartbeats 3200000 in

theorem coord_tateGL2_redQ (q : ℕ) [Fact q.Prime] (M' : ℕ) (lam : ℕ) [Fact lam.Prime]
    (hGL : GL2Laws q M')
    (Ψ : TateModule lam (Jac q M') ≃ₗ[ℤ_[lam]] (Idx q → TateModule lam (jacComp q M')))
    (hΨ : ∀ (γ : SL(2, ℤ)) (x : TateModule lam (Jac q M')) (ζ : Idx q),
      Ψ (tateEnd q M' lam (slJac q M' γ) x) ζ =
        JH.tateEnd (q ^ 2 * M') (levelH q M') lam (levelOp q M' ζ γ⁻¹) (Ψ x ζ))
    (γ : SL(2, ℤ)) (hγ : γ ∈ CongruenceSubgroup.Gamma0 M') (ζ : Idx q) (x : TateModule lam (Jac q M')) :
    Ψ (tateGL2 q M' lam (redQ q γ) x) ζ =
      TateModule.rep lam (AlgebraicCurve.Pic0 (AlgebraicClosure ℚ) ↥(fieldBar q M'))
        (AlgebraicCurve.SemilinearAut (AlgebraicClosure ℚ) ↥(fieldBar q M'))
        (AlgebraicCurve.SemilinearAut.ofAlgAut (levelAutBar q M' ζ γ⁻¹)) (Ψ x ζ) := by
  have h1 : tateGL2 q M' lam (redQ q γ) x = tateEnd q M' lam (slJac q M' γ) x := by
    show tateEnd q M' lam (gl2Jac q M' (redQ q γ)) x = _
    rw [gl2Jac_redQ hGL γ hγ]
  rw [h1, hΨ, tateEnd_levelOp_apply]

end CoordLevel

set_option maxHeartbeats 3200000 in

theorem solution
    (q : ℕ) [Fact q.Prime] (M' : ℕ) (lam : ℕ) [Fact lam.Prime]
    (hGL : GL2Laws q M')
    (Ψ : TateModule lam (Jac q M') ≃ₗ[ℤ_[lam]] (Idx q → TateModule lam (jacComp q M')))
    (hΨ : ∀ (γ : SL(2, ℤ)) (x : TateModule lam (Jac q M')) (ζ : Idx q),
      Ψ (tateEnd q M' lam (slJac q M' γ) x) ζ =
        JH.tateEnd (q ^ 2 * M') (levelH q M') lam (levelOp q M' ζ γ⁻¹) (Ψ x ζ))
    (γ : SL(2, ℤ)) (hγ : γ ∈ CongruenceSubgroup.Gamma0 M') (ζ : Idx q) :
    ratCoord q M' lam Ψ ζ ∘ₗ (tateGL2 q M' lam (redQ q γ)).baseChange ℚ_[lam] =
      ModularCurve.rationalGaloisRep lam (AlgebraicCurve.Pic0 (AlgebraicClosure ℚ) ↥(fieldBar q M'))
          (AlgebraicCurve.SemilinearAut (AlgebraicClosure ℚ) ↥(fieldBar q M'))
          (AlgebraicCurve.SemilinearAut.ofAlgAut (levelAutBar q M' ζ γ⁻¹)) ∘ₗ ratCoord q M' lam Ψ ζ := by
  refine TensorProduct.AlgebraTensorModule.ext fun a x => ?_
  rw [LinearMap.comp_apply, LinearMap.comp_apply, LinearMap.baseChange_tmul, ratCoord_tmul, ratCoord_tmul,
    ModularCurve.rationalGaloisRep_apply, LinearMap.baseChange_tmul,
    CoordLevel.coord_tateGL2_redQ q M' lam hGL Ψ hΨ γ hγ ζ x]
