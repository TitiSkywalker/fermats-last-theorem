module
public import Mathlib
public import Definitions.Def_LanglandsTunnell_CubicInduction_ArchCentre3
public import Definitions.Def_LanglandsTunnell_CubicInduction_AutomorphyDatum31
public import Theorems.Thm_LanglandsTunnell_CubicInduction_exists_mem_forall_det_pow_mul_eval_sum_quadric_mul_columnRealisation_eq
public import Theorems.Thm_LanglandsTunnell_CubicInduction_hasDerivAt_archFlow_eq_eval_inducedPicture_act_of_upperTriangular_equivariant
public import Theorems.Thm_LanglandsTunnell_CubicInduction_inducedPicture_act_det_mul
public import Theorems.Thm_LanglandsTunnell_CubicInduction_eval_sum_act_quadric_realise_pderiv_pderiv_eq_half_eval_realise_lowerTwo
public import Theorems.Thm_LanglandsTunnell_CubicInduction_eval_sum_act_quadric_realise_rot_pderiv_eq_half_eval_realise_lowerOne
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_LanglandsTunnell_CubicInduction_exists_read_lowerOne_xi_of_read_signIsotypic

set_option autoImplicit false

namespace WsB
namespace C6

open MvPolynomial

noncomputable section

abbrev R3 := MvPolynomial (Fin 3) ℂ
abbrev R9 := MvPolynomial (Fin 3 × Fin 3) ℂ

def Xi (ν : Fin 3 → ℂ) (p : R3) : Matrix (Fin 3) (Fin 3) (MvPolynomial (Fin 3) ℂ) :=
  Matrix.of fun c d =>
    if c = d then MvPolynomial.C (2 * (ν c + (![1, 0, -1] : Fin 3 → ℂ) c)) * p
    else -(MvPolynomial.X (max c d) * MvPolynomial.pderiv (min c d) p -
      MvPolynomial.X (min c d) * MvPolynomial.pderiv (max c d) p)

def realise (j : Fin 3) (q : R3) : R9 :=
  MvPolynomial.aeval (fun a : Fin 3 => (MvPolynomial.X (a, j) : MvPolynomial (Fin 3 × Fin 3) ℂ)) q

def act (ν : Fin 3 → ℂ) (c d : Fin 3) (p : R9) : R9 :=
  (∑ a : Fin 3, MvPolynomial.C (ν a + (![1, 0, -1] : Fin 3 → ℂ) a) *
      (MvPolynomial.X (a, c) * MvPolynomial.X (a, d))) * p +
  ∑ i : Fin 3, ∑ j : Fin 3,
    (∑ m : Fin 3,
      (if m < i then MvPolynomial.X (i, c) * MvPolynomial.X (m, d)
        else if i < m then -(MvPolynomial.X (m, c) * MvPolynomial.X (i, d))
        else (0 : MvPolynomial (Fin 3 × Fin 3) ℂ)) * MvPolynomial.X (m, j)) *
      MvPolynomial.pderiv (i, j) p

def G (k : Fin 3 × Fin 3 → ℂ) (r s : Fin 3) : ℂ := ∑ a : Fin 3, k (r, a) * k (s, a)

def rot (a : Fin 3) (q : R3) : R3 :=
  ∑ c : Fin 3, ∑ d : Fin 3,
    MvPolynomial.C ((((a : ℕ) : ℂ) - ((c : ℕ) : ℂ)) * (((c : ℕ) : ℂ) - ((d : ℕ) : ℂ)) *
      (((d : ℕ) : ℂ) - ((a : ℕ) : ℂ)) / 2) * (MvPolynomial.X c * MvPolynomial.pderiv d q)

def lower1 (M : Matrix (Fin 3) (Fin 3) (MvPolynomial (Fin 3) ℂ)) : MvPolynomial (Fin 3) ℂ :=
  ∑ a : Fin 3, ∑ b : Fin 3, ∑ c : Fin 3, ∑ d : Fin 3,
    MvPolynomial.C ((((a : ℕ) : ℂ) - ((c : ℕ) : ℂ)) * (((c : ℕ) : ℂ) - ((d : ℕ) : ℂ)) *
      (((d : ℕ) : ℂ) - ((a : ℕ) : ℂ)) / 2) *
      (MvPolynomial.X c * MvPolynomial.pderiv b (MvPolynomial.pderiv d (M a b)))

end

end WsB.C6

set_option autoImplicit false

noncomputable section

open IsDedekindDomain NumberField AutomorphicForm
open LanglandsTunnell.CubicInduction
open MvPolynomial

namespace WsB
namespace FT

open WsB.C6

theorem act_add (ν : Fin 3 → ℂ) (c d : Fin 3) (P Q : R9) : act ν c d (P + Q) = act ν c d P + act ν c d Q := by
  simp only [act, mul_add, map_add, Finset.sum_add_distrib]
  ring

theorem act_zero (ν : Fin 3 → ℂ) (c d : Fin 3) : act ν c d 0 = 0 := by
  simp [act]

theorem act_sum {ι : Type*} (ν : Fin 3 → ℂ) (c d : Fin 3) (s : Finset ι) (f : ι → R9) :
    act ν c d (∑ x ∈ s, f x) = ∑ x ∈ s, act ν c d (f x) := by
  classical
  induction s using Finset.induction_on with
  | empty => simp [act_zero]
  | insert a s ha ih => rw [Finset.sum_insert ha, Finset.sum_insert ha, act_add, ih]

def detX : R9 := (Matrix.of fun i j : Fin 3 => (X (i, j) : R9)).det

def pt (o : Fin 3 → Fin 3 → ℝ) : Fin 3 × Fin 3 → ℂ := fun ij => ((o ij.1 ij.2 : ℝ) : ℂ)

def detC (o : Fin 3 → Fin 3 → ℝ) : ℂ := (Matrix.of fun i j : Fin 3 => ((o i j : ℝ) : ℂ)).det

theorem eval_detX (o : Fin 3 → Fin 3 → ℝ) : eval (pt o) detX = detC o := by
  unfold detX detC
  rw [RingHom.map_det]
  congr 1
  ext i j
  simp [pt]

theorem act_detX_mul (ν : Fin 3 → ℂ) (c d : Fin 3) (P : R9) : act ν c d (detX * P) = detX * act ν c d P :=
  LanglandsTunnell.CubicInduction.inducedPicture_act_det_mul ν c d P

theorem act_detX_pow_mul (ν : Fin 3 → ℂ) (c d : Fin 3) (n : ℕ) (P : R9) :
    act ν c d (detX ^ n * P) = detX ^ n * act ν c d P := by
  induction n with
  | zero => simp
  | succ n ih => rw [pow_succ, mul_comm (detX ^ n) detX, mul_assoc, act_detX_mul, ih, ← mul_assoc]

theorem rowOrth_cast (o : Fin 3 → Fin 3 → ℝ)
    (ho : ∀ i j : Fin 3, ∑ a : Fin 3, o a i * o a j = if i = j then 1 else 0) (r s : Fin 3) :
    (∑ a : Fin 3, pt o (r, a) * pt o (s, a)) = if r = s then 1 else 0 := by
  have h1 : (Matrix.of o).transpose * Matrix.of o = 1 := by
    ext i j
    rw [Matrix.mul_apply, Matrix.one_apply]
    simpa using ho i j
  have h2 : Matrix.of o * (Matrix.of o).transpose = 1 := mul_eq_one_comm.mp h1
  have h3 := congrArg (fun M : Matrix (Fin 3) (Fin 3) ℝ => ((M r s : ℝ) : ℂ)) h2
  simp only [Matrix.mul_apply, Matrix.transpose_apply, Matrix.of_apply, Matrix.one_apply] at h3
  push_cast at h3
  simp only [pt]
  rw [h3]
  split_ifs <;> simp

def Q1ab (p : R3) (a b : Fin 3) : R9 :=
  ∑ i : Fin 3, ∑ i' : Fin 3, C (1 / 2 : ℂ) * (X (i, a) * X (i', b) + X (i, b) * X (i', a)) *
    realise 0 (rot i' (pderiv i p))

theorem pow_eq_pow_mod_two {d : ℂ} (hd : d ^ 2 = 1) (n : ℕ) : d ^ n = d ^ (n % 2) := by
  conv_lhs => rw [← Nat.div_add_mod n 2]
  rw [pow_add, pow_mul, hd, one_pow, one_mul]

theorem detC_sq (o : Fin 3 → Fin 3 → ℝ)
    (ho : ∀ i j : Fin 3, ∑ a : Fin 3, o a i * o a j = if i = j then 1 else 0) : detC o ^ 2 = 1 := by
  have h1 : (Matrix.of o).transpose * Matrix.of o = 1 := by
    ext i j
    rw [Matrix.mul_apply, Matrix.one_apply]
    simpa using ho i j
  have h2 := congrArg Matrix.det h1
  rw [Matrix.det_mul, Matrix.det_transpose, Matrix.det_one] at h2
  have h3 : detC o = (((Matrix.of o).det : ℝ) : ℂ) := by
    unfold detC
    have : (Matrix.of fun i j : Fin 3 => ((o i j : ℝ) : ℂ)) = (Complex.ofRealHom : ℝ →+* ℂ).mapMatrix (Matrix.of o) := rfl
    rw [this, ← RingHom.map_det]
    rfl
  rw [h3, sq]
  exact_mod_cast h2

theorem Xi_C_apply (ν : Fin 3 → ℂ) (r : ℂ) (a b : Fin 3) :
    Xi ν (C r) a b = C (if a = b then 2 * (ν a + (![1, 0, -1] : Fin 3 → ℂ) a) * r else 0) := by
  unfold Xi
  rw [Matrix.of_apply]
  split_ifs with h
  · rw [← map_mul]
  · simp

theorem lower1_Xi_C (ν : Fin 3 → ℂ) (r : ℂ) : lower1 (Xi ν (C r)) = 0 := by
  unfold lower1
  refine Finset.sum_eq_zero (fun a _ => Finset.sum_eq_zero (fun b _ =>
    Finset.sum_eq_zero (fun c _ => Finset.sum_eq_zero (fun d _ => ?_))))
  rw [Xi_C_apply, pderiv_C, map_zero, mul_zero, mul_zero]

theorem main
    (ν : Fin 3 → ℂ) (ε : Fin 3 → Fin 2) (Vε : Submodule ℂ (AdelicGL 3 (𝓞 ℚ) ℚ → ℂ)) (k₁ : AdelicGL 3 (𝓞 ℚ) ℚ)
    (hk₁ : archComponent3 (𝓞 ℚ) ℚ k₁ = 1)
    (hsm : ∀ G ∈ Vε, WhittakerBlock.IsArchSmooth3 G)
    (hB : ∀ G ∈ Vε, ∀ t : Fin 3 → Fin 3 → ℝ, (∀ i j : Fin 3, j < i → t i j = 0) → (∀ i : Fin 3, 0 < t i i) →
        ∀ g : AdelicGL 3 (𝓞 ℚ) ℚ, G (WhittakerBlock.archRealLift3 t * g) =
          (∏ a : Fin 3, ((t a a : ℝ) : ℂ) ^ (ν a + (![1, 0, -1] : Fin 3 → ℂ) a)) * G g)
    (hstab : ∀ G ∈ Vε, ∀ k' : AdelicGL 3 (𝓞 ℚ) ℚ, (∀ p : HeightOneSpectrum (𝓞 ℚ), componentAt3 (𝓞 ℚ) ℚ p k' = 1) →
        archComponent3 (𝓞 ℚ) ℚ k' ∈ orth3 → (fun g => G (g * k')) ∈ Vε)
    (hflow : ∀ G ∈ Vε, ∀ c₀ d₀ : Fin 3, ∃ G' ∈ Vε, ∀ g : AdelicGL 3 (𝓞 ℚ) ℚ,
        HasDerivAt (fun s : ℝ => G (g * WhittakerBlock.archRealLift3 fun a b =>
          (if a = b then (1 : ℝ) else 0) + if a = c₀ ∧ b = d₀ then s else 0)) (G' g) 0)
    (ℓ : ℕ) (p : MvPolynomial (Fin 3) ℂ) (hp : p.IsHomogeneous ℓ)
    (hharm : (∑ i : Fin 3, MvPolynomial.pderiv i (MvPolynomial.pderiv i p)) = 0)
    (S : ℕ)
    (G : AdelicGL 3 (𝓞 ℚ) ℚ → ℂ) (hG : G ∈ Vε)
    (hread : ∀ o : Fin 3 → Fin 3 → ℝ, (∀ i j : Fin 3, ∑ a : Fin 3, o a i * o a j = if i = j then 1 else 0) →
      detC o ^ ((ℓ + S) % 2) * eval (pt o) (realise 0 p) = G (WhittakerBlock.archRealLift3 o * k₁)) :
    ∃ G' ∈ Vε, ∀ o : Fin 3 → Fin 3 → ℝ, (∀ i j : Fin 3, ∑ a : Fin 3, o a i * o a j = if i = j then 1 else 0) →
      detC o ^ ((ℓ - 1 + S) % 2) * eval (pt o) (realise 0 (lower1 (Xi ν p))) =
        G' (WhittakerBlock.archRealLift3 o * k₁) := by
  classical
  set α : ℕ := (ℓ + S) % 2 with hα
  have hQT : ∀ a b : Fin 3, ∃ G' ∈ Vε, ∀ o : Fin 3 → Fin 3 → ℝ,
      (∀ i j : Fin 3, ∑ a : Fin 3, o a i * o a j = if i = j then 1 else 0) →
      detC o ^ (α + 1) * eval (pt o) (Q1ab p a b) = G' (WhittakerBlock.archRealLift3 o * k₁) :=
    (LanglandsTunnell.CubicInduction.exists_mem_forall_det_pow_mul_eval_sum_quadric_mul_columnRealisation_eq
      Vε k₁ hk₁ hsm hstab hflow ℓ p hp 0 α G hG hread).2.1
  choose Gq hGqmem hGqread using hQT
  have hfl : ∀ a b c d : Fin 3, ∃ G' ∈ Vε, ∀ g : AdelicGL 3 (𝓞 ℚ) ℚ,
      HasDerivAt (fun s : ℝ => Gq a b (g * WhittakerBlock.archRealLift3 fun a' b' =>
        (if a' = b' then (1 : ℝ) else 0) + if a' = c ∧ b' = d then s else 0)) (G' g) 0 :=
    fun a b c d => hflow (Gq a b) (hGqmem a b) c d
  choose Gf hGfmem hGfderiv using hfl
  have hGfval : ∀ a b c d : Fin 3, ∀ o : Fin 3 → Fin 3 → ℝ,
      (∀ i j : Fin 3, ∑ a : Fin 3, o a i * o a j = if i = j then 1 else 0) →
      Gf a b c d (WhittakerBlock.archRealLift3 o * k₁) = eval (pt o) (act ν c d (detX ^ (α + 1) * Q1ab p a b)) := by
    intro a b c d o ho
    have hP : ∀ o' : Fin 3 → Fin 3 → ℝ, (∀ i j : Fin 3, ∑ a : Fin 3, o' a i * o' a j = if i = j then 1 else 0) →
        Gq a b (WhittakerBlock.archRealLift3 o' * k₁) = eval (pt o') (detX ^ (α + 1) * Q1ab p a b) := by
      intro o' ho'
      rw [map_mul, map_pow, eval_detX]
      exact (hGqread a b o' ho').symm
    have h1 : HasDerivAt (fun s : ℝ => Gq a b (WhittakerBlock.archRealLift3 o * k₁ *
        WhittakerBlock.archRealLift3 fun a' b' => (if a' = b' then (1 : ℝ) else 0) + if a' = c ∧ b' = d then s else 0))
        (eval (pt o) (act ν c d (detX ^ (α + 1) * Q1ab p a b))) 0 :=
      LanglandsTunnell.CubicInduction.hasDerivAt_archFlow_eq_eval_inducedPicture_act_of_upperTriangular_equivariant
        ν (Gq a b) (hB (Gq a b) (hGqmem a b)) k₁ hk₁ (detX ^ (α + 1) * Q1ab p a b) hP o ho c d
    exact (hGfderiv a b c d (WhittakerBlock.archRealLift3 o * k₁)).unique h1
  have hproj : ∀ o : Fin 3 → Fin 3 → ℝ,
      (∀ i j : Fin 3, ∑ a : Fin 3, o a i * o a j = if i = j then 1 else 0) →
      (∑ a : Fin 3, ∑ b : Fin 3, (eval (pt o) (act ν a b (Q1ab p a b)) + eval (pt o) (act ν b a (Q1ab p a b)))) =
        eval (pt o) (realise 0 (lower1 (Xi ν p))) := by
    intro o ho
    have h6 : eval (pt o) (∑ a : Fin 3, ∑ b : Fin 3, ∑ i : Fin 3, ∑ i' : Fin 3,
        C (1 / 2 : ℂ) * (act ν a b (C (1 / 2 : ℂ) * (X (i, a) * X (i', b) + X (i, b) * X (i', a)) *
            realise 0 (rot i' (pderiv i p))) +
          act ν b a (C (1 / 2 : ℂ) * (X (i, a) * X (i', b) + X (i, b) * X (i', a)) *
            realise 0 (rot i' (pderiv i p))))) =
        eval (pt o) (C (1 / 2 : ℂ) * realise 0 (lower1 (Xi ν p))) :=
      LanglandsTunnell.CubicInduction.eval_sum_act_quadric_realise_rot_pderiv_eq_half_eval_realise_lowerOne
        ν 0 p hharm (pt o) (rowOrth_cast o ho)
    have h7 : (∑ a : Fin 3, ∑ b : Fin 3, (eval (pt o) (act ν a b (Q1ab p a b)) + eval (pt o) (act ν b a (Q1ab p a b)))) =
        2 * eval (pt o) (∑ a : Fin 3, ∑ b : Fin 3, ∑ i : Fin 3, ∑ i' : Fin 3,
        C (1 / 2 : ℂ) * (act ν a b (C (1 / 2 : ℂ) * (X (i, a) * X (i', b) + X (i, b) * X (i', a)) *
            realise 0 (rot i' (pderiv i p))) +
          act ν b a (C (1 / 2 : ℂ) * (X (i, a) * X (i', b) + X (i, b) * X (i', a)) *
            realise 0 (rot i' (pderiv i p))))) := by
      have h22 : ∀ x : ℂ, (2 : ℂ) * (1 / 2 * x) = x := fun x => by ring
      simp only [Q1ab, act_sum, map_sum, map_add, map_mul, eval_C, Finset.mul_sum, h22]
      simp only [Finset.sum_add_distrib]
    rw [h7, h6, map_mul, eval_C]
    ring
  by_cases hℓ : 1 ≤ ℓ
  · have hpar : (α + 1) % 2 = (ℓ - 1 + S) % 2 := by rw [hα]; omega
    refine ⟨∑ a : Fin 3, ∑ b : Fin 3, (Gf a b a b + Gf a b b a), ?_, ?_⟩
    · exact Submodule.sum_mem _ (fun a _ => Submodule.sum_mem _ (fun b _ =>
        Submodule.add_mem _ (hGfmem a b a b) (hGfmem a b b a)))
    · intro o ho
      have hd : detC o ^ ((ℓ - 1 + S) % 2) = detC o ^ (α + 1) := by
        rw [pow_eq_pow_mod_two (detC_sq o ho) (α + 1), hpar]
      rw [hd]
      simp only [Finset.sum_apply, Pi.add_apply]
      simp only [hGfval _ _ _ _ o ho, act_detX_pow_mul, map_mul, map_pow, eval_detX]
      rw [← hproj o ho]
      simp only [Finset.mul_sum, mul_add]
  · refine ⟨0, Submodule.zero_mem _, ?_⟩
    intro o ho
    have hℓ0 : ℓ = 0 := by omega
    subst hℓ0
    have hpC : p = C (p.coeff 0) :=
      totalDegree_eq_zero_iff_eq_C.mp ((totalDegree_zero_iff_isHomogeneous _).mpr hp)
    rw [hpC, lower1_Xi_C, show realise 0 (0 : R3) = 0 from map_zero _]
    simp

end WsB.FT

end

open IsDedekindDomain NumberField AutomorphicForm
open LanglandsTunnell.CubicInduction

theorem solution
    (ν : Fin 3 → ℂ) (lam₁ lam₂ lam₃ : ℂ) (ε : Fin 3 → Fin 2) (V Vε : Submodule ℂ (AdelicGL 3 (𝓞 ℚ) ℚ → ℂ)) (k₁ : AdelicGL 3 (𝓞 ℚ) ℚ)
    (hk₁ : archComponent3 (𝓞 ℚ) ℚ k₁ = 1)
    (hVε : (∀ G ∈ Vε, Continuous G) ∧
      (∀ G ∈ Vε, WhittakerBlock.IsArchSmooth3 G ∧ WhittakerBlock.casimir1 G = lam₁ • G ∧
        WhittakerBlock.casimir2 G = lam₂ • G ∧ WhittakerBlock.casimir3 G = lam₃ • G) ∧
      (∀ G ∈ Vε, ∀ t : Fin 3 → Fin 3 → ℝ, (∀ i j : Fin 3, j < i → t i j = 0) → (∀ i : Fin 3, 0 < t i i) →
        ∀ g : AdelicGL 3 (𝓞 ℚ) ℚ, G (WhittakerBlock.archRealLift3 t * g) =
          (∏ a : Fin 3, ((t a a : ℝ) : ℂ) ^ (ν a + (![1, 0, -1] : Fin 3 → ℂ) a)) * G g) ∧
      (∀ G ∈ Vε, ∀ k' : AdelicGL 3 (𝓞 ℚ) ℚ, (∀ p : HeightOneSpectrum (𝓞 ℚ), componentAt3 (𝓞 ℚ) ℚ p k' = 1) →
        archComponent3 (𝓞 ℚ) ℚ k' ∈ orth3 → (fun g => G (g * k')) ∈ Vε) ∧
      (∀ G ∈ Vε, ∃ s : Finset (AdelicGL 3 (𝓞 ℚ) ℚ → ℂ), ∀ k' : AdelicGL 3 (𝓞 ℚ) ℚ,
        (∀ p : HeightOneSpectrum (𝓞 ℚ), componentAt3 (𝓞 ℚ) ℚ p k' = 1) → archComponent3 (𝓞 ℚ) ℚ k' ∈ orth3 →
          (fun g => G (g * k')) ∈ Submodule.span ℂ (s : Set (AdelicGL 3 (𝓞 ℚ) ℚ → ℂ))) ∧
      (∀ G ∈ Vε, ∀ c₀ d₀ : Fin 3, ∃ G' ∈ Vε, ∀ g : AdelicGL 3 (𝓞 ℚ) ℚ,
        HasDerivAt (fun s : ℝ => G (g * WhittakerBlock.archRealLift3 fun a b =>
          (if a = b then (1 : ℝ) else 0) + if a = c₀ ∧ b = d₀ then s else 0)) (G' g) 0) ∧
      (∀ G ∈ Vε, ∀ σ : Fin 3 → Fin 2, ∀ g : AdelicGL 3 (𝓞 ℚ) ℚ,
        G (WhittakerBlock.archRealLift3 (fun a b => if a = b then (-1 : ℝ) ^ (σ a : ℕ) else 0) * g) =
          (-1 : ℂ) ^ (∑ a : Fin 3, (ε a : ℕ) * (σ a : ℕ)) * G g) ∧
      (∀ G ∈ Vε, ∃ F ∈ V, ∀ g : AdelicGL 3 (𝓞 ℚ) ℚ,
        G g = (1 / 8 : ℂ) * ∑ σ : Fin 3 → Fin 2, (-1 : ℂ) ^ (∑ a : Fin 3, (ε a : ℕ) * (σ a : ℕ)) *
          F (WhittakerBlock.archRealLift3 (fun a b => if a = b then (-1 : ℝ) ^ (σ a : ℕ) else 0) * g)))
    (ℓ : ℕ) (p : MvPolynomial (Fin 3) ℂ) (hp : p.IsHomogeneous ℓ)
    (hharm : (∑ i : Fin 3, MvPolynomial.pderiv i (MvPolynomial.pderiv i p)) = 0)
    (G : AdelicGL 3 (𝓞 ℚ) ℚ → ℂ) (hG : G ∈ Vε)
    (hread : ∀ o : Fin 3 → Fin 3 → ℝ, (∀ i j : Fin 3, ∑ a : Fin 3, o a i * o a j = if i = j then 1 else 0) →
      (Matrix.of fun i j : Fin 3 => ((o i j : ℝ) : ℂ)).det ^ ((ℓ + ∑ a : Fin 3, (ε a : ℕ)) % 2) *
        MvPolynomial.eval (fun ij : Fin 3 × Fin 3 => ((o ij.1 ij.2 : ℝ) : ℂ)) (MvPolynomial.aeval (fun a : Fin 3 => (MvPolynomial.X (a, 0) : MvPolynomial (Fin 3 × Fin 3) ℂ)) p) =
        G (WhittakerBlock.archRealLift3 o * k₁)) :
    let Ξ : (Fin 3 → ℂ) → MvPolynomial (Fin 3) ℂ → Matrix (Fin 3) (Fin 3) (MvPolynomial (Fin 3) ℂ) :=
      fun ν p => Matrix.of fun c d =>
        if c = d then MvPolynomial.C (2 * (ν c + (![1, 0, -1] : Fin 3 → ℂ) c)) * p
        else -(MvPolynomial.X (max c d) * MvPolynomial.pderiv (min c d) p -
          MvPolynomial.X (min c d) * MvPolynomial.pderiv (max c d) p)
    let lower₁ : Matrix (Fin 3) (Fin 3) (MvPolynomial (Fin 3) ℂ) → MvPolynomial (Fin 3) ℂ :=
      fun M => ∑ a : Fin 3, ∑ b : Fin 3, ∑ c : Fin 3, ∑ d : Fin 3,
        MvPolynomial.C ((((a : ℕ) : ℂ) - ((c : ℕ) : ℂ)) * (((c : ℕ) : ℂ) - ((d : ℕ) : ℂ)) *
          (((d : ℕ) : ℂ) - ((a : ℕ) : ℂ)) / 2) *
          (MvPolynomial.X c * MvPolynomial.pderiv b (MvPolynomial.pderiv d (M a b)))
    ∃ G' ∈ Vε, ∀ o : Fin 3 → Fin 3 → ℝ, (∀ i j : Fin 3, ∑ a : Fin 3, o a i * o a j = if i = j then 1 else 0) →
      (Matrix.of fun i j : Fin 3 => ((o i j : ℝ) : ℂ)).det ^ ((ℓ - 1 + ∑ a : Fin 3, (ε a : ℕ)) % 2) *
        MvPolynomial.eval (fun ij : Fin 3 × Fin 3 => ((o ij.1 ij.2 : ℝ) : ℂ))
          (MvPolynomial.aeval (fun a : Fin 3 => (MvPolynomial.X (a, 0) : MvPolynomial (Fin 3 × Fin 3) ℂ)) (lower₁ (Ξ ν p))) =
        G' (WhittakerBlock.archRealLift3 o * k₁) :=
  WsB.FT.main ν ε Vε k₁ hk₁ (fun G hG => (hVε.2.1 G hG).1) hVε.2.2.1 hVε.2.2.2.1 hVε.2.2.2.2.2.1
    ℓ p hp hharm (∑ a : Fin 3, (ε a : ℕ)) G hG hread
