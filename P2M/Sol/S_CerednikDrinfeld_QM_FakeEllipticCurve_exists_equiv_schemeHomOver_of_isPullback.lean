import Definitions.Def_CerednikDrinfeld_QMModuli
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
namespace P2MW.S_CerednikDrinfeld_QM_FakeEllipticCurve_exists_equiv_schemeHomOver_of_isPullback

set_option autoImplicit false

universe u

open scoped Quaternion
open CategoryTheory AlgebraicGeometry QuaternionAlgebra CerednikDrinfeld CerednikDrinfeld.QM NeronModelInfra

namespace ChartPtsBody

variable {R : Type u} [CommRing R] {A : Scheme.{u}} {f : A ⟶ Spec (CommRingCat.of R)}
  (G : GoodReductionJacobian.RelativeGroupLaw R f)

theorem mul_inv_cancel {T : Scheme.{u}} (t : T ⟶ Spec (CommRingCat.of R)) (x : SchemeHomOver t f) :
    G.mul t x (G.inv t x) = G.one t := by
  have h1 : G.mul t (G.inv t (G.inv t x)) (G.inv t x) = G.one t := G.inv_mul_cancel t _
  have h2 : G.mul t (G.inv t x) (G.mul t x (G.inv t x)) = G.inv t x := by
    rw [← G.mul_assoc, G.inv_mul_cancel, G.one_mul]
  calc G.mul t x (G.inv t x)
      = G.mul t (G.one t) (G.mul t x (G.inv t x)) := (G.one_mul t _).symm
    _ = G.mul t (G.mul t (G.inv t (G.inv t x)) (G.inv t x)) (G.mul t x (G.inv t x)) := by rw [h1]
    _ = G.mul t (G.inv t (G.inv t x)) (G.mul t (G.inv t x) (G.mul t x (G.inv t x))) := G.mul_assoc t _ _ _
    _ = G.mul t (G.inv t (G.inv t x)) (G.inv t x) := by rw [h2]
    _ = G.one t := h1

theorem eq_inv_of_mul_eq_one {T : Scheme.{u}} (t : T ⟶ Spec (CommRingCat.of R)) (x y : SchemeHomOver t f)
    (h : G.mul t y x = G.one t) : y = G.inv t x := by
  calc y = G.mul t y (G.one t) := (G.mul_one t y).symm
    _ = G.mul t y (G.mul t x (G.inv t x)) := by rw [mul_inv_cancel]
    _ = G.mul t (G.mul t y x) (G.inv t x) := (G.mul_assoc t _ _ _).symm
    _ = G.inv t x := by rw [h, G.one_mul]

theorem eq_one_of_mul_self {T : Scheme.{u}} (t : T ⟶ Spec (CommRingCat.of R)) (x : SchemeHomOver t f)
    (h : G.mul t x x = x) : x = G.one t := by
  calc x = G.mul t (G.one t) x := (G.one_mul t x).symm
    _ = G.mul t (G.mul t (G.inv t x) x) x := by rw [G.inv_mul_cancel]
    _ = G.mul t (G.inv t x) (G.mul t x x) := G.mul_assoc t _ _ _
    _ = G.mul t (G.inv t x) x := by rw [h]
    _ = G.one t := G.inv_mul_cancel t x

end ChartPtsBody

theorem solution
    {a b : ℚ} {Λ : Submodule ℤ ℍ[ℚ, a, b]} {N : ℕ} {S S' : Type u} [CommRing S] [CommRing S']
    (φ : S →+* S') (E : FakeEllipticCurve Λ N S) (E' : FakeEllipticCurve Λ N S')
    (g : E'.A ⟶ E.A) (hg : CategoryTheory.IsPullback g E'.f E.f (Spec.map (CommRingCat.ofHom φ)))
    (hg_mul : ∀ {T : Scheme.{u}} (t : T ⟶ Spec (CommRingCat.of S')) (P Q : SchemeHomOver t E'.f),
      (E'.L.mul t P Q).1 ≫ g =
        (E.L.mul (t ≫ Spec.map (CommRingCat.ofHom φ))
          ⟨P.1 ≫ g, by rw [Category.assoc, hg.w, ← Category.assoc, P.2]⟩
          ⟨Q.1 ≫ g, by rw [Category.assoc, hg.w, ← Category.assoc, Q.2]⟩).1)
    (hg_act : ∀ x : ↥Λ, E'.act x ≫ g = g ≫ E.act x)
    {T : Scheme.{u}} (t : T ⟶ Spec (CommRingCat.of S')) :
    ∃ σ : SchemeHomOver t E'.f ≃ SchemeHomOver (t ≫ Spec.map (CommRingCat.ofHom φ)) E.f,
      (∀ P : SchemeHomOver t E'.f, (σ P).1 = P.1 ≫ g) ∧
      σ (E'.L.one t) = E.L.one _ ∧
      (∀ P Q : SchemeHomOver t E'.f, σ (E'.L.mul t P Q) = E.L.mul _ (σ P) (σ Q)) ∧
      (∀ P : SchemeHomOver t E'.f, σ (E'.L.inv t P) = E.L.inv _ (σ P)) ∧
      (∀ (n : ℕ) (P : SchemeHomOver t E'.f), σ (nsmulPt E'.L t n P) = nsmulPt E.L _ n (σ P)) ∧
      (∀ (x : ↥Λ) (P : SchemeHomOver t E'.f),
        σ (pushPt (E'.act x) (E'.act_over x) P) = pushPt (E.act x) (E.act_over x) (σ P)) := by

  let σ : SchemeHomOver t E'.f ≃ SchemeHomOver (t ≫ Spec.map (CommRingCat.ofHom φ)) E.f :=
    { toFun := fun P => ⟨P.1 ≫ g, by rw [Category.assoc, hg.w, ← Category.assoc, P.2]⟩
      invFun := fun Q => ⟨hg.lift Q.1 t Q.2, hg.lift_snd _ _ _⟩
      left_inv := fun P => by
        apply Subtype.ext
        apply hg.hom_ext
        · rw [hg.lift_fst]
        · rw [hg.lift_snd]; exact P.2.symm
      right_inv := fun Q => by
        apply Subtype.ext
        exact hg.lift_fst _ _ _ }
  have hσ : ∀ P : SchemeHomOver t E'.f, (σ P).1 = P.1 ≫ g := fun P => rfl
  have hmul : ∀ P Q : SchemeHomOver t E'.f, σ (E'.L.mul t P Q) = E.L.mul _ (σ P) (σ Q) := by
    intro P Q
    apply Subtype.ext
    exact hg_mul t P Q
  have hone : σ (E'.L.one t) = E.L.one _ := by
    apply ChartPtsBody.eq_one_of_mul_self
    rw [← hmul, E'.L.one_mul]
  have hinv : ∀ P : SchemeHomOver t E'.f, σ (E'.L.inv t P) = E.L.inv _ (σ P) := by
    intro P
    apply ChartPtsBody.eq_inv_of_mul_eq_one
    rw [← hmul, E'.L.inv_mul_cancel, hone]
  have hns : ∀ (n : ℕ) (P : SchemeHomOver t E'.f), σ (nsmulPt E'.L t n P) = nsmulPt E.L _ n (σ P) := by
    intro n P
    induction n with
    | zero => exact hone
    | succ n ih =>
      show σ (E'.L.mul t (nsmulPt E'.L t n P) P) = E.L.mul _ (nsmulPt E.L _ n (σ P)) (σ P)
      rw [hmul, ih]
  have hact : ∀ (x : ↥Λ) (P : SchemeHomOver t E'.f),
      σ (pushPt (E'.act x) (E'.act_over x) P) = pushPt (E.act x) (E.act_over x) (σ P) := by
    intro x P
    apply Subtype.ext
    change (P.1 ≫ E'.act x) ≫ g = (P.1 ≫ g) ≫ E.act x
    rw [Category.assoc, hg_act, Category.assoc]
  exact ⟨σ, hσ, hone, hmul, hinv, hns, hact⟩
