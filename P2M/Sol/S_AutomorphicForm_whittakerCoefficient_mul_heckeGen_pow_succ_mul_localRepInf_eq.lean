module
public import Definitions.Def_AutomorphicForm_WhittakerCoefficient
public import Definitions.Def_AutomorphicForm_SmoothAutomorphicFnAt
public import Definitions.Def_NumberField_AdelicBox
public import Definitions.Def_AdelicDock_LocalEmbedding
public import Definitions.Def_LocalLanglands_HeckeCosetLocal
public import Definitions.Def_LocalLanglands_HeckeCosetSystem
public import Definitions.Def_LanglandsTunnell_StandardLocalConstantsAt
public import Definitions.Def_M4aHerbrand_IdeleClassVocab
public import P2M.Util
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_AutomorphicForm_whittakerCoefficient_mul_heckeGen_pow_succ_mul_localRepInf_eq

set_option autoImplicit false

open IsDedekindDomain NumberField MeasureTheory
open AutomorphicForm NumberField.AdelicLevel NumberField.AdelicBox AdelicDock LocalGL2

noncomputable section

namespace P2M
namespace TorusStrip

variable (F : Type) [Field F] [NumberField F] (v : HeightOneSpectrum (𝓞 F))

local notation "Kv" => HeightOneSpectrum.adicCompletion F v
local notation "Ov" => HeightOneSpectrum.adicCompletionIntegers F v

section Local

variable {F v}

end Local

theorem coe_finComponent (w : HeightOneSpectrum (𝓞 F)) (x : GL (Fin 2) (FiniteAdeleRing (𝓞 F) F)) :
    ((finComponent (𝓞 F) F w x : GL (Fin 2) (w.adicCompletion F)) : Matrix (Fin 2) (Fin 2) (w.adicCompletion F))
      = (finAdeleEval (𝓞 F) F w).mapMatrix (x : Matrix (Fin 2) (Fin 2) (FiniteAdeleRing (𝓞 F) F)) := by
  ext i j
  rw [finComponent_apply, RingHom.mapMatrix_apply, Matrix.map_apply, finAdeleEval_apply]

theorem eq_of_forall_finComponent_eq {x y : GL (Fin 2) (FiniteAdeleRing (𝓞 F) F)}
    (h : ∀ w : HeightOneSpectrum (𝓞 F), finComponent (𝓞 F) F w x = finComponent (𝓞 F) F w y) : x = y := by
  apply Units.ext
  refine matrix_eq_of_forall_mapMatrix_finAdeleEval_eq (𝓞 F) F fun w => ?_
  rw [← coe_finComponent, ← coe_finComponent, h w]

theorem mul_centralScalar_comm (z : (AdeleRing (𝓞 F) F)ˣ) (y : AdelicGL2 (𝓞 F) F) :
    y * centralScalar (𝓞 F) F z = centralScalar (𝓞 F) F z * y := by
  apply Units.ext
  rw [Units.val_mul, Units.val_mul]
  exact ((Matrix.scalar_commute (z : AdeleRing (𝓞 F) F) (fun r' => Commute.all _ r')
    (y : Matrix (Fin 2) (Fin 2) (AdeleRing (𝓞 F) F))).eq).symm

theorem coe_GL_scalar {A : Type*} [CommRing A] (u : Aˣ) :
    ((Matrix.GeneralLinearGroup.scalar (Fin 2) u : GL (Fin 2) A) : Matrix (Fin 2) (Fin 2) A)
      = Matrix.scalar (Fin 2) (u : A) := rfl

theorem mapMatrix_scalar {A B : Type*} [CommRing A] [CommRing B] (f : A →+* B) (a : A) :
    f.mapMatrix (Matrix.scalar (Fin 2) a) = Matrix.scalar (Fin 2) (f a) := by
  ext i j
  simp only [RingHom.mapMatrix_apply, Matrix.map_apply, Matrix.scalar_apply, Matrix.diagonal_apply]
  split_ifs
  · rfl
  · exact map_zero f

theorem finEmbed_scalar (u : (FiniteAdeleRing (𝓞 F) F)ˣ) :
    finEmbed (𝓞 F) F (Matrix.GeneralLinearGroup.scalar (Fin 2) u) =
      centralScalar (𝓞 F) F (Units.map (finIncl (𝓞 F) F : FiniteAdeleRing (𝓞 F) F →* AdeleRing (𝓞 F) F) u) := by
  apply Units.ext
  rw [coe_finEmbed, coe_GL_scalar]
  change finMat (𝓞 F) F (Matrix.scalar (Fin 2) (u : FiniteAdeleRing (𝓞 F) F))
    = Matrix.scalar (Fin 2) (finIncl (𝓞 F) F (u : FiniteAdeleRing (𝓞 F) F))
  refine matrix_eq_of_mapMatrix_arch_fin_eq (𝓞 F) F ?_ ?_
  · rw [mapMatrix_arch_finMat, mapMatrix_scalar, adeleArch_apply, finIncl_apply_fst, map_one]
  · rw [mapMatrix_fin_finMat, mapMatrix_scalar, adeleFin_apply, finIncl_apply_snd]

theorem localEmbed_diagPi_mul_localRepInf (piv : Ov) (hpiv0 : algebraMap Ov Kv piv ≠ 0) :
    localEmbed (𝓞 F) F v (diagPi piv hpiv0 * localRepInf piv hpiv0) =
      Matrix.GeneralLinearGroup.scalar (Fin 2) (localUnit (𝓞 F) F v (Units.mk0 (algebraMap Ov Kv piv) hpiv0)) := by
  refine eq_of_forall_finComponent_eq F fun w => ?_
  apply Units.ext
  rw [coe_finComponent F w (Matrix.GeneralLinearGroup.scalar _ _), coe_GL_scalar, mapMatrix_scalar,
    finAdeleEval_apply]
  by_cases hw : w = v
  · subst hw
    rw [finComponent_localEmbed_self, localUnit_apply_self, Units.val_mul, coe_diagPi, coe_localRepInf,
      Units.val_mk0, Matrix.scalar_apply]
    ext i j
    fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Matrix.diagonal_apply]
  · rw [finComponent_localEmbed_of_ne (𝓞 F) F v _ hw, localUnit_apply_of_ne _ _ _ _ hw, Units.val_one, map_one]

theorem finEmbed_localEmbed_diagPi_mul_localRepInf (piv : Ov) (hpiv0 : algebraMap Ov Kv piv ≠ 0) :
    finEmbed (𝓞 F) F (localEmbed (𝓞 F) F v (diagPi piv hpiv0 * localRepInf piv hpiv0)) =
      centralScalar (𝓞 F) F (Units.map (finIncl (𝓞 F) F : FiniteAdeleRing (𝓞 F) F →* AdeleRing (𝓞 F) F)
        (localUnit (𝓞 F) F v (Units.mk0 (algebraMap Ov Kv piv) hpiv0))) := by
  rw [localEmbed_diagPi_mul_localRepInf, finEmbed_scalar]

end P2M.TorusStrip

end

open IsDedekindDomain NumberField MeasureTheory
open AutomorphicForm NumberField.AdelicLevel NumberField.AdelicBox AdelicDock LocalGL2 P2M.TorusStrip in
theorem solution
    (F : Type) [Field F] [NumberField F] (pins : CarrierPins F)
    (ψ : AddChar (AdeleRing (𝓞 F) F) ℂ)
    (v : HeightOneSpectrum (𝓞 F))
    (ϖ : v.adicCompletionIntegers F)
    (hϖ0 : algebraMap (v.adicCompletionIntegers F) (v.adicCompletion F) ϖ ≠ 0)
    (hgen : finEmbed (𝓞 F) F (localEmbed (𝓞 F) F v (diagPi ϖ hϖ0)) = heckeGen (𝓞 F) F v)
    (φ : AdelicGL2 (𝓞 F) F → ℂ) (χ : (AdeleRing (𝓞 F) F)ˣ → ℂ)
    (hcent : ∀ (z : (AdeleRing (𝓞 F) F)ˣ) (x : AdelicGL2 (𝓞 F) F),
      φ (centralScalar (𝓞 F) F z * x) = χ z * φ x)
    (g : AdelicGL2 (𝓞 F) F) (e : ℕ) :
    whittakerCoefficient F pins ψ φ 1
        (g * heckeGen (𝓞 F) F v ^ (e + 1) * finEmbed (𝓞 F) F (localEmbed (𝓞 F) F v (localRepInf ϖ hϖ0))) =
      χ (Units.map (finIncl (𝓞 F) F : FiniteAdeleRing (𝓞 F) F →* AdeleRing (𝓞 F) F)
          (localUnit (𝓞 F) F v (Units.mk0 (algebraMap (v.adicCompletionIntegers F) (v.adicCompletion F) ϖ) hϖ0))) *
        whittakerCoefficient F pins ψ φ 1 (g * heckeGen (𝓞 F) F v ^ e) := by
  set z : (AdeleRing (𝓞 F) F)ˣ := Units.map (finIncl (𝓞 F) F : FiniteAdeleRing (𝓞 F) F →* AdeleRing (𝓞 F) F)
    (localUnit (𝓞 F) F v (Units.mk0 (algebraMap (v.adicCompletionIntegers F) (v.adicCompletion F) ϖ) hϖ0)) with hz
  have hkey : heckeGen (𝓞 F) F v * finEmbed (𝓞 F) F (localEmbed (𝓞 F) F v (localRepInf ϖ hϖ0))
      = centralScalar (𝓞 F) F z := by
    rw [← hgen, ← map_mul, ← map_mul, finEmbed_localEmbed_diagPi_mul_localRepInf F v ϖ hϖ0]
  have hpt : g * heckeGen (𝓞 F) F v ^ (e + 1) * finEmbed (𝓞 F) F (localEmbed (𝓞 F) F v (localRepInf ϖ hϖ0))
      = g * heckeGen (𝓞 F) F v ^ e * centralScalar (𝓞 F) F z := by
    rw [pow_succ, ← mul_assoc g, mul_assoc (g * heckeGen (𝓞 F) F v ^ e), hkey]
  rw [hpt]
  letI := pins.nS
  simp only [whittakerCoefficient]
  rw [← integral_const_mul]
  congr 1
  funext x
  rw [← mul_assoc (unipotentGL2 x), mul_centralScalar_comm F z, hcent, mul_assoc]
