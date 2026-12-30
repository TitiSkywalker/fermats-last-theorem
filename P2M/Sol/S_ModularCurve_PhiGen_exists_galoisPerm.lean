module

public import Definitions.Def_ModularCurve_X0
public import Definitions.Def_ModularCurve_PhiGen
public import Theorems.Thm_ModularCurve_coeffMap_qExpand
public import Mathlib.RingTheory.RootsOfUnity.PrimitiveRoots
public import Mathlib.FieldTheory.Galois.Basic
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_ModularCurve_PhiGen_exists_galoisPerm

noncomputable section

open PowerSeries HahnSeries Polynomial

namespace ModularCurve
p2m_export "ModularCurve" "qExpand qExpand_coeff_mul qExpand_coeff_of_not_dvd jq qTwist qTwist_coeff qTwist_one_apply qTwist_qTwist qTwist_qExpand coeffMap coeffMap_coeff coeffEmb coeffEmb_coeff coeffMap_coeffEmb coeffMap_qExpand"
p2m_open "ModularCurve"

namespace PhiGen
p2m_export "ModularCurve.PhiGen" "conj conj_zero conj_succ phiProd PhiGenDescends"
p2m_open "ModularCurve.PhiGen"

section PermLemma

variable {K : Type*} [Field K] {ℓ : ℕ} {conj : Fin (ℓ + 1) → LaurentSeries K}

private theorem map_phiProd_of_perm (F : LaurentSeries K →+* LaurentSeries K)
    (e : Fin ℓ ≃ Fin ℓ) (h0 : F (conj 0) = conj 0)
    (hS : ∀ b : Fin ℓ, F (conj b.succ) = conj (e b).succ) :
    (phiProd ℓ conj).map F = phiProd ℓ conj := by
  rw [phiProd, Polynomial.map_prod]
  simp only [Polynomial.map_sub, Polynomial.map_X, Polynomial.map_C]
  rw [Fin.prod_univ_succ, Fin.prod_univ_succ, h0]
  congr 1
  calc ∏ b : Fin ℓ, (Polynomial.X - Polynomial.C (F (conj b.succ)))
      = ∏ b : Fin ℓ, (Polynomial.X - Polynomial.C (conj (e b).succ)) := by
        refine Finset.prod_congr rfl fun b _ => ?_
        rw [hS b]
    _ = ∏ b : Fin ℓ, (Polynomial.X - Polynomial.C (conj b.succ)) :=
        e.prod_comp fun b => Polynomial.X - Polynomial.C (conj b.succ)

private theorem map_phiProd_coeff_of_perm (F : LaurentSeries K →+* LaurentSeries K)
    (e : Fin ℓ ≃ Fin ℓ) (h0 : F (conj 0) = conj 0)
    (hS : ∀ b : Fin ℓ, F (conj b.succ) = conj (e b).succ) (k : ℕ) :
    F ((phiProd ℓ conj).coeff k) = (phiProd ℓ conj).coeff k := by
  conv_rhs => rw [← map_phiProd_of_perm F e h0 hS]
  rw [Polynomial.coeff_map]

end PermLemma

section TwistRoot

variable {K : Type*} [Field K] {ℓ : ℕ} {ζ : Kˣ}

private theorem zeta_pow_card_eq_one (hζ : IsPrimitiveRoot (ζ : K) ℓ) : ζ ^ ℓ = 1 := by
  refine Units.ext ?_
  rw [Units.val_pow_eq_pow_val, hζ.pow_eq_one, Units.val_one]

private theorem zeta_pow_mod (hζ : IsPrimitiveRoot (ζ : K) ℓ) (n : ℕ) :
    ζ ^ (n % ℓ) = ζ ^ n :=
  (pow_eq_pow_mod n (zeta_pow_card_eq_one hζ)).symm

end TwistRoot

section TwistConj

variable {K : Type*} [Field K] {ℓ : ℕ} [hℓ : Fact (Nat.Prime ℓ)]
  {conj : Fin (ℓ + 1) → LaurentSeries K} {ζ : Kˣ} {J : LaurentSeries K}

private theorem qTwist_conj_zero (hζ : IsPrimitiveRoot (ζ : K) ℓ)
    (hconj0 : conj 0 = qExpand K (ℓ * ℓ) J) : qTwist ζ (conj 0) = conj 0 := by
  rw [hconj0, qTwist_qExpand]
  congr 1
  rw [zpow_natCast, pow_mul, zeta_pow_card_eq_one hζ, one_pow, qTwist_one_apply]

private theorem qTwist_conj_succ (hζ : IsPrimitiveRoot (ζ : K) ℓ)
    (hconjS : ∀ b : Fin ℓ, conj b.succ = qTwist (ζ ^ (b : ℕ)) J) (b : Fin ℓ) :
    qTwist ζ (conj b.succ) = conj ((Equiv.addRight (1 : Fin ℓ)) b).succ := by
  rw [hconjS b, hconjS ((Equiv.addRight (1 : Fin ℓ)) b), qTwist_qTwist]
  congr 1
  simp only [Equiv.coe_addRight]
  have h1 : ((1 : Fin ℓ) : ℕ) = 1 := by
    rw [Fin.val_one']
    exact Nat.mod_eq_of_lt hℓ.out.one_lt
  rw [Fin.val_add, h1, zeta_pow_mod hζ ((b : ℕ) + 1), pow_succ, mul_comm ζ (ζ ^ (b : ℕ))]

private theorem qTwist_phiProd_coeff (hζ : IsPrimitiveRoot (ζ : K) ℓ)
    (hconj0 : conj 0 = qExpand K (ℓ * ℓ) J)
    (hconjS : ∀ b : Fin ℓ, conj b.succ = qTwist (ζ ^ (b : ℕ)) J) (k : ℕ) :
    qTwist ζ ((phiProd ℓ conj).coeff k) = (phiProd ℓ conj).coeff k :=
  map_phiProd_coeff_of_perm (qTwist ζ) (Equiv.addRight (1 : Fin ℓ))
    (qTwist_conj_zero hζ hconj0) (qTwist_conj_succ hζ hconjS) k

end TwistConj

section SupportCollapse

variable {K : Type*} [Field K] {ℓ : ℕ} {ζ : Kˣ}

private theorem coeff_eq_zero_of_qTwist_eq (hζ : IsPrimitiveRoot (ζ : K) ℓ)
    {f : LaurentSeries K} (hf : qTwist ζ f = f) {m : ℤ} (hm : ¬ (ℓ : ℤ) ∣ m) :
    f.coeff m = 0 := by
  have h := congrArg (fun g => HahnSeries.coeff g m) hf
  simp only [qTwist_coeff] at h

  by_contra hc
  apply hm
  rw [← hζ.zpow_eq_one_iff_dvd]
  have hunit : ((ζ ^ m : Kˣ) : K) = (ζ : K) ^ m := Units.val_zpow_eq_zpow_val ζ m
  have hzero : (((ζ ^ m : Kˣ) : K) - 1) * f.coeff m = 0 := by
    rw [sub_mul, one_mul, h, sub_self]
  rcases mul_eq_zero.mp hzero with h1 | h1
  · rw [hunit] at h1
    linear_combination h1
  · exact absurd h1 hc

end SupportCollapse

section Contract

variable {K : Type*} [Field K] (ℓ : ℕ) [hℓ : Fact (Nat.Prime ℓ)]

private def qContract (f : LaurentSeries K) : LaurentSeries K where
  coeff m := f.coeff ((ℓ : ℤ) * m)
  isPWO_support' := by
    have hsub : (Function.support fun m : ℤ => f.coeff ((ℓ : ℤ) * m)) ⊆
        (fun k : ℤ => k / (ℓ : ℤ)) '' f.support := by
      intro m hm
      refine ⟨(ℓ : ℤ) * m, hm, ?_⟩
      exact Int.mul_ediv_cancel_left m (Nat.cast_ne_zero.mpr hℓ.out.ne_zero)
    exact (f.isPWO_support'.image_of_monotone fun a b hab =>
      Int.ediv_le_ediv (Int.natCast_pos.mpr hℓ.out.pos) hab).mono hsub

@[scoped simp]
private theorem qContract_coeff (f : LaurentSeries K) (m : ℤ) :
    (qContract ℓ f).coeff m = f.coeff ((ℓ : ℤ) * m) := rfl

variable {ℓ}

private theorem qExpand_qContract {f : LaurentSeries K}
    (hf : ∀ m : ℤ, ¬ (ℓ : ℤ) ∣ m → f.coeff m = 0) :
    qExpand K ℓ (qContract ℓ f) = f := by
  ext k
  by_cases hk : (ℓ : ℤ) ∣ k
  · obtain ⟨m, rfl⟩ := hk
    rw [qExpand_coeff_mul, qContract_coeff]
  · rw [qExpand_coeff_of_not_dvd ℓ _ hk, hf k hk]

private theorem mem_range_qExpand_of_qTwist_eq {ζ : Kˣ} (hζ : IsPrimitiveRoot (ζ : K) ℓ)
    {f : LaurentSeries K} (hf : qTwist ζ f = f) : f ∈ Set.range (qExpand K ℓ) :=
  ⟨qContract ℓ f, qExpand_qContract fun _ hm => coeff_eq_zero_of_qTwist_eq hζ hf hm⟩

end Contract

section RangeDescent

variable {K : Type*} [Field K]

end RangeDescent

section GaloisMap

variable {R S : Type*} [CommRing R] [CommRing S]

private theorem coeffMap_qTwist (σ : R →+* S) (u : Rˣ) (v : Sˣ) (huv : (v : S) = σ (u : R))
    (f : LaurentSeries R) : coeffMap σ (qTwist u f) = qTwist v (coeffMap σ f) := by
  have hmap : Units.map (σ : R →* S) u = v :=
    Units.ext (by rw [Units.coe_map, huv]; rfl)
  ext k
  rw [coeffMap_coeff, qTwist_coeff, qTwist_coeff, coeffMap_coeff, map_mul]
  congr 1
  rw [← hmap, ← map_zpow, Units.coe_map]
  rfl

end GaloisMap

section GaloisCoeff

variable {K : Type*} [Field K]

end GaloisCoeff

section FixedField

variable {K : Type*} [Field K] [Algebra ℚ K]

end FixedField

section GaloisPerm

variable {K : Type*} [Field K] {ℓ : ℕ} [hℓ : Fact (Nat.Prime ℓ)] {ζ : Kˣ}

private theorem exists_galoisPerm (hζ : IsPrimitiveRoot (ζ : K) ℓ) (σ : K →+* K) :
    ∃ e : Fin ℓ ≃ Fin ℓ,
      ∀ b : Fin ℓ, σ ((ζ : K) ^ (b : ℕ)) = (ζ : K) ^ ((e b : Fin ℓ) : ℕ) := by

  have hσζ : (σ (ζ : K)) ^ ℓ = 1 := by
    rw [← map_pow, hζ.pow_eq_one, map_one]
  obtain ⟨a, -, ha⟩ := hζ.eq_pow_of_pow_eq_one hσζ

  set e₀ : Fin ℓ → Fin ℓ := fun b => ⟨(a * (b : ℕ)) % ℓ, Nat.mod_lt _ hℓ.out.pos⟩

  have hkey : ∀ b : Fin ℓ, σ ((ζ : K) ^ (b : ℕ)) = (ζ : K) ^ ((e₀ b : Fin ℓ) : ℕ) := by
    intro b
    show σ ((ζ : K) ^ (b : ℕ)) = (ζ : K) ^ ((a * (b : ℕ)) % ℓ)
    rw [map_pow, ← ha, ← pow_mul]
    exact pow_eq_pow_mod _ hζ.pow_eq_one

  have hinj : Function.Injective e₀ := by
    intro b b' hbb'
    have h1 : σ ((ζ : K) ^ (b : ℕ)) = σ ((ζ : K) ^ ((b' : Fin ℓ) : ℕ)) := by
      rw [hkey b, hkey b', hbb']
    exact Fin.ext (hζ.pow_inj b.isLt b'.isLt (σ.injective h1))
  exact ⟨Equiv.ofBijective e₀ (Finite.injective_iff_bijective.mp hinj), hkey⟩

end GaloisPerm

section Descent

variable {K : Type*} [Field K] [Algebra ℚ K]

end Descent

end PhiGen
p2m_reactivate "P2MW.S_ModularCurve_PhiGen_exists_galoisPerm.ModularCurve.PhiGen"

end ModularCurve
p2m_reactivate "P2MW.S_ModularCurve_PhiGen_exists_galoisPerm.ModularCurve.PhiGen P2MW.S_ModularCurve_PhiGen_exists_galoisPerm.ModularCurve"

end
p2m_reactivate "P2MW.S_ModularCurve_PhiGen_exists_galoisPerm.ModularCurve.PhiGen P2MW.S_ModularCurve_PhiGen_exists_galoisPerm.ModularCurve"

open _root_.ModularCurve _root_.P2MW.S_ModularCurve_PhiGen_exists_galoisPerm.ModularCurve _root_.ModularCurve.PhiGen _root_.P2MW.S_ModularCurve_PhiGen_exists_galoisPerm.ModularCurve.PhiGen in

theorem solution {K : Type*} [Field K] {ℓ : ℕ} [hℓ : Fact (Nat.Prime ℓ)] {ζ : Kˣ} (hζ : IsPrimitiveRoot (ζ : K) ℓ) (σ : K →+* K) : ∃ e : Fin ℓ ≃ Fin ℓ, ∀ b : Fin ℓ, σ ((ζ : K) ^ (b : ℕ)) = (ζ : K) ^ ((e b : Fin ℓ) : ℕ) :=
  ModularCurve.PhiGen.exists_galoisPerm hζ σ

end S_ModularCurve_PhiGen_exists_galoisPerm
end P2MW
end

-- merged from Theorems/Thm_ModularCurve_PhiGen_exists_galoisPerm.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open ModularCurve ModularCurve.PhiGen
theorem ModularCurve.PhiGen.exists_galoisPerm {K : Type*} [Field K] {ℓ : ℕ} [hℓ : Fact (Nat.Prime ℓ)] {ζ : Kˣ} (hζ : IsPrimitiveRoot (ζ : K) ℓ) (σ : K →+* K) : ∃ e : Fin ℓ ≃ Fin ℓ, ∀ b : Fin ℓ, σ ((ζ : K) ^ (b : ℕ)) = (ζ : K) ^ ((e b : Fin ℓ) : ℕ) := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_PhiGen_exists_galoisPerm.solution

end
