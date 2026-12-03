import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Order.Category.OmegaCompletePartialOrder
import Mathlib.Tactic.Polynomial.Basic
import Mathlib
import Definitions.Def_CerednikDrinfeld_QMModuliProps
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
namespace P2MW.S_CerednikDrinfeld_QM_FakeEllipticCurve_isLevelIsogeny_of_isLevelIsogeny_of_iso

set_option autoImplicit false

open scoped TensorProduct Quaternion NumberField
open CategoryTheory AlgebraicGeometry QuaternionAlgebra CerednikDrinfeld CerednikDrinfeld.QM NeronModelInfra

theorem solution
    {a b : ℚ} {Λ : Submodule ℤ ℍ[ℚ, a, b]} {N : ℕ} {S : Type} [CommRing S] (ℓ : ℕ)
    (u : FakeEllipticCurve.WithExtraLevel Λ N ℓ S) (d D : FakeEllipticCurve Λ N S)
    (hd : FakeEllipticCurve.IsLevelIsogeny ℓ u d) (h : FakeEllipticCurve.Iso d D) :
    FakeEllipticCurve.IsLevelIsogeny ℓ u D := by
  obtain ⟨e, he, hmul_e, hact_e, hlev_e⟩ := h
  obtain ⟨φ, hφ, ψ, hψ, hmulφ, hmulψ, hactφ, hactψ, hℓ, hker, hlev⟩ := hd
  have he' : e.inv ≫ d.f = D.f := by rw [Iso.inv_comp_eq, he]
  have hφ' : (φ ≫ e.hom) ≫ D.f = u.1.f := by rw [Category.assoc, he, hφ]
  have hψ' : (e.inv ≫ ψ) ≫ u.1.f = D.f := by rw [Category.assoc, hψ, he']
  have hmap : ∀ {T : Scheme.{0}} (t : T ⟶ Spec (CommRingCat.of S)) (P : SchemeHomOver t u.1.f),
      mapPt (φ ≫ e.hom) hφ' P = mapPt e.hom he (mapPt φ hφ P) :=
    fun t P => Subtype.ext (by simp only [mapPt_coe, Category.assoc])
  have hmap' : ∀ {T : Scheme.{0}} (t : T ⟶ Spec (CommRingCat.of S)) (P : SchemeHomOver t D.f),
      mapPt (e.inv ≫ ψ) hψ' P = mapPt ψ hψ (mapPt e.inv he' P) :=
    fun t P => Subtype.ext (by simp only [mapPt_coe, Category.assoc])
  have hinvhom : ∀ {T : Scheme.{0}} (t : T ⟶ Spec (CommRingCat.of S)) (P : SchemeHomOver t D.f),
      mapPt e.hom he (mapPt e.inv he' P) = P :=
    fun t P => Subtype.ext (by simp only [mapPt_coe, Category.assoc, Iso.inv_hom_id, Category.comp_id])
  have hhominv : ∀ {T : Scheme.{0}} (t : T ⟶ Spec (CommRingCat.of S)) (P : SchemeHomOver t d.f),
      mapPt e.inv he' (mapPt e.hom he P) = P :=
    fun t P => Subtype.ext (by simp only [mapPt_coe, Category.assoc, Iso.hom_inv_id, Category.comp_id])

  have hmul_einv : ∀ {T : Scheme.{0}} (t : T ⟶ Spec (CommRingCat.of S)) (P Q : SchemeHomOver t D.f),
      mapPt e.inv he' (D.L.mul t P Q) = d.L.mul t (mapPt e.inv he' P) (mapPt e.inv he' Q) := by
    intro T t P Q
    have h := hmul_e t (mapPt e.inv he' P) (mapPt e.inv he' Q)
    rw [hinvhom, hinvhom] at h
    rw [← h, hhominv]

  have hone : ∀ {T : Scheme.{0}} (t : T ⟶ Spec (CommRingCat.of S)), mapPt e.hom he (d.L.one t) = D.L.one t := by
    intro T t
    letI := D.L.pointGroup t
    have h := hmul_e t (d.L.one t) (d.L.one t)
    rw [d.L.one_mul] at h
    have : mapPt e.hom he (d.L.one t) * 1 = mapPt e.hom he (d.L.one t) * mapPt e.hom he (d.L.one t) := by
      rw [mul_one]; exact h
    exact (mul_left_cancel this).symm
  refine ⟨φ ≫ e.hom, hφ', e.inv ≫ ψ, hψ', ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · intro T t P Q
    rw [hmap, hmap, hmap, hmulφ, hmul_e]
  · intro T t P Q
    rw [hmap', hmap', hmap', hmul_einv, hmulψ]
  · intro x
    rw [← Category.assoc, hactφ, Category.assoc, hact_e, Category.assoc]
  · intro x
    have hx : D.act x ≫ e.inv = e.inv ≫ d.act x := by
      rw [Iso.comp_inv_eq, Category.assoc, Iso.eq_inv_comp, hact_e]
    rw [← Category.assoc, hx, Category.assoc, hactψ, Category.assoc]
  · intro hℓΛ
    obtain ⟨h1, h2⟩ := hℓ hℓΛ
    constructor
    · rw [Category.assoc, ← Category.assoc e.hom, Iso.hom_inv_id, Category.id_comp, h1]
    · rw [Category.assoc, ← Category.assoc ψ, h2, hact_e, Iso.inv_hom_id_assoc]
  · intro T t P
    rw [hmap, ← hker]
    constructor
    · intro h
      have := congrArg (mapPt e.inv he') h
      rw [hhominv] at this
      rw [this, ← hone t, hhominv]
    · intro h
      rw [h, hone]
  · intro T t P hP
    rw [hmap]
    exact (hlev_e t _).1 (hlev t P hP)
