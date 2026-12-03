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
namespace P2MW.S_PDivisibleGroup_exists_moduleEnd_tateModule_apply_eq_pointsMkAdd_comp_of_comp_transition_eq

set_option autoImplicit false
set_option maxHeartbeats 800000
set_option synthInstance.maxHeartbeats 80000
set_option Elab.async false

theorem solution
    (p : ℕ) [Fact p.Prime] {O : Type} [CommRing O] {L : Type} [CommRing L] [Algebra O L]
    {h : ℕ} (G : PDivisibleGroup O p h)
    (u : ∀ v : ℕ, G.level v →ₐc[O] G.level v)
    (hu : ∀ v : ℕ, (G.transition v).comp (u (v + 1)) = (u v).comp (G.transition v)) :
    ∃ U : Module.End ℤ_[p] (TateModule p (G.Points L)),
      ∀ (x : TateModule p (G.Points L)) (n w : ℕ) (f : G.Point L w),
        G.pointsMkAdd L w (Additive.ofMul f) = (x : ℕ → G.Points L) n →
        ((U x : TateModule p (G.Points L)) : ℕ → G.Points L) n =
          G.pointsMkAdd L w (Additive.ofMul (PDivisibleGroup.Point.ofAlgHom
            ((PDivisibleGroup.Point.toAlgHom f).comp (u w : G.level w →ₐ[O] G.level w)))) := by
  classical

  let uPt : ∀ v : ℕ, G.Point L v →* G.Point L v := fun v => PDivisibleGroup.Hopf.convCompMonoidHom L (u v)
  have huPt : ∀ (v : ℕ) (x : G.Point L v), uPt v x =
      PDivisibleGroup.Point.ofAlgHom ((PDivisibleGroup.Point.toAlgHom x).comp (u v : G.level v →ₐ[O] G.level v)) :=
    fun v x => rfl

  have hincl : ∀ (v : ℕ) (x : G.Point L v), uPt (v + 1) (G.pointIncl L v x) = G.pointIncl L v (uPt v x) := by
    intro v x
    refine PDivisibleGroup.Point.ext fun a => ?_
    rw [huPt, huPt, PDivisibleGroup.Point.toAlgHom_ofAlgHom, PDivisibleGroup.toAlgHom_pointIncl,
      PDivisibleGroup.toAlgHom_pointIncl, PDivisibleGroup.Point.toAlgHom_ofAlgHom, AlgHom.comp_apply, AlgHom.comp_apply,
      AlgHom.comp_apply, AlgHom.comp_apply]
    exact congrArg (PDivisibleGroup.Point.toAlgHom x) (DFunLike.congr_fun (hu v) a)
  have hinclLE : ∀ {v w : ℕ} (hvw : v ≤ w) (x : G.Point L v),
      uPt w (G.pointInclLE L hvw x) = G.pointInclLE L hvw (uPt v x) := by
    intro v w hvw x
    induction hvw with
    | refl => rw [G.pointInclLE_self, G.pointInclLE_self]
    | step hle ih => rw [G.pointInclLE_succ hle, G.pointInclLE_succ hle, hincl, ih]

  let uPts : G.Points L →+ G.Points L :=
    AddCommGroup.DirectLimit.map (G := fun v => Additive (G.Point L v)) (G' := fun v => Additive (G.Point L v))
      (f := fun v w hvw => G.pointsDirectedSystemMap v w hvw)
      (f' := fun v w hvw => G.pointsDirectedSystemMap v w hvw)
      (fun v => MonoidHom.toAdditive (uPt v))
      (fun _ _ hvw => AddMonoidHom.ext fun x => congrArg Additive.ofMul (hinclLE hvw (Additive.toMul x)))
  have huPts : ∀ (v : ℕ) (x : G.Point L v),
      uPts (G.pointsMkAdd L v (Additive.ofMul x)) = G.pointsMkAdd L v (Additive.ofMul (uPt v x)) := fun v x =>
    AddCommGroup.DirectLimit.map_apply_of (G := fun v => Additive (G.Point L v)) (G' := fun v => Additive (G.Point L v))
      (f := fun v w hvw => G.pointsDirectedSystemMap v w hvw)
      (f' := fun v w hvw => G.pointsDirectedSystemMap v w hvw)
      (fun v => MonoidHom.toAdditive (uPt v)) _ (Additive.ofMul x)

  let Ufun : TateModule p (G.Points L) → TateModule p (G.Points L) := fun x =>
    ⟨fun n => uPts ((x : ℕ → G.Points L) n), fun n =>
      ⟨by rw [← map_zsmul, TateModule.torsion, map_zero], by rw [← map_zsmul, TateModule.compat]⟩⟩
  have hUfun : ∀ (x : TateModule p (G.Points L)) (n : ℕ),
      ((Ufun x : TateModule p (G.Points L)) : ℕ → G.Points L) n = uPts ((x : ℕ → G.Points L) n) := fun x n => rfl
  let U : Module.End ℤ_[p] (TateModule p (G.Points L)) :=
    { toFun := Ufun
      map_add' := fun x y => Subtype.ext (funext fun n => by
        rw [hUfun, TateModule.coe_add, Pi.add_apply, map_add, TateModule.coe_add, Pi.add_apply, hUfun, hUfun])
      map_smul' := fun a x => Subtype.ext (funext fun n => by
        rw [hUfun, TateModule.smul_apply, map_zsmul, RingHom.id_apply, TateModule.smul_apply, hUfun]) }
  refine ⟨U, fun x n w f hf => ?_⟩
  change uPts ((x : ℕ → G.Points L) n) = _
  rw [← hf, huPts, huPt]
