module
public import Mathlib
public import Definitions.Def_ProjectiveLineMatrixAction
public import Definitions.Def_HeckeEis_BinaryFormRep
public import P2M.Util
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_HeckeEis_binaryFormEval_binaryFormRepSL

set_option autoImplicit false
set_option maxHeartbeats 6400000
set_option linter.unusedSectionVars false
set_option linter.unusedSimpArgs false
set_option linter.unusedVariables false

noncomputable section

namespace HeckeEis
p2m_export "HeckeEis" "redMat projLineAct_of_isUnit isUnit_det_redMat_coe projLineRepSL projLineRepSL_apply projLineAlphaAdj projLineAlphaAdj_apply binarySubst binaryFormRepSL binaryFormRepSL_apply_coe binaryFormAlphaAdj binaryFormAlphaAdj_apply_coe evalRow binaryFormEval binaryFormEval_mk"
p2m_open "HeckeEis"

open MvPolynomial ModularCurve
open scoped MatrixGroups

section EvalEquiv

variable (p : ℕ) [Fact p.Prime] (K : Type*) [CommRing K] [CharP K p]

theorem evalRow_binarySubst (M : Matrix (Fin 2) (Fin 2) ℤ) (hM : IsUnit (redMat p M).det)
    (F : MvPolynomial (Fin 2) K) (v : UnimodularRow (ZMod p)) :
    evalRow p K (binarySubst K M F) v = evalRow p K F (ProjectiveLine.vecMulRow (redMat p M) hM v) := by
  unfold evalRow
  have key : ∀ (y : Fin 2 → K), MvPolynomial.eval y (binarySubst K M F)
      = MvPolynomial.eval (fun j => ∑ i : Fin 2, ((M i j : ℤ) : K) * y i) F := by
    intro y
    change MvPolynomial.aeval y (MvPolynomial.aeval _ F) = MvPolynomial.aeval _ F
    rw [← AlgHom.comp_apply, MvPolynomial.comp_aeval]
    have hfun : (fun j => MvPolynomial.aeval y (∑ i : Fin 2, C ((M i j : ℤ) : K) * X i))
        = fun j => ∑ i : Fin 2, ((M i j : ℤ) : K) * y i := by
      funext j
      simp
    rw [hfun]
  rw [key]
  have hvec : (fun j => ∑ i : Fin 2, ((M i j : ℤ) : K)
      * ![ZMod.castHom (dvd_refl p) K v.1.1, ZMod.castHom (dvd_refl p) K v.1.2] i)
      = ![ZMod.castHom (dvd_refl p) K (ProjectiveLine.vecMulRow (redMat p M) hM v).1.1,
          ZMod.castHom (dvd_refl p) K (ProjectiveLine.vecMulRow (redMat p M) hM v).1.2] := by
    funext j
    fin_cases j <;>
      simp [Fin.sum_univ_two, ProjectiveLine.vecMulRow_fst, ProjectiveLine.vecMulRow_snd, map_mul, map_intCast, Matrix.map_apply] <;> ring
  rw [hvec]

theorem binaryFormEval_binaryFormRepSL' (g : SL(2, ℤ)) :
    binaryFormEval p K ∘ₗ binaryFormRepSL K (p - 1) g = projLineRepSL p K g ∘ₗ binaryFormEval p K := by
  refine LinearMap.ext fun F => funext fun P => ?_
  induction P using Quotient.inductionOn with
  | h v =>
    rw [LinearMap.comp_apply, LinearMap.comp_apply, projLineRepSL_apply,
      projLineAct_of_isUnit p _ (isUnit_det_redMat_coe p g), ProjectiveLine.vecMul_mk, binaryFormEval_mk,
      binaryFormEval_mk, binaryFormRepSL_apply_coe]
    exact evalRow_binarySubst p K _ _ F v

end EvalEquiv

end HeckeEis

open scoped MatrixGroups in
theorem solution (p : ℕ) [Fact p.Prime] (K : Type*) [CommRing K] [CharP K p] (g : SL(2, ℤ)) :
    HeckeEis.binaryFormEval p K ∘ₗ HeckeEis.binaryFormRepSL K (p - 1) g
      = HeckeEis.projLineRepSL p K g ∘ₗ HeckeEis.binaryFormEval p K :=
  HeckeEis.binaryFormEval_binaryFormRepSL' p K g

end
