import Mathlib.Analysis.InnerProductSpace.TensorProduct
import Mathlib.LinearAlgebra.TensorProduct.Graded.External
import Mathlib.RingTheory.Coalgebra.CoassocSimps
import Mathlib
import Definitions.Def_ModularCurve_FullLevelJacobian
import Definitions.Def_DrinfeldCurve_TateRep
import Definitions.Def_GaloisRep_TameCharacter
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
namespace P2MW.S_FullLevelTate_comp_baseChange_mul_eq_tateProdRep_comp_of_det_eq_one_of_diagOneElem

set_option autoImplicit false

open scoped TensorProduct

namespace FullLevelTateLawA

variable (q : ℕ) [Fact q.Prime]

theorem det_diagOneElem (e : (ZMod q)ˣ) :
    Matrix.GeneralLinearGroup.det (ModularCurve.FullLevel.diagOneElem q e) = e := by
  refine Units.ext ?_
  rw [Matrix.GeneralLinearGroup.val_det_apply, ModularCurve.FullLevel.coe_diagOneElem, Matrix.det_fin_two_of]
  ring

theorem diag_mem_hSubgroup {g : CuspidalType.GL2 q} {α : (GaloisField q 2)ˣ}
    (hg : (g, α) ∈ DrinfeldCurve.hSubgroup q) :
    (ModularCurve.FullLevel.diagOneElem q (Matrix.GeneralLinearGroup.det g), α) ∈ DrinfeldCurve.hSubgroup q := by
  rw [DrinfeldCurve.mem_hSubgroup_iff] at hg ⊢
  rw [← hg]
  refine Units.ext ?_
  rw [DrinfeldCurve.coe_hChar_apply, DrinfeldCurve.coe_hChar_apply]
  congr 2
  rw [← Matrix.GeneralLinearGroup.val_det_apply, ← Matrix.GeneralLinearGroup.val_det_apply, det_diagOneElem]

end FullLevelTateLawA

set_option maxHeartbeats 6400000 in
open FullLevelTateLawA in
theorem solution
    (q : ℕ) [Fact q.Prime] (M' : ℕ) [NeZero M'] (lam : ℕ) [Fact lam.Prime]
    (hGL : ModularCurve.FullLevel.GL2Laws q M')
    (P : ValuationSubring (AlgebraicClosure ℚ)) (π : AlgebraicClosure ℚ)
    (k : Type) [Field k] [Algebra (GaloisField q 2) k] [IsDomain (DrinfeldCurve.CoordRing q k)]
    (ι : GaloisField q 2 →+* IsLocalRing.ResidueField P)
    (I : Type)
    (sp : ModularCurve.RationalTateModule lam (ModularCurve.FullLevel.Jac q M') →ₗ[ℚ_[lam]]
      DrinfeldCurve.tateProd q k lam ℚ_[lam] I)
    (hlevel : ∀ h : DrinfeldCurve.hSubgroup q,
      ((h : Matrix.GeneralLinearGroup (Fin 2) (ZMod q) × (GaloisField q 2)ˣ).2 = 1) →
        sp ∘ₗ (ModularCurve.FullLevel.tateGL2 q M' lam
            (h : Matrix.GeneralLinearGroup (Fin 2) (ZMod q) × (GaloisField q 2)ˣ).1).baseChange ℚ_[lam] =
          DrinfeldCurve.tateProdRep q k lam ℚ_[lam] I h ∘ₗ sp)
    (hinert : ∀ τ ∈ P.inertiaSubgroupIn ℚ, ∀ h : DrinfeldCurve.hSubgroup q,
      ι ((h : Matrix.GeneralLinearGroup (Fin 2) (ZMod q) × (GaloisField q 2)ˣ).2 : GaloisField q 2) =
          P.tameCharacter π τ →
        (∃ e : (ZMod q)ˣ, (h : Matrix.GeneralLinearGroup (Fin 2) (ZMod q) × (GaloisField q 2)ˣ).1 =
          ModularCurve.FullLevel.diagOneElem q e) →
        sp ∘ₗ (ModularCurve.FullLevel.tateGL2 q M' lam
              (h : Matrix.GeneralLinearGroup (Fin 2) (ZMod q) × (GaloisField q 2)ˣ).1 *
            ModularCurve.FullLevel.tateGal q M' lam τ).baseChange ℚ_[lam] =
          DrinfeldCurve.tateProdRep q k lam ℚ_[lam] I h ∘ₗ sp) :
    ∀ τ ∈ P.inertiaSubgroupIn ℚ, ∀ α : (GaloisField q 2)ˣ,
      ι (α : GaloisField q 2) = P.tameCharacter π τ →
        ∀ (g : CuspidalType.GL2 q) (hg : (g, α) ∈ DrinfeldCurve.hSubgroup q),
          sp ∘ₗ (ModularCurve.FullLevel.tateGL2 q M' lam g *
              ModularCurve.FullLevel.tateGal q M' lam τ).baseChange ℚ_[lam] =
            DrinfeldCurve.tateProdRep q k lam ℚ_[lam] I ⟨(g, α), hg⟩ ∘ₗ sp := by
  intro τ hτ α hα g hg

  set d : CuspidalType.GL2 q := ModularCurve.FullLevel.diagOneElem q (Matrix.GeneralLinearGroup.det g) with hd_def
  have hd : (d, α) ∈ DrinfeldCurve.hSubgroup q := diag_mem_hSubgroup q hg
  have hgd : (g * d⁻¹, (1 : (GaloisField q 2)ˣ)) ∈ DrinfeldCurve.hSubgroup q := by
    have hmem := (DrinfeldCurve.hSubgroup q).mul_mem hg ((DrinfeldCurve.hSubgroup q).inv_mem hd)
    rwa [Prod.inv_mk, Prod.mk_mul_mk, mul_inv_cancel] at hmem

  have hL : sp ∘ₗ (ModularCurve.FullLevel.tateGL2 q M' lam (g * d⁻¹)).baseChange ℚ_[lam] =
      DrinfeldCurve.tateProdRep q k lam ℚ_[lam] I ⟨(g * d⁻¹, 1), hgd⟩ ∘ₗ sp :=
    hlevel ⟨(g * d⁻¹, 1), hgd⟩ rfl
  have hI : sp ∘ₗ (ModularCurve.FullLevel.tateGL2 q M' lam d *
        ModularCurve.FullLevel.tateGal q M' lam τ).baseChange ℚ_[lam] =
      DrinfeldCurve.tateProdRep q k lam ℚ_[lam] I ⟨(d, α), hd⟩ ∘ₗ sp :=
    hinert τ hτ ⟨(d, α), hd⟩ hα ⟨Matrix.GeneralLinearGroup.det g, rfl⟩

  have hsplit : ModularCurve.FullLevel.tateGL2 q M' lam g * ModularCurve.FullLevel.tateGal q M' lam τ =
      ModularCurve.FullLevel.tateGL2 q M' lam (g * d⁻¹) *
        (ModularCurve.FullLevel.tateGL2 q M' lam d * ModularCurve.FullLevel.tateGal q M' lam τ) := by
    rw [← mul_assoc, ← map_mul, inv_mul_cancel_right]
  have hprod : (⟨(g * d⁻¹, 1), hgd⟩ : DrinfeldCurve.hSubgroup q) * ⟨(d, α), hd⟩ = ⟨(g, α), hg⟩ :=
    Subtype.ext (Prod.ext (inv_mul_cancel_right g d) (one_mul α))
  calc sp ∘ₗ (ModularCurve.FullLevel.tateGL2 q M' lam g *
          ModularCurve.FullLevel.tateGal q M' lam τ).baseChange ℚ_[lam]
      = sp ∘ₗ ((ModularCurve.FullLevel.tateGL2 q M' lam (g * d⁻¹)).baseChange ℚ_[lam] ∘ₗ
          (ModularCurve.FullLevel.tateGL2 q M' lam d *
            ModularCurve.FullLevel.tateGal q M' lam τ).baseChange ℚ_[lam]) := by
        rw [hsplit, Module.End.mul_eq_comp, LinearMap.baseChange_comp]
    _ = (sp ∘ₗ (ModularCurve.FullLevel.tateGL2 q M' lam (g * d⁻¹)).baseChange ℚ_[lam]) ∘ₗ
          (ModularCurve.FullLevel.tateGL2 q M' lam d *
            ModularCurve.FullLevel.tateGal q M' lam τ).baseChange ℚ_[lam] := by
        rw [LinearMap.comp_assoc]
    _ = (DrinfeldCurve.tateProdRep q k lam ℚ_[lam] I ⟨(g * d⁻¹, 1), hgd⟩ ∘ₗ sp) ∘ₗ
          (ModularCurve.FullLevel.tateGL2 q M' lam d *
            ModularCurve.FullLevel.tateGal q M' lam τ).baseChange ℚ_[lam] := by rw [hL]
    _ = DrinfeldCurve.tateProdRep q k lam ℚ_[lam] I ⟨(g * d⁻¹, 1), hgd⟩ ∘ₗ
          (sp ∘ₗ (ModularCurve.FullLevel.tateGL2 q M' lam d *
            ModularCurve.FullLevel.tateGal q M' lam τ).baseChange ℚ_[lam]) := by
        rw [LinearMap.comp_assoc]
    _ = DrinfeldCurve.tateProdRep q k lam ℚ_[lam] I ⟨(g * d⁻¹, 1), hgd⟩ ∘ₗ
          (DrinfeldCurve.tateProdRep q k lam ℚ_[lam] I ⟨(d, α), hd⟩ ∘ₗ sp) := by rw [hI]
    _ = (DrinfeldCurve.tateProdRep q k lam ℚ_[lam] I ⟨(g * d⁻¹, 1), hgd⟩ *
          DrinfeldCurve.tateProdRep q k lam ℚ_[lam] I ⟨(d, α), hd⟩) ∘ₗ sp := by
        rw [Module.End.mul_eq_comp, LinearMap.comp_assoc]
    _ = DrinfeldCurve.tateProdRep q k lam ℚ_[lam] I ⟨(g, α), hg⟩ ∘ₗ sp := by
        rw [← map_mul, hprod]
