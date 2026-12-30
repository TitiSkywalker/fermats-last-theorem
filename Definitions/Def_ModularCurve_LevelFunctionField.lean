module
import Mathlib.RingTheory.LaurentSeries
public import Mathlib.RingTheory.PowerSeries.PiTopology
import Mathlib.Data.Int.Interval
import Mathlib.Data.Nat.Squarefree
import Mathlib.FieldTheory.RatFunc.AsPolynomial
import Mathlib.RingTheory.Binomial
import Mathlib.RingTheory.HahnSeries.PowerSeries
import Mathlib.RingTheory.HahnSeries.Summable
import Mathlib.RingTheory.MvPowerSeries.PiTopology
import Mathlib.RingTheory.PowerSeries.Inverse
import Mathlib.RingTheory.PowerSeries.Trunc
public import Mathlib.NumberTheory.Cyclotomic.PrimitiveRoots
import Lean.Meta.Tactic.NormCast
import Std.Time.DateTime
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

noncomputable section

open scoped PowerSeries.WithPiTopology

open HahnSeries IntermediateField
open scoped Matrix

namespace ModularCurve

variable (q : ℕ) [Fact q.Prime]

def zetaQ : CyclotomicField q ℚ :=
  haveI : IsCyclotomicExtension {q} ℚ (CyclotomicField q ℚ) := CyclotomicField.isCyclotomicExtension q ℚ
  IsCyclotomicExtension.zeta q ℚ (CyclotomicField q ℚ)

theorem isPrimitiveRoot_zetaQ : IsPrimitiveRoot (zetaQ q) q := by
  haveI : IsCyclotomicExtension {q} ℚ (CyclotomicField q ℚ) := CyclotomicField.isCyclotomicExtension q ℚ
  exact IsCyclotomicExtension.zeta_spec q ℚ (CyclotomicField q ℚ)

theorem zetaQ_pow : zetaQ q ^ q = 1 := (isPrimitiveRoot_zetaQ q).pow_eq_one

def zetaSubring : Subalgebra ℤ (CyclotomicField q ℚ) := Algebra.adjoin ℤ {zetaQ q}

theorem zetaQ_mem_zetaSubring : zetaQ q ∈ zetaSubring q := Algebra.subset_adjoin rfl

theorem multipliable_one_sub_C_mul_X_pow {R : Type} [CommRing R] [TopologicalSpace R] (c : R) (m : ℕ → ℕ)
    (hm : ∀ n, n < m n) : Multipliable fun n => (1 : PowerSeries R) - PowerSeries.C c * PowerSeries.X ^ m n := by
  nontriviality R
  simp_rw [sub_eq_add_neg]
  apply PowerSeries.WithPiTopology.multipliable_one_add_of_tendsto_order_atTop_nhds_top
  refine ENat.tendsto_nhds_top_iff_natCast_lt.mpr (fun n => Filter.eventually_atTop.mpr ⟨n, ?_⟩)
  intro k hk
  rw [PowerSeries.order_neg, ← PowerSeries.smul_eq_C_mul]
  calc ((n : ℕ) : ℕ∞) < (m k : ℕ) := by exact_mod_cast hk.trans_lt (hm k)
    _ = PowerSeries.order ((PowerSeries.X : PowerSeries R) ^ m k) := (PowerSeries.order_X_pow _).symm
    _ ≤ PowerSeries.order (c • (PowerSeries.X : PowerSeries R) ^ m k) := PowerSeries.le_order_smul

def siegelExponent (a : Fin 2 → ZMod q) : ℤ := 6 * ((a 0).val : ℤ) ^ 2 - 6 * q * (a 0).val + (q : ℤ) ^ 2

def siegelConstExponent (a : Fin 2 → ZMod q) : ℕ := 6 * (a 0).val * (a 1).val

def siegelSeriesInt (a : Fin 2 → ZMod q) : PowerSeries (zetaSubring q) :=
  letI : TopologicalSpace (zetaSubring q) := ⊥
  (1 - PowerSeries.C (⟨zetaQ q, zetaQ_mem_zetaSubring q⟩ ^ (a 1).val) * PowerSeries.X ^ (a 0).val) *
    ((∏' n : ℕ, (1 - PowerSeries.C (⟨zetaQ q, zetaQ_mem_zetaSubring q⟩ ^ (a 1).val) *
        PowerSeries.X ^ (q * (n + 1) + (a 0).val))) *
      ∏' n : ℕ, (1 - PowerSeries.C (⟨zetaQ q, zetaQ_mem_zetaSubring q⟩ ^ (q - (a 1).val)) *
        PowerSeries.X ^ (q * (n + 1) - (a 0).val)))

theorem multipliable_siegelFactor_left (a : Fin 2 → ZMod q) :
    letI : TopologicalSpace (zetaSubring q) := ⊥
    Multipliable fun n : ℕ => (1 - PowerSeries.C (⟨zetaQ q, zetaQ_mem_zetaSubring q⟩ ^ (a 1).val) *
      PowerSeries.X ^ (q * (n + 1) + (a 0).val) : PowerSeries (zetaSubring q)) := by
  letI : TopologicalSpace (zetaSubring q) := ⊥
  refine multipliable_one_sub_C_mul_X_pow _ _ fun n => ?_
  have hq : 2 ≤ q := (Fact.out : q.Prime).two_le
  nlinarith

theorem multipliable_siegelFactor_right (a : Fin 2 → ZMod q) :
    letI : TopologicalSpace (zetaSubring q) := ⊥
    Multipliable fun n : ℕ => (1 - PowerSeries.C (⟨zetaQ q, zetaQ_mem_zetaSubring q⟩ ^ (q - (a 1).val)) *
      PowerSeries.X ^ (q * (n + 1) - (a 0).val) : PowerSeries (zetaSubring q)) := by
  letI : TopologicalSpace (zetaSubring q) := ⊥
  refine multipliable_one_sub_C_mul_X_pow _ _ fun n => ?_
  have hq : 2 ≤ q := (Fact.out : q.Prime).two_le
  have ha : (a 0).val < q := (a 0).val_lt
  have : q * (n + 1) - (a 0).val ≥ q * n + 1 := by
    have : q * (n + 1) = q * n + q := by ring
    omega
  nlinarith

def siegelSeries (a : Fin 2 → ZMod q) : PowerSeries (CyclotomicField q ℚ) :=
  (siegelSeriesInt q a).map (algebraMap (zetaSubring q) (CyclotomicField q ℚ))

variable (M' : ℕ)

end ModularCurve

end
