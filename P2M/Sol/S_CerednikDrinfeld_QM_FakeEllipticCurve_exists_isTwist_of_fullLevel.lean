import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Order.Category.OmegaCompletePartialOrder
import Mathlib.Tactic.Polynomial.Basic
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
namespace P2MW.S_CerednikDrinfeld_QM_FakeEllipticCurve_exists_isTwist_of_fullLevel

set_option autoImplicit false

noncomputable section

universe u

open CategoryTheory AlgebraicGeometry NeronModelInfra GoodReductionJacobian CerednikDrinfeld CerednikDrinfeld.QM CerednikDrinfeld.QM.FakeEllipticCurve QuaternionAlgebra
open scoped Quaternion

namespace LevelTorsorTR

variable {R : Type u} [CommRing R] {A : Scheme.{u}} {f : A ⟶ Spec (CommRingCat.of R)}

theorem nsmulPt_natural (L : RelativeGroupLaw R f) {T T' : Scheme.{u}} (t : T ⟶ Spec (CommRingCat.of R))
    (t' : T' ⟶ Spec (CommRingCat.of R)) (ψ : T' ⟶ T) (hψ : ψ ≫ t = t') (n : ℕ) (P : SchemeHomOver t f) :
    schemeHomOverComp ψ hψ (nsmulPt L t n P) = nsmulPt L t' n (schemeHomOverComp ψ hψ P) := by
  induction n with
  | zero => exact L.one_natural t t' ψ hψ
  | succ n ih =>
    show schemeHomOverComp ψ hψ (L.mul t (nsmulPt L t n P) P) = L.mul t' (nsmulPt L t' n (schemeHomOverComp ψ hψ P)) _
    rw [L.mul_natural, ih]

theorem pushPt_comp {φ : A ⟶ A} (hφ : φ ≫ f = f) {T T' : Scheme.{u}} {t : T ⟶ Spec (CommRingCat.of R)}
    {t' : T' ⟶ Spec (CommRingCat.of R)} (ψ : T' ⟶ T) (hψ : ψ ≫ t = t') (P : SchemeHomOver t f) :
    pushPt φ hφ (schemeHomOverComp ψ hψ P) = schemeHomOverComp ψ hψ (pushPt φ hφ P) :=
  Subtype.ext (by simp only [pushPt, mapPt_coe, schemeHomOverComp_coe, Category.assoc])

end LevelTorsorTR

open LevelTorsorTR in
theorem solution
    {a b : ℚ} {Λ : Submodule ℤ ℍ[ℚ, a, b]} (hΛ : IsOrder Λ) {N : ℕ} {m : ℕ}
    (k : Type u) [Field k] [IsAlgClosed k]
    (E : FakeEllipticCurve Λ N k) (P P' : E.FullLevel m) :
    ∃ c d : ↥Λ,
      (∃ y : ↥Λ, (c : ℍ[ℚ, a, b]) * (d : ℍ[ℚ, a, b]) - 1 = (m : ℚ) • (y : ℍ[ℚ, a, b])) ∧
      (∃ y : ↥Λ, (d : ℍ[ℚ, a, b]) * (c : ℍ[ℚ, a, b]) - 1 = (m : ℚ) • (y : ℍ[ℚ, a, b])) ∧
      FakeEllipticCurve.WithFullLevel.IsTwist c (⟨E, P⟩ : FakeEllipticCurve.WithFullLevel Λ N m k) ⟨E, P'⟩ := by
  classical

  let ik : k →+* k := RingHom.id k
  have hgeom : geomPoint k ik = 𝟙 (Spec (CommRingCat.of k)) := by
    show Spec.map (CommRingCat.ofHom (RingHom.id k)) = 𝟙 _
    rw [CommRingCat.ofHom_id]; exact Spec.map_id _

  have hsec : ∀ (X : SchemeHomOver (𝟙 (Spec (CommRingCat.of k))) E.f), (sectionAt X k ik).1 = geomPoint k ik ≫ X.1 :=
    fun X => rfl
  have sec_inj : ∀ (X Y : SchemeHomOver (𝟙 (Spec (CommRingCat.of k))) E.f), sectionAt X k ik = sectionAt Y k ik → X = Y := by
    intro X Y h
    apply Subtype.ext
    have := congrArg Subtype.val h
    rw [hsec, hsec, hgeom, Category.id_comp, Category.id_comp] at this
    exact this

  let i : ↥Λ → SchemeHomOver (geomPoint k ik) E.f → SchemeHomOver (geomPoint k ik) E.f :=
    fun x Q => pushPt (E.act x) (E.act_over x) Q
  let sP := sectionAt P.P k ik
  let sP' := sectionAt P'.P k ik

  have tors : ∀ (X : E.FullLevel m), nsmulPt E.L (geomPoint k ik) m (sectionAt X.P k ik) = E.L.one (geomPoint k ik) := by
    intro X
    show nsmulPt E.L (geomPoint k ik) m (schemeHomOverComp (geomPoint k ik) (Category.comp_id _) X.P) = _
    rw [← nsmulPt_natural, X.torsion, E.L.one_natural]

  obtain ⟨c, hc⟩ := P.generates k ik sP' (tors P')
  obtain ⟨d, hd⟩ := P'.generates k ik sP (tors P)

  letI := E.L.pointGroup (geomPoint k ik)
  have i_mul : ∀ (x y : ↥Λ) (Q : SchemeHomOver (geomPoint k ik) E.f),
      i ⟨(x : ℍ[ℚ, a, b]) * (y : ℍ[ℚ, a, b]), hΛ.mul_mem x.2 y.2⟩ Q = i x (i y Q) := by
    intro x y Q
    apply Subtype.ext
    simp only [i, pushPt, mapPt_coe, E.act_mul x y (hΛ.mul_mem x.2 y.2), Category.assoc]
  have i_add : ∀ (x y : ↥Λ) (Q : SchemeHomOver (geomPoint k ik) E.f), i (x + y) Q = i x Q * i y Q :=
    fun x y Q => E.act_add x y _ Q
  have i_one : ∀ Q : SchemeHomOver (geomPoint k ik) E.f, i ⟨1, hΛ.one_mem⟩ Q = Q := by
    intro Q; apply Subtype.ext; simp only [i, pushPt, mapPt_coe, E.act_one hΛ.one_mem, Category.comp_id]
  have i_zero : ∀ Q : SchemeHomOver (geomPoint k ik) E.f, i 0 Q = 1 := by
    intro Q
    have h : i 0 Q * i 0 Q = i 0 Q := by rw [← i_add, add_zero]
    have h2 : i 0 Q * i 0 Q = i 0 Q * 1 := by rw [mul_one]; exact h
    exact mul_left_cancel h2
  have i_neg_one : ∀ Q : SchemeHomOver (geomPoint k ik) E.f, i (-⟨1, hΛ.one_mem⟩) Q = Q⁻¹ := by
    intro Q
    have h : i ⟨1, hΛ.one_mem⟩ Q * i (-⟨1, hΛ.one_mem⟩) Q = 1 := by rw [← i_add, add_neg_cancel, i_zero]
    rw [i_one] at h
    exact (eq_inv_of_mul_eq_one_right h)

  have cong : ∀ (X : E.FullLevel m) (x y : ↥Λ), i x (i y (sectionAt X.P k ik)) = sectionAt X.P k ik →
      ∃ z : ↥Λ, (x : ℍ[ℚ, a, b]) * (y : ℍ[ℚ, a, b]) - 1 = (m : ℚ) • (z : ℍ[ℚ, a, b]) := by
    intro X x y h
    let w : ↥Λ := ⟨(x : ℍ[ℚ, a, b]) * (y : ℍ[ℚ, a, b]), hΛ.mul_mem x.2 y.2⟩ + (-⟨1, hΛ.one_mem⟩)
    have hw : i w (sectionAt X.P k ik) = E.L.one (geomPoint k ik) := by
      show i w _ = (1 : SchemeHomOver (geomPoint k ik) E.f)
      rw [i_add, i_mul, h, i_neg_one, mul_inv_cancel]
    obtain ⟨z, hz⟩ := (X.annihilator k ik w).1 hw
    refine ⟨z, ?_⟩
    rw [← hz]
    simp [w, sub_eq_add_neg]
  have hdc : i d (i c sP) = sP := by
    show i d (pushPt (E.act c) (E.act_over c) (sectionAt P.P k ik)) = sectionAt P.P k ik
    rw [hc]; exact hd
  have hcd : i c (i d sP') = sP' := by
    show i c (pushPt (E.act d) (E.act_over d) (sectionAt P'.P k ik)) = sectionAt P'.P k ik
    rw [hd]; exact hc
  obtain ⟨y₁, hy₁⟩ := cong P d c hdc
  obtain ⟨y₂, hy₂⟩ := cong P' c d hcd
  refine ⟨c, d, ⟨y₂, hy₂⟩, ⟨y₁, hy₁⟩, ?_⟩

  have hP' : pushPt (E.act c) (E.act_over c) P.P = P'.P := by
    apply sec_inj
    show schemeHomOverComp (geomPoint k ik) (Category.comp_id _) (pushPt (E.act c) (E.act_over c) P.P) = sectionAt P'.P k ik
    rw [← pushPt_comp (E.act_over c) (geomPoint k ik) (Category.comp_id _) P.P]
    exact hc
  refine ⟨Iso.refl E.A, (Category.id_comp E.f), ?_, ?_, ?_, ?_⟩
  · intro T t X Y
    have : ∀ Z : SchemeHomOver t E.f, mapPt (Iso.refl E.A).hom (Category.id_comp E.f) Z = Z :=
      fun Z => Subtype.ext (by simp only [mapPt_coe, Iso.refl_hom, Category.comp_id])
    rw [this, this, this]
  · intro x; simp only [Iso.refl_hom, Category.comp_id, Category.id_comp]
  · intro T t X
    have : mapPt (Iso.refl E.A).hom (Category.id_comp E.f) X = X :=
      Subtype.ext (by simp only [mapPt_coe, Iso.refl_hom, Category.comp_id])
    rw [this]
  · rw [hP']
    exact Subtype.ext (by simp only [mapPt_coe, Iso.refl_hom, Category.comp_id])
