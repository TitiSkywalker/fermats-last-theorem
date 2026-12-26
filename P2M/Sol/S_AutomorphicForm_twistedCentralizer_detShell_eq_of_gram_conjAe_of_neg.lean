module
public import Definitions.Def_AutomorphicForm_TwistedOrbital
public import Definitions.Def_AutomorphicForm_GL2RealOrbitalTransforms
public import Theorems.Thm_AutomorphicForm_exists_chart_map_val_eq_smul_withDensity_of_gram_conjAe_of_neg
public import Theorems.Thm_MeasureTheory_lintegral_inv_sq_quadForm_shell_eq
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_AutomorphicForm_twistedCentralizer_detShell_eq_of_gram_conjAe_of_neg

set_option autoImplicit false

open MeasureTheory AutomorphicForm AutomorphicForm.GL2Real
open scoped TensorProduct TensorProduct.RightActions

noncomputable section

namespace ProperUnifCore

open Matrix Topology Filter Set

abbrev M2 : Type := Matrix (Fin 2) (Fin 2) ℂ

def ι : GL (Fin 2) ℝ →* GL (Fin 2) ℂ := Matrix.GeneralLinearGroup.map Complex.ofRealHom

end ProperUnifCore

namespace ProperUnifBridge

open scoped TensorProduct TensorProduct.RightActions
open ProperUnifCore

abbrev TT : Type := ℂ ⊗[ℝ] ℝ

def ρr : TT ≃+* ℂ :=
  @AlgEquiv.toRingEquiv ℝ (ℂ ⊗[ℝ] ℝ) ℂ _ _ _ Algebra.TensorProduct.leftAlgebra _ (Algebra.TensorProduct.rid ℝ ℝ ℂ)

theorem ρr_tmul (z : ℂ) (s : ℝ) : ρr (z ⊗ₜ s) = (s : ℂ) * z := by
  simp [ρr, Algebra.TensorProduct.rid_tmul]

def ρrLin : TT →ₗ[ℝ] ℂ where
  toFun := ρr
  map_add' := map_add ρr
  map_smul' := by
    intro r x
    induction x using TensorProduct.induction_on with
    | zero => simp
    | tmul z s =>
        rw [TensorProduct.RightActions.smul_def]
        simp only [TensorProduct.comm_tmul, TensorProduct.smul_tmul', smul_eq_mul, TensorProduct.comm_symm_tmul,
          ρr_tmul, RingHom.id_apply, Complex.real_smul]
        push_cast
        ring
    | add x y hx hy =>
        rw [TensorProduct.RightActions.smul_def, map_add, smul_add, map_add, map_add,
          ← TensorProduct.RightActions.smul_def, ← TensorProduct.RightActions.smul_def, hx, hy, map_add, smul_add]

theorem continuous_ρr : Continuous ρr := by
  haveI := AutomorphicForm.t2Space_tensor ℝ ℂ ℝ
  exact LinearMap.continuous_of_finiteDimensional ρrLin

def ρ : GL (Fin 2) TT →* GL (Fin 2) ℂ := Matrix.GeneralLinearGroup.map ρr.toRingHom

end ProperUnifBridge

namespace ShellMass

open ProperUnifCore ProperUnifBridge

theorem ρr_one_tmul (s : ℝ) : ρr ((1 : ℂ) ⊗ₜ s) = (s : ℂ) := by rw [ρr_tmul, mul_one]

def ρrLinEquiv : TT ≃ₗ[ℝ] ℂ :=
  { ρrLin with
    invFun := ρr.symm
    left_inv := fun x => ρr.symm_apply_apply x
    right_inv := fun x => ρr.apply_symm_apply x }

theorem finrank_TT : Module.finrank ℝ TT = 2 := by
  rw [ρrLinEquiv.finrank_eq, Complex.finrank_real_complex]

theorem norm_one_tmul (r : ℝ) : Algebra.norm ℝ (((1 : ℂ) ⊗ₜ[ℝ] r : TT)) = r ^ 2 := by
  have : ((1 : ℂ) ⊗ₜ[ℝ] r : TT) = algebraMap ℝ TT r := rfl
  rw [this, Algebra.norm_algebraMap, finrank_TT]

theorem band_iff (e : TT) :
    (∃ d ∈ Set.Icc (1 : ℝ) (Real.exp 2), e = ((1 : ℂ) ⊗ₜ[ℝ] d : ℂ ⊗[ℝ] ℝ)) ↔
      ρr e ∈ {z : ℂ | z.im = 0 ∧ z.re ∈ Set.Icc (1 : ℝ) (Real.exp 2)} := by
  constructor
  · rintro ⟨d, hd, rfl⟩
    rw [ρr_one_tmul]
    exact ⟨Complex.ofReal_im d, hd⟩
  · rintro ⟨him, hre⟩
    refine ⟨(ρr e).re, hre, ?_⟩
    apply ρr.injective
    rw [ρr_one_tmul]
    exact Complex.ext rfl (by simp [him])

theorem isClosed_bandC : IsClosed {z : ℂ | z.im = 0 ∧ z.re ∈ Set.Icc (1 : ℝ) (Real.exp 2)} :=
  (isClosed_eq Complex.continuous_im continuous_const).inter (isClosed_Icc.preimage Complex.continuous_re)

end ShellMass

end

open ProperUnifCore ProperUnifBridge ShellMass in
theorem solution
    (c : ℝˣ) (hc : (c : ℝ) < 0)
    (δ y : GL (Fin 2) (ℂ ⊗[ℝ] ℝ))
    (hδ : IsNormConjugator ℝ ℂ ℝ Complex.conjAe (Matrix.GeneralLinearGroup.scalar (Fin 2) c) δ y)
    (τ' : @Measure (twistedCentralizer ℝ ℂ ℝ Complex.conjAe δ)
      (twistedCentralizerBorel ℝ ℂ ℝ Complex.conjAe δ))
    (hτ' : @Measure.IsHaarMeasure _ _ _ (twistedCentralizerBorel ℝ ℂ ℝ Complex.conjAe δ) τ')
    (n₂ : ℕ) (e₂ : Fin n₂ → Matrix (Fin 2) (Fin 2) (ℂ ⊗[ℝ] ℝ)) (s : ENNReal)
    (hgram₂ : (letI : MeasurableSpace (Matrix (Fin 2) (Fin 2) (ℂ ⊗[ℝ] ℝ)) := borel _
       letI := twistedCentralizerBorel ℝ ℂ ℝ Complex.conjAe δ
       LinearIndependent ℝ e₂ ∧
           (Submodule.span ℝ (Set.range e₂) : Set (Matrix (Fin 2) (Fin 2) (ℂ ⊗[ℝ] ℝ))) =
             {X | X * (δ : Matrix (Fin 2) (Fin 2) (ℂ ⊗[ℝ] ℝ)) =
               (δ : Matrix (Fin 2) (Fin 2) (ℂ ⊗[ℝ] ℝ)) * X.map (sigmaTensor ℝ ℂ ℝ Complex.conjAe)} ∧
         Measure.map (fun t : ↥(twistedCentralizer ℝ ℂ ℝ Complex.conjAe δ) =>
             ((t : GL (Fin 2) (ℂ ⊗[ℝ] ℝ)) : Matrix (Fin 2) (Fin 2) (ℂ ⊗[ℝ] ℝ))) τ' =
           s • ((ENNReal.ofReal (Real.sqrt |(Matrix.of fun i j : Fin n₂ =>
                   Algebra.trace ℝ (ℂ ⊗[ℝ] ℝ) (Matrix.trace (e₂ i * e₂ j))).det|)) •
                 Measure.map (fun a : Fin n₂ → ℝ => ∑ i, a i • e₂ i) volume).withDensity
               (fun X : Matrix (Fin 2) (Fin 2) (ℂ ⊗[ℝ] ℝ) =>
                 (ENNReal.ofReal |Algebra.norm ℝ (Matrix.det X)|)⁻¹))) :
    τ' {t : ↥(twistedCentralizer ℝ ℂ ℝ Complex.conjAe δ) | ∃ d ∈ Set.Icc (1 : ℝ) (Real.exp 2),
        Matrix.det ((t : GL (Fin 2) (ℂ ⊗[ℝ] ℝ)) : Matrix (Fin 2) (Fin 2) (ℂ ⊗[ℝ] ℝ)) = ((1 : ℂ) ⊗ₜ[ℝ] d : ℂ ⊗[ℝ] ℝ)} =
      ENNReal.ofReal (32 * Real.pi ^ 2) * s := by
  classical
  letI mM : MeasurableSpace (Matrix (Fin 2) (Fin 2) (ℂ ⊗[ℝ] ℝ)) := borel _
  haveI : BorelSpace (Matrix (Fin 2) (Fin 2) (ℂ ⊗[ℝ] ℝ)) := ⟨rfl⟩
  letI mD : MeasurableSpace ↥(twistedCentralizer ℝ ℂ ℝ Complex.conjAe δ) := twistedCentralizerBorel ℝ ℂ ℝ Complex.conjAe δ
  haveI : BorelSpace ↥(twistedCentralizer ℝ ℂ ℝ Complex.conjAe δ) := ⟨rfl⟩
  haveI := AutomorphicForm.isTopologicalRing_tensor ℝ ℂ ℝ
  haveI := AutomorphicForm.isTopologicalGroup_tensorGL ℝ ℂ ℝ
  haveI := AutomorphicForm.t2Space_tensor ℝ ℂ ℝ
  obtain ⟨φ, hφinj, hφdet, hmap⟩ := AutomorphicForm.exists_chart_map_val_eq_smul_withDensity_of_gram_conjAe_of_neg c hc δ y hδ τ' n₂ e₂ s hgram₂

  set EM : Set (Matrix (Fin 2) (Fin 2) TT) := {X | ∃ d ∈ Set.Icc (1 : ℝ) (Real.exp 2),
    Matrix.det X = ((1 : ℂ) ⊗ₜ[ℝ] d : ℂ ⊗[ℝ] ℝ)} with hEM
  have hEMeq : EM = (fun X : Matrix (Fin 2) (Fin 2) TT => ρr (Matrix.det X)) ⁻¹'
      {z : ℂ | z.im = 0 ∧ z.re ∈ Set.Icc (1 : ℝ) (Real.exp 2)} := by
    ext X; exact band_iff _
  have hEMm : MeasurableSet EM := by
    rw [hEMeq]
    exact (isClosed_bandC.preimage (continuous_ρr.comp (continuous_id.matrix_det))).measurableSet
  have hKeq : {t : ↥(twistedCentralizer ℝ ℂ ℝ Complex.conjAe δ) | ∃ d ∈ Set.Icc (1 : ℝ) (Real.exp 2),
        Matrix.det ((t : GL (Fin 2) (ℂ ⊗[ℝ] ℝ)) : Matrix (Fin 2) (Fin 2) (ℂ ⊗[ℝ] ℝ)) = ((1 : ℂ) ⊗ₜ[ℝ] d : ℂ ⊗[ℝ] ℝ)} =
      (fun t : ↥(twistedCentralizer ℝ ℂ ℝ Complex.conjAe δ) =>
        ((t : GL (Fin 2) (ℂ ⊗[ℝ] ℝ)) : Matrix (Fin 2) (Fin 2) (ℂ ⊗[ℝ] ℝ))) ⁻¹' EM := by
    ext t; exact Iff.rfl
  have hvm : Measurable (fun t : ↥(twistedCentralizer ℝ ℂ ℝ Complex.conjAe δ) =>
      ((t : GL (Fin 2) (ℂ ⊗[ℝ] ℝ)) : Matrix (Fin 2) (Fin 2) (ℂ ⊗[ℝ] ℝ))) :=
    (Units.continuous_val.comp continuous_subtype_val).measurable
  have hφm : Measurable φ := φ.continuous_of_finiteDimensional.measurable
  have hρm : Measurable (fun X : Matrix (Fin 2) (Fin 2) (ℂ ⊗[ℝ] ℝ) => (ENNReal.ofReal |Algebra.norm ℝ (Matrix.det X)|)⁻¹) := by
    refine (Measurable.ennreal_ofReal ?_).inv
    have hn : Continuous (Algebra.norm ℝ : TT → ℝ) := by
      classical
      set b := Module.finBasis ℝ TT
      have h : (Algebra.norm ℝ : TT → ℝ) = fun x => (Algebra.leftMulMatrix b x).det := by
        funext x; exact Algebra.norm_eq_matrix_det b x
      rw [h]
      exact ((Algebra.leftMulMatrix b).toLinearMap.continuous_of_finiteDimensional).matrix_det
    exact ((continuous_abs.comp (hn.comp continuous_id.matrix_det))).measurable
  rw [hKeq, ← Measure.map_apply hvm hEMm, hmap, Measure.smul_apply, withDensity_apply _ hEMm,
    setLIntegral_map hEMm hρm hφm]

  have hpre : φ ⁻¹' EM = {a : Fin 4 → ℝ | a 0 ^ 2 + a 1 ^ 2 - (c : ℝ) * (a 2 ^ 2 + a 3 ^ 2) ∈ Set.Icc (1 : ℝ) (Real.exp 2)} := by
    ext a
    simp only [Set.mem_preimage, hEM, Set.mem_setOf_eq, hφdet]
    constructor
    · rintro ⟨d, hd, he⟩
      have := congrArg ρr he
      rw [ρr_one_tmul, ρr_one_tmul, Complex.ofReal_inj] at this
      rw [this]; exact hd
    · intro h; exact ⟨_, h, rfl⟩
  have hdens : ∀ a : Fin 4 → ℝ, (ENNReal.ofReal |Algebra.norm ℝ (Matrix.det (φ a))|)⁻¹ =
      (ENNReal.ofReal ((a 0 ^ 2 + a 1 ^ 2 - (c : ℝ) * (a 2 ^ 2 + a 3 ^ 2)) ^ 2))⁻¹ := by
    intro a
    rw [hφdet, norm_one_tmul, abs_of_nonneg (sq_nonneg _)]
  simp_rw [hdens]
  rw [hpre, MeasureTheory.lintegral_inv_sq_quadForm_shell_eq (c : ℝ) hc, smul_eq_mul]

  have hc0 : |(c : ℝ)| ≠ 0 := abs_ne_zero.2 c.ne_zero
  rw [mul_comm (ENNReal.ofReal (16 * |(c : ℝ)|)) s, mul_assoc, ← ENNReal.ofReal_mul (by positivity),
    show 16 * |(c : ℝ)| * (2 * Real.pi ^ 2 / |(c : ℝ)|) = 32 * Real.pi ^ 2 by field_simp; ring, mul_comm]
