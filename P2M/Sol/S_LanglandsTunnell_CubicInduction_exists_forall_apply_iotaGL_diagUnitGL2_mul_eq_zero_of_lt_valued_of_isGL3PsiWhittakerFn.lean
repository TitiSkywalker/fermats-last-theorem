module
public import Definitions.Def_LanglandsTunnell_CubicInduction_LocalZeta31

public import Definitions.Def_UnramifiedWhittaker_HeckeRecursion
public import Definitions.Def_LanglandsTunnell_CubicInduction_AdditiveJacquet
public import P2M.Util
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_LanglandsTunnell_CubicInduction_exists_forall_apply_iotaGL_diagUnitGL2_mul_eq_zero_of_lt_valued_of_isGL3PsiWhittakerFn

set_option autoImplicit false

open IsDedekindDomain NumberField LanglandsTunnell.TateLocal MeasureTheory
open LanglandsTunnell.CubicInduction

open LanglandsTunnell.CubicInduction

section QuarryInfra
open NumberField.TateGlobal

namespace LocalZetaRational

variable (v : HeightOneSpectrum (𝓞 ℚ))

def EntriesLE (A : Matrix (Fin 3) (Fin 3) (v.adicCompletion ℚ)) (e : WithZero (Multiplicative ℤ)) : Prop :=
  ∀ i j, Valued.v (A i j) ≤ e

theorem entriesLE_mul {A B : Matrix (Fin 3) (Fin 3) (v.adicCompletion ℚ)} {x y : WithZero (Multiplicative ℤ)}
    (hA : EntriesLE v A x) (hB : EntriesLE v B y) : EntriesLE v (A * B) (x * y) := by
  intro i j
  have hterm : ∀ l, Valued.v (A i l * B l j) ≤ x * y := fun l => by
    rw [Valuation.map_mul]
    exact mul_le_mul' (hA i l) (hB l j)
  rw [Matrix.mul_apply, Fin.sum_univ_three]
  refine le_trans (Valuation.map_add _ _ _) (max_le ?_ (hterm 2))
  exact le_trans (Valuation.map_add _ _ _) (max_le (hterm 0) (hterm 1))

theorem entriesLE_add {A B : Matrix (Fin 3) (Fin 3) (v.adicCompletion ℚ)} {e : WithZero (Multiplicative ℤ)}
    (hA : EntriesLE v A e) (hB : EntriesLE v B e) : EntriesLE v (A + B) e := fun i j => by
  rw [Matrix.add_apply]
  exact le_trans (Valuation.map_add _ _ _) (max_le (hA i j) (hB i j))

theorem entriesLE_neg {A : Matrix (Fin 3) (Fin 3) (v.adicCompletion ℚ)} {e : WithZero (Multiplicative ℤ)}
    (hA : EntriesLE v A e) : EntriesLE v (-A) e := fun i j => by
  rw [Matrix.neg_apply, Valuation.map_neg]
  exact hA i j

theorem entriesLE_one_of_mem {k : LocalGL3 v} (hk : k ∈ localMaximalCompact3 (𝓞 ℚ) ℚ v) :
    EntriesLE v (k : Matrix (Fin 3) (Fin 3) (v.adicCompletion ℚ)) 1 ∧
      EntriesLE v ((k⁻¹ : LocalGL3 v) : Matrix (Fin 3) (Fin 3) (v.adicCompletion ℚ)) 1 :=
  (mem_localMaximalCompact3_iff (𝓞 ℚ) ℚ v).mp hk

def principalCongruence3 (m : ℕ) : Subgroup (LocalGL3 v) where
  carrier := {k | k ∈ localMaximalCompact3 (𝓞 ℚ) ℚ v ∧
    EntriesLE v ((k : Matrix (Fin 3) (Fin 3) (v.adicCompletion ℚ)) - 1) (WithZero.exp (-(m : ℤ)))}
  one_mem' := by
    refine ⟨one_mem _, ?_⟩
    intro i j
    rw [Units.val_one, sub_self, Matrix.zero_apply, Valuation.map_zero]
    exact zero_le'
  mul_mem' := by
    rintro a b ⟨ha, ha'⟩ ⟨hb, hb'⟩
    refine ⟨mul_mem ha hb, ?_⟩
    have hid : ((a * b : LocalGL3 v) : Matrix (Fin 3) (Fin 3) (v.adicCompletion ℚ)) - 1 =
        (a : Matrix (Fin 3) (Fin 3) (v.adicCompletion ℚ)) *
          ((b : Matrix (Fin 3) (Fin 3) (v.adicCompletion ℚ)) - 1) +
        ((a : Matrix (Fin 3) (Fin 3) (v.adicCompletion ℚ)) - 1) := by
      rw [Units.val_mul, mul_sub, mul_one, sub_add_sub_cancel]
    rw [hid]
    refine entriesLE_add v ?_ ha'
    simpa only [one_mul] using entriesLE_mul v (entriesLE_one_of_mem v ha).1 hb'
  inv_mem' := by
    rintro a ⟨ha, ha'⟩
    refine ⟨inv_mem ha, ?_⟩
    have hid : ((a⁻¹ : LocalGL3 v) : Matrix (Fin 3) (Fin 3) (v.adicCompletion ℚ)) - 1 =
        ((a⁻¹ : LocalGL3 v) : Matrix (Fin 3) (Fin 3) (v.adicCompletion ℚ)) *
          (-((a : Matrix (Fin 3) (Fin 3) (v.adicCompletion ℚ)) - 1)) := by
      rw [neg_sub, mul_sub, mul_one, Units.inv_mul]
    rw [hid]
    simpa only [one_mul] using entriesLE_mul v (entriesLE_one_of_mem v ha).2 (entriesLE_neg v ha')

theorem exists_setOf_forall_entry_sub_le_subset_of_isOpen
    {A : Set (Matrix (Fin 3) (Fin 3) (v.adicCompletion ℚ))} (hA : IsOpen A)
    {C : Matrix (Fin 3) (Fin 3) (v.adicCompletion ℚ)} (hC : C ∈ A) :
    ∃ j : ℕ, {X : Matrix (Fin 3) (Fin 3) (v.adicCompletion ℚ) |
      ∀ i l, Valued.v (X i l - C i l) ≤ WithZero.exp (-(j : ℤ))} ⊆ A := by
  obtain ⟨u, hu, huA⟩ := (isOpen_pi_iff'.mp hA) C hC
  have hrow : ∀ i, ∃ w : Fin 3 → Set (v.adicCompletion ℚ),
      (∀ l, IsOpen (w l) ∧ C i l ∈ w l) ∧ Set.univ.pi w ⊆ u i :=
    fun i => (isOpen_pi_iff'.mp (hu i).1) (C i) (hu i).2
  choose w hw hwu using hrow
  have hball : ∀ i l, ∃ j : ℤ,
      {x : v.adicCompletion ℚ | Valued.v (x - C i l) ≤ WithZero.exp (-j)} ⊆ w i l :=
    fun i l => exists_setOf_valued_sub_le_subset_of_isOpen v (hw i l).1 (hw i l).2
  choose jj hjj using hball
  refine ⟨Finset.univ.sup fun p : Fin 3 × Fin 3 => (jj p.1 p.2).toNat, fun X hX => ?_⟩
  refine huA (Set.mem_univ_pi.mpr fun i => hwu i (Set.mem_univ_pi.mpr fun l => hjj i l ?_))
  have h1 : jj i l ≤ ((jj i l).toNat : ℤ) := Int.self_le_toNat _
  have h2 : (jj i l).toNat ≤ Finset.univ.sup fun p : Fin 3 × Fin 3 => (jj p.1 p.2).toNat :=
    Finset.le_sup (f := fun p : Fin 3 × Fin 3 => (jj p.1 p.2).toNat) (Finset.mem_univ (i, l))
  exact (hX i l).trans (WithZero.exp_le_exp.mpr (by omega))

theorem exists_principalCongruence3_le_of_isOpen (U : Subgroup (LocalGL3 v)) (hU : IsOpen (U : Set (LocalGL3 v))) :
    ∃ m : ℕ, principalCongruence3 v m ≤ U := by
  have hmem : (U : Set (LocalGL3 v)) ∈ nhds (1 : LocalGL3 v) := hU.mem_nhds (one_mem U)
  rw [Units.isInducing_embedProduct.nhds_eq_comap, Filter.mem_comap] at hmem
  obtain ⟨T, hT, hTU⟩ := hmem
  rw [Units.embedProduct_apply, inv_one, Units.val_one, mem_nhds_prod_iff] at hT
  obtain ⟨A, hA, B, hB, hABT⟩ := hT
  obtain ⟨A₀, hA₀A, hA₀, h1A₀⟩ := mem_nhds_iff.mp hA
  have hB' : (MulOpposite.op : Matrix (Fin 3) (Fin 3) (v.adicCompletion ℚ) → _) ⁻¹' B ∈
      nhds (1 : Matrix (Fin 3) (Fin 3) (v.adicCompletion ℚ)) :=
    MulOpposite.continuous_op.continuousAt.preimage_mem_nhds hB
  obtain ⟨B₀, hB₀B, hB₀, h1B₀⟩ := mem_nhds_iff.mp hB'
  obtain ⟨j₁, hj₁⟩ := exists_setOf_forall_entry_sub_le_subset_of_isOpen v hA₀ h1A₀
  obtain ⟨j₂, hj₂⟩ := exists_setOf_forall_entry_sub_le_subset_of_isOpen v hB₀ h1B₀
  refine ⟨max j₁ j₂, fun k hk => ?_⟩
  have hball : ∀ {g : LocalGL3 v}, g ∈ principalCongruence3 v (max j₁ j₂) → ∀ j : ℕ, j ≤ max j₁ j₂ →
      (g : Matrix (Fin 3) (Fin 3) (v.adicCompletion ℚ)) ∈
        {X : Matrix (Fin 3) (Fin 3) (v.adicCompletion ℚ) | ∀ i l,
          Valued.v (X i l - (1 : Matrix (Fin 3) (Fin 3) (v.adicCompletion ℚ)) i l) ≤ WithZero.exp (-(j : ℤ))} := by
    intro g hg j hj i l
    have h := hg.2 i l
    rw [Matrix.sub_apply] at h
    exact h.trans (WithZero.exp_le_exp.mpr (by omega))
  apply hTU
  show Units.embedProduct _ k ∈ T
  rw [Units.embedProduct_apply]
  exact hABT ⟨hA₀A (hj₁ (hball hk j₁ (le_max_left _ _))),
    hB₀B (hj₂ (hball (inv_mem hk) j₂ (le_max_right _ _)))⟩

end LocalZetaRational

end QuarryInfra

namespace Ws31
namespace TS
theorem torus_mul_upperUnipotent3 (v : IsDedekindDomain.HeightOneSpectrum (NumberField.RingOfIntegers ℚ))
    (u : (v.adicCompletion ℚ)ˣ) (x y z : v.adicCompletion ℚ) :
    (iotaGL (diagUnitGL2 u) : LocalGL3 v) * upperUnipotent3 x y z =
      upperUnipotent3 ((u : v.adicCompletion ℚ) * x) y ((u : v.adicCompletion ℚ) * z) * iotaGL (diagUnitGL2 u) := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [embedMat2, diagUnitGL2, Matrix.mul_apply, Fin.sum_univ_three]
end Ws31.TS

theorem solution
    (v : HeightOneSpectrum (𝓞 ℚ)) (ψv : AddChar (v.adicCompletion ℚ) ℂ) (hψv : ψv ≠ 1)
    (W : LocalGL3 v → ℂ) (hW : IsGL3PsiWhittakerFn ψv W)
    (hsm : ∃ Uv : Subgroup (LocalGL3 v), IsOpen (Uv : Set (LocalGL3 v)) ∧
      ∀ k ∈ Uv, ∀ g : LocalGL3 v, W (g * k) = W g)
    (g : LocalGL3 v) :
    ∃ K : ℤ, ∀ a : (v.adicCompletion ℚ)ˣ, WithZero.exp K < Valued.v (a : v.adicCompletion ℚ) →
      W (iotaGL (diagUnitGL2 a) * g) = 0 := by
  obtain ⟨x₀, hx₀⟩ : ∃ x₀ : v.adicCompletion ℚ, ψv x₀ ≠ 1 := by
    by_contra h
    simp only [not_exists, not_not] at h
    exact hψv (AddChar.ext _ _ fun x => by rw [h x, AddChar.one_apply])
  have hx₀0 : x₀ ≠ 0 := by rintro rfl; exact hx₀ (AddChar.map_zero_eq_one ψv)
  obtain ⟨Uv, hUo, hUW⟩ := hsm
  let U' : Subgroup (LocalGL3 v) := Uv.map (MulAut.conj g).toMonoidHom
  have hU'o : IsOpen (U' : Set (LocalGL3 v)) := by
    have : (U' : Set (LocalGL3 v)) = (Homeomorph.mulLeft g).trans (Homeomorph.mulRight g⁻¹) '' (Uv : Set (LocalGL3 v)) := by
      ext k'; simp [U', MulAut.conj_apply]
    rw [this]; exact (Homeomorph.isOpenMap _) _ hUo
  obtain ⟨m, hm⟩ := LocalZetaRational.exists_principalCongruence3_le_of_isOpen v U' hU'o

  set k₀ : ℤ := WithZero.log (Valued.v x₀) with hk₀
  have hvx₀ : Valued.v x₀ = WithZero.exp k₀ := by
    rw [hk₀, WithZero.exp_log ((Valuation.ne_zero_iff _).mpr hx₀0)]
  refine ⟨k₀ + m, fun a ha => ?_⟩

  set y : v.adicCompletion ℚ := ((a⁻¹ : (v.adicCompletion ℚ)ˣ) : v.adicCompletion ℚ) * x₀ with hy
  have hva : ∃ ka : ℤ, Valued.v (a : v.adicCompletion ℚ) = WithZero.exp ka :=
    ⟨WithZero.log (Valued.v (a : v.adicCompletion ℚ)), by rw [WithZero.exp_log ((Valuation.ne_zero_iff _).mpr a.ne_zero)]⟩
  obtain ⟨ka, hka⟩ := hva
  have hka' : k₀ + m < ka := by
    have := ha; rw [hka] at this; exact WithZero.exp_lt_exp.mp this
  have hysmall : Valued.v y ≤ WithZero.exp (-(m : ℤ)) := by
    rw [hy, map_mul, Units.val_inv_eq_inv_val, map_inv₀, hka, hvx₀, ← WithZero.exp_neg, ← WithZero.exp_add]
    exact WithZero.exp_le_exp.mpr (by omega)

  have hn : (upperUnipotent3 y 0 0 : LocalGL3 v) ∈ LocalZetaRational.principalCongruence3 v m := by
    have hy1 : Valued.v y ≤ 1 := hysmall.trans (WithZero.exp_le_exp.mpr (by omega) |>.trans_eq WithZero.exp_zero)
    refine ⟨(mem_localMaximalCompact3_iff (𝓞 ℚ) ℚ v).mpr ⟨?_, ?_⟩, ?_⟩
    · intro i j
      fin_cases i <;> fin_cases j <;> (try simp) <;> first | exact hy1 | (simpa using hy1)
    · intro i j
      change Valued.v ((upperUnipotent3 y 0 0 : LocalGL3 v).inv i j) ≤ 1
      fin_cases i <;> fin_cases j <;> (try simp [upperUnipotent3]) <;> first | exact hy1 | (simpa using hy1) | (simpa [Valuation.map_neg] using hy1)
    · intro i j
      fin_cases i <;> fin_cases j <;> (try simp) <;> first | exact hysmall | (simpa using hysmall) | (simpa using hy1)
  have hmem : g⁻¹ * upperUnipotent3 y 0 0 * g ∈ Uv := by
    have := hm hn
    simp only [U', Subgroup.mem_map, MulEquiv.coe_toMonoidHom, MulAut.conj_apply] at this
    obtain ⟨k', hk', hkeq⟩ := this
    have : k' = g⁻¹ * upperUnipotent3 y 0 0 * g := by
      rw [← hkeq]; group
    rw [← this]; exact hk'

  have h1 : W (iotaGL (diagUnitGL2 a) * g) = W (iotaGL (diagUnitGL2 a) * (upperUnipotent3 y 0 0 * g)) := by
    have := hUW _ hmem (iotaGL (diagUnitGL2 a) * g)
    rw [show iotaGL (diagUnitGL2 a) * g * (g⁻¹ * upperUnipotent3 y 0 0 * g) =
      iotaGL (diagUnitGL2 a) * (upperUnipotent3 y 0 0 * g) by simp only [mul_assoc, mul_inv_cancel_left]] at this
    exact this.symm
  have hay : (a : v.adicCompletion ℚ) * y = x₀ := by
    rw [hy, ← mul_assoc, ← Units.val_mul, mul_inv_cancel, Units.val_one, one_mul]
  have h2 : W (iotaGL (diagUnitGL2 a) * (upperUnipotent3 y 0 0 * g)) = ψv x₀ * W (iotaGL (diagUnitGL2 a) * g) := by
    rw [← mul_assoc, Ws31.TS.torus_mul_upperUnipotent3 v a y 0 0, mul_zero, mul_assoc, hW, add_zero, hay]
  have h3 : (1 - ψv x₀) * W (iotaGL (diagUnitGL2 a) * g) = 0 := by
    rw [sub_mul, one_mul, ← h2, ← h1, sub_self]
  exact (mul_eq_zero.mp h3).resolve_left (sub_ne_zero.mpr (Ne.symm hx₀))
