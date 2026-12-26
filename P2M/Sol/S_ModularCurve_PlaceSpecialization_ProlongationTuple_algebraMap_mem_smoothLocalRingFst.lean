module
public import Mathlib
public import Definitions.Def_ModularCurve_ProlongationTuple
public import Definitions.Def_ModularCurve_ProlongationTupleSmoothPoint
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_ModularCurve_PlaceSpecialization_ProlongationTuple_algebraMap_mem_smoothLocalRingFst
set_option synthInstance.maxHeartbeats 1600000
set_option maxHeartbeats 3200000
set_option autoImplicit false

open AlgebraicCurve IsLocalRing ModularCurve

open ModularCurve ModularCurve.PlaceSpecialization ModularCurve.PlaceSpecialization.ProlongationTuple in

theorem solution
    {q : ℕ} [Fact q.Prime] {A : ValuationSubring (AlgebraicClosure ℚ)} {N : ℕ} [NeZero N]
    {k : Type*} [Field k] [CharP k q] {red : A →+* k}
    {data : ModularPolynomialData q} {hKr : KroneckerCongruence q data}
    {hα : HeckeAlphaBarIntegral (AlgebraicClosure ℚ) N q}
    {hβ : HeckeBetaBarIntegral (AlgebraicClosure ℚ) N q}
    {P : PlaceSpecialization A q N data hKr k red hα hβ}
    (R : P.ProlongationTuple)
    (v : Place k ↥(modularFunctionFieldC k N)) (a : A) :
    algebraMap (AlgebraicClosure ℚ) ↥(modularFunctionFieldBar (N * q)) (a : AlgebraicClosure ℚ) ∈ R.smoothLocalRingFst v := by
  rw [mem_smoothLocalRingFst_iff]
  exact ⟨(R.R₁.algebraMap_mem_iff (a : AlgebraicClosure ℚ)).mpr a.2, fun W _ _ => W.algebraMap_mem' _⟩
