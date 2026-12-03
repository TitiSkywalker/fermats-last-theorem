import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Order.Category.OmegaCompletePartialOrder
import Mathlib.RingTheory.PiTensorProduct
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
namespace P2MW.S_CerednikDrinfeld_QM_FakeEllipticCurve_FullLevel_exists_P_eq_pushPt_act_and_isTwist

set_option autoImplicit false

noncomputable section

universe u

open CategoryTheory AlgebraicGeometry NeronModelInfra GoodReductionJacobian CerednikDrinfeld CerednikDrinfeld.QM CerednikDrinfeld.QM.FakeEllipticCurve QuaternionAlgebra
open scoped Quaternion

namespace ALComm

variable {S : Type u} [CommRing S] {a b : ℚ} {Λ : Submodule ℤ ℍ[ℚ, a, b]} {N : ℕ}

abbrev aP (E : FakeEllipticCurve Λ N S) (m : ↥Λ) {T : Scheme.{u}} {t : T ⟶ Spec (CommRingCat.of S)}
    (P : SchemeHomOver t E.f) : SchemeHomOver t E.f :=
  pushPt (E.act m) (E.act_over m) P

section Action

variable (E : FakeEllipticCurve Λ N S) {T : Scheme.{u}} {t : T ⟶ Spec (CommRingCat.of S)}

theorem aP_coe (m : ↥Λ) (P : SchemeHomOver t E.f) : (aP E m P).1 = P.1 ≫ E.act m := rfl

theorem aP_mul (x y : ↥Λ) (h : (x : ℍ[ℚ, a, b]) * (y : ℍ[ℚ, a, b]) ∈ Λ) (P : SchemeHomOver t E.f) :
    aP E x (aP E y P) = aP E ⟨(x : ℍ[ℚ, a, b]) * (y : ℍ[ℚ, a, b]), h⟩ P := by
  apply Subtype.ext
  simp only [aP_coe, Category.assoc, E.act_mul x y h]

theorem aP_congr {x y : ↥Λ} (h : (x : ℍ[ℚ, a, b]) = (y : ℍ[ℚ, a, b])) (P : SchemeHomOver t E.f) :
    aP E x P = aP E y P := by
  obtain rfl : x = y := Subtype.ext h; rfl

theorem aP_add (x y : ↥Λ) (P : SchemeHomOver t E.f) :
    aP E (x + y) P = E.L.mul t (aP E x P) (aP E y P) := E.act_add x y t P

theorem aP_hom (m : ↥Λ) (P Q : SchemeHomOver t E.f) :
    aP E m (E.L.mul t P Q) = E.L.mul t (aP E m P) (aP E m Q) := E.act_hom m t P Q

theorem aP_one (m : ↥Λ) : aP E m (E.L.one t) = E.L.one t := by
  set x := aP E m (E.L.one t) with hx
  have hxx : E.L.mul t x x = x := by rw [hx, ← aP_hom, E.L.one_mul]
  letI := E.L.pointGroup t
  have h2 : x * x = x * 1 := by rw [mul_one]; exact hxx
  exact mul_left_cancel h2

theorem aP_unit (h1 : (1 : ℍ[ℚ, a, b]) ∈ Λ) (P : SchemeHomOver t E.f) : aP E ⟨1, h1⟩ P = P := by
  apply Subtype.ext
  simp only [aP_coe, E.act_one h1, Category.comp_id]

theorem aP_zero (P : SchemeHomOver t E.f) : aP E 0 P = E.L.one t := by
  have h := aP_add E 0 0 P
  rw [add_zero] at h
  letI := E.L.pointGroup t
  have h2 : aP E 0 P * aP E 0 P = aP E 0 P * 1 := by rw [mul_one]; exact h.symm
  exact mul_left_cancel h2

end Action

section Arithmetic

theorem intCast_mem (hΛ : IsOrder Λ) (z : ℤ) : (((z : ℚ)) : ℍ[ℚ, a, b]) ∈ Λ := by
  have : (((z : ℚ)) : ℍ[ℚ, a, b]) = z • (1 : ℍ[ℚ, a, b]) := by
    rw [zsmul_eq_mul, mul_one, coe_intCast]
  rw [this]; exact Λ.smul_mem z hΛ.one_mem

theorem natCast_mem (hΛ : IsOrder Λ) (n : ℕ) : (((n : ℚ)) : ℍ[ℚ, a, b]) ∈ Λ := by
  have := intCast_mem hΛ (n : ℤ); push_cast at this; exact this

end Arithmetic

section Kernel

variable (E : FakeEllipticCurve Λ N S) {T : Scheme.{u}} {t : T ⟶ Spec (CommRingCat.of S)}

end Kernel

section Composite

variable {E E₁ E₁₂ : FakeEllipticCurve Λ N S}

end Composite

end ALComm

namespace ALComm
section ActNat
variable {S : Type u} [CommRing S] {a b : ℚ} {Λ : Submodule ℤ ℍ[ℚ, a, b]} {N : ℕ}
  (E : FakeEllipticCurve Λ N S) {T : Scheme.{u}} {t : T ⟶ Spec (CommRingCat.of S)}

theorem aP_natCast (hΛ : IsOrder Λ) (n : ℕ) (P : SchemeHomOver t E.f) :
    aP E ⟨((n : ℚ) : ℍ[ℚ, a, b]), natCast_mem hΛ n⟩ P = nsmulPt E.L t n P := by
  induction n with
  | zero =>
    have h0 : (⟨(((0 : ℕ) : ℚ) : ℍ[ℚ, a, b]), natCast_mem hΛ 0⟩ : ↥Λ) = 0 := Subtype.ext (by push_cast; rfl)
    rw [h0, aP_zero]; rfl
  | succ n ih =>
    have hs : (⟨(((n + 1 : ℕ) : ℚ) : ℍ[ℚ, a, b]), natCast_mem hΛ (n + 1)⟩ : ↥Λ) =
        ⟨((n : ℚ) : ℍ[ℚ, a, b]), natCast_mem hΛ n⟩ + ⟨1, hΛ.one_mem⟩ := Subtype.ext (by push_cast; rfl)
    rw [hs, aP_add, ih, aP_unit]; rfl

end ActNat
end ALComm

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

open LevelTorsorTR ALComm in
theorem solution
    {a b : ℚ} {Λ : Submodule ℤ ℍ[ℚ, a, b]} (hΛ : IsOrder Λ) {N m : ℕ}
    {S : Type u} [CommRing S] (E : FakeEllipticCurve Λ N S) (P : E.FullLevel m) (c d : ↥Λ)
    (hcd : ∃ y : ↥Λ, (c : ℍ[ℚ, a, b]) * (d : ℍ[ℚ, a, b]) - 1 = (m : ℚ) • (y : ℍ[ℚ, a, b]))
    (hdc : ∃ y : ↥Λ, (d : ℍ[ℚ, a, b]) * (c : ℍ[ℚ, a, b]) - 1 = (m : ℚ) • (y : ℍ[ℚ, a, b])) :
    ∃ P' : E.FullLevel m, P'.P = pushPt (E.act c) (E.act_over c) P.P ∧
      FakeEllipticCurve.WithFullLevel.IsTwist c (⟨E, P⟩ : FakeEllipticCurve.WithFullLevel Λ N m S) ⟨E, P'⟩ := by
  classical

  obtain ⟨y₁, hy₁⟩ := hcd
  obtain ⟨y₂, hy₂⟩ := hdc
  have hmΛ : ((m : ℚ) : ℍ[ℚ, a, b]) ∈ Λ := natCast_mem hΛ m

  let P' : SchemeHomOver (𝟙 (Spec (CommRingCat.of S))) E.f := pushPt (E.act c) (E.act_over c) P.P

  have act_nsmul : ∀ (x : ↥Λ) {T : Scheme.{u}} (t : T ⟶ Spec (CommRingCat.of S)) (n : ℕ) (Q : SchemeHomOver t E.f),
      pushPt (E.act x) (E.act_over x) (nsmulPt E.L t n Q) = nsmulPt E.L t n (pushPt (E.act x) (E.act_over x) Q) := by
    intro x T t n Q
    induction n with
    | zero => exact aP_one E x
    | succ n ih =>
      show pushPt (E.act x) (E.act_over x) (E.L.mul t (nsmulPt E.L t n Q) Q) = E.L.mul t (nsmulPt E.L t n _) _
      rw [E.act_hom, ih]

  have hy₁' : (c : ℍ[ℚ, a, b]) * (d : ℍ[ℚ, a, b]) = 1 + ((m : ℚ) : ℍ[ℚ, a, b]) * (y₁ : ℍ[ℚ, a, b]) := by
    rw [coe_mul_eq_smul, ← hy₁]; abel
  have hy₂' : (d : ℍ[ℚ, a, b]) * (c : ℍ[ℚ, a, b]) = 1 + ((m : ℚ) : ℍ[ℚ, a, b]) * (y₂ : ℍ[ℚ, a, b]) := by
    rw [coe_mul_eq_smul, ← hy₂]; abel

  have secP' : ∀ (k : Type u) [Field k] [IsAlgClosed k] (sk : S →+* k),
      sectionAt P' k sk = aP E c (sectionAt P.P k sk) :=
    fun k _ _ sk => (pushPt_comp (E.act_over c) (geomPoint k sk) (Category.comp_id _) P.P).symm
  have kill_m : ∀ (k : Type u) [Field k] [IsAlgClosed k] (sk : S →+* k) (z : ↥Λ),
      aP E ⟨((m : ℚ) : ℍ[ℚ, a, b]) * (z : ℍ[ℚ, a, b]), hΛ.mul_mem hmΛ z.2⟩ (sectionAt P.P k sk) = E.L.one (geomPoint k sk) := by
    intro k _ _ sk z
    have tors : nsmulPt E.L (geomPoint k sk) m (sectionAt P.P k sk) = E.L.one (geomPoint k sk) := by
      show nsmulPt E.L (geomPoint k sk) m (schemeHomOverComp (geomPoint k sk) (Category.comp_id _) P.P) = _
      rw [← nsmulPt_natural, P.torsion, E.L.one_natural]
    rw [← aP_mul E ⟨((m : ℚ) : ℍ[ℚ, a, b]), hmΛ⟩ z, show (⟨((m : ℚ) : ℍ[ℚ, a, b]), hmΛ⟩ : ↥Λ) = ⟨((m : ℚ) : ℍ[ℚ, a, b]), natCast_mem hΛ m⟩ from rfl,
      aP_natCast E hΛ m, ← act_nsmul, tors]
    exact aP_one E z
  refine ⟨⟨P', ?tors, ?gen, ?ann⟩, rfl, ?twist⟩
  case tors =>
    show nsmulPt E.L _ m (pushPt (E.act c) (E.act_over c) P.P) = _
    rw [← act_nsmul, P.torsion]; exact aP_one E c
  case gen =>
    intro k _ _ sk Q hQ
    obtain ⟨x, hx⟩ := P.generates k sk Q hQ
    refine ⟨⟨(x : ℍ[ℚ, a, b]) * (d : ℍ[ℚ, a, b]), hΛ.mul_mem x.2 d.2⟩, ?_⟩
    letI := E.L.pointGroup (geomPoint k sk)
    show aP E ⟨(x : ℍ[ℚ, a, b]) * (d : ℍ[ℚ, a, b]), _⟩ (sectionAt P' k sk) = Q
    rw [secP', aP_mul E _ c (hΛ.mul_mem (hΛ.mul_mem x.2 d.2) c.2)]
    have e : ((x : ℍ[ℚ, a, b]) * (d : ℍ[ℚ, a, b])) * (c : ℍ[ℚ, a, b]) =
        (x : ℍ[ℚ, a, b]) + ((m : ℚ) : ℍ[ℚ, a, b]) * ((x : ℍ[ℚ, a, b]) * (y₂ : ℍ[ℚ, a, b])) := by
      rw [mul_assoc, hy₂', mul_add, mul_one, ← mul_assoc, ← coe_commutes, mul_assoc]
    rw [aP_congr E (y := x + ⟨((m : ℚ) : ℍ[ℚ, a, b]) * ((x : ℍ[ℚ, a, b]) * (y₂ : ℍ[ℚ, a, b])),
      hΛ.mul_mem hmΛ (hΛ.mul_mem x.2 y₂.2)⟩) e, aP_add, kill_m k sk ⟨_, hΛ.mul_mem x.2 y₂.2⟩]
    show aP E x (sectionAt P.P k sk) * 1 = Q
    rw [mul_one]; exact hx
  case ann =>
    intro k _ _ sk x
    show aP E x (sectionAt P' k sk) = E.L.one (geomPoint k sk) ↔ _
    rw [secP', aP_mul E x c (hΛ.mul_mem x.2 c.2), P.annihilator k sk]
    constructor
    · rintro ⟨y, hy⟩

      refine ⟨⟨(y : ℍ[ℚ, a, b]) * (d : ℍ[ℚ, a, b]) - (x : ℍ[ℚ, a, b]) * (y₁ : ℍ[ℚ, a, b]),
        Λ.sub_mem (hΛ.mul_mem y.2 d.2) (hΛ.mul_mem x.2 y₁.2)⟩, ?_⟩
      have hy' : (x : ℍ[ℚ, a, b]) * (c : ℍ[ℚ, a, b]) = ((m : ℚ) : ℍ[ℚ, a, b]) * (y : ℍ[ℚ, a, b]) := by
        rw [coe_mul_eq_smul]; exact hy
      show (x : ℍ[ℚ, a, b]) = (m : ℚ) • ((y : ℍ[ℚ, a, b]) * (d : ℍ[ℚ, a, b]) - (x : ℍ[ℚ, a, b]) * (y₁ : ℍ[ℚ, a, b]))
      rw [← coe_mul_eq_smul, mul_sub, ← mul_assoc, ← hy', mul_assoc, hy₁', mul_add, mul_one, ← mul_assoc,
        show (x : ℍ[ℚ, a, b]) * ((m : ℚ) : ℍ[ℚ, a, b]) = ((m : ℚ) : ℍ[ℚ, a, b]) * (x : ℍ[ℚ, a, b]) from (coe_commutes _ _).symm,
        mul_assoc, add_sub_cancel_right]
    · rintro ⟨y, hy⟩
      refine ⟨⟨(y : ℍ[ℚ, a, b]) * (c : ℍ[ℚ, a, b]), hΛ.mul_mem y.2 c.2⟩, ?_⟩
      show (x : ℍ[ℚ, a, b]) * (c : ℍ[ℚ, a, b]) = (m : ℚ) • ((y : ℍ[ℚ, a, b]) * (c : ℍ[ℚ, a, b]))
      rw [hy, ← coe_mul_eq_smul, ← coe_mul_eq_smul, mul_assoc]
  case twist =>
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
    · exact Subtype.ext (by simp only [mapPt_coe, Iso.refl_hom, Category.comp_id]; rfl)
