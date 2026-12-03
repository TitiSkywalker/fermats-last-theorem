import Definitions.Def_AutomorphicForm_TwistedOrbital
import Definitions.Def_NumberField_AdelicHaar
import Definitions.Def_NumberField_AdelicLevel
import Definitions.Def_AutomorphicForm_LocalOrbitalBase
import Definitions.Def_LanglandsTunnell_CubicInduction_TorusValues
import Definitions.Def_AutomorphicForm_WeightedOrbitalRelation
import Definitions.Def_AutomorphicForm_BaseChangePlaces
import Definitions.Def_NumberField_AdelicHeight
import Definitions.Def_AutomorphicForm_WeylIntertwining
import Definitions.Def_AutomorphicForm_AdelicLsXi
import P2M.Util
import Lean
namespace P2MW.S_AutomorphicForm_exists_isNormOf_glArch_centralScalar_mul_diagUnits2_iff_inv_and_finComponent_iff_inv

set_option autoImplicit false

open MeasureTheory NumberField NumberField.AdelicLevel NumberField.AdelicHaar IsDedekindDomain
open LanglandsTunnell.CubicInduction (diagUnits2)
open scoped TensorProduct TensorProduct.RightActions

namespace E8A
namespace TW

section T1

variable (K : Type) [Field K] [NumberField K]

theorem adelicWeyl_val_apply (i j : Fin 2) :
    ((AutomorphicForm.adelicWeyl (𝓞 K) K : GL (Fin 2) (AdeleRing (𝓞 K) K)) : Matrix (Fin 2) (Fin 2) (AdeleRing (𝓞 K) K)) i j =
      if i = j then 0 else 1 := by
  have : ((AutomorphicForm.adelicWeyl (𝓞 K) K : GL (Fin 2) (AdeleRing (𝓞 K) K)) : Matrix (Fin 2) (Fin 2) (AdeleRing (𝓞 K) K)) i j =
      algebraMap K (AdeleRing (𝓞 K) K) ((!![0, 1; 1, 0] : Matrix (Fin 2) (Fin 2) K) i j) := rfl
  rw [this]
  fin_cases i <;> fin_cases j <;> simp

theorem adelicWeyl_inv :
    (AutomorphicForm.adelicWeyl (𝓞 K) K)⁻¹ = AutomorphicForm.adelicWeyl (𝓞 K) K := by
  show (AutomorphicForm.globalPoints (𝓞 K) K AutomorphicForm.gl2Weyl)⁻¹ = AutomorphicForm.globalPoints (𝓞 K) K AutomorphicForm.gl2Weyl
  rw [← map_inv, AutomorphicForm.gl2Weyl_inv]

theorem gamma_inv_eq_conj (u : Kˣ) (z : (AdeleRing (𝓞 K) K)ˣ) :
    AutomorphicForm.centralScalar (𝓞 K) K (z * Units.map (algebraMap K (AdeleRing (𝓞 K) K) : K →* AdeleRing (𝓞 K) K) u) *
        diagUnits2 (Units.map (algebraMap K (AdeleRing (𝓞 K) K) : K →* AdeleRing (𝓞 K) K) u⁻¹) 1 =
      AutomorphicForm.adelicWeyl (𝓞 K) K *
        (AutomorphicForm.centralScalar (𝓞 K) K z * diagUnits2 (Units.map (algebraMap K (AdeleRing (𝓞 K) K) : K →* AdeleRing (𝓞 K) K) u) 1) *
        (AutomorphicForm.adelicWeyl (𝓞 K) K)⁻¹ := by
  rw [adelicWeyl_inv]
  have hu1 : (algebraMap K (AdeleRing (𝓞 K) K) (u : K)) * (algebraMap K (AdeleRing (𝓞 K) K) ((u : K)⁻¹)) = 1 := by
    rw [← map_mul, mul_inv_cancel₀ u.ne_zero, map_one]
  apply Units.ext
  simp only [Units.val_mul]
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [AutomorphicForm.centralScalar, Matrix.mul_apply, Fin.sum_univ_two, Matrix.diagonal_apply,
      adelicWeyl_val_apply, Units.coe_map, MonoidHom.coe_coe, mul_assoc, hu1]

end T1

section Generic

variable {A : Type*} [CommRing A]

end Generic

section T2

end T2

section Weyl

variable (K L : Type) [Field K] [NumberField K] [Field L] [NumberField L] [Algebra K L]

end Weyl

section T3

theorem isNormOf_conj (K L : Type) [Field K] [Field L] [Algebra K L] (A : Type) [CommRing A] [Algebra K A]
    (σ : L ≃ₐ[K] L) (g γ : GL (Fin 2) A) (δ : GL (Fin 2) (L ⊗[K] A))
    (h : AutomorphicForm.IsNormOf K L A σ γ δ) : AutomorphicForm.IsNormOf K L A σ (g * γ * g⁻¹) δ := by
  obtain ⟨y, hy⟩ := h
  refine ⟨y * (AutomorphicForm.toTensorGL K L A g)⁻¹, ?_⟩
  unfold AutomorphicForm.IsNormConjugator at hy ⊢
  rw [map_mul, map_mul, map_inv, hy, mul_inv_rev, inv_inv]
  group

theorem exists_isNormOf_conj_iff (K L : Type) [Field K] [Field L] [Algebra K L] (A : Type) [CommRing A] [Algebra K A]
    (σ : L ≃ₐ[K] L) (g γ : GL (Fin 2) A) :
    (∃ δ, AutomorphicForm.IsNormOf K L A σ (g * γ * g⁻¹) δ) ↔ (∃ δ, AutomorphicForm.IsNormOf K L A σ γ δ) := by
  constructor
  · rintro ⟨δ, h⟩
    refine ⟨δ, ?_⟩
    have := isNormOf_conj K L A σ g⁻¹ _ δ h
    simpa [mul_assoc] using this
  · rintro ⟨δ, h⟩
    exact ⟨δ, isNormOf_conj K L A σ g γ δ h⟩

end T3

end E8A.TW

open MeasureTheory NumberField NumberField.AdelicLevel IsDedekindDomain
open LanglandsTunnell.CubicInduction (diagUnits2)
open scoped TensorProduct TensorProduct.RightActions

theorem solution
    (K L : Type) [Field K] [NumberField K] [Field L] [NumberField L] [Algebra K L]
    (σ : L ≃ₐ[K] L) (u : Kˣ) (z : (AdeleRing (𝓞 K) K)ˣ) :
    ((∃ δ, AutomorphicForm.IsNormOf K L (InfiniteAdeleRing K) σ (AdelicLevel.glArch (𝓞 K) K (AutomorphicForm.centralScalar (𝓞 K) K z * diagUnits2 (Units.map (algebraMap K (AdeleRing (𝓞 K) K) : K →* AdeleRing (𝓞 K) K) u) 1)) δ) ↔
      (∃ δ, AutomorphicForm.IsNormOf K L (InfiniteAdeleRing K) σ (AdelicLevel.glArch (𝓞 K) K (AutomorphicForm.centralScalar (𝓞 K) K (z * Units.map (algebraMap K (AdeleRing (𝓞 K) K) : K →* AdeleRing (𝓞 K) K) u) * diagUnits2 (Units.map (algebraMap K (AdeleRing (𝓞 K) K) : K →* AdeleRing (𝓞 K) K) u⁻¹) 1)) δ)) ∧
    (∀ v : HeightOneSpectrum (𝓞 K),
      (∃ δ, AutomorphicForm.IsNormOf K L (v.adicCompletion K) σ (AdelicLevel.finComponent (𝓞 K) K v (AdelicLevel.glFin (𝓞 K) K (AutomorphicForm.centralScalar (𝓞 K) K z * diagUnits2 (Units.map (algebraMap K (AdeleRing (𝓞 K) K) : K →* AdeleRing (𝓞 K) K) u) 1))) δ) ↔
      (∃ δ, AutomorphicForm.IsNormOf K L (v.adicCompletion K) σ (AdelicLevel.finComponent (𝓞 K) K v (AdelicLevel.glFin (𝓞 K) K (AutomorphicForm.centralScalar (𝓞 K) K (z * Units.map (algebraMap K (AdeleRing (𝓞 K) K) : K →* AdeleRing (𝓞 K) K) u) * diagUnits2 (Units.map (algebraMap K (AdeleRing (𝓞 K) K) : K →* AdeleRing (𝓞 K) K) u⁻¹) 1))) δ)) := by
  have e := E8A.TW.gamma_inv_eq_conj K u z
  constructor
  · have h1 : AdelicLevel.glArch (𝓞 K) K (AutomorphicForm.centralScalar (𝓞 K) K
          (z * Units.map (algebraMap K (AdeleRing (𝓞 K) K) : K →* AdeleRing (𝓞 K) K) u) *
          diagUnits2 (Units.map (algebraMap K (AdeleRing (𝓞 K) K) : K →* AdeleRing (𝓞 K) K) u⁻¹) 1) =
        AdelicLevel.glArch (𝓞 K) K (AutomorphicForm.adelicWeyl (𝓞 K) K) *
          AdelicLevel.glArch (𝓞 K) K (AutomorphicForm.centralScalar (𝓞 K) K z *
            diagUnits2 (Units.map (algebraMap K (AdeleRing (𝓞 K) K) : K →* AdeleRing (𝓞 K) K) u) 1) *
          (AdelicLevel.glArch (𝓞 K) K (AutomorphicForm.adelicWeyl (𝓞 K) K))⁻¹ := by
      rw [e, map_mul, map_mul, map_inv]
    rw [h1]
    exact (E8A.TW.exists_isNormOf_conj_iff K L (InfiniteAdeleRing K) σ
      (AdelicLevel.glArch (𝓞 K) K (AutomorphicForm.adelicWeyl (𝓞 K) K))
      (AdelicLevel.glArch (𝓞 K) K (AutomorphicForm.centralScalar (𝓞 K) K z *
        diagUnits2 (Units.map (algebraMap K (AdeleRing (𝓞 K) K) : K →* AdeleRing (𝓞 K) K) u) 1))).symm
  · intro v
    have h2 : AdelicLevel.finComponent (𝓞 K) K v (AdelicLevel.glFin (𝓞 K) K (AutomorphicForm.centralScalar (𝓞 K) K
          (z * Units.map (algebraMap K (AdeleRing (𝓞 K) K) : K →* AdeleRing (𝓞 K) K) u) *
          diagUnits2 (Units.map (algebraMap K (AdeleRing (𝓞 K) K) : K →* AdeleRing (𝓞 K) K) u⁻¹) 1)) =
        AdelicLevel.finComponent (𝓞 K) K v (AdelicLevel.glFin (𝓞 K) K (AutomorphicForm.adelicWeyl (𝓞 K) K)) *
          AdelicLevel.finComponent (𝓞 K) K v (AdelicLevel.glFin (𝓞 K) K (AutomorphicForm.centralScalar (𝓞 K) K z *
            diagUnits2 (Units.map (algebraMap K (AdeleRing (𝓞 K) K) : K →* AdeleRing (𝓞 K) K) u) 1)) *
          (AdelicLevel.finComponent (𝓞 K) K v (AdelicLevel.glFin (𝓞 K) K (AutomorphicForm.adelicWeyl (𝓞 K) K)))⁻¹ := by
      rw [e, map_mul, map_mul, map_inv, map_mul, map_mul, map_inv]
    rw [h2]
    exact (E8A.TW.exists_isNormOf_conj_iff K L (v.adicCompletion K) σ
      (AdelicLevel.finComponent (𝓞 K) K v (AdelicLevel.glFin (𝓞 K) K (AutomorphicForm.adelicWeyl (𝓞 K) K)))
      (AdelicLevel.finComponent (𝓞 K) K v (AdelicLevel.glFin (𝓞 K) K (AutomorphicForm.centralScalar (𝓞 K) K z *
        diagUnits2 (Units.map (algebraMap K (AdeleRing (𝓞 K) K) : K →* AdeleRing (𝓞 K) K) u) 1)))).symm
