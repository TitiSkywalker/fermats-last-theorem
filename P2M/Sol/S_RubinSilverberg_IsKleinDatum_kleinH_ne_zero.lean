module
public import Definitions.Def_EllipticCurve_RubinSilverbergFamily
public import Mathlib.FieldTheory.IsAlgClosed.Basic
public import P2M.Util
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_RubinSilverberg_IsKleinDatum_kleinH_ne_zero

namespace RubinSilverberg
p2m_export "RubinSilverberg" "kleinV kleinH kleinT IsKleinDatum"
p2m_open "RubinSilverberg"

open Polynomial

section Bezout

variable {R : Type*} [CommRing R]

theorem kleinT_sq_sub_kleinH_cube' (u : R) : kleinT u ^ 2 - kleinH u ^ 3 = 1728 * kleinV u ^ 5 := by
  unfold kleinT kleinH kleinV
  ring

end Bezout

section Datum

variable {K : Type*} [Field K]

namespace IsKleinDatum

private theorem _root_.RubinSilverberg.IsKleinDatum.kleinH_ne_zero_s10 [CharZero K] {a b u₀ : K} (h : IsKleinDatum a b u₀) (ha : a ≠ 0) :
    kleinH u₀ ≠ 0 := by
  intro hH
  obtain ⟨heq, hV⟩ := h
  rw [hH, zero_pow three_ne_zero, zero_mul, zero_add] at heq
  have : (6912 : K) ≠ 0 := by norm_num
  exact hV (eq_zero_of_pow_eq_zero (eq_zero_of_ne_zero_of_mul_left_eq_zero (mul_ne_zero this (pow_ne_zero 3 ha)) heq))

end IsKleinDatum
p2m_export "RubinSilverberg" "IsKleinDatum.kleinH_ne_zero_s10"

namespace IsKleinDatum

private theorem _root_.RubinSilverberg.IsKleinDatum.kleinT_sq_mul {a b u₀ : K} (h : IsKleinDatum a b u₀) :
    kleinT u₀ ^ 2 * (4 * a ^ 3 + 27 * b ^ 2) = 46656 * b ^ 2 * kleinV u₀ ^ 5 := by
  have hs := kleinT_sq_sub_kleinH_cube' u₀
  linear_combination (4 * a ^ 3 + 27 * b ^ 2) * hs + h.1

end IsKleinDatum
p2m_export "RubinSilverberg" "IsKleinDatum.kleinT_sq_mul"

end Datum

end RubinSilverberg

p2m_open "RubinSilverberg P2MW.S_RubinSilverberg_IsKleinDatum_kleinH_ne_zero.RubinSilverberg"

theorem solution {K : Type*} [Field K] [CharZero K] {a b u₀ : K} (h : RubinSilverberg.IsKleinDatum a b u₀) (ha : a ≠ 0) : RubinSilverberg.kleinH u₀ ≠ 0 :=
  h.kleinH_ne_zero_s10 ha
