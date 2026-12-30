module
public import Definitions.Def_DrinfeldCurve_FunctionField
import Lean.Compiler.LCNF.Main
import Lean.Elab.AssertExists
import Lean.Elab.BinderPredicates
import Lean.Elab.BuiltinCommand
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
import Lean.Elab.BuiltinTerm
import Lean.Elab.CheckTactic
import Lean.Elab.Command.WithWeakNamespace
import Lean.Elab.ConfigEval.Builtins
import Lean.Elab.Declaration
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
import Lean.Elab.Tactic.Calc
import Lean.Elab.Tactic.Cbv
import Lean.Elab.Tactic.CbvSimproc
import Lean.Elab.Tactic.Classical
import Lean.Elab.Tactic.Congr
import Lean.Elab.Tactic.Conv.Cbv
import Lean.Elab.Tactic.Conv.Change
import Lean.Elab.Tactic.Conv.Congr
import Lean.Elab.Tactic.Conv.Delta
import Lean.Elab.Tactic.Conv.Lets
import Lean.Elab.Tactic.Conv.Pattern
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
import Lean.Elab.Tactic.Ext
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
import Lean.Elab.Tactic.Omega.Frontend
import Lean.Elab.Tactic.RCases
import Lean.Elab.Tactic.Repeat
import Lean.Elab.Tactic.Rewrites
import Lean.Elab.Tactic.Rfl
import Lean.Elab.Tactic.Show
import Lean.Elab.Tactic.ShowTerm
import Lean.Elab.Tactic.SimpArith
import Lean.Elab.Tactic.Simpa
import Lean.Elab.Tactic.Simproc
import Lean.Elab.Tactic.SolveByElim
import Lean.Elab.Tactic.Symm
import Lean.Elab.Time
import Lean.Compiler.LCNF.CompilerM
import Lean.Elab.BuiltinDo.Basic
import Lean.Elab.BuiltinDo.Forward
import Lean.Elab.Calc
import Lean.Elab.MutualDef
import Lean.Elab.MutualInductive
import Lean.Elab.Notation
import Lean.Elab.StructInstHint
import Lean.Elab.Tactic.BVDecide.BVCheck
import Lean.Elab.Tactic.Change
import Lean.Elab.Tactic.Conv.Simp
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
import Lean.Elab.Tactic.Induction
import Lean.Elab.Tactic.Lets
import Lean.Elab.Tactic.Omega.Core
import Lean.Elab.Tactic.Unfold
import Lean.Linter.MissingDocs
import Lean.Meta.CheckTactic
import Lean.Meta.Tactic
import Lean.Meta.Tactic.Cbv.CbvSimproc
import Lean.Server.CodeActions.Attr
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_DrinfeldCurve_exists_ringEquiv_drinfeldFunctionField_algebraMap_eq_and_hFunctionFieldAction_eq_of_algEquiv

set_option autoImplicit false

open MvPolynomial

namespace DrinfeldPhi

open DrinfeldCurve

variable (q : ℕ) {k k' : Type} [Field k] [Field k']

private theorem mapEquiv_drinfeldPoly_sub_one (e : k ≃+* k') :
    MvPolynomial.mapEquiv (Fin 2) e (drinfeldPoly q k - 1) = drinfeldPoly q k' - 1 := by
  simp [MvPolynomial.mapEquiv_apply, drinfeldPoly, map_mul, map_pow, MvPolynomial.map_X, map_one]

private theorem drinfeldIdeal_eq_map (e : k ≃+* k') :
    drinfeldIdeal q k' = (drinfeldIdeal q k).map (MvPolynomial.mapEquiv (Fin 2) e : MvPolynomial (Fin 2) k →+* MvPolynomial (Fin 2) k') := by
  rw [drinfeldIdeal, drinfeldIdeal, Ideal.map_span, Set.image_singleton]
  congr 2
  exact (mapEquiv_drinfeldPoly_sub_one q e).symm

private noncomputable def coordEquiv (e : k ≃+* k') : CoordRing q k ≃+* CoordRing q k' :=
  Ideal.quotientEquiv (drinfeldIdeal q k) (drinfeldIdeal q k') (MvPolynomial.mapEquiv (Fin 2) e)
    (drinfeldIdeal_eq_map q e)

private theorem coordEquiv_mk (e : k ≃+* k') (p : MvPolynomial (Fin 2) k) :
    coordEquiv q e (DrinfeldCurve.mk q k p) = DrinfeldCurve.mk q k' (MvPolynomial.map (e : k →+* k') p) := by
  show Ideal.quotientEquiv _ _ _ _ (Ideal.Quotient.mk (drinfeldIdeal q k) p) = Ideal.Quotient.mk (drinfeldIdeal q k') _
  rw [Ideal.quotientEquiv_mk]
  rfl

private theorem coordEquiv_algebraMap (e : k ≃+* k') (a : k) :
    coordEquiv q e (algebraMap k (CoordRing q k) a) = algebraMap k' (CoordRing q k') (e a) := by
  have h1 : algebraMap k (CoordRing q k) a = DrinfeldCurve.mk q k (C a) := by
    rw [← MvPolynomial.algebraMap_eq]; rfl
  have h2 : algebraMap k' (CoordRing q k') (e a) = DrinfeldCurve.mk q k' (C (e a)) := by
    rw [← MvPolynomial.algebraMap_eq]; rfl
  rw [h1, h2, coordEquiv_mk, MvPolynomial.map_C]
  rfl

private theorem coordEquiv_x (e : k ≃+* k') : coordEquiv q e (DrinfeldCurve.x q k) = DrinfeldCurve.x q k' := by
  rw [DrinfeldCurve.x, DrinfeldCurve.x, coordEquiv_mk, MvPolynomial.map_X]

private theorem coordEquiv_y (e : k ≃+* k') : coordEquiv q e (DrinfeldCurve.y q k) = DrinfeldCurve.y q k' := by
  rw [DrinfeldCurve.y, DrinfeldCurve.y, coordEquiv_mk, MvPolynomial.map_X]

section Action

variable [Fact q.Prime] [Algebra (GaloisField q 2) k] [Algebra (GaloisField q 2) k']

private theorem algEquiv_ofZMod (e : k ≃ₐ[GaloisField q 2] k') (a : ZMod q) : e (ofZMod q k a) = ofZMod q k' a := by
  show e (algebraMap (GaloisField q 2) k (algebraMap (ZMod q) (GaloisField q 2) a)) =
    algebraMap (GaloisField q 2) k' (algebraMap (ZMod q) (GaloisField q 2) a)
  exact e.commutes _

private theorem algEquiv_scalarOf (e : k ≃ₐ[GaloisField q 2] k') (ζ : (GaloisField q 2)ˣ) :
    e (scalarOf q k ζ) = scalarOf q k' ζ :=
  e.commutes _

private theorem map_substPoly (e : k ≃ₐ[GaloisField q 2] k') (g : Matrix (Fin 2) (Fin 2) (ZMod q)) (p : MvPolynomial (Fin 2) k) :
    MvPolynomial.map (e : k →+* k') (substPoly q k g p) = substPoly q k' g (MvPolynomial.map (e : k →+* k') p) := by

  have key : (MvPolynomial.map (e : k →+* k')).comp (substPoly q k g : MvPolynomial (Fin 2) k →+* MvPolynomial (Fin 2) k) =
      (substPoly q k' g : MvPolynomial (Fin 2) k' →+* MvPolynomial (Fin 2) k').comp (MvPolynomial.map (e : k →+* k')) := by
    apply MvPolynomial.ringHom_ext
    · intro a
      simp only [RingHom.comp_apply, RingHom.coe_coe, MvPolynomial.algHom_C, MvPolynomial.algebraMap_eq,
        MvPolynomial.map_C]
    · intro j
      simp only [RingHom.comp_apply, RingHom.coe_coe, substPoly_X, map_sum, map_mul,
        MvPolynomial.map_C, MvPolynomial.map_X, RingHom.coe_coe]
      refine Finset.sum_congr rfl fun i _ => ?_
      rw [algEquiv_ofZMod]
  exact RingHom.congr_fun key p

private theorem map_scalePoly (e : k ≃ₐ[GaloisField q 2] k') (ζ : (GaloisField q 2)ˣ) (p : MvPolynomial (Fin 2) k) :
    MvPolynomial.map (e : k →+* k') (scalePoly k (scalarOf q k ζ) p) =
      scalePoly k' (scalarOf q k' ζ) (MvPolynomial.map (e : k →+* k') p) := by
  have key : (MvPolynomial.map (e : k →+* k')).comp (scalePoly k (scalarOf q k ζ) : MvPolynomial (Fin 2) k →+* MvPolynomial (Fin 2) k) =
      (scalePoly k' (scalarOf q k' ζ) : MvPolynomial (Fin 2) k' →+* MvPolynomial (Fin 2) k').comp (MvPolynomial.map (e : k →+* k')) := by
    apply MvPolynomial.ringHom_ext
    · intro a
      simp only [RingHom.comp_apply, RingHom.coe_coe, MvPolynomial.algHom_C, MvPolynomial.algebraMap_eq,
        MvPolynomial.map_C]
    · intro j
      simp only [RingHom.comp_apply, RingHom.coe_coe, MvPolynomial.map_X, scalePoly_X, map_mul,
        MvPolynomial.map_C, MvPolynomial.map_X]
      rw [algEquiv_scalarOf]
  exact RingHom.congr_fun key p

private theorem coordEquiv_hAction (e : k ≃ₐ[GaloisField q 2] k') (h : hSubgroup q) (a : CoordRing q k) :
    coordEquiv q (e : k ≃+* k') (hAction q k h a) = hAction q k' h (coordEquiv q (e : k ≃+* k') a) := by
  obtain ⟨p, rfl⟩ := DrinfeldCurve.mk_surjective q k a
  rw [hAction_mk, coordEquiv_mk, coordEquiv_mk, hAction_mk]
  congr 1
  rw [show ((e : k ≃+* k') : k →+* k') = ((e : k →+* k')) from rfl, map_scalePoly, map_substPoly]

end Action

end DrinfeldPhi

open DrinfeldCurve

theorem solution
    (q : ℕ) [Fact q.Prime]
    (k : Type) [Field k] [Algebra (GaloisField q 2) k] [IsDomain (DrinfeldCurve.CoordRing q k)]
    (k' : Type) [Field k'] [Algebra (GaloisField q 2) k'] [IsDomain (DrinfeldCurve.CoordRing q k')]
    (e : k ≃ₐ[GaloisField q 2] k') :
    ∃ φ : drinfeldFunctionField q k ≃+* drinfeldFunctionField q k',
      (∀ a : k, φ (algebraMap k (drinfeldFunctionField q k) a) = algebraMap k' (drinfeldFunctionField q k') (e a)) ∧
      φ (algebraMap (CoordRing q k) (drinfeldFunctionField q k) (DrinfeldCurve.x q k)) =
        algebraMap (CoordRing q k') (drinfeldFunctionField q k') (DrinfeldCurve.x q k') ∧
      φ (algebraMap (CoordRing q k) (drinfeldFunctionField q k) (DrinfeldCurve.y q k)) =
        algebraMap (CoordRing q k') (drinfeldFunctionField q k') (DrinfeldCurve.y q k') ∧
      (∀ (h : hSubgroup q) (f : drinfeldFunctionField q k),
        φ (hFunctionFieldAction q k h f) = hFunctionFieldAction q k' h (φ f)) := by
  classical
  set ψ : CoordRing q k ≃+* CoordRing q k' := DrinfeldPhi.coordEquiv q (e : k ≃+* k') with hψ
  let φ : drinfeldFunctionField q k ≃+* drinfeldFunctionField q k' := IsFractionRing.ringEquivOfRingEquiv ψ
  have hφ : ∀ a : CoordRing q k, φ (algebraMap (CoordRing q k) (drinfeldFunctionField q k) a) =
      algebraMap (CoordRing q k') (drinfeldFunctionField q k') (ψ a) :=
    fun a => IsFractionRing.ringEquivOfRingEquiv_algebraMap ψ a
  refine ⟨φ, fun a => ?_, ?_, ?_, fun h => ?_⟩
  · rw [IsScalarTower.algebraMap_apply k (CoordRing q k) (drinfeldFunctionField q k) a, hφ,
      hψ, DrinfeldPhi.coordEquiv_algebraMap,
      ← IsScalarTower.algebraMap_apply k' (CoordRing q k') (drinfeldFunctionField q k')]
    rfl
  · rw [hφ, hψ, DrinfeldPhi.coordEquiv_x]
  · rw [hφ, hψ, DrinfeldPhi.coordEquiv_y]
  ·
    have key : ((φ : drinfeldFunctionField q k ≃+* drinfeldFunctionField q k') :
          drinfeldFunctionField q k →+* drinfeldFunctionField q k').comp
          ((hFunctionFieldAction q k h : drinfeldFunctionField q k ≃ₐ[k] drinfeldFunctionField q k) :
            drinfeldFunctionField q k →+* drinfeldFunctionField q k) =
        ((hFunctionFieldAction q k' h : drinfeldFunctionField q k' ≃ₐ[k'] drinfeldFunctionField q k') :
            drinfeldFunctionField q k' →+* drinfeldFunctionField q k').comp
          ((φ : drinfeldFunctionField q k ≃+* drinfeldFunctionField q k') :
            drinfeldFunctionField q k →+* drinfeldFunctionField q k') := by
      apply IsLocalization.ringHom_ext (nonZeroDivisors (CoordRing q k))
      ext a
      simp only [RingHom.comp_apply, RingHom.coe_coe]
      rw [hFunctionFieldAction_algebraMap, hφ, hφ, hFunctionFieldAction_algebraMap, hψ, DrinfeldPhi.coordEquiv_hAction]
    intro f
    exact RingHom.congr_fun key f
