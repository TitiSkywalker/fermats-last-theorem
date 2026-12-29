module
public import Mathlib
public import Definitions.Def_MvFormalGroup_NegV2
public import Definitions.Def_MvFormalGroup_PointsV2
public import Definitions.Def_CerednikDrinfeld_SpecialFormalModule
public import Definitions.Def_CerednikDrinfeld_QMModuli
public import Definitions.Def_AlgebraicGeometry_FormalGroupAlongSection
public import Definitions.Def_CerednikDrinfeld_QMFormalCompletionAlong
public import Theorems.Thm_MvFormalGroup_nilEval_eq_adicEval_of_pow_succ_eq_bot
public import Theorems.Thm_MvPowerSeries_existsUnique_apply_eq_adicEval_of_natural_of_isNilpotent
public import Theorems.Thm_CerednikDrinfeld_FormalODModule_HasKernelOfDegree_comp
public import Theorems.Thm_CerednikDrinfeld_FormalODModule_HasKernelOfDegree_comp_X_pow
public import Theorems.Thm_CerednikDrinfeld_FormalODModule_HasKernelOfDegree_eq_of_pow_of_pow
public import Theorems.Thm_CerednikDrinfeld_FormalODModule_hasKernelOfDegree_of_span_range_eq
public import Theorems.Thm_MvFormalGroup_mem_span_of_forall_nilEval_eq_zero
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_CerednikDrinfeld_FormalODModule_eq_and_add_eq_add_of_hasKernelOfDegree_of_comp_act_pow_eq_comp
attribute [-instance] instTopologicallyFGOfFiniteType

set_option autoImplicit false

open CategoryTheory AlgebraicGeometry NeronModelInfra GoodReductionJacobian CerednikDrinfeld CerednikDrinfeld.SpecialFormal CerednikDrinfeld.QM CerednikDrinfeld.QM.FakeEllipticCurve

open scoped Quaternion
open MvPowerSeries

noncomputable section

namespace XD

theorem isAdicComplete_of_pow_eq_bot {C : Type*} [CommRing C] (J : Ideal C) {M : ℕ} (hM : J ^ M = ⊥) :
    IsAdicComplete J C := by
  haveI : IsHausdorff J C := ⟨fun x hx => by
    have := hx M
    rw [hM] at this
    simpa using this⟩
  haveI : IsPrecomplete J C := ⟨fun {f} hf => ⟨f M, fun m => by
    by_cases hm : m ≤ M
    · exact hf hm
    · push Not at hm
      have h1 : f M ≡ f m [SMOD (J ^ M • ⊤ : Submodule C C)] := hf hm.le
      have h2 : (J ^ m • ⊤ : Submodule C C) = ⊥ := by
        rw [show m = M + (m - M) by omega, pow_add, hM, Ideal.bot_mul]; simp
      have h3 : (J ^ M • ⊤ : Submodule C C) = ⊥ := by rw [hM]; simp
      rw [h2]; rw [h3] at h1
      exact h1.symm⟩⟩
  exact ⟨⟩

theorem nilEval_mem {B : Type} [CommRing B] {σ : Type} [Fintype σ] [DecidableEq σ]
    {B' : Type} [CommRing B'] [Algebra B B'] (J : Ideal B') (n : ℕ)
    (φ : MvPowerSeries σ B) (hφ : MvPowerSeries.constantCoeff φ = 0) (s : σ → B') (hs : ∀ i, s i ∈ J) :
    MvFormalGroup.nilEval n φ s ∈ J := by
  classical
  unfold MvFormalGroup.nilEval
  rw [MvPolynomial.aeval_def, MvPolynomial.eval₂_eq]
  refine Ideal.sum_mem _ fun d _ => ?_
  by_cases hd : d = 0
  · subst hd
    have : MvPolynomial.coeff 0 (MvPowerSeries.trunc' B (Finsupp.equivFunOnFinite.symm fun _ => n) φ) = 0 := by
      rw [MvPowerSeries.coeff_trunc', if_pos (show (0 : σ →₀ ℕ) ≤ Finsupp.equivFunOnFinite.symm (fun _ => n) from bot_le),
        MvPowerSeries.coeff_zero_eq_constantCoeff_apply, hφ]
    rw [this, map_zero, zero_mul]
    exact Ideal.zero_mem _
  · obtain ⟨i, hi⟩ : ∃ i, d i ≠ 0 := by
      by_contra hcon
      push Not at hcon
      exact hd (Finsupp.ext hcon)
    have hmem : i ∈ d.support := Finsupp.mem_support_iff.mpr hi
    refine Ideal.mul_mem_left _ _ ?_
    rw [← Finset.mul_prod_erase _ _ hmem]
    refine Ideal.mul_mem_right _ _ ?_
    exact Ideal.pow_mem_of_mem J (hs i) _ (Nat.pos_of_ne_zero hi)

section NilEval

theorem nilEval_subst {R : Type} [CommRing R] {C : Type} [CommRing C] [Algebra R C] (J : Ideal C) (n : ℕ)
    (hJ : J ^ (n + 1) = ⊥) (g : Fin 2 → MvPowerSeries (Fin 2) R) (hg : ∀ j, MvPowerSeries.constantCoeff (g j) = 0)
    (f : MvPowerSeries (Fin 2) R) (x : Fin 2 → C) (hx : ∀ i, x i ∈ J) :
    MvFormalGroup.nilEval n (subst g f) x = MvFormalGroup.nilEval n f (fun j => MvFormalGroup.nilEval n (g j) x) := by
  haveI : IsAdicComplete J C := isAdicComplete_of_pow_eq_bot J hJ
  have hxr : ∀ i, x i ∈ J.radical := fun i => Ideal.le_radical (hx i)
  have hmem : ∀ j, MvFormalGroup.nilEval n (g j) x ∈ J := fun j => nilEval_mem J n (g j) (hg j) x hx
  rw [MvFormalGroup.nilEval_eq_adicEval_of_pow_succ_eq_bot J n hJ _ x hx,
    MvFormalGroup.adicEval_subst J hxr (hasSubst_of_constantCoeff_zero hg) f,
    MvFormalGroup.nilEval_eq_adicEval_of_pow_succ_eq_bot J n hJ f _ hmem]
  congr 1
  funext j
  exact (MvFormalGroup.nilEval_eq_adicEval_of_pow_succ_eq_bot J n hJ (g j) x hx).symm

end NilEval

section Coordinates

variable {B : Type} [CommRing B] {A : Scheme.{0}} {f : A ⟶ Spec (CommRingCat.of B)}

end Coordinates

section Points

variable {B : Type} [CommRing B] {A A' A'' : Scheme.{0}}
  {f : A ⟶ Spec (CommRingCat.of B)} {f' : A' ⟶ Spec (CommRingCat.of B)} {f'' : A'' ⟶ Spec (CommRingCat.of B)}

end Points

section IsoCalculus

variable {B : Type} [CommRing B] {A A' : Scheme.{0}}
  {f : A ⟶ Spec (CommRingCat.of B)} {f' : A' ⟶ Spec (CommRingCat.of B)}

end IsoCalculus

section Degree

variable {r : ℕ} [Fact r.Prime] {D : Type} [CommRing D]

def frob (r : ℕ) (D : Type) [CommRing D] (j : ℕ) : Series D :=
  fun i => (MvPowerSeries.X i : MvPowerSeries (Fin 2) D) ^ (r ^ j)

omit [Fact r.Prime] in
theorem frob_apply (j : ℕ) (i : Fin 2) :
    frob r D j i = (MvPowerSeries.X i : MvPowerSeries (Fin 2) D) ^ (r ^ j) := rfl

theorem constantCoeff_frob (j : ℕ) (i : Fin 2) : MvPowerSeries.constantCoeff (frob r D j i) = 0 := by
  rw [frob_apply, map_pow, MvPowerSeries.constantCoeff_X, zero_pow (pow_ne_zero _ (Fact.out : r.Prime).ne_zero)]

theorem frob_add (j k : ℕ) : frob r D (j + k) = (frob r D j).comp (frob r D k) := by
  funext i
  have hS : HasSubst (frob r D k) := hasSubst_of_constantCoeff_zero (constantCoeff_frob k)
  show (MvPowerSeries.X i : MvPowerSeries (Fin 2) D) ^ (r ^ (j + k)) = subst (frob r D k) ((MvPowerSeries.X i) ^ (r ^ j))
  rw [← MvPowerSeries.coe_substAlgHom hS, map_pow, MvPowerSeries.coe_substAlgHom hS, subst_X hS, frob_apply,
    ← pow_mul, ← pow_add, add_comm]

theorem constantCoeff_act (Y : FormalODModule r D) (a : Zp2 r) (i : Fin 2) :
    MvPowerSeries.constantCoeff (Y.act a i) = 0 := (Y.isLawHom_act a).1 i

theorem hkd_act_pow [IsNoetherianRing D] (Y : FormalODModule r D)
    (hY : FormalODModule.HasKernelOfDegree (Y.act (r : Zp2 r)) (r ^ 4)) :
    ∀ e : ℕ, FormalODModule.HasKernelOfDegree (Y.act ((r : Zp2 r) ^ (e + 1))) (r ^ (4 * (e + 1)))
  | 0 => by simpa only [zero_add, pow_one] using hY
  | e + 1 => by
    have ih := hkd_act_pow Y hY e
    rw [pow_succ, Y.act_mul]
    have key := FormalODModule.HasKernelOfDegree.comp (φ := Y.act (r : Zp2 r)) (ψ := Y.act ((r : Zp2 r) ^ (e + 1)))
      (constantCoeff_act Y _) (constantCoeff_act Y _) hY ih
    rw [show r ^ 4 * r ^ (4 * (e + 1)) = r ^ (4 * (e + 1 + 1)) by ring] at key
    exact key

theorem subst_mem_span [IsNoetherianRing D] (Q : Series D) (hQ0 : ∀ i, MvPowerSeries.constantCoeff (Q i) = 0)
    (g : MvPowerSeries (Fin 2) D) (hg : MvPowerSeries.constantCoeff g = 0) :
    subst Q g ∈ Ideal.span (Set.range Q) := by
  classical
  apply MvFormalGroup.mem_span_of_forall_nilEval_eq_zero
  intro C _ _ J n hJ s hs hzero
  rw [nilEval_subst J n hJ Q hQ0 g s hs]
  have h0 : (fun j => MvFormalGroup.nilEval n (Q j) s) = fun _ => (0 : C) := funext fun j => hzero (Q j) ⟨j, rfl⟩
  rw [h0]
  have hmem := nilEval_mem (⊥ : Ideal C) n g hg (fun _ => (0 : C)) (fun _ => Submodule.zero_mem _)
  rwa [Ideal.mem_bot] at hmem

theorem span_comp_eq_of_leftInverse [IsNoetherianRing D] (u v Q : Series D)
    (hu0 : ∀ i, MvPowerSeries.constantCoeff (u i) = 0) (hv0 : ∀ i, MvPowerSeries.constantCoeff (v i) = 0)
    (hQ0 : ∀ i, MvPowerSeries.constantCoeff (Q i) = 0) (hvu : v.comp u = Series.id D) :
    Ideal.span (Set.range (u.comp Q)) = Ideal.span (Set.range Q) := by
  apply le_antisymm
  · rw [Ideal.span_le]
    rintro _ ⟨i, rfl⟩
    exact subst_mem_span Q hQ0 (u i) (hu0 i)
  · rw [Ideal.span_le]
    rintro _ ⟨i, rfl⟩
    have key : v.comp (u.comp Q) = Q := by
      rw [← Series.comp_assoc v u Q hu0 hQ0, hvu, Series.id_comp Q hQ0]
    have e : (v.comp (u.comp Q)) i ∈ Ideal.span (Set.range (u.comp Q)) :=
      subst_mem_span (u.comp Q) (Series.constantCoeff_comp hu0 hQ0) (v i) (hv0 i)
    rwa [key] at e

theorem hkd_comp_of_leftInverse [IsNoetherianRing D] (u v Q : Series D)
    (hu0 : ∀ i, MvPowerSeries.constantCoeff (u i) = 0) (hv0 : ∀ i, MvPowerSeries.constantCoeff (v i) = 0)
    (hQ0 : ∀ i, MvPowerSeries.constantCoeff (Q i) = 0) (hvu : v.comp u = Series.id D)
    {h : ℕ} (hQ : FormalODModule.HasKernelOfDegree Q (r ^ h)) :
    FormalODModule.HasKernelOfDegree (u.comp Q) (r ^ h) := by
  have hI := span_comp_eq_of_leftInverse u v Q hu0 hv0 hQ0 hvu
  refine FormalODModule.hasKernelOfDegree_of_span_range_eq r (u.comp Q) (Ideal.span (Set.range Q)) h hI
    hQ.1 hQ.2.1 ?_
  intro κ _ f
  have e1 : (Ideal.span (Set.range Q)).map (MvPowerSeries.map f) = Ideal.span (Set.range (Q.map f)) := by
    rw [Ideal.map_span, ← Set.range_comp]
    rfl
  rw [e1]
  exact hQ.2.2 κ f

theorem bookkeeping [IsNoetherianRing D] [Nontrivial D]
    (Y Y' : FormalODModule r D)
    (hY : FormalODModule.HasKernelOfDegree (Y.act (r : Zp2 r)) (r ^ 4))
    (hY' : FormalODModule.HasKernelOfDegree (Y'.act (r : Zp2 r)) (r ^ 4))
    (ρ ρ' : Series D) (hρ0 : ∀ i, MvPowerSeries.constantCoeff (ρ i) = 0) (hρ'0 : ∀ i, MvPowerSeries.constantCoeff (ρ' i) = 0)
    (n n' : ℕ) (hρ : FormalODModule.HasKernelOfDegree ρ (r ^ (4 * n))) (hρ' : FormalODModule.HasKernelOfDegree ρ' (r ^ (4 * n')))
    (u v : Series D) (hu0 : ∀ i, MvPowerSeries.constantCoeff (u i) = 0) (hv0 : ∀ i, MvPowerSeries.constantCoeff (v i) = 0)
    (hvu : v.comp u = Series.id D)
    (A A' : Series D) (hA0 : ∀ i, MvPowerSeries.constantCoeff (A i) = 0) (hA'0 : ∀ i, MvPowerSeries.constantCoeff (A' i) = 0)
    (j j' : ℕ) (hj : j ≤ 1) (hj' : j' ≤ 1)
    (hρA : ρ = A.comp (frob r D j)) (hρ'A : ρ' = A'.comp (frob r D j'))
    (e1 e2 : ℕ)
    (hanchor : (Y'.act ((r : Zp2 r) ^ (e1 + 1))).comp A' = u.comp ((Y.act ((r : Zp2 r) ^ (e2 + 1))).comp A)) :
    j' = j ∧ n' + e1 = n + e2 := by
  have hr0 : r ≠ 0 := (Fact.out : r.Prime).ne_zero
  have hr2 : 2 ≤ r := (Fact.out : r.Prime).two_le
  have cf : ∀ k i, MvPowerSeries.constantCoeff (frob r D k i) = 0 := fun k => constantCoeff_frob k
  have ca := constantCoeff_act (r := r) (D := D)

  have degL : FormalODModule.HasKernelOfDegree ((Y'.act ((r : Zp2 r) ^ (e1 + 1))).comp ρ') (r ^ (4 * n' + 4 * (e1 + 1))) := by
    have h := FormalODModule.HasKernelOfDegree.comp hρ'0 (ca Y' _) hρ' (hkd_act_pow Y' hY' e1)
    rw [← pow_add] at h
    exact h
  have degR0 : FormalODModule.HasKernelOfDegree ((Y.act ((r : Zp2 r) ^ (e2 + 1))).comp ρ) (r ^ (4 * n + 4 * (e2 + 1))) := by
    have h := FormalODModule.HasKernelOfDegree.comp hρ0 (ca Y _) hρ (hkd_act_pow Y hY e2)
    rw [← pow_add] at h
    exact h
  have cAρ : ∀ i, MvPowerSeries.constantCoeff (((Y.act ((r : Zp2 r) ^ (e2 + 1))).comp ρ) i) = 0 :=
    Series.constantCoeff_comp (ca Y _) hρ0
  have degR : FormalODModule.HasKernelOfDegree (u.comp ((Y.act ((r : Zp2 r) ^ (e2 + 1))).comp ρ))
      (r ^ (4 * n + 4 * (e2 + 1))) :=
    hkd_comp_of_leftInverse u v _ hu0 hv0 cAρ hvu degR0
  rcases Nat.le_total j j' with hle | hle
  · obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le hle

    have hid : (Y'.act ((r : Zp2 r) ^ (e1 + 1))).comp ρ' =
        (u.comp ((Y.act ((r : Zp2 r) ^ (e2 + 1))).comp ρ)).comp (frob r D k) := by
      rw [hρ'A, frob_add,
        ← Series.comp_assoc (Y'.act _) A' ((frob r D j).comp (frob r D k)) hA'0 (Series.constantCoeff_comp (cf j) (cf k)),
        hanchor,
        ← Series.comp_assoc (u.comp ((Y.act _).comp A)) (frob r D j) (frob r D k) (cf j) (cf k),
        Series.comp_assoc u ((Y.act _).comp A) (frob r D j) (Series.constantCoeff_comp (ca Y _) hA0) (cf j),
        Series.comp_assoc (Y.act _) A (frob r D j) hA0 (cf j), ← hρA]
    have d2 : FormalODModule.HasKernelOfDegree ((Y'.act ((r : Zp2 r) ^ (e1 + 1))).comp ρ')
        (r ^ (4 * n + 4 * (e2 + 1) + 2 * k)) := by
      rw [hid, show r ^ (4 * n + 4 * (e2 + 1) + 2 * k) = r ^ (4 * n + 4 * (e2 + 1)) * (r ^ k) ^ 2 by ring]
      exact FormalODModule.HasKernelOfDegree.comp_X_pow degR (pow_ne_zero k hr0)
    have := FormalODModule.HasKernelOfDegree.eq_of_pow_of_pow degL d2
    omega
  · obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le hle
    have hid : ((Y'.act ((r : Zp2 r) ^ (e1 + 1))).comp ρ').comp (frob r D k) =
        u.comp ((Y.act ((r : Zp2 r) ^ (e2 + 1))).comp ρ) := by
      rw [hρA, frob_add,
        ← Series.comp_assoc (Y.act _) A ((frob r D j').comp (frob r D k)) hA0 (Series.constantCoeff_comp (cf j') (cf k)),
        ← Series.comp_assoc u ((Y.act _).comp A) ((frob r D j').comp (frob r D k))
          (Series.constantCoeff_comp (ca Y _) hA0) (Series.constantCoeff_comp (cf j') (cf k)),
        ← hanchor,
        ← Series.comp_assoc ((Y'.act _).comp A') (frob r D j') (frob r D k) (cf j') (cf k),
        Series.comp_assoc (Y'.act _) A' (frob r D j') hA'0 (cf j'), ← hρ'A]
    have d1 : FormalODModule.HasKernelOfDegree (u.comp ((Y.act ((r : Zp2 r) ^ (e2 + 1))).comp ρ))
        (r ^ (4 * n' + 4 * (e1 + 1) + 2 * k)) := by
      rw [← hid, show r ^ (4 * n' + 4 * (e1 + 1) + 2 * k) = r ^ (4 * n' + 4 * (e1 + 1)) * (r ^ k) ^ 2 by ring]
      exact FormalODModule.HasKernelOfDegree.comp_X_pow degL (pow_ne_zero k hr0)
    have := FormalODModule.HasKernelOfDegree.eq_of_pow_of_pow d1 degR
    omega

end Degree

end XD

open XD in

theorem solution
    {r : ℕ} [Fact r.Prime] {D : Type} [CommRing D] [IsNoetherianRing D] [Nontrivial D]
    (Y Y' : FormalODModule r D)
    (hY : FormalODModule.HasKernelOfDegree (Y.act (r : Zp2 r)) (r ^ 4))
    (hY' : FormalODModule.HasKernelOfDegree (Y'.act (r : Zp2 r)) (r ^ 4))
    (ρ ρ' : Series D) (hρ0 : ∀ i, MvPowerSeries.constantCoeff (ρ i) = 0) (hρ'0 : ∀ i, MvPowerSeries.constantCoeff (ρ' i) = 0)
    (n n' : ℕ) (hρ : FormalODModule.HasKernelOfDegree ρ (r ^ (4 * n))) (hρ' : FormalODModule.HasKernelOfDegree ρ' (r ^ (4 * n')))
    (u v : Series D) (hu0 : ∀ i, MvPowerSeries.constantCoeff (u i) = 0) (hv0 : ∀ i, MvPowerSeries.constantCoeff (v i) = 0)
    (hvu : v.comp u = Series.id D)
    (A A' : Series D) (hA0 : ∀ i, MvPowerSeries.constantCoeff (A i) = 0) (hA'0 : ∀ i, MvPowerSeries.constantCoeff (A' i) = 0)
    (j j' : ℕ) (hj : j ≤ 1) (hj' : j' ≤ 1)
    (hρA : ρ = A.comp (fun i => (MvPowerSeries.X i : MvPowerSeries (Fin 2) D) ^ (r ^ j)))
    (hρ'A : ρ' = A'.comp (fun i => (MvPowerSeries.X i : MvPowerSeries (Fin 2) D) ^ (r ^ j')))
    (e₁ e₂ : ℕ)
    (hanchor : (Y'.act ((r : Zp2 r) ^ (e₁ + 1))).comp A' = u.comp ((Y.act ((r : Zp2 r) ^ (e₂ + 1))).comp A)) :
    j' = j ∧ n' + e₁ = n + e₂ := XD.bookkeeping Y Y' hY hY' ρ ρ' hρ0 hρ'0 n n' hρ hρ' u v hu0 hv0 hvu A A' hA0 hA'0 j j' hj hj' hρA hρ'A e₁ e₂ hanchor

end
