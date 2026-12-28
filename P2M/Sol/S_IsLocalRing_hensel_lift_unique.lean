module

public import Mathlib
public import Definitions.Def_AlgebraicCurve_DivisorClassGroup
public import Definitions.Def_AlgebraicCurve_DivisorPushPull
public import Definitions.Def_DedekindDomain_AdicValuation_InlineSpecific
public import Definitions.Def_AlgebraicCurve_PlaceCompletion
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_IsLocalRing_hensel_lift_unique

set_option autoImplicit false
set_option maxHeartbeats 6400000
set_option synthInstance.maxHeartbeats 1600000

open Polynomial IsLocalRing

set_option autoImplicit false

set_option synthInstance.maxHeartbeats 3200000
set_option maxHeartbeats 6400000

noncomputable section

open IsDedekindDomain IsDedekindDomain.HeightOneSpectrum IsLocalRing WithZero MonoidWithZeroHom

namespace AlgebraicCurve
p2m_export "AlgebraicCurve" "Place"
namespace Place
p2m_export "AlgebraicCurve.Place" "ext heightOneSpectrum ramificationIndex ramificationIndex_pos restrict adicCompletion adicCompletionIntegers kw_ffgc_adicCompletionComap kw_ffgc_valued_adicCompletionComap kw_ffgc_adicCompletionComapIntegers kw_ffgc_adicCompletionComapIntegers_coe kw_ffgc_algebraMap_adicCompletionComap_eq kw_ffgc_rankOne_adicCompletion kw_ffgc_absoluteValue kw_ffgc_completionLinearCombination kw_ffgc_denseRange_completionLinearCombination kw_ffgc_completionTrace kw_ffgc_completionTraceF'"
p2m_open "AlgebraicCurve.Place AlgebraicCurve"

section Bridge

variable {K F F' : Type*} [Field K] [Field F] [Field F'] [Algebra K F] [Algebra K F']
variable (F)
variable [Algebra F F'] [IsScalarTower K F F'] [Algebra.IsIntegral F F'] (W : Place K F')

end Bridge

end AlgebraicCurve.Place

set_option autoImplicit false

set_option synthInstance.maxHeartbeats 3200000
set_option maxHeartbeats 6400000

noncomputable section

open IsDedekindDomain IsDedekindDomain.HeightOneSpectrum IsLocalRing WithZero MonoidWithZeroHom

section HenselUniqueness

variable {R : Type*} [CommRing R] [IsLocalRing R]

theorem kw_ffgc_hensel_lift_unique_port {f : Polynomial R} {a b : R}
    (ha : f.IsRoot a) (hb : f.IsRoot b) (hmem : b - a ∈ maximalIdeal R)
    (hunit : IsUnit (f.derivative.eval a)) : a = b := by
  obtain ⟨k, hk⟩ := f.binomExpansion a (b - a)
  rw [add_sub_cancel, hb, ha, zero_add, sq, ← mul_assoc, ← add_mul] at hk

  have hbracket : IsUnit (f.derivative.eval a + k * (b - a)) := by
    rw [← IsLocalRing.notMem_maximalIdeal]
    intro hmem'
    refine (IsLocalRing.notMem_maximalIdeal.mpr hunit) ?_
    have : f.derivative.eval a
        = (f.derivative.eval a + k * (b - a)) - k * (b - a) := by ring
    rw [this]
    exact Ideal.sub_mem _ hmem' (Ideal.mul_mem_left _ k hmem)
  exact (sub_eq_zero.mp ((hbracket.mul_right_eq_zero).mp hk.symm)).symm

end HenselUniqueness

namespace AlgebraicCurve
p2m_export "AlgebraicCurve" "Place"
namespace Place
p2m_export "AlgebraicCurve.Place" "ext heightOneSpectrum ramificationIndex ramificationIndex_pos restrict adicCompletion adicCompletionIntegers kw_ffgc_adicCompletionComap kw_ffgc_valued_adicCompletionComap kw_ffgc_adicCompletionComapIntegers kw_ffgc_adicCompletionComapIntegers_coe kw_ffgc_algebraMap_adicCompletionComap_eq kw_ffgc_rankOne_adicCompletion kw_ffgc_absoluteValue kw_ffgc_completionLinearCombination kw_ffgc_denseRange_completionLinearCombination kw_ffgc_completionTrace kw_ffgc_completionTraceF'"
p2m_open "AlgebraicCurve.Place AlgebraicCurve"

section IntegerComap

variable {K F F' : Type*} [Field K] [Field F] [Field F'] [Algebra K F] [Algebra K F']
variable (F)
variable [Algebra F F'] [IsScalarTower K F F'] [Algebra.IsIntegral F F'] (W : Place K F')

theorem kw_ffgc_adicCompletionComapIntegers_mem_maximalIdeal
    {x : (W.restrict F).adicCompletionIntegers}
    (hx : x ∈ maximalIdeal (W.restrict F).adicCompletionIntegers) :
    kw_ffgc_adicCompletionComapIntegers F W x ∈ maximalIdeal W.adicCompletionIntegers := by
  have hrpos := W.ramificationIndex_pos (F := F)
  rw [show maximalIdeal (W.restrict F).adicCompletionIntegers
      = (W.restrict F).heightOneSpectrum.completionIdeal F from rfl,
    HeightOneSpectrum.mem_completionIdeal_iff] at hx
  rw [show maximalIdeal W.adicCompletionIntegers
      = W.heightOneSpectrum.completionIdeal F' from rfl,
    HeightOneSpectrum.mem_completionIdeal_iff, kw_ffgc_adicCompletionComapIntegers_coe,
    kw_ffgc_valued_adicCompletionComap]
  calc Valued.v (x : (W.restrict F).adicCompletion) ^ W.ramificationIndex F
      < 1 ^ W.ramificationIndex F := pow_lt_pow_left₀ hx zero_le' hrpos.ne'
    _ = 1 := one_pow _

scoped instance kw_ffgc_isLocalHom_adicCompletionComapIntegers :
    IsLocalHom (kw_ffgc_adicCompletionComapIntegers F W) where
  map_nonunit x hx := by
    by_contra hnu
    exact (IsLocalRing.notMem_maximalIdeal.mpr hx)
      (kw_ffgc_adicCompletionComapIntegers_mem_maximalIdeal F W
        ((IsLocalRing.mem_maximalIdeal x).mpr hnu))

end IntegerComap

section ClosedRange

variable {K F F' : Type*} [Field K] [Field F] [Field F'] [Algebra K F] [Algebra K F']
variable (F)
variable [Algebra F F'] [IsScalarTower K F F'] [Algebra.IsIntegral F F'] (W : Place K F')

end ClosedRange

end AlgebraicCurve.Place
p2m_reactivate "P2MW.S_IsLocalRing_hensel_lift_unique.AlgebraicCurve P2MW.S_IsLocalRing_hensel_lift_unique.AlgebraicCurve.Place"
p2m_reactivate "P2MW.S_IsLocalRing_hensel_lift_unique.AlgebraicCurve"

set_option autoImplicit false
set_option synthInstance.maxHeartbeats 3200000
set_option maxHeartbeats 6400000

noncomputable section

open Polynomial IsLocalRing IsDedekindDomain

namespace AlgebraicCurve
p2m_export "AlgebraicCurve" "Place"
namespace Place
p2m_export "AlgebraicCurve.Place" "ext heightOneSpectrum ramificationIndex ramificationIndex_pos restrict adicCompletion adicCompletionIntegers kw_ffgc_adicCompletionComap kw_ffgc_valued_adicCompletionComap kw_ffgc_adicCompletionComapIntegers kw_ffgc_adicCompletionComapIntegers_coe kw_ffgc_algebraMap_adicCompletionComap_eq kw_ffgc_rankOne_adicCompletion kw_ffgc_absoluteValue kw_ffgc_completionLinearCombination kw_ffgc_denseRange_completionLinearCombination kw_ffgc_completionTrace kw_ffgc_completionTraceF'"
p2m_open "AlgebraicCurve.Place AlgebraicCurve"

section CompletionAlgebra

variable {K F F' : Type*} [Field K] [Field F] [Field F'] [Algebra K F] [Algebra K F']
variable (F)
variable [Algebra F F'] [IsScalarTower K F F'] [Algebra.IsIntegral F F'] (W : Place K F')

scoped instance kw_ffgc_isIntegrallyClosed_adicCompletionIntegers :
    IsIntegrallyClosed (W.restrict F).adicCompletionIntegers :=
  Valuation.Integers.isIntegrallyClosed
    (HeightOneSpectrum.adicCompletionIntegers.integers
      (K := F) (v := (W.restrict F).heightOneSpectrum))

theorem kw_ffgc_adicCompletionComapIntegers_injective :
    Function.Injective (kw_ffgc_adicCompletionComapIntegers F W) := by
  intro a b hab
  exact Subtype.ext ((kw_ffgc_adicCompletionComap F W).injective
    (congrArg Subtype.val hab))

scoped instance kw_ffgc_isTorsionFree_adicCompletionComapIntegers :
    Module.IsTorsionFree (W.restrict F).adicCompletionIntegers W.adicCompletionIntegers :=
  Module.isTorsionFree_iff_algebraMap_injective.mpr
    (kw_ffgc_adicCompletionComapIntegers_injective F W)

end CompletionAlgebra
p2m_reactivate "P2MW.S_IsLocalRing_hensel_lift_unique.AlgebraicCurve P2MW.S_IsLocalRing_hensel_lift_unique.AlgebraicCurve.Place"

section IrreducibleValuation

open WithZero

variable {K F : Type*} [Field K] [Field F] [Algebra K F] (V : Place K F)

end IrreducibleValuation
p2m_reactivate "P2MW.S_IsLocalRing_hensel_lift_unique.AlgebraicCurve P2MW.S_IsLocalRing_hensel_lift_unique.AlgebraicCurve.Place"

section SpectralSetup

open scoped Valued NNReal WithZero

open WithZeroMulInt Valuation.IsRankOneDiscrete

variable {K F : Type*} [Field K] [Field F] [Algebra K F] (V : Place K F)

end SpectralSetup
p2m_reactivate "P2MW.S_IsLocalRing_hensel_lift_unique.AlgebraicCurve P2MW.S_IsLocalRing_hensel_lift_unique.AlgebraicCurve.Place"

section AbsoluteValue

open scoped Valued NNReal WithZero

open WithZeroMulInt Valuation.IsRankOneDiscrete

variable {K F F' : Type*} [Field K] [Field F] [Field F'] [Algebra K F] [Algebra K F']
variable (F)
variable [Algebra F F'] [IsScalarTower K F F'] [Algebra.IsIntegral F F'] (W : Place K F')

end AbsoluteValue
p2m_reactivate "P2MW.S_IsLocalRing_hensel_lift_unique.AlgebraicCurve P2MW.S_IsLocalRing_hensel_lift_unique.AlgebraicCurve.Place"

section IntegralClosure

open scoped Valued NNReal WithZero

variable {K F F' : Type*} [Field K] [Field F] [Field F'] [Algebra K F] [Algebra K F']
variable (F)
variable [Algebra F F'] [IsScalarTower K F F'] [Algebra.IsIntegral F F'] (W : Place K F')

end IntegralClosure
p2m_reactivate "P2MW.S_IsLocalRing_hensel_lift_unique.AlgebraicCurve P2MW.S_IsLocalRing_hensel_lift_unique.AlgebraicCurve.Place"

section ClosedAdjoin

open scoped Valued NNReal WithZero

variable {K F F' : Type*} [Field K] [Field F] [Field F'] [Algebra K F] [Algebra K F']
variable (F)
variable [Algebra F F'] [IsScalarTower K F F'] [Algebra.IsIntegral F F'] (W : Place K F')

end ClosedAdjoin
p2m_reactivate "P2MW.S_IsLocalRing_hensel_lift_unique.AlgebraicCurve P2MW.S_IsLocalRing_hensel_lift_unique.AlgebraicCurve.Place"

section Bridge

variable {K F F' : Type*} [Field K] [Field F] [Field F'] [Algebra K F] [Algebra K F']
variable (F)
variable [Algebra F F'] [IsScalarTower K F F'] [Algebra.IsIntegral F F'] (W : Place K F')

scoped instance kw_ffgc_faithfulSMul_adicCompletionComapIntegers :
    FaithfulSMul (W.restrict F).adicCompletionIntegers W.adicCompletionIntegers :=
  (faithfulSMul_iff_algebraMap_injective _ _).mpr
    (kw_ffgc_adicCompletionComapIntegers_injective F W)

end Bridge
p2m_reactivate "P2MW.S_IsLocalRing_hensel_lift_unique.AlgebraicCurve P2MW.S_IsLocalRing_hensel_lift_unique.AlgebraicCurve.Place"

end AlgebraicCurve.Place
p2m_reactivate "P2MW.S_IsLocalRing_hensel_lift_unique.AlgebraicCurve P2MW.S_IsLocalRing_hensel_lift_unique.AlgebraicCurve.Place"
p2m_reactivate "P2MW.S_IsLocalRing_hensel_lift_unique.AlgebraicCurve P2MW.S_IsLocalRing_hensel_lift_unique.AlgebraicCurve.Place"

set_option autoImplicit false
set_option synthInstance.maxHeartbeats 3200000
set_option maxHeartbeats 6400000

noncomputable section

open IsDedekindDomain IsDedekindDomain.HeightOneSpectrum IsLocalRing WithZero

open scoped Valued WithZero

namespace AlgebraicCurve
p2m_export "AlgebraicCurve" "Place"
namespace Place
p2m_export "AlgebraicCurve.Place" "ext heightOneSpectrum ramificationIndex ramificationIndex_pos restrict adicCompletion adicCompletionIntegers kw_ffgc_adicCompletionComap kw_ffgc_valued_adicCompletionComap kw_ffgc_adicCompletionComapIntegers kw_ffgc_adicCompletionComapIntegers_coe kw_ffgc_algebraMap_adicCompletionComap_eq kw_ffgc_rankOne_adicCompletion kw_ffgc_absoluteValue kw_ffgc_completionLinearCombination kw_ffgc_denseRange_completionLinearCombination kw_ffgc_completionTrace kw_ffgc_completionTraceF'"
p2m_open "AlgebraicCurve.Place AlgebraicCurve"

section FiniteDimensional

variable {K F F' : Type*} [Field K] [Field F] [Field F'] [Algebra K F] [Algebra K F']
variable (F)
variable [Algebra F F'] [IsScalarTower K F F'] [Algebra.IsIntegral F F'] (W : Place K F')

end FiniteDimensional
p2m_reactivate "P2MW.S_IsLocalRing_hensel_lift_unique.AlgebraicCurve P2MW.S_IsLocalRing_hensel_lift_unique.AlgebraicCurve.Place"

section CompletionTrace

variable {K F F' : Type*} [Field K] [Field F] [Field F'] [Algebra K F] [Algebra K F']
variable (F)
variable [Algebra F F'] [IsScalarTower K F F'] [Algebra.IsIntegral F F'] (W : Place K F')

end CompletionTrace
p2m_reactivate "P2MW.S_IsLocalRing_hensel_lift_unique.AlgebraicCurve P2MW.S_IsLocalRing_hensel_lift_unique.AlgebraicCurve.Place"

end AlgebraicCurve.Place
p2m_reactivate "P2MW.S_IsLocalRing_hensel_lift_unique.AlgebraicCurve P2MW.S_IsLocalRing_hensel_lift_unique.AlgebraicCurve.Place"
p2m_reactivate "P2MW.S_IsLocalRing_hensel_lift_unique.AlgebraicCurve P2MW.S_IsLocalRing_hensel_lift_unique.AlgebraicCurve.Place"

open _root_.AlgebraicCurve _root_.P2MW.S_IsLocalRing_hensel_lift_unique.AlgebraicCurve _root_.AlgebraicCurve.Place _root_.P2MW.S_IsLocalRing_hensel_lift_unique.AlgebraicCurve.Place IsLocalRing WithZero in
theorem solution {R : Type*} [CommRing R] [IsLocalRing R] {f : Polynomial R} {a b : R}
    (ha : f.IsRoot a) (hb : f.IsRoot b) (hmem : b - a ∈ IsLocalRing.maximalIdeal R)
    (hunit : IsUnit (f.derivative.eval a)) : a = b :=
  kw_ffgc_hensel_lift_unique_port (R := R) (f := f) (a := a) (b := b) (ha := ha) (hb := hb) (hmem := hmem) (hunit := hunit)

end
end
end
end
end S_IsLocalRing_hensel_lift_unique
end P2MW
end

-- merged from Theorems/Thm_IsLocalRing_hensel_lift_unique.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

open Polynomial IsLocalRing in
theorem IsLocalRing.hensel_lift_unique {R : Type*} [CommRing R] [IsLocalRing R] {f : Polynomial R} {a b : R}
    (ha : f.IsRoot a) (hb : f.IsRoot b) (hmem : b - a ∈ IsLocalRing.maximalIdeal R)
    (hunit : IsUnit (f.derivative.eval a)) : a = b := by p2m_exact_reverting @_root_.P2MW.S_IsLocalRing_hensel_lift_unique.solution

end
