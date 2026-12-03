import Definitions.Def_CerednikDrinfeld_QMFineModuli
import Mathlib.Algebra.Order.Ring.Cone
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
namespace P2MW.S_CerednikDrinfeld_QM_FakeEllipticCurve_WithFullLevel_iso_of_isTwist_of_isTwist_of_sub_eq_smul

set_option autoImplicit false

open scoped Quaternion
open CategoryTheory CategoryTheory.Limits AlgebraicGeometry NeronModelInfra CerednikDrinfeld.QM

namespace Law3TC

variable {R : Type} [CommRing R] {A : Scheme.{0}} {f : A ⟶ Spec (CommRingCat.of R)}

theorem eq_one_of_mul_self (L : GoodReductionJacobian.RelativeGroupLaw R f) {T : Scheme.{0}}
    (t : T ⟶ Spec (CommRingCat.of R)) (x : SchemeHomOver t f) (h : L.mul t x x = x) : x = L.one t := by
  have := congrArg (fun z => L.mul t (L.inv t x) z) h
  rw [← L.mul_assoc, L.inv_mul_cancel, L.one_mul] at this
  exact this

theorem pushPt_one (L : GoodReductionJacobian.RelativeGroupLaw R f) (φ : A ⟶ A) (hφ : φ ≫ f = f)
    (hhom : ∀ {T : Scheme.{0}} (t : T ⟶ Spec (CommRingCat.of R)) (P Q : SchemeHomOver t f),
      pushPt φ hφ (L.mul t P Q) = L.mul t (pushPt φ hφ P) (pushPt φ hφ Q))
    {T : Scheme.{0}} (t : T ⟶ Spec (CommRingCat.of R)) : pushPt φ hφ (L.one t) = L.one t := by
  apply eq_one_of_mul_self
  rw [← hhom, L.one_mul]

theorem pushPt_nsmulPt (L : GoodReductionJacobian.RelativeGroupLaw R f) (φ : A ⟶ A) (hφ : φ ≫ f = f)
    (hhom : ∀ {T : Scheme.{0}} (t : T ⟶ Spec (CommRingCat.of R)) (P Q : SchemeHomOver t f),
      pushPt φ hφ (L.mul t P Q) = L.mul t (pushPt φ hφ P) (pushPt φ hφ Q))
    {T : Scheme.{0}} (t : T ⟶ Spec (CommRingCat.of R)) (P : SchemeHomOver t f) (n : ℕ) :
    pushPt φ hφ (nsmulPt L t n P) = nsmulPt L t n (pushPt φ hφ P) := by
  induction n with
  | zero => exact pushPt_one L φ hφ hhom t
  | succ n ih => show pushPt φ hφ (L.mul t (nsmulPt L t n P) P) = L.mul t (nsmulPt L t n (pushPt φ hφ P)) (pushPt φ hφ P)
                 rw [hhom, ih]

theorem mapPt_mapPt {A₁ A₂ A₃ : Scheme.{0}} {f₁ : A₁ ⟶ Spec (CommRingCat.of R)} {f₂ : A₂ ⟶ Spec (CommRingCat.of R)}
    {f₃ : A₃ ⟶ Spec (CommRingCat.of R)} (φ : A₁ ⟶ A₂) (hφ : φ ≫ f₂ = f₁) (ψ : A₂ ⟶ A₃) (hψ : ψ ≫ f₃ = f₂)
    {T : Scheme.{0}} {t : T ⟶ Spec (CommRingCat.of R)} (P : SchemeHomOver t f₁)
    (χ : A₁ ⟶ A₃) (hχ : χ ≫ f₃ = f₁) (hcomp : φ ≫ ψ = χ) :
    mapPt ψ hψ (mapPt φ hφ P) = mapPt χ hχ P := by
  apply Subtype.ext; simp only [mapPt_coe, Category.assoc, hcomp]

theorem mapPt_id_of_comp {A₁ A₂ : Scheme.{0}} {f₁ : A₁ ⟶ Spec (CommRingCat.of R)} {f₂ : A₂ ⟶ Spec (CommRingCat.of R)}
    (φ : A₁ ⟶ A₂) (hφ : φ ≫ f₂ = f₁) (ψ : A₂ ⟶ A₁) (hψ : ψ ≫ f₁ = f₂)
    {T : Scheme.{0}} {t : T ⟶ Spec (CommRingCat.of R)} (P : SchemeHomOver t f₁) (hcomp : φ ≫ ψ = 𝟙 A₁) :
    mapPt ψ hψ (mapPt φ hφ P) = P := by
  apply Subtype.ext; simp only [mapPt_coe, Category.assoc, hcomp, Category.comp_id]

end Law3TC

theorem solution
    {a b : ℚ} {Λ : Submodule ℤ ℍ[ℚ, a, b]} (hΛ : QuaternionAlgebra.IsOrder Λ) {N m : ℕ} {S : Type} [CommRing S]
    (u u' u'' : FakeEllipticCurve.WithFullLevel Λ N m S) (c c' : ↥Λ)
    (h' : FakeEllipticCurve.WithFullLevel.IsTwist c u u') (h'' : FakeEllipticCurve.WithFullLevel.IsTwist c' u u'')
    (hcc' : ∃ y : ↥Λ, (c : ℍ[ℚ, a, b]) - (c' : ℍ[ℚ, a, b]) = (m : ℚ) • (y : ℍ[ℚ, a, b])) :
    FakeEllipticCurve.WithFullLevel.Iso u' u'' := by
  obtain ⟨e', he', hmul', hact', hlev', hP'⟩ := h'
  obtain ⟨e'', he'', hmul'', hact'', hlev'', hP''⟩ := h''
  obtain ⟨y, hy⟩ := hcc'

  have hT : pushPt (u.1.act c) (u.1.act_over c) u.2.P = pushPt (u.1.act c') (u.1.act_over c') u.2.P := by
    set t := 𝟙 (Spec (CommRingCat.of S)) with ht
    have hc : c = c' + m • y := by
      apply Subtype.ext
      rw [Submodule.coe_add, Submodule.coe_smul_of_tower, ← Nat.cast_smul_eq_nsmul ℚ, ← hy]
      abel

    have hA : ∀ n : ℕ, pushPt (u.1.act (n • y)) (u.1.act_over (n • y)) u.2.P =
        nsmulPt u.1.L t n (pushPt (u.1.act y) (u.1.act_over y) u.2.P) := by
      intro n
      induction n with
      | zero =>
        show pushPt (u.1.act (0 • y)) (u.1.act_over (0 • y)) u.2.P = u.1.L.one t
        apply Law3TC.eq_one_of_mul_self
        have := u.1.act_add (0 • y) (0 • y) t u.2.P
        rw [show (0 • y + 0 • y : ↥Λ) = 0 • y by rw [zero_smul, add_zero]] at this
        exact this.symm
      | succ n ih =>
        have := u.1.act_add (n • y) y t u.2.P
        rw [show (n • y + y : ↥Λ) = (n + 1) • y by rw [succ_nsmul]] at this
        rw [this, ih]; rfl
    rw [hc, u.1.act_add c' (m • y) t u.2.P, hA m, ← Law3TC.pushPt_nsmulPt u.1.L _ _ (u.1.act_hom y), u.2.torsion,
      Law3TC.pushPt_one u.1.L _ _ (u.1.act_hom y), u.1.L.mul_one]

  have h₀ : e'.inv ≫ u.1.f = u'.1.f := by rw [Iso.inv_comp_eq, he']
  have hE : (e'.symm ≪≫ e'').hom ≫ u''.1.f = u'.1.f := by
    show (e'.inv ≫ e''.hom) ≫ u''.1.f = u'.1.f
    rw [Category.assoc, he'', h₀]
  have hEhom : (e'.symm ≪≫ e'').hom = e'.inv ≫ e''.hom := rfl

  have back : ∀ {T : Scheme.{0}} {t : T ⟶ Spec (CommRingCat.of S)} (P : SchemeHomOver t u'.1.f),
      mapPt e'.hom he' (mapPt e'.inv h₀ P) = P := fun P => Law3TC.mapPt_id_of_comp _ _ _ _ P e'.inv_hom_id
  have fwd : ∀ {T : Scheme.{0}} {t : T ⟶ Spec (CommRingCat.of S)} (P : SchemeHomOver t u'.1.f),
      mapPt (e'.symm ≪≫ e'').hom hE P = mapPt e''.hom he'' (mapPt e'.inv h₀ P) := fun P =>
    (Law3TC.mapPt_mapPt e'.inv h₀ e''.hom he'' P _ hE hEhom.symm).symm
  have fwd' : ∀ {T : Scheme.{0}} {t : T ⟶ Spec (CommRingCat.of S)} (P₀ : SchemeHomOver t u.1.f),
      mapPt (e'.symm ≪≫ e'').hom hE (mapPt e'.hom he' P₀) = mapPt e''.hom he'' P₀ := fun P₀ =>
    Law3TC.mapPt_mapPt e'.hom he' _ hE P₀ e''.hom he'' (by rw [hEhom, ← Category.assoc, e'.hom_inv_id, Category.id_comp])
  refine ⟨e'.symm ≪≫ e'', hE, ?_, ?_, ?_, ?_⟩
  · intro T t P Q
    rw [← back P, ← back Q, ← hmul', fwd', fwd', fwd', hmul'']
  · intro x
    rw [hEhom]
    have h1 : u'.1.act x ≫ e'.inv = e'.inv ≫ u.1.act x := by
      rw [Iso.eq_inv_comp, ← Category.assoc, ← hact' x, Category.assoc, e'.hom_inv_id, Category.comp_id]
    rw [← Category.assoc, h1, Category.assoc, hact'' x, Category.assoc]
  · intro T t P
    rw [← back P, fwd', ← hlev', ← hlev'']
  · rw [← hP', fwd', hT, hP'']
