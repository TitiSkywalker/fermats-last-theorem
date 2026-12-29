module
public import Mathlib
public import Definitions.Def_ModularCurve_ModPFormFn
public import Definitions.Def_ModularCurve_LaurentCoeff
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_ModularCurve_IsModPFormFn_coeffMap

set_option autoImplicit false
set_option maxHeartbeats 800000
set_option synthInstance.maxHeartbeats 80000

open ModularCurve

noncomputable section

namespace ModPFormFnBC

section Up

variable {K₀ K : Type*} [Field K₀] [Field K] (ι : K₀ →+* K)

theorem coeffMap_mem_adjoin (y : LaurentSeries K₀) {a : LaurentSeries K₀}
    (ha : a ∈ Algebra.adjoin K₀ ({y} : Set (LaurentSeries K₀))) :
    coeffMap ι a ∈ Algebra.adjoin K ({coeffMap ι y} : Set (LaurentSeries K)) := by
  induction ha using Algebra.adjoin_induction with
  | mem z hz =>
    rw [Set.mem_singleton_iff] at hz; subst hz
    exact Algebra.subset_adjoin rfl
  | algebraMap c =>

    have : coeffMap ι (algebraMap K₀ (LaurentSeries K₀) c) = algebraMap K (LaurentSeries K) (ι c) := by
      rw [algebraMap_laurentSeries_eq_single, coeffMap_single, algebraMap_laurentSeries_eq_single]
    rw [this]; exact Subalgebra.algebraMap_mem _ _
  | add a b _ _ ha hb => rw [map_add]; exact add_mem ha hb
  | mul a b _ _ ha hb => rw [map_mul]; exact mul_mem ha hb

theorem isIntegral_coeffMap (y x : LaurentSeries K₀)
    (hx : IsIntegral (Algebra.adjoin K₀ ({y} : Set (LaurentSeries K₀))) x) :
    IsIntegral (Algebra.adjoin K ({coeffMap ι y} : Set (LaurentSeries K))) (coeffMap ι x) := by
  set A := Algebra.adjoin K₀ ({y} : Set (LaurentSeries K₀))
  set B := Algebra.adjoin K ({coeffMap ι y} : Set (LaurentSeries K))
  let φ : A →+* B :=
    { toFun := fun a => ⟨coeffMap ι a, coeffMap_mem_adjoin ι y a.2⟩
      map_one' := Subtype.ext (map_one _)
      map_mul' := fun _ _ => Subtype.ext (map_mul _ _ _)
      map_zero' := Subtype.ext (map_zero _)
      map_add' := fun _ _ => Subtype.ext (map_add _ _ _) }
  have hcomp : (algebraMap B (LaurentSeries K)).comp φ = (coeffMap ι).comp (algebraMap A (LaurentSeries K₀)) :=
    RingHom.ext fun _ => rfl
  obtain ⟨P, hPm, hPx⟩ := hx
  refine ⟨P.map φ, hPm.map φ, ?_⟩
  rw [Polynomial.eval₂_map, hcomp, ← Polynomial.hom_eval₂, hPx, map_zero]

theorem isIntegral_coeffMap' (y x : LaurentSeries K₀) (y' : LaurentSeries K) (hy : coeffMap ι y = y')
    (hx : IsIntegral (Algebra.adjoin K₀ ({y} : Set (LaurentSeries K₀))) x) :
    IsIntegral (Algebra.adjoin K ({y'} : Set (LaurentSeries K))) (coeffMap ι x) := by
  subst hy; exact isIntegral_coeffMap ι y x hx

theorem up (m : ℕ) (G : LaurentSeries K₀) (hG : IsModPFormFn K₀ m G) : IsModPFormFn K m (coeffMap ι G) := by
  obtain ⟨h1, h2⟩ := hG
  have hj : coeffMap ι (jqModC K₀) = jqModC K := map_jqModC ι
  have hji : coeffMap ι (jqModC K₀)⁻¹ = (jqModC K)⁻¹ := by rw [map_inv₀, hj]
  have hc : coeffMap ι (algebraMap K₀ (LaurentSeries K₀) 1728) = algebraMap K (LaurentSeries K) 1728 := by
    rw [map_ofNat, map_ofNat, map_ofNat]
  refine ⟨?_, ?_⟩
  · have := isIntegral_coeffMap' ι (jqModC K₀) _ (jqModC K) hj h1
    simp only [map_mul, map_pow, map_sub, hj, hc] at this
    exact this
  · have := isIntegral_coeffMap' ι (jqModC K₀)⁻¹ _ (jqModC K)⁻¹ hji h2
    simp only [map_mul, map_pow, map_sub, hj, hc] at this
    exact this

end Up

section Down

variable {K₀ K : Type*} [Field K₀] [Field K] [Algebra K₀ K]

variable [Algebra.IsAlgebraic K₀ K]

end Down

end ModPFormFnBC

end

theorem solution
    {K₀ K : Type*} [Field K₀] [Field K] (ι : K₀ →+* K) (m : ℕ) (G : LaurentSeries K₀)
    (hG : IsModPFormFn K₀ m G) :
    IsModPFormFn K m (ModularCurve.coeffMap ι G) :=
  ModPFormFnBC.up ι m G hG
