module
public import Definitions.Def_ModularCurve_X0
public import Definitions.Def_ModularCurve_JqCoeff
public import Definitions.Def_ModularCurve_KroneckerTransport
public import Theorems.Thm_ModularCurve_modularPolynomial_kronecker
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_ModularCurve_kroneckerCongruence
attribute [-instance] ModularCurve.PhiGen.instNeZeroPhiGenCosetA
attribute [-simp] ModularCurve.coeffEmb_coeff ModularCurve.coeffMap_coeff ModularCurve.coeffMap_id ModularCurve.coeffMap_single ModularCurve.evalAtJqN_X ModularCurve.qTwistFun_coeff ModularCurve.swapBivar_C_X ModularCurve.PhiGen.cosetA_succ ModularCurve.qTwist_coeff ModularCurve.PhiGen.cosetB_zero ModularCurve.PhiGen.cosetA_zero ModularCurve.qTwist_single ModularCurve.swapBivar_X ModularCurve.aeval_toRingHom_X ModularCurve.PhiGen.cosetB_succ ModularForm.val_heckeDiagMatrix ModularForm.heckeU_zero ModularForm.heckeU_zero_left ModularForm.heckeT_zero ModularForm.val_heckeMatrix ModularForm.heckeMatrix_zero ModularForm.heckeT_zero_left ModularForm.heckeDiagMatrix_zero ModularForm.val_upperTriangularGL

set_option autoImplicit false

noncomputable section

p2m_open "ModularCurve P2MW.S_ModularCurve_kroneckerCongruence.ModularCurve"

namespace ModularCurve p2m_export "ModularCurve" "ModularPolynomialData jqModC jqNModC map_jqModC jqInt jqIntN reduceModBivar KroneckerCongruence jqMod jqNMod modularPolynomial_kronecker" end ModularCurve
p2m_open_scoped "ModularCurve" in

private theorem ModularCurve.jqInt_eq_jqModC : jqInt = jqModC ℤ := by
  rw [jqInt, jqModC]
  congr 1

p2m_open_scoped "ModularCurve" in

private theorem ModularCurve.jqMod_eq_jqModC (ℓ : ℕ) : jqMod ℓ = jqModC (ZMod ℓ) := by
  rw [jqMod, jqInt_eq_jqModC]
  exact map_jqModC (Int.castRingHom (ZMod ℓ))

p2m_open_scoped "ModularCurve" in

private theorem ModularCurve.jqIntN_eq_jqNModC (N : ℕ) [NeZero N] : jqIntN N = jqNModC ℤ N := by
  rw [jqIntN, jqNModC, jqInt_eq_jqModC]

p2m_open_scoped "ModularCurve" in

private theorem ModularCurve.jqNMod_eq_jqNModC (ℓ N : ℕ) [NeZero N] :
    jqNMod ℓ N = jqNModC (ZMod ℓ) N := by
  rw [jqNMod, jqNModC, jqMod_eq_jqModC]

p2m_open_scoped "ModularCurve" in

theorem ModularCurve.kroneckerCongruence_of_map_eq (ℓ : ℕ) [NeZero ℓ]
    (data : ModularPolynomialData ℓ)
    (h : data.Φ.map (Polynomial.mapRingHom (Int.castRingHom (ZMod ℓ))) =
      (Polynomial.C Polynomial.X ^ ℓ - Polynomial.X) *
        (Polynomial.C Polynomial.X - Polynomial.X ^ ℓ)) :
    KroneckerCongruence ℓ data := by
  show reduceModBivar ℓ data.Φ = _
  rw [reduceModBivar]
  exact h

p2m_open_scoped "ModularCurve" in

private theorem ModularCurve.kroneckerCongruence (ℓ : ℕ) [hℓ : Fact (Nat.Prime ℓ)]
    (data : ModularPolynomialData ℓ) : KroneckerCongruence ℓ data :=
  ModularCurve.kroneckerCongruence_of_map_eq ℓ data
    (ModularCurve.modularPolynomial_kronecker ℓ data)

namespace ModularCurve p2m_export "ModularCurve" "ModularPolynomialData jqModC jqNModC map_jqModC jqInt jqIntN reduceModBivar KroneckerCongruence jqMod jqNMod modularPolynomial_kronecker" namespace ModularPolynomialData p2m_export "ModularCurve.ModularPolynomialData" "Φ" end ModularCurve.ModularPolynomialData
end

open _root_.ModularCurve _root_.P2MW.S_ModularCurve_kroneckerCongruence.ModularCurve in

theorem solution (ℓ : ℕ) [hℓ : Fact (Nat.Prime ℓ)] (data : ModularPolynomialData ℓ) : KroneckerCongruence ℓ data :=
  ModularCurve.kroneckerCongruence ℓ data

