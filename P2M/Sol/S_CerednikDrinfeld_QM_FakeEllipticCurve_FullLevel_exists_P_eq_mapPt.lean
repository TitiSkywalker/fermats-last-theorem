import Mathlib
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
namespace P2MW.S_CerednikDrinfeld_QM_FakeEllipticCurve_FullLevel_exists_P_eq_mapPt

set_option autoImplicit false

universe u

open scoped TensorProduct Quaternion NumberField
open CategoryTheory AlgebraicGeometry QuaternionAlgebra CerednikDrinfeld CerednikDrinfeld.QM NeronModelInfra

namespace L2cBody

open CerednikDrinfeld.QM CerednikDrinfeld.QM.FakeEllipticCurve

variable {S : Type u} [CommRing S] {A A' : Scheme.{u}}
  {f : A ⟶ Spec (CommRingCat.of S)} {f' : A' ⟶ Spec (CommRingCat.of S)}

theorem mapPt_injective (e : A ≅ A') (he : e.hom ≫ f' = f) {T : Scheme.{u}} {t : T ⟶ Spec (CommRingCat.of S)}
    {P Q : SchemeHomOver t f} (h : mapPt e.hom he P = mapPt e.hom he Q) : P = Q := by
  apply Subtype.ext
  have := congrArg Subtype.val h
  simp only [mapPt_coe] at this
  exact (cancel_mono e.hom).mp this

theorem mapPt_mapPt_inv (e : A ≅ A') (he : e.hom ≫ f' = f) (he' : e.inv ≫ f = f') {T : Scheme.{u}}
    {t : T ⟶ Spec (CommRingCat.of S)} (Q : SchemeHomOver t f') : mapPt e.hom he (mapPt e.inv he' Q) = Q := by
  apply Subtype.ext
  simp only [mapPt_coe, Category.assoc, Iso.inv_hom_id, Category.comp_id]

theorem mapPt_sectionAt (e : A ≅ A') (he : e.hom ≫ f' = f)
    (P : SchemeHomOver (𝟙 (Spec (CommRingCat.of S))) f) (k : Type u) [Field k] (sk : S →+* k) :
    mapPt e.hom he (sectionAt P k sk) = sectionAt (mapPt e.hom he P) k sk := by
  apply Subtype.ext
  simp only [mapPt_coe, sectionAt, GoodReductionJacobian.schemeHomOverComp_coe, Category.assoc]

theorem mapPt_pushPt (e : A ≅ A') (he : e.hom ≫ f' = f) {T : Scheme.{u}} {t : T ⟶ Spec (CommRingCat.of S)}
    (φ : A ⟶ A) (hφ : φ ≫ f = f) (φ' : A' ⟶ A') (hφ' : φ' ≫ f' = f') (hcomm : φ ≫ e.hom = e.hom ≫ φ')
    (Q : SchemeHomOver t f) :
    mapPt e.hom he (pushPt φ hφ Q) = pushPt φ' hφ' (mapPt e.hom he Q) := by
  apply Subtype.ext
  simp only [mapPt_coe, Category.assoc, hcomm]

variable {a b : ℚ} {Λ : Submodule ℤ ℍ[ℚ, a, b]} {N N' : ℕ}

theorem mapPt_one (E : FakeEllipticCurve Λ N S) (E' : FakeEllipticCurve Λ N' S)
    (e : E.A ≅ E'.A) (he : e.hom ≫ E'.f = E.f)
    (hmul : ∀ {T : Scheme.{u}} (t : T ⟶ Spec (CommRingCat.of S)) (P Q : SchemeHomOver t E.f),
      mapPt e.hom he (E.L.mul t P Q) = E'.L.mul t (mapPt e.hom he P) (mapPt e.hom he Q))
    {T : Scheme.{u}} (t : T ⟶ Spec (CommRingCat.of S)) :
    mapPt e.hom he (E.L.one t) = E'.L.one t := by
  have h := hmul t (E.L.one t) (E.L.one t)
  rw [E.L.one_mul] at h
  set x := mapPt e.hom he (E.L.one t) with hx
  calc x = E'.L.mul t (E'.L.one t) x := (E'.L.one_mul t x).symm
    _ = E'.L.mul t (E'.L.mul t (E'.L.inv t x) x) x := by rw [E'.L.inv_mul_cancel]
    _ = E'.L.mul t (E'.L.inv t x) (E'.L.mul t x x) := E'.L.mul_assoc t _ _ _
    _ = E'.L.mul t (E'.L.inv t x) x := by rw [← h]
    _ = E'.L.one t := E'.L.inv_mul_cancel t x

theorem mapPt_nsmulPt (E : FakeEllipticCurve Λ N S) (E' : FakeEllipticCurve Λ N' S)
    (e : E.A ≅ E'.A) (he : e.hom ≫ E'.f = E.f)
    (hmul : ∀ {T : Scheme.{u}} (t : T ⟶ Spec (CommRingCat.of S)) (P Q : SchemeHomOver t E.f),
      mapPt e.hom he (E.L.mul t P Q) = E'.L.mul t (mapPt e.hom he P) (mapPt e.hom he Q))
    {T : Scheme.{u}} (t : T ⟶ Spec (CommRingCat.of S)) (n : ℕ) (P : SchemeHomOver t E.f) :
    mapPt e.hom he (nsmulPt E.L t n P) = nsmulPt E'.L t n (mapPt e.hom he P) := by
  induction n with
  | zero => exact mapPt_one E E' e he hmul t
  | succ n ih =>
    show mapPt e.hom he (E.L.mul t (nsmulPt E.L t n P) P) =
      E'.L.mul t (nsmulPt E'.L t n (mapPt e.hom he P)) (mapPt e.hom he P)
    rw [hmul, ih]

end L2cBody

open L2cBody in
theorem solution
    {a b : ℚ} {Λ : Submodule ℤ ℍ[ℚ, a, b]} {N N' : ℕ} {S : Type u} [CommRing S] {m : ℕ}
    (E : FakeEllipticCurve Λ N S) (E' : FakeEllipticCurve Λ N' S)
    (e : E.A ≅ E'.A) (he : e.hom ≫ E'.f = E.f)
    (hmul : ∀ {T : Scheme.{u}} (t : T ⟶ Spec (CommRingCat.of S)) (P Q : SchemeHomOver t E.f),
      mapPt e.hom he (E.L.mul t P Q) = E'.L.mul t (mapPt e.hom he P) (mapPt e.hom he Q))
    (hact : ∀ x : ↥Λ, E.act x ≫ e.hom = e.hom ≫ E'.act x)
    (P : E.FullLevel m) :
    ∃ P' : E'.FullLevel m, P'.P = mapPt e.hom he P.P := by
  have he' : e.inv ≫ E.f = E'.f := by rw [← he, Iso.inv_hom_id_assoc]
  refine ⟨⟨mapPt e.hom he P.P, ?_, ?_, ?_⟩, rfl⟩
  · rw [← mapPt_nsmulPt E E' e he hmul, P.torsion, mapPt_one E E' e he hmul]
  · intro k _ _ sk Q' hQ'
    obtain ⟨x, hx⟩ := P.generates k sk (mapPt e.inv he' Q') (by
      apply mapPt_injective e he
      rw [mapPt_nsmulPt E E' e he hmul, mapPt_mapPt_inv, hQ', mapPt_one E E' e he hmul])
    refine ⟨x, ?_⟩
    rw [← mapPt_sectionAt, ← mapPt_pushPt e he (E.act x) (E.act_over x) (E'.act x) (E'.act_over x) (hact x),
      hx, mapPt_mapPt_inv]
  · intro k _ _ sk x
    rw [← P.annihilator k sk x, ← mapPt_sectionAt,
      ← mapPt_pushPt e he (E.act x) (E.act_over x) (E'.act x) (E'.act_over x) (hact x),
      ← mapPt_one E E' e he hmul (geomPoint k sk)]
    exact ⟨fun h => mapPt_injective e he h, fun h => by rw [h]⟩
