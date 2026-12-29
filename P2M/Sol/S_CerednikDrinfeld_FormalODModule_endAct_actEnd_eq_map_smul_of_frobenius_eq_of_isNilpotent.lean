module
public import Mathlib
public import Definitions.Def_MvFormalGroup_NegV2
public import Definitions.Def_MvFormalGroup_CartierModule
public import Definitions.Def_MvFormalGroup_CartierModuleHomothety
public import Definitions.Def_MvFormalGroup_CartierModuleWittAction
public import Definitions.Def_MvFormalGroup_CartierModuleIntVerschiebung
public import Definitions.Def_MvFormalGroup_CartierModuleBaseChange
public import Definitions.Def_CerednikDrinfeld_SpecialFormalModule
public import Definitions.Def_CerednikDrinfeld_CartierGradedPiece
public import Definitions.Def_CerednikDrinfeld_CartierStructureConstants

public import Theorems.Thm_WittVector_exists_forall_ghostComponent_eq_of_sub_frobeniusLift_mem
public import Theorems.Thm_WittVector_coeff_eq_coeff_of_forall_ghostComponent_eq
public import Theorems.Thm_MvFormalGroup_CartierModule_existsUnique_forall_eq_sum_range_verschiebungInt_iterate_add
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_CerednikDrinfeld_FormalODModule_endAct_actEnd_eq_map_smul_of_frobenius_eq_of_isNilpotent

set_option autoImplicit false

universe u

open MvPowerSeries

namespace FFromPi

section W1

variable {p : ℕ} [hp : Fact p.Prime] {R : Type u} [CommRing R]

open MvFormalGroup MvFormalGroup.WittLaw in

theorem mulFam_verschiebung_eq (w : WittVector p R) (n : ℕ) :
    mulFam p (WittVector.verschiebung w) n =
      subst (fun k => subst (frobPolyFam p R) (mulFam p w k)) (verFam R n) := by
  have hcV : cVec p (τ := ℕ) (WittVector.verschiebung w) = WittVector.verschiebung (cVec p w) :=
    WittVector.map_verschiebung _ w
  have hL : mulFam p (WittVector.verschiebung w) n =
      (((WittVector.verschiebung (cVec p w * WittVector.frobenius (xTaut p R))).coeff n :
        MvPolynomial ℕ R) : MvPowerSeries ℕ R) := by
    rw [mulFam_apply, WittVector.verschiebung_mul_frobenius, ← hcV]
    rfl
  have hR : ∀ k, subst (frobPolyFam p R) (mulFam p w k) =
      (((cVec p w * WittVector.frobenius (xTaut p R)).coeff k : MvPolynomial ℕ R) :
        MvPowerSeries ℕ R) := by
    intro k
    have hf : frobPolyFam p R = fun m => (frobPoly p R m : MvPowerSeries ℕ R) := rfl
    rw [hf, mulFam_apply, ← WittLaw.coe_aeval, aeval_mulPoly, mk_frobPoly]
  have hS : HasSubst (fun k => subst (frobPolyFam p R) (mulFam p w k)) := by
    have h := (hasSubst_mulFam (p := p) w).comp (hasSubst_frobPolyFam (p := p) (R := R))
    simpa only [coe_substAlgHom] using h
  rw [hL]
  cases n with
  | zero =>
    rw [WittVector.verschiebung_coeff_zero, verFam_zero, MvPolynomial.coe_zero]
    rw [← coe_substAlgHom hS, map_zero]
  | succ k =>
    rw [WittVector.verschiebung_coeff_succ, verFam_succ, subst_X hS, hR]

open MvFormalGroup MvFormalGroup.CartierModule in

theorem verschiebung_smul_eq {d : ℕ} {Φ : MvFormalGroup d R} [Φ.IsComm]
    (w : WittVector p R) (f : CartierModule p Φ) :
    WittVector.verschiebung w • f = verschiebungInt (w • frobenius f) := by
  apply CartierModule.ext
  funext j
  show subst (WittLaw.mulFam p (WittVector.verschiebung w)) (f.toPowerSeries j) =
    subst (WittLaw.frobPolyFam p R) (subst (WittLaw.mulFam p w)
      (subst (WittLaw.verFam R) (f.toPowerSeries j)))
  have hS : HasSubst (fun k => subst (WittLaw.frobPolyFam p R) (WittLaw.mulFam p w k)) := by
    have h := (WittLaw.hasSubst_mulFam (p := p) w).comp (WittLaw.hasSubst_frobPolyFam (p := p) (R := R))
    simpa only [coe_substAlgHom] using h
  rw [subst_comp_subst_apply (WittLaw.hasSubst_mulFam w) WittLaw.hasSubst_frobPolyFam,
    subst_comp_subst_apply WittLaw.hasSubst_verFam hS]
  congr 1
  funext n
  exact mulFam_verschiebung_eq w n

end W1

section W2

variable {p : ℕ} [hp : Fact p.Prime] {R : Type u} [CommRing R]

theorem eq_teichmuller_add_verschiebung_shift (w : WittVector p R) :
    w = WittVector.teichmuller p (w.coeff 0) + WittVector.verschiebung (w.shift 1) := by
  have h := WittVector.init_add_tail w 1
  have hi : WittVector.init 1 w = WittVector.teichmuller p (w.coeff 0) := by
    ext n
    simp only [WittVector.init, WittVector.select]
    cases n with
    | zero => simp
    | succ n => simp [WittVector.teichmuller_coeff_pos p (w.coeff 0) (n + 1) (Nat.succ_pos n)]
  have ht : WittVector.tail 1 w = WittVector.verschiebung (w.shift 1) := by
    ext n
    simp only [WittVector.tail, WittVector.select, WittVector.coeff_mk]
    cases n with
    | zero => simp
    | succ n => simp [WittVector.shift_coeff, Nat.add_comm]
  rw [hi, ht] at h
  exact h.symm

end W2

section W3

variable (p : ℕ) [hp : Fact p.Prime]

end W3

end FFromPi

noncomputable section

namespace N1

open MvFormalGroup MvFormalGroup.CartierModule CerednikDrinfeld

variable {p : ℕ} [hp : Fact p.Prime]

theorem exists_algebraMap_eq_of_pow_eq (x : GaloisField p 2) (hx : x ^ p = x) :
    ∃ y : ZMod p, algebraMap (ZMod p) (GaloisField p 2) y = x := by
  classical
  haveI : Fintype (GaloisField p 2) := Fintype.ofFinite _
  set P : Polynomial (GaloisField p 2) := Polynomial.X ^ p - Polynomial.X with hP
  have hp1 : 1 < p := hp.out.one_lt
  have hP0 : P ≠ 0 := FiniteField.X_pow_card_sub_X_ne_zero _ hp1
  set T : Finset (GaloisField p 2) := Finset.univ.image (algebraMap (ZMod p) (GaloisField p 2)) with hT
  set S : Finset (GaloisField p 2) := P.roots.toFinset with hS
  have hTS : T ⊆ S := by
    intro z hz
    obtain ⟨y, -, rfl⟩ := Finset.mem_image.mp hz
    rw [hS, Multiset.mem_toFinset, Polynomial.mem_roots hP0, Polynomial.IsRoot, hP, Polynomial.eval_sub,
      Polynomial.eval_pow, Polynomial.eval_X, ← map_pow, ZMod.pow_card, sub_self]
  have hcardT : T.card = p := by
    rw [hT, Finset.card_image_of_injective _ (algebraMap (ZMod p) (GaloisField p 2)).injective,
      Finset.card_univ, ZMod.card]
  have hcardS : S.card ≤ p := by
    calc S.card ≤ Multiset.card P.roots := Multiset.toFinset_card_le _
      _ ≤ P.natDegree := Polynomial.card_roots' P
      _ = p := FiniteField.X_pow_card_sub_X_natDegree_eq _ hp1
  have hEq : T = S := Finset.eq_of_subset_of_card_le hTS (by rw [hcardT]; exact hcardS)
  have hxS : x ∈ S := by
    rw [hS, Multiset.mem_toFinset, Polynomial.mem_roots hP0, Polynomial.IsRoot, hP, Polynomial.eval_sub,
      Polynomial.eval_pow, Polynomial.eval_X, hx, sub_self]
  rw [← hEq, hT, Finset.mem_image] at hxS
  obtain ⟨y, -, hy⟩ := hxS
  exact ⟨y, hy⟩

theorem exists_nat_add_pow_mul_of_frobenius_eq (a : Zp2 p) (ha : WittVector.frobenius a = a) (N : ℕ) :
    ∃ (k : ℕ) (t : Zp2 p), a = (k : Zp2 p) + (p : Zp2 p) ^ N * t := by
  classical

  have hcoeff : ∀ n, ∃ y : ZMod p, algebraMap (ZMod p) (GaloisField p 2) y = a.coeff n := by
    intro n
    apply exists_algebraMap_eq_of_pow_eq
    have := congrArg (fun w : Zp2 p => w.coeff n) ha
    simpa using this
  choose c hc using hcoeff
  set a' : WittVector p (ZMod p) := WittVector.mk p c with ha'
  have hmap : WittVector.map (algebraMap (ZMod p) (GaloisField p 2)) a' = a := by
    refine WittVector.ext fun n => ?_
    rw [WittVector.map_coeff, ha', WittVector.coeff_mk, hc]

  set x : PadicInt p := WittVector.equiv p a' with hx
  obtain ⟨t'', ht''⟩ := Ideal.mem_span_singleton'.mp (PadicInt.appr_spec N x)

  set ι : WittVector p (ZMod p) →+* Zp2 p := WittVector.map (algebraMap (ZMod p) (GaloisField p 2)) with hι
  refine ⟨PadicInt.appr x N, ι ((WittVector.equiv p).symm t''), ?_⟩
  have hx' : x = (PadicInt.appr x N : PadicInt p) + (p : PadicInt p) ^ N * t'' := by
    rw [mul_comm, ht'', add_sub_cancel]
  have := congrArg (fun z => ι ((WittVector.equiv p).symm z)) hx'
  simp only [map_add, map_mul, map_pow, map_natCast] at this
  rw [← hmap]
  rw [← this, hx, RingEquiv.symm_apply_apply]

section Module

variable {B : Type u} [CommRing B] {d : ℕ} {Φ : MvFormalGroup d B} [Φ.IsComm]

theorem smul_iterV (m : ℕ) (w : WittVector p B) (x : CartierModule p Φ) :
    w • (⇑(verschiebungInt (p := p) (Φ := Φ)))^[m] x =
      (⇑(verschiebungInt (p := p) (Φ := Φ)))^[m] (((⇑(WittVector.frobenius (p := p) (R := B)))^[m] w) • x) := by
  induction m generalizing w x with
  | zero => rfl
  | succ m ih =>
    rw [Function.iterate_succ_apply', smul_verschiebungInt, ih, Function.iterate_succ_apply]
    exact (Function.iterate_succ_apply' (⇑(verschiebungInt (p := p) (Φ := Φ))) m _).symm

theorem iterate_frobenius_natCast (m n : ℕ) :
    (⇑(WittVector.frobenius (p := p) (R := B)))^[m] (n : WittVector p B) = n := by
  induction m with
  | zero => rfl
  | succ m ih => rw [Function.iterate_succ_apply', ih, map_natCast]

theorem eq_zero_of_forall_exists_iterate (x : CartierModule p Φ)
    (hx : ∀ N : ℕ, ∃ t : CartierModule p Φ, x = (⇑(verschiebungInt (p := p) (Φ := Φ)))^[N] t) :
    x = 0 := by
  obtain ⟨s, hs, huniq⟩ :=
    MvFormalGroup.CartierModule.existsUnique_forall_eq_sum_range_verschiebungInt_iterate_add p Φ (fun _ => 0)
  have h0 : (0 : CartierModule p Φ) = s := huniq 0 (fun N => ⟨0, by simp⟩)
  have h1 : x = s := huniq x (fun N => by
    obtain ⟨t, ht⟩ := hx N
    exact ⟨t, by simpa using ht⟩)
  rw [h1, ← h0]

theorem pow_smul_eq_iterV (e : ℕ) (he : (p : B) ^ e = 0) :
    ∀ (N : ℕ) (g : CartierModule p Φ), ∃ y : CartierModule p Φ,
      ((p ^ (e * N) : ℕ) : WittVector p B) • g = (⇑(verschiebungInt (p := p) (Φ := Φ)))^[N] y := by
  set w : WittVector p B := ((p ^ e : ℕ) : WittVector p B).shift 1 with hw
  have hpe : ((p ^ e : ℕ) : WittVector p B) = WittVector.verschiebung w := by
    have h := FFromPi.eq_teichmuller_add_verschiebung_shift (p := p) ((p ^ e : ℕ) : WittVector p B)
    have h0 : ((p ^ e : ℕ) : WittVector p B).coeff 0 = 0 := by
      have : ((p ^ e : ℕ) : WittVector p B).coeff 0 =
          WittVector.constantCoeff ((p ^ e : ℕ) : WittVector p B) := rfl
      rw [this, map_natCast, Nat.cast_pow, he]
    rw [h0, WittVector.teichmuller_zero, zero_add] at h
    exact h
  intro N
  induction N with
  | zero => intro g; exact ⟨g, by simp⟩
  | succ N ih =>
    intro g
    obtain ⟨y, hy⟩ := ih g
    refine ⟨w • frobenius y, ?_⟩
    have hsplit : (p ^ (e * (N + 1)) : ℕ) = p ^ e * p ^ (e * N) := by
      rw [Nat.mul_succ, pow_add, mul_comm]
    rw [hsplit, Nat.cast_mul, mul_smul, hy, smul_iterV, iterate_frobenius_natCast, hpe,
      FFromPi.verschiebung_smul_eq, ← Function.iterate_succ_apply]

end Module

section EndAct
variable {B : Type u} [CommRing B] {d : ℕ} {Φ : MvFormalGroup d B} [Φ.IsComm]

theorem endAct_add_apply (φ ψ : MvFormalGroup.End Φ) (f : CartierModule p Φ) :
    endAct (φ + ψ) f = endAct φ f + endAct ψ f := by
  rw [map_add]; rfl

theorem endAct_mul_apply (φ ψ : MvFormalGroup.End Φ) (f : CartierModule p Φ) :
    endAct (φ * ψ) f = endAct φ (endAct ψ f) := by
  rw [map_mul]; rfl

end EndAct

theorem main (p : ℕ) [Fact p.Prime] {B : Type u} [CommRing B] (j : CerednikDrinfeld.Zp2 p →+* B)
    (hB : IsNilpotent (p : B)) (X : CerednikDrinfeld.FormalODModule p B)
    (θ : CerednikDrinfeld.Zp2 p →+* WittVector p (CerednikDrinfeld.Zp2 p))
    (hθ : ∀ (a : CerednikDrinfeld.Zp2 p) (n : ℕ),
      WittVector.ghostComponent n (θ a) = (⇑(WittVector.frobenius (p := p) (R := GaloisField p 2)))^[n] a)
    (a : CerednikDrinfeld.Zp2 p) (ha : WittVector.frobenius a = a)
    (f : MvFormalGroup.CartierModule p X.F) :
    MvFormalGroup.CartierModule.endAct (X.actEnd a) f = WittVector.map j (θ a) • f := by
  obtain ⟨e, he⟩ := hB
  apply eq_of_sub_eq_zero
  apply eq_zero_of_forall_exists_iterate
  intro N
  obtain ⟨k, t, hk⟩ := exists_nat_add_pow_mul_of_frobenius_eq a ha (e * N)
  obtain ⟨y, hy⟩ := pow_smul_eq_iterV (Φ := X.F) e he N
    (endAct (X.actEnd t) f - WittVector.map j (θ t) • f)
  refine ⟨y, ?_⟩
  rw [← hy]

  have hL : endAct (X.actEnd a) f =
      (k : WittVector p B) • f + ((p ^ (e * N) : ℕ) : WittVector p B) • endAct (X.actEnd t) f := by
    rw [← FormalODModule.actRingHom_apply, hk, map_add, map_mul, map_pow, map_natCast, map_natCast,
      ← Nat.cast_pow, endAct_add_apply, endAct_mul_apply, endAct_natCast, endAct_natCast,
      FormalODModule.actRingHom_apply, Nat.cast_smul_eq_nsmul, Nat.cast_smul_eq_nsmul]
  have hR : WittVector.map j (θ a) • f =
      (k : WittVector p B) • f + ((p ^ (e * N) : ℕ) : WittVector p B) • (WittVector.map j (θ t) • f) := by
    rw [hk, map_add, map_mul, map_natCast, map_pow, map_natCast, map_add, map_mul, map_natCast, map_pow,
      map_natCast, add_smul, mul_smul, Nat.cast_pow]
  rw [hL, hR, add_sub_add_left_eq_sub, smul_sub]

end N1

end

theorem solution
    (p : ℕ) [Fact p.Prime] {B : Type u} [CommRing B] (j : CerednikDrinfeld.Zp2 p →+* B)
    (hB : IsNilpotent (p : B)) (X : CerednikDrinfeld.FormalODModule p B)
    (θ : CerednikDrinfeld.Zp2 p →+* WittVector p (CerednikDrinfeld.Zp2 p))
    (hθ : ∀ (a : CerednikDrinfeld.Zp2 p) (n : ℕ),
      WittVector.ghostComponent n (θ a) = (⇑(WittVector.frobenius (p := p) (R := GaloisField p 2)))^[n] a)
    (a : CerednikDrinfeld.Zp2 p) (ha : WittVector.frobenius a = a)
    (f : MvFormalGroup.CartierModule p X.F) :
    MvFormalGroup.CartierModule.endAct (X.actEnd a) f = WittVector.map j (θ a) • f := N1.main p j hB X θ hθ a ha f
