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
namespace P2MW.S_ModularCurve_FullLevel_cuspidalSpecialization_comp_eq_tateProdRep_comp_of_laws

set_option autoImplicit false

open scoped TensorProduct
open ModularCurve ModularCurve.FullLevel

namespace LawAAsm

set_option maxHeartbeats 1600000 in

theorem tateRep_one_tmul
    (q : ℕ) [Fact q.Prime] (lam : ℕ) [Fact lam.Prime]
    (k : Type) [Field k] [Algebra (GaloisField q 2) k] [IsDomain (DrinfeldCurve.CoordRing q k)]
    (h : ↥(DrinfeldCurve.hSubgroup q))
    (z : RationalTateModule lam (AlgebraicCurve.Pic0 k (DrinfeldCurve.drinfeldFunctionField q k))) :
    DrinfeldCurve.tateRep q k lam ℚ_[lam] h ((1 : ℚ_[lam]) ⊗ₜ[ℚ_[lam]] z) =
      (1 : ℚ_[lam]) ⊗ₜ[ℚ_[lam]] ModularCurve.rationalGaloisRep lam (AlgebraicCurve.Pic0 k (DrinfeldCurve.drinfeldFunctionField q k))
        (DrinfeldCurve.drinfeldFunctionField q k ≃ₐ[k] DrinfeldCurve.drinfeldFunctionField q k)
        (DrinfeldCurve.hFunctionFieldAction q k h) z := by
  change ((ModularCurve.rationalGaloisRep lam (AlgebraicCurve.Pic0 k (DrinfeldCurve.drinfeldFunctionField q k))
        (DrinfeldCurve.drinfeldFunctionField q k ≃ₐ[k] DrinfeldCurve.drinfeldFunctionField q k)
        (DrinfeldCurve.hFunctionFieldAction q k h)).baseChange ℚ_[lam]) ((1 : ℚ_[lam]) ⊗ₜ[ℚ_[lam]] z) = _
  rw [LinearMap.baseChange_tmul]

set_option maxHeartbeats 3200000 in

theorem red_factor_eq
    (q : ℕ) [Fact q.Prime] (M' : ℕ) (lam : ℕ) [Fact lam.Prime]
    (k : Type) [Field k] [Algebra (GaloisField q 2) k] [IsDomain (DrinfeldCurve.CoordRing q k)]
    (Ψ : TateModule lam (Jac q M') ≃ₗ[ℤ_[lam]] (Idx q → TateModule lam (jacComp q M')))
    (eC : RationalTateModule lam (Jac q M') →ₗ[ℚ_[lam]] RationalTateModule lam (Jac q M'))
    (Vinv : Submodule ℚ_[lam] (RationalTateModule lam (jacComp q M')))
    (eInv : RationalTateModule lam (jacComp q M') →ₗ[ℚ_[lam]] ↥Vinv)
    {n : ℕ} {Y : Fin n → Type*} [∀ i, AddCommGroup (Y i)] [∀ i, Module ℚ_[lam] (Y i)]
    (red : ↥Vinv →ₗ[ℚ_[lam]] ((i : Fin n) → Y i))
    {T : Type} (c : T → Fin n)
    (Φ : (ζ : Idx q) → (t : T) →
      (Y (c t) →ₗ[ℚ_[lam]] RationalTateModule lam (AlgebraicCurve.Pic0 k (DrinfeldCurve.drinfeldFunctionField q k))))
    (Op : RationalTateModule lam (Jac q M') →ₗ[ℚ_[lam]] RationalTateModule lam (Jac q M'))
    (h : ↥(DrinfeldCurve.hSubgroup q))
    (A : Idx q → (RationalTateModule lam (jacComp q M') →ₗ[ℚ_[lam]] RationalTateModule lam (jacComp q M')))
    (B : (ζ : Idx q) → (t : T) → (Y (c t) →ₗ[ℚ_[lam]] Y (c t)))
    (hEC : eC ∘ₗ Op = Op ∘ₗ eC)
    (hCOORD : ∀ ζ : Idx q, ratCoord q M' lam Ψ ζ ∘ₗ Op = A ζ ∘ₗ ratCoord q M' lam Ψ ζ)
    (hINV : ∀ (v : RationalTateModule lam (Jac q M')) (ζ : Idx q), ratCoord q M' lam Ψ ζ (eC v) ∈ Vinv)
    (hRETR : ∀ w : ↥Vinv, eInv (w : RationalTateModule lam (jacComp q M')) = w)
    (hSTAB : ∀ (ζ : Idx q) (w : RationalTateModule lam (jacComp q M')), w ∈ Vinv → A ζ w ∈ Vinv)
    (hRED : ∀ (ζ : Idx q) (t : T) (w : ↥Vinv),
      red ⟨A ζ (w : RationalTateModule lam (jacComp q M')), hSTAB ζ w w.2⟩ (c t) = B ζ t (red w (c t)))
    (hPHI : ∀ (ζ : Idx q) (t : T),
      Φ ζ t ∘ₗ B ζ t =
        ModularCurve.rationalGaloisRep lam (AlgebraicCurve.Pic0 k (DrinfeldCurve.drinfeldFunctionField q k))
            (DrinfeldCurve.drinfeldFunctionField q k ≃ₐ[k] DrinfeldCurve.drinfeldFunctionField q k)
            (DrinfeldCurve.hFunctionFieldAction q k h) ∘ₗ Φ ζ t)
    (v : RationalTateModule lam (Jac q M')) (ζ : Idx q) (t : T) :
    red (eInv (ratCoord q M' lam Ψ ζ (eC (Op v)))) (c t) =
      B ζ t (red (eInv (ratCoord q M' lam Ψ ζ (eC v))) (c t)) := by
  have hw : ratCoord q M' lam Ψ ζ (eC v) ∈ Vinv := hINV v ζ
  have e1 : ratCoord q M' lam Ψ ζ (eC (Op v)) = A ζ (ratCoord q M' lam Ψ ζ (eC v)) := by
    rw [show eC (Op v) = Op (eC v) from LinearMap.congr_fun hEC v]
    exact LinearMap.congr_fun (hCOORD ζ) (eC v)
  have e2 : eInv (ratCoord q M' lam Ψ ζ (eC (Op v))) =
      ⟨A ζ (ratCoord q M' lam Ψ ζ (eC v)), hSTAB ζ _ hw⟩ := by
    rw [e1]; exact hRETR ⟨_, hSTAB ζ _ hw⟩
  have e3 : eInv (ratCoord q M' lam Ψ ζ (eC v)) = ⟨ratCoord q M' lam Ψ ζ (eC v), hw⟩ := hRETR ⟨_, hw⟩
  rw [e2, e3]
  exact hRED ζ t ⟨ratCoord q M' lam Ψ ζ (eC v), hw⟩

set_option maxHeartbeats 3200000 in

theorem phi_factor_eq
    (q : ℕ) [Fact q.Prime] (M' : ℕ) (lam : ℕ) [Fact lam.Prime]
    (k : Type) [Field k] [Algebra (GaloisField q 2) k] [IsDomain (DrinfeldCurve.CoordRing q k)]
    (Ψ : TateModule lam (Jac q M') ≃ₗ[ℤ_[lam]] (Idx q → TateModule lam (jacComp q M')))
    (eC : RationalTateModule lam (Jac q M') →ₗ[ℚ_[lam]] RationalTateModule lam (Jac q M'))
    (Vinv : Submodule ℚ_[lam] (RationalTateModule lam (jacComp q M')))
    (eInv : RationalTateModule lam (jacComp q M') →ₗ[ℚ_[lam]] ↥Vinv)
    {n : ℕ} {Y : Fin n → Type*} [∀ i, AddCommGroup (Y i)] [∀ i, Module ℚ_[lam] (Y i)]
    (red : ↥Vinv →ₗ[ℚ_[lam]] ((i : Fin n) → Y i))
    {T : Type} (c : T → Fin n)
    (Φ : (ζ : Idx q) → (t : T) →
      (Y (c t) →ₗ[ℚ_[lam]] RationalTateModule lam (AlgebraicCurve.Pic0 k (DrinfeldCurve.drinfeldFunctionField q k))))
    (Op : RationalTateModule lam (Jac q M') →ₗ[ℚ_[lam]] RationalTateModule lam (Jac q M'))
    (h : ↥(DrinfeldCurve.hSubgroup q))
    (A : Idx q → (RationalTateModule lam (jacComp q M') →ₗ[ℚ_[lam]] RationalTateModule lam (jacComp q M')))
    (B : (ζ : Idx q) → (t : T) → (Y (c t) →ₗ[ℚ_[lam]] Y (c t)))
    (hEC : eC ∘ₗ Op = Op ∘ₗ eC)
    (hCOORD : ∀ ζ : Idx q, ratCoord q M' lam Ψ ζ ∘ₗ Op = A ζ ∘ₗ ratCoord q M' lam Ψ ζ)
    (hINV : ∀ (v : RationalTateModule lam (Jac q M')) (ζ : Idx q), ratCoord q M' lam Ψ ζ (eC v) ∈ Vinv)
    (hRETR : ∀ w : ↥Vinv, eInv (w : RationalTateModule lam (jacComp q M')) = w)
    (hSTAB : ∀ (ζ : Idx q) (w : RationalTateModule lam (jacComp q M')), w ∈ Vinv → A ζ w ∈ Vinv)
    (hRED : ∀ (ζ : Idx q) (t : T) (w : ↥Vinv),
      red ⟨A ζ (w : RationalTateModule lam (jacComp q M')), hSTAB ζ w w.2⟩ (c t) = B ζ t (red w (c t)))
    (hPHI : ∀ (ζ : Idx q) (t : T),
      Φ ζ t ∘ₗ B ζ t =
        ModularCurve.rationalGaloisRep lam (AlgebraicCurve.Pic0 k (DrinfeldCurve.drinfeldFunctionField q k))
            (DrinfeldCurve.drinfeldFunctionField q k ≃ₐ[k] DrinfeldCurve.drinfeldFunctionField q k)
            (DrinfeldCurve.hFunctionFieldAction q k h) ∘ₗ Φ ζ t)
    (v : RationalTateModule lam (Jac q M')) (ζ : Idx q) (t : T) :
    Φ ζ t (red (eInv (ratCoord q M' lam Ψ ζ (eC (Op v)))) (c t)) =
      ModularCurve.rationalGaloisRep lam (AlgebraicCurve.Pic0 k (DrinfeldCurve.drinfeldFunctionField q k))
        (DrinfeldCurve.drinfeldFunctionField q k ≃ₐ[k] DrinfeldCurve.drinfeldFunctionField q k)
        (DrinfeldCurve.hFunctionFieldAction q k h) (Φ ζ t (red (eInv (ratCoord q M' lam Ψ ζ (eC v))) (c t))) := by
  rw [red_factor_eq q M' lam k Ψ eC Vinv eInv red c Φ Op h A B hEC hCOORD hINV hRETR hSTAB hRED hPHI v ζ t]
  exact LinearMap.congr_fun (hPHI ζ t) _

end LawAAsm

set_option maxHeartbeats 3200000 in

theorem solution
    (q : ℕ) [Fact q.Prime] (M' : ℕ) (lam : ℕ) [Fact lam.Prime]
    (k : Type) [Field k] [Algebra (GaloisField q 2) k] [IsDomain (DrinfeldCurve.CoordRing q k)]
    (Ψ : TateModule lam (Jac q M') ≃ₗ[ℤ_[lam]] (Idx q → TateModule lam (jacComp q M')))
    (eC : RationalTateModule lam (Jac q M') →ₗ[ℚ_[lam]] RationalTateModule lam (Jac q M'))
    (Vinv : Submodule ℚ_[lam] (RationalTateModule lam (jacComp q M')))
    (eInv : RationalTateModule lam (jacComp q M') →ₗ[ℚ_[lam]] ↥Vinv)
    {n : ℕ} {Y : Fin n → Type*} [∀ i, AddCommGroup (Y i)] [∀ i, Module ℚ_[lam] (Y i)]
    (red : ↥Vinv →ₗ[ℚ_[lam]] ((i : Fin n) → Y i))
    {T : Type} (c : T → Fin n)
    (Φ : (ζ : Idx q) → (t : T) →
      (Y (c t) →ₗ[ℚ_[lam]] RationalTateModule lam (AlgebraicCurve.Pic0 k (DrinfeldCurve.drinfeldFunctionField q k))))
    (Op : RationalTateModule lam (Jac q M') →ₗ[ℚ_[lam]] RationalTateModule lam (Jac q M'))
    (h : ↥(DrinfeldCurve.hSubgroup q))
    (A : Idx q → (RationalTateModule lam (jacComp q M') →ₗ[ℚ_[lam]] RationalTateModule lam (jacComp q M')))
    (B : (ζ : Idx q) → (t : T) → (Y (c t) →ₗ[ℚ_[lam]] Y (c t)))
    (hEC : eC ∘ₗ Op = Op ∘ₗ eC)
    (hCOORD : ∀ ζ : Idx q, ratCoord q M' lam Ψ ζ ∘ₗ Op = A ζ ∘ₗ ratCoord q M' lam Ψ ζ)
    (hINV : ∀ (v : RationalTateModule lam (Jac q M')) (ζ : Idx q), ratCoord q M' lam Ψ ζ (eC v) ∈ Vinv)
    (hRETR : ∀ w : ↥Vinv, eInv (w : RationalTateModule lam (jacComp q M')) = w)
    (hSTAB : ∀ (ζ : Idx q) (w : RationalTateModule lam (jacComp q M')), w ∈ Vinv → A ζ w ∈ Vinv)
    (hRED : ∀ (ζ : Idx q) (t : T) (w : ↥Vinv),
      red ⟨A ζ (w : RationalTateModule lam (jacComp q M')), hSTAB ζ w w.2⟩ (c t) = B ζ t (red w (c t)))
    (hPHI : ∀ (ζ : Idx q) (t : T),
      Φ ζ t ∘ₗ B ζ t =
        ModularCurve.rationalGaloisRep lam (AlgebraicCurve.Pic0 k (DrinfeldCurve.drinfeldFunctionField q k))
            (DrinfeldCurve.drinfeldFunctionField q k ≃ₐ[k] DrinfeldCurve.drinfeldFunctionField q k)
            (DrinfeldCurve.hFunctionFieldAction q k h) ∘ₗ Φ ζ t) :
    cuspidalSpecialization q M' lam k Ψ eC Vinv eInv red c Φ ∘ₗ Op =
      DrinfeldCurve.tateProdRep q k lam ℚ_[lam] (Idx q × T) h ∘ₗ
        cuspidalSpecialization q M' lam k Ψ eC Vinv eInv red c Φ := by
  refine LinearMap.ext fun v => ?_
  refine funext fun p => ?_
  obtain ⟨ζ, t⟩ := p
  rw [LinearMap.comp_apply, LinearMap.comp_apply, DrinfeldCurve.tateProdRep_apply,
    cuspidalSpecialization_apply, cuspidalSpecialization_apply, LawAAsm.tateRep_one_tmul,
    LawAAsm.phi_factor_eq q M' lam k Ψ eC Vinv eInv red c Φ Op h A B hEC hCOORD hINV hRETR hSTAB hRED hPHI v ζ t]
