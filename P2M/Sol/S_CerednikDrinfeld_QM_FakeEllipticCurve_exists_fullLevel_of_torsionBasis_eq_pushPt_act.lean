import Definitions.Def_CerednikDrinfeld_QMFineModuli
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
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
namespace P2MW.S_CerednikDrinfeld_QM_FakeEllipticCurve_exists_fullLevel_of_torsionBasis_eq_pushPt_act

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

theorem one_def : (1 : SchemeHomOver t E.f) = E.L.one t := rfl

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

theorem pushPt_zsmul (R : SchemeHomOver t E.f) (z : ℤ) (x : ↥Λ) :
    pushPt (E.act (z • x)) (E.act_over (z • x)) R = (pushPt (E.act x) (E.act_over x) R) ^ z := by
  rw [← orbitHom_ofAdd, ← orbitHom_ofAdd, ofAdd_zsmul, map_zpow]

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
    (E : FakeEllipticCurve Λ N S) (m : ℕ)
    (e : Fin 4 → ↥Λ)
    (hgen : ∀ x : ↥Λ, ∃ n : Fin 4 → ℤ, x = ∑ i, n i • e i)
    (hind : ∀ n : Fin 4 → ℤ, ∑ i, n i • e i = 0 → n = 0)
    (Q : Fin 4 → SchemeHomOver (𝟙 (Spec (CommRingCat.of S))) E.f)
    (P : SchemeHomOver (𝟙 (Spec (CommRingCat.of S))) E.f)
    (hQP : ∀ i : Fin 4, Q i = pushPt (E.act (e i)) (E.act_over (e i)) P)
    (hQ :

      (∀ i : Fin 4, nsmulPt E.L (𝟙 (Spec (CommRingCat.of S))) m (Q i) = E.L.one (𝟙 (Spec (CommRingCat.of S)))) ∧

      (∀ (k : Type u) [Field k] [IsAlgClosed k] (sk : S →+* k),
        (∀ R : SchemeHomOver (geomPoint k sk) E.f, nsmulPt E.L (geomPoint k sk) m R = E.L.one (geomPoint k sk) →
          ∃ n : Fin 4 → ℕ,
            E.L.mul (geomPoint k sk) (E.L.mul (geomPoint k sk) (E.L.mul (geomPoint k sk)
              (nsmulPt E.L (geomPoint k sk) (n 0) ((fun i => FakeEllipticCurve.sectionAt (Q i) k sk) 0)) (nsmulPt E.L (geomPoint k sk) (n 1) ((fun i => FakeEllipticCurve.sectionAt (Q i) k sk) 1)))
              (nsmulPt E.L (geomPoint k sk) (n 2) ((fun i => FakeEllipticCurve.sectionAt (Q i) k sk) 2))) (nsmulPt E.L (geomPoint k sk) (n 3) ((fun i => FakeEllipticCurve.sectionAt (Q i) k sk) 3)) = R) ∧
        (∀ n : Fin 4 → ℕ,
            E.L.mul (geomPoint k sk) (E.L.mul (geomPoint k sk) (E.L.mul (geomPoint k sk)
              (nsmulPt E.L (geomPoint k sk) (n 0) ((fun i => FakeEllipticCurve.sectionAt (Q i) k sk) 0)) (nsmulPt E.L (geomPoint k sk) (n 1) ((fun i => FakeEllipticCurve.sectionAt (Q i) k sk) 1)))
              (nsmulPt E.L (geomPoint k sk) (n 2) ((fun i => FakeEllipticCurve.sectionAt (Q i) k sk) 2))) (nsmulPt E.L (geomPoint k sk) (n 3) ((fun i => FakeEllipticCurve.sectionAt (Q i) k sk) 3)) = E.L.one (geomPoint k sk) →
          ∀ i : Fin 4, m ∣ n i))) :
    ∃ FL : E.FullLevel m, FL.P = P := by
  classical
  obtain ⟨hQi, hQk⟩ := hQ

  have hQ1 : ∀ i, Q i ^ m = 1 := fun i => by rw [← nsmulPt_eq_pow]; exact hQi i

  have htor : nsmulPt E.L (𝟙 (Spec (CommRingCat.of S))) m P = E.L.one (𝟙 (Spec (CommRingCat.of S))) := by
    obtain ⟨c, hc⟩ := hgen ⟨1, hΛ.one_mem⟩
    have hP1 : P = pushPt (E.act ⟨1, hΛ.one_mem⟩) (E.act_over _) P := by
      apply Subtype.ext
      simp only [pushPt, mapPt_coe, E.act_one hΛ.one_mem, Category.comp_id]
    rw [nsmulPt_eq_pow, hP1, pushPt_congr E _ hc, pushPt_sum]
    simp only [← hQP]
    rw [← DbAux.one_def, ← Finset.prod_pow]
    refine Finset.prod_eq_one fun i _ => ?_
    rw [← zpow_natCast, ← zpow_mul, mul_comm, zpow_mul, zpow_natCast, hQ1, one_zpow]

  have hsQ : ∀ (k : Type u) [Field k] [IsAlgClosed k] (sk : S →+* k) (i : Fin 4),
      pushPt (E.act (e i)) (E.act_over (e i)) (FakeEllipticCurve.sectionAt P k sk) =
        FakeEllipticCurve.sectionAt (Q i) k sk := by
    intro k _ _ sk i
    rw [← sectionAt_pushPt, ← hQP]
  have hsQ1 : ∀ (k : Type u) [Field k] [IsAlgClosed k] (sk : S →+* k) (i : Fin 4),
      (FakeEllipticCurve.sectionAt (Q i) k sk) ^ m = 1 := by
    intro k _ _ sk i
    rw [← sectionAt_pow, ← nsmulPt_eq_pow, hQi i]
    exact sectionAt_one E k sk
  refine ⟨⟨P, htor, ?_, ?_⟩, rfl⟩
  ·
    intro k _ _ sk R hR
    obtain ⟨n, hn⟩ := (hQk k sk).1 R hR
    refine ⟨∑ i, (n i : ℤ) • e i, ?_⟩
    rw [pushPt_sum]
    simp only [zpow_natCast, hsQ]
    rw [Fin.prod_univ_four, ← nsmulPt_eq_pow, ← nsmulPt_eq_pow, ← nsmulPt_eq_pow, ← nsmulPt_eq_pow]
    exact hn
  ·
    intro k _ _ sk x
    constructor
    · intro hx
      obtain ⟨z, hz⟩ := hgen x
      by_cases hm : m = 0
      ·
        exfalso
        subst hm
        set v : Fin 4 → SchemeHomOver (geomPoint k sk) E.f := fun i => FakeEllipticCurve.sectionAt (Q i) k sk with hv
        obtain ⟨n, hn⟩ := (hQk k sk).1 (v 0)⁻¹ rfl
        have hn' : ∏ i, v i ^ n i = (v 0)⁻¹ := (comb_eq E _ v n).symm.trans hn
        rw [Fin.prod_univ_four] at hn'
        have key := (hQk k sk).2 (fun i => n i + if i = 0 then 1 else 0)
          ((comb_eq E _ v (fun i => n i + if i = 0 then 1 else 0)).trans ?_) 0
        · simp at key
        · rw [Fin.prod_univ_four, if_pos rfl, if_neg (by decide : ¬ (1 : Fin 4) = 0),
            if_neg (by decide : ¬ (2 : Fin 4) = 0), if_neg (by decide : ¬ (3 : Fin 4) = 0),
            add_zero, add_zero, add_zero, pow_succ, ← DbAux.one_def]
          calc v 0 ^ n 0 * v 0 * v 1 ^ n 1 * v 2 ^ n 2 * v 3 ^ n 3
              = (v 0 ^ n 0 * v 1 ^ n 1 * v 2 ^ n 2 * v 3 ^ n 3) * v 0 := by
                simp only [mul_assoc, mul_comm, mul_left_comm]
            _ = (v 0)⁻¹ * v 0 := by rw [hn']
            _ = 1 := inv_mul_cancel _
      ·
        have hm0 : (0 : ℤ) < m := by exact_mod_cast Nat.pos_of_ne_zero hm
        have hmne : (m : ℤ) ≠ 0 := ne_of_gt hm0
        rw [pushPt_congr E _ hz, pushPt_sum] at hx
        simp only [hsQ] at hx

        obtain ⟨c, hc⟩ : ∃ c : Fin 4 → ℕ, ∀ i, ((c i : ℕ) : ℤ) = z i % (m : ℤ) :=
          ⟨fun i => ((z i) % (m : ℤ)).toNat, fun i => Int.toNat_of_nonneg (Int.emod_nonneg _ hmne)⟩
        have hzc : ∀ i, FakeEllipticCurve.sectionAt (Q i) k sk ^ (z i) = FakeEllipticCurve.sectionAt (Q i) k sk ^ (c i) := by
          intro i
          rw [zpow_eq_zpow_emod' (z i) (hsQ1 k sk i), ← hc i, zpow_natCast]
        simp only [hzc] at hx
        have hdiv := (hQk k sk).2 c ((comb_eq E _ (fun i => FakeEllipticCurve.sectionAt (Q i) k sk) c).trans hx)

        have hw : ∀ i, ∃ w : ℤ, z i = m * w := by
          intro i
          have hci : c i < m := by
            have h1 : ((c i : ℕ) : ℤ) < m := by rw [hc i]; exact Int.emod_lt_of_pos _ hm0
            exact_mod_cast h1
          have hc0 : c i = 0 := Nat.eq_zero_of_dvd_of_lt (hdiv i) hci
          have hz0 : z i % m = 0 := by rw [← hc i, hc0]; simp
          exact Int.dvd_of_emod_eq_zero hz0
        choose w hw using hw
        refine ⟨∑ i, w i • e i, ?_⟩
        rw [hz]
        have : (∑ i, z i • e i : ↥Λ) = (m : ℤ) • ∑ i, w i • e i := by
          rw [Finset.smul_sum]
          refine Finset.sum_congr rfl fun i _ => ?_
          rw [hw i, smul_smul]
        rw [this, Submodule.coe_smul, ← Int.cast_smul_eq_zsmul ℚ, Int.cast_natCast]
    · rintro ⟨y, hy⟩
      have hxy : x = (m : ℤ) • y := by
        apply Subtype.ext
        rw [hy, Submodule.coe_smul, ← Int.cast_smul_eq_zsmul ℚ, Int.cast_natCast]
      rw [hxy, pushPt_zsmul, zpow_natCast, ← pushPt_pow, ← sectionAt_pow, ← nsmulPt_eq_pow, htor]
      change pushPt (E.act y) (E.act_over y) (FakeEllipticCurve.sectionAt (1 : SchemeHomOver _ E.f) k sk) = 1
      rw [sectionAt_one, pushPt_one]
