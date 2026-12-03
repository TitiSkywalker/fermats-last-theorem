import Definitions.Def_CerednikDrinfeld_QMFineModuli
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Order.Category.OmegaCompletePartialOrder
import Mathlib.Tactic.Polynomial.Basic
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
namespace P2MW.S_CerednikDrinfeld_QM_FakeEllipticCurve_FullLevel_torsionBasis_pushPt_act_of_neZero

set_option autoImplicit false
universe u
open scoped TensorProduct Quaternion NumberField
open CategoryTheory AlgebraicGeometry QuaternionAlgebra CerednikDrinfeld CerednikDrinfeld.QM NeronModelInfra GoodReductionJacobian

namespace DbAux

variable {a b : ℚ} {Λ : Submodule ℤ ℍ[ℚ, a, b]} {N : ℕ} {S : Type u} [CommRing S]

@[reducible] noncomputable def ptGroup (E : FakeEllipticCurve Λ N S) {T : Scheme.{u}}
    (t : T ⟶ Spec (CommRingCat.of S)) : CommGroup (SchemeHomOver t E.f) :=
  { E.L.pointGroup t with mul_comm := fun x y => E.comm t x y }

attribute [local instance] ptGroup

section
variable (E : FakeEllipticCurve Λ N S) {T : Scheme.{u}} (t : T ⟶ Spec (CommRingCat.of S))

theorem nsmulPt_eq_pow (n : ℕ) (R : SchemeHomOver t E.f) : nsmulPt E.L t n R = R ^ n := by
  induction n with
  | zero => rw [pow_zero]; rfl
  | succ n ih =>
      rw [pow_succ, show nsmulPt E.L t (n + 1) R = E.L.mul t (nsmulPt E.L t n R) R from rfl, ih]
      rfl

noncomputable def actPt (x : ↥Λ) : SchemeHomOver t E.f →* SchemeHomOver t E.f :=
  MonoidHom.mk' (fun P => pushPt (E.act x) (E.act_over x) P) (E.act_hom x t)

theorem pushPt_congr {x y : ↥Λ} (h : x = y) (R : SchemeHomOver t E.f) :
    pushPt (E.act x) (E.act_over x) R = pushPt (E.act y) (E.act_over y) R := by
  subst h; rfl

theorem pushPt_zero (R : SchemeHomOver t E.f) : pushPt (E.act 0) (E.act_over 0) R = 1 := by
  have h := E.act_add 0 0 t R
  rw [pushPt_congr E t (add_zero (0 : ↥Λ))] at h
  change _ = pushPt (E.act 0) (E.act_over 0) R * pushPt (E.act 0) (E.act_over 0) R at h
  exact mul_left_cancel (h.symm.trans (mul_one _).symm)

noncomputable def orbitHom (R : SchemeHomOver t E.f) : Multiplicative ↥Λ →* SchemeHomOver t E.f :=
  { toFun := fun x => pushPt (E.act (Multiplicative.toAdd x)) (E.act_over (Multiplicative.toAdd x)) R
    map_one' := pushPt_zero E t R
    map_mul' := fun x y => E.act_add (Multiplicative.toAdd x) (Multiplicative.toAdd y) t R }

theorem orbitHom_ofAdd (R : SchemeHomOver t E.f) (x : ↥Λ) :
    orbitHom E t R (Multiplicative.ofAdd x) = pushPt (E.act x) (E.act_over x) R := rfl

theorem comb_eq (v : Fin 4 → SchemeHomOver t E.f) (c : Fin 4 → ℕ) :
    E.L.mul t (E.L.mul t (E.L.mul t (nsmulPt E.L t (c 0) (v 0)) (nsmulPt E.L t (c 1) (v 1)))
      (nsmulPt E.L t (c 2) (v 2))) (nsmulPt E.L t (c 3) (v 3)) = ∏ i, v i ^ c i := by
  rw [Fin.prod_univ_four, nsmulPt_eq_pow, nsmulPt_eq_pow, nsmulPt_eq_pow, nsmulPt_eq_pow]
  rfl

theorem pushPt_sum (R : SchemeHomOver t E.f) (c : Fin 4 → ℤ) (e : Fin 4 → ↥Λ) :
    pushPt (E.act (∑ i, c i • e i)) (E.act_over (∑ i, c i • e i)) R =
      ∏ i, (pushPt (E.act (e i)) (E.act_over (e i)) R) ^ (c i) := by
  rw [← orbitHom_ofAdd, ofAdd_sum, map_prod]
  simp only [ofAdd_zsmul, map_zpow, orbitHom_ofAdd]

theorem pushPt_pow (x : ↥Λ) (P : SchemeHomOver t E.f) (n : ℕ) :
    pushPt (E.act x) (E.act_over x) (P ^ n) = (pushPt (E.act x) (E.act_over x) P) ^ n :=
  map_pow (actPt E t x) P n

theorem pushPt_one (x : ↥Λ) : pushPt (E.act x) (E.act_over x) (1 : SchemeHomOver t E.f) = 1 :=
  map_one (actPt E t x)

end

section
variable (E : FakeEllipticCurve Λ N S) (k : Type u) [Field k] (sk : S →+* k)

theorem sectionAt_pushPt (x : ↥Λ) (P : SchemeHomOver (𝟙 (Spec (CommRingCat.of S))) E.f) :
    FakeEllipticCurve.sectionAt (pushPt (E.act x) (E.act_over x) P) k sk =
      pushPt (E.act x) (E.act_over x) (FakeEllipticCurve.sectionAt P k sk) := by
  apply Subtype.ext
  simp only [FakeEllipticCurve.sectionAt, pushPt, mapPt_coe, schemeHomOverComp_coe, Category.assoc]

theorem sectionAt_mul (P Q : SchemeHomOver (𝟙 (Spec (CommRingCat.of S))) E.f) :
    FakeEllipticCurve.sectionAt (P * Q) k sk = FakeEllipticCurve.sectionAt P k sk * FakeEllipticCurve.sectionAt Q k sk :=
  E.L.mul_natural _ _ _ _ P Q

theorem sectionAt_one :
    FakeEllipticCurve.sectionAt (1 : SchemeHomOver (𝟙 (Spec (CommRingCat.of S))) E.f) k sk = 1 :=
  E.L.one_natural _ _ _ _

noncomputable def sectionAtHom :
    SchemeHomOver (𝟙 (Spec (CommRingCat.of S))) E.f →* SchemeHomOver (geomPoint k sk) E.f :=
  { toFun := fun P => FakeEllipticCurve.sectionAt P k sk
    map_one' := sectionAt_one E k sk
    map_mul' := sectionAt_mul E k sk }

theorem sectionAt_pow (P : SchemeHomOver (𝟙 (Spec (CommRingCat.of S))) E.f) (n : ℕ) :
    FakeEllipticCurve.sectionAt (P ^ n) k sk = (FakeEllipticCurve.sectionAt P k sk) ^ n :=
  map_pow (sectionAtHom E k sk) P n

end

end DbAux

attribute [local instance] DbAux.ptGroup

open DbAux in

theorem solution
    {a b : ℚ} {Λ : Submodule ℤ ℍ[ℚ, a, b]} (hΛ : IsOrder Λ) {N : ℕ} {S : Type u} [CommRing S]
    (E : FakeEllipticCurve Λ N S) (m : ℕ) [NeZero m] (P : E.FullLevel m)
    (e : Fin 4 → ↥Λ)
    (hgen : ∀ x : ↥Λ, ∃ n : Fin 4 → ℤ, x = ∑ i, n i • e i)
    (hind : ∀ n : Fin 4 → ℤ, ∑ i, n i • e i = 0 → n = 0) :
      let Pe : Fin 4 → SchemeHomOver (𝟙 (Spec (CommRingCat.of S))) E.f :=
        fun i => pushPt (E.act (e i)) (E.act_over (e i)) P.P

      (∀ i : Fin 4, nsmulPt E.L (𝟙 (Spec (CommRingCat.of S))) m (Pe i) = E.L.one (𝟙 (Spec (CommRingCat.of S)))) ∧

      (∀ (k : Type u) [Field k] [IsAlgClosed k] (sk : S →+* k),
        (∀ R : SchemeHomOver (geomPoint k sk) E.f, nsmulPt E.L (geomPoint k sk) m R = E.L.one (geomPoint k sk) →
          ∃ n : Fin 4 → ℕ,
            E.L.mul (geomPoint k sk) (E.L.mul (geomPoint k sk) (E.L.mul (geomPoint k sk)
              (nsmulPt E.L (geomPoint k sk) (n 0) ((fun i => FakeEllipticCurve.sectionAt (Pe i) k sk) 0)) (nsmulPt E.L (geomPoint k sk) (n 1) ((fun i => FakeEllipticCurve.sectionAt (Pe i) k sk) 1)))
              (nsmulPt E.L (geomPoint k sk) (n 2) ((fun i => FakeEllipticCurve.sectionAt (Pe i) k sk) 2))) (nsmulPt E.L (geomPoint k sk) (n 3) ((fun i => FakeEllipticCurve.sectionAt (Pe i) k sk) 3)) = R) ∧
        (∀ n : Fin 4 → ℕ,
            E.L.mul (geomPoint k sk) (E.L.mul (geomPoint k sk) (E.L.mul (geomPoint k sk)
              (nsmulPt E.L (geomPoint k sk) (n 0) ((fun i => FakeEllipticCurve.sectionAt (Pe i) k sk) 0)) (nsmulPt E.L (geomPoint k sk) (n 1) ((fun i => FakeEllipticCurve.sectionAt (Pe i) k sk) 1)))
              (nsmulPt E.L (geomPoint k sk) (n 2) ((fun i => FakeEllipticCurve.sectionAt (Pe i) k sk) 2))) (nsmulPt E.L (geomPoint k sk) (n 3) ((fun i => FakeEllipticCurve.sectionAt (Pe i) k sk) 3)) = E.L.one (geomPoint k sk) →
          ∀ i : Fin 4, m ∣ n i)) := by
  classical
  intro Pe
  have hPe : ∀ i, Pe i = pushPt (E.act (e i)) (E.act_over (e i)) P.P := fun i => rfl
  have hm : m ≠ 0 := NeZero.ne m
  have hm0 : (0 : ℤ) < m := by exact_mod_cast Nat.pos_of_ne_zero hm
  have hmne : (m : ℤ) ≠ 0 := ne_of_gt hm0

  have hP1 : P.P ^ m = 1 := by rw [← nsmulPt_eq_pow]; exact P.torsion
  have hPe1 : ∀ i, Pe i ^ m = 1 := fun i => by rw [hPe, ← pushPt_pow, hP1, pushPt_one]
  refine ⟨fun i => by rw [nsmulPt_eq_pow, hPe1]; rfl, fun k _ _ sk => ?_⟩

  have hw : ∀ i, FakeEllipticCurve.sectionAt (Pe i) k sk =
      pushPt (E.act (e i)) (E.act_over (e i)) (FakeEllipticCurve.sectionAt P.P k sk) := fun i => by
    rw [hPe, sectionAt_pushPt]
  have hw1 : ∀ i, pushPt (E.act (e i)) (E.act_over (e i)) (FakeEllipticCurve.sectionAt P.P k sk) ^ m = 1 := fun i => by
    rw [← hw, ← sectionAt_pow, hPe1, sectionAt_one]
  constructor
  ·
    intro R hR
    obtain ⟨x, hx⟩ := P.generates k sk R hR
    obtain ⟨z, hz⟩ := hgen x
    obtain ⟨c, hc⟩ : ∃ c : Fin 4 → ℕ, ∀ i, ((c i : ℕ) : ℤ) = z i % (m : ℤ) :=
      ⟨fun i => ((z i) % (m : ℤ)).toNat, fun i => Int.toNat_of_nonneg (Int.emod_nonneg _ hmne)⟩
    refine ⟨c, (comb_eq E _ (fun i => FakeEllipticCurve.sectionAt (Pe i) k sk) c).trans ?_⟩
    show ∏ i, FakeEllipticCurve.sectionAt (Pe i) k sk ^ c i = R
    rw [← hx, pushPt_congr E _ hz, pushPt_sum]
    simp only [hw]
    refine Finset.prod_congr rfl fun i _ => ?_
    rw [zpow_eq_zpow_emod' (z i) (hw1 i), ← hc i, zpow_natCast]
  ·
    intro n hn i
    have hn' : ∏ i, FakeEllipticCurve.sectionAt (Pe i) k sk ^ n i = 1 := (comb_eq E _ (fun i => FakeEllipticCurve.sectionAt (Pe i) k sk) n).symm.trans hn
    simp only [hw] at hn'
    have hx1 : pushPt (E.act (∑ i, (n i : ℤ) • e i)) (E.act_over _) (FakeEllipticCurve.sectionAt P.P k sk) =
        E.L.one (geomPoint k sk) := by
      rw [pushPt_sum]; simp only [zpow_natCast]; exact hn'
    obtain ⟨y, hy⟩ := (P.annihilator k sk _).mp hx1
    obtain ⟨u, hu⟩ := hgen y
    have hΛ1 : (∑ i, (n i : ℤ) • e i : ↥Λ) = (m : ℤ) • y := by
      apply Subtype.ext
      rw [hy, Submodule.coe_smul, ← Int.cast_smul_eq_zsmul ℚ, Int.cast_natCast]
    have hΛ2 : (∑ i, ((n i : ℤ) - m * u i) • e i : ↥Λ) = 0 := by
      simp only [sub_smul, Finset.sum_sub_distrib, hΛ1, hu, Finset.smul_sum, smul_smul, sub_self]
    have h3 := congr_fun (hind _ hΛ2) i
    simp only [Pi.zero_apply, sub_eq_zero] at h3
    exact Int.natCast_dvd_natCast.mp ⟨u i, h3⟩
