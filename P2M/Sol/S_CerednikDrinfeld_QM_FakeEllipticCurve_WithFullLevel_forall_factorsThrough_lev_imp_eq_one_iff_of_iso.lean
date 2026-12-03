import Definitions.Def_CerednikDrinfeld_QMFineModuli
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
namespace P2MW.S_CerednikDrinfeld_QM_FakeEllipticCurve_WithFullLevel_forall_factorsThrough_lev_imp_eq_one_iff_of_iso

set_option autoImplicit false

open CategoryTheory AlgebraicGeometry NeronModelInfra GoodReductionJacobian QuaternionAlgebra CerednikDrinfeld CerednikDrinfeld.QM
open scoped Quaternion

universe u

theorem solution
    {a b : ℚ} {Λ : Submodule ℤ ℍ[ℚ, a, b]} {N m : ℕ} {S : Type u} [CommRing S]
    (u u' : FakeEllipticCurve.WithFullLevel Λ N m S) (h : FakeEllipticCurve.WithFullLevel.Iso u u')
    (k : Type u) [Field k] [IsAlgClosed k] (sk : S →+* k) (L₀ : Submodule ℤ ℍ[ℚ, a, b]) (n : ℕ) :
    (∀ x : ↥Λ, (x : ℍ[ℚ, a, b]) ∈ L₀ →
        FactorsThrough u.1.lev
          (pushPt (u.1.act x) (u.1.act_over x)
            (nsmulPt u.1.L (geomPoint k sk) n (FakeEllipticCurve.sectionAt u.2.P k sk))) →
        pushPt (u.1.act x) (u.1.act_over x)
            (nsmulPt u.1.L (geomPoint k sk) n (FakeEllipticCurve.sectionAt u.2.P k sk)) = u.1.L.one (geomPoint k sk)) ↔
    (∀ x : ↥Λ, (x : ℍ[ℚ, a, b]) ∈ L₀ →
        FactorsThrough u'.1.lev
          (pushPt (u'.1.act x) (u'.1.act_over x)
            (nsmulPt u'.1.L (geomPoint k sk) n (FakeEllipticCurve.sectionAt u'.2.P k sk))) →
        pushPt (u'.1.act x) (u'.1.act_over x)
            (nsmulPt u'.1.L (geomPoint k sk) n (FakeEllipticCurve.sectionAt u'.2.P k sk)) = u'.1.L.one (geomPoint k sk)) := by
  obtain ⟨e, he, hmul, hact, hlev, hP⟩ := h

  set t := geomPoint k sk with ht
  let F : SchemeHomOver t u.1.f → SchemeHomOver t u'.1.f := fun Q => mapPt e.hom he Q
  have F_inj : Function.Injective F := by
    intro Q Q' hQ
    apply Subtype.ext
    have := congrArg Subtype.val hQ
    simp only [F, mapPt_coe] at this
    exact (cancel_mono e.hom).mp this
  have F_mul : ∀ Q Q', F (u.1.L.mul t Q Q') = u'.1.L.mul t (F Q) (F Q') := fun Q Q' => hmul t Q Q'
  have F_one : F (u.1.L.one t) = u'.1.L.one t := by
    have hy : u'.1.L.mul t (F (u.1.L.one t)) (F (u.1.L.one t)) = F (u.1.L.one t) := by
      rw [← F_mul, u.1.L.one_mul]
    calc F (u.1.L.one t)
        = u'.1.L.mul t (u'.1.L.one t) (F (u.1.L.one t)) := (u'.1.L.one_mul t _).symm
      _ = u'.1.L.mul t (u'.1.L.mul t (u'.1.L.inv t (F (u.1.L.one t))) (F (u.1.L.one t))) (F (u.1.L.one t)) := by
          rw [u'.1.L.inv_mul_cancel]
      _ = u'.1.L.mul t (u'.1.L.inv t (F (u.1.L.one t))) (u'.1.L.mul t (F (u.1.L.one t)) (F (u.1.L.one t))) := by
          rw [u'.1.L.mul_assoc]
      _ = u'.1.L.one t := by rw [hy, u'.1.L.inv_mul_cancel]
  have F_nsmul : ∀ (j : ℕ) Q, F (nsmulPt u.1.L t j Q) = nsmulPt u'.1.L t j (F Q) := by
    intro j Q
    induction j with
    | zero => exact F_one
    | succ j ih =>
      show F (u.1.L.mul t (nsmulPt u.1.L t j Q) Q) = u'.1.L.mul t (nsmulPt u'.1.L t j (F Q)) (F Q)
      rw [F_mul, ih]
  have F_act : ∀ (x : ↥Λ) Q, F (pushPt (u.1.act x) (u.1.act_over x) Q) = pushPt (u'.1.act x) (u'.1.act_over x) (F Q) := by
    intro x Q
    apply Subtype.ext
    simp only [F, pushPt, mapPt_coe, Category.assoc, hact x]
  have F_sec : F (FakeEllipticCurve.sectionAt u.2.P k sk) = FakeEllipticCurve.sectionAt u'.2.P k sk := by
    apply Subtype.ext
    have hP1 : (u.2.P).1 ≫ e.hom = (u'.2.P).1 := by
      have := congrArg Subtype.val hP; simpa only [mapPt_coe] using this
    simp only [F, mapPt_coe, FakeEllipticCurve.sectionAt, schemeHomOverComp_coe, Category.assoc, hP1]

  have key : ∀ x : ↥Λ,
      F (pushPt (u.1.act x) (u.1.act_over x)
          (nsmulPt u.1.L t n (FakeEllipticCurve.sectionAt u.2.P k sk))) =
        pushPt (u'.1.act x) (u'.1.act_over x)
          (nsmulPt u'.1.L t n (FakeEllipticCurve.sectionAt u'.2.P k sk)) := by
    intro x; rw [F_act, F_nsmul, F_sec]
  constructor
  · intro H x hx hfac
    have hfac' := (hlev t _).mpr ((key x).symm ▸ hfac)
    have := H x hx hfac'
    rw [← key x, this, F_one]
  · intro H x hx hfac
    have hfac' : FactorsThrough u'.1.lev (F (pushPt (u.1.act x) (u.1.act_over x)
        (nsmulPt u.1.L t n (FakeEllipticCurve.sectionAt u.2.P k sk)))) := (hlev t _).mp hfac
    rw [key x] at hfac'
    have := H x hx hfac'
    apply F_inj
    rw [key x, this, F_one]
