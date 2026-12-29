module
public import Definitions.Def_AutomorphicForm_WeightedOrbitalRelation
public import Definitions.Def_LanglandsTunnell_CubicInduction_TorusValues
public import P2M.Util
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_AutomorphicForm_exists_isCompact_forall_ratio_mem_of_isWeightedOrbitalIntegral_scalar_mul_diagUnits2

set_option autoImplicit false

open MeasureTheory NumberField IsDedekindDomain

attribute [local instance] AutomorphicForm.centralizerBorel AutomorphicForm.twistedCentralizerBorel

open LanglandsTunnell.CubicInduction (diagUnits2)
open scoped TensorProduct TensorProduct.RightActions

set_option linter.unusedSectionVars false

namespace K56FIN

open AutomorphicForm

section sigma

variable (K L : Type) [Field K] [Field L] [Algebra K L] (A : Type) [CommRing A] [Algebra K A]

def P (σ : L ≃ₐ[K] L) (δ : GL (Fin 2) (L ⊗[K] A)) (n : ℕ) : GL (Fin 2) (L ⊗[K] A) :=
  ((List.range n).map fun i => (⇑(sigmaGL K L A σ))^[i] δ).prod

end sigma

theorem det_scalar_mul_diagUnits2 {R : Type*} [CommRing R] (b a : Rˣ) :
    ((Matrix.GeneralLinearGroup.scalar (Fin 2) b * diagUnits2 a 1 : GL (Fin 2) R) : Matrix (Fin 2) (Fin 2) R).det =
      (b : R) ^ 2 * a := by
  have h : ((Matrix.GeneralLinearGroup.scalar (Fin 2) b : GL (Fin 2) R) : Matrix (Fin 2) (Fin 2) R) =
      Matrix.scalar (Fin 2) (b : R) := rfl
  rw [Units.val_mul, Matrix.det_mul, h, Matrix.scalar_apply, Matrix.det_diagonal, LanglandsTunnell.CubicInduction.coe_diagUnits2,
    Matrix.det_fin_two]
  simp [Fin.prod_univ_two]

theorem det_inv_scalar_mul_diagUnits2 {R : Type*} [CommRing R] (b a : Rˣ) :
    (((Matrix.GeneralLinearGroup.scalar (Fin 2) b * diagUnits2 a 1)⁻¹ : GL (Fin 2) R) : Matrix (Fin 2) (Fin 2) R).det =
      ((b⁻¹ : Rˣ) : R) ^ 2 * ((a⁻¹ : Rˣ) : R) := by
  have hinv : (Matrix.GeneralLinearGroup.scalar (Fin 2) b * diagUnits2 a 1 : GL (Fin 2) R)⁻¹ =
      Matrix.GeneralLinearGroup.scalar (Fin 2) b⁻¹ * diagUnits2 a⁻¹ 1 := by
    rw [mul_inv_rev, map_inv]
    have hd : (diagUnits2 a 1 : GL (Fin 2) R)⁻¹ = diagUnits2 a⁻¹ 1 := by
      rw [inv_eq_iff_mul_eq_one]
      apply Units.ext
      rw [Units.val_mul, LanglandsTunnell.CubicInduction.coe_diagUnits2, LanglandsTunnell.CubicInduction.coe_diagUnits2,
        Units.val_one]
      ext i j
      fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_two]
    rw [hd]

    apply Units.ext
    have h : ((Matrix.GeneralLinearGroup.scalar (Fin 2) b⁻¹ : GL (Fin 2) R) : Matrix (Fin 2) (Fin 2) R) =
        Matrix.scalar (Fin 2) ((b⁻¹ : Rˣ) : R) := rfl
    simp only [Units.val_mul, h]
    exact ((Matrix.scalar_commute ((b⁻¹ : Rˣ) : R) (fun r' => mul_comm _ _) _).eq).symm
  rw [hinv, det_scalar_mul_diagUnits2]

theorem det_val_conj {R : Type*} [CommRing R] (x g : GL (Fin 2) R) :
    ((x⁻¹ * g * x : GL (Fin 2) R) : Matrix (Fin 2) (Fin 2) R).det = (g : Matrix (Fin 2) (Fin 2) R).det := by
  rw [Units.val_mul, Units.val_mul, Matrix.det_mul, Matrix.det_mul, mul_comm, ← mul_assoc, ← Matrix.det_mul,
    ← Units.val_mul, mul_inv_cancel, Units.val_one, Matrix.det_one, one_mul]

end K56FIN

namespace K56FIN
open AutomorphicForm

theorem trace_val_conj {R : Type*} [CommRing R] (x g : GL (Fin 2) R) :
    Matrix.trace ((x⁻¹ * g * x : GL (Fin 2) R) : Matrix (Fin 2) (Fin 2) R) =
      Matrix.trace (g : Matrix (Fin 2) (Fin 2) R) := by
  rw [Units.val_mul, Units.val_mul, Matrix.trace_mul_cycle, ← Units.val_mul, mul_inv_cancel, Units.val_one,
    Matrix.one_mul]

theorem trace_scalar_mul_diagUnits2 {R : Type*} [CommRing R] (b a : Rˣ) :
    Matrix.trace ((Matrix.GeneralLinearGroup.scalar (Fin 2) b * diagUnits2 a 1 : GL (Fin 2) R) :
      Matrix (Fin 2) (Fin 2) R) = (b : R) * ((a : R) + 1) := by
  have h : ((Matrix.GeneralLinearGroup.scalar (Fin 2) b : GL (Fin 2) R) : Matrix (Fin 2) (Fin 2) R) =
      Matrix.scalar (Fin 2) (b : R) := rfl
  rw [Units.val_mul, h, Matrix.trace_fin_two]
  simp [Fin.sum_univ_two, LanglandsTunnell.CubicInduction.coe_diagUnits2, Matrix.scalar_apply,
    Matrix.diagonal_apply]
  ring

theorem norm_le_of_norm_add_two_add_inv_le {F : Type*} [NormedField F] (t : F) (M₁ : ℝ) (hM : 0 ≤ M₁)
    (h : ‖t + 2 + t⁻¹‖ ≤ M₁) : ‖t‖ ≤ M₁ + 3 := by
  by_cases h1 : ‖t‖ ≤ 1
  · linarith
  · push_neg at h1
    have hinv : ‖t⁻¹‖ ≤ 1 := by rw [norm_inv]; exact inv_le_one_of_one_le₀ h1.le
    have h2 : ‖(2 : F)‖ ≤ 2 := by
      have := norm_add_le (1 : F) 1
      rw [one_add_one_eq_two, norm_one] at this
      linarith
    have heq : t = (t + 2 + t⁻¹) - 2 - t⁻¹ := by ring
    have h3 : ‖(t + 2 + t⁻¹) - 2 - t⁻¹‖ ≤ ‖t + 2 + t⁻¹‖ + ‖(2 : F)‖ + ‖t⁻¹‖ := by
      have h4 : ‖(t + 2 + t⁻¹) - 2 - t⁻¹‖ ≤ ‖(t + 2 + t⁻¹) - 2‖ + ‖t⁻¹‖ := norm_sub_le _ _
      have h5 : ‖(t + 2 + t⁻¹) - 2‖ ≤ ‖t + 2 + t⁻¹‖ + ‖(2 : F)‖ := norm_sub_le _ _
      linarith
    rw [← heq] at h3
    linarith

end K56FIN

open K56FIN AutomorphicForm in

theorem solution
    (K : Type) [Field K] [NumberField K] (v : HeightOneSpectrum (𝓞 K))
    (fv : GL (Fin 2) (v.adicCompletion K) → ℂ) (hfv : AutomorphicForm.IsLocalTestFn K v fv) :
    ∃ C : Set (v.adicCompletion K)ˣ, IsCompact C ∧
      ∀ (a b : (v.adicCompletion K)ˣ)
        (τ : @Measure (AutomorphicForm.localCentralizer K v
              (Matrix.GeneralLinearGroup.scalar (Fin 2) b * diagUnits2 a 1))
            (AutomorphicForm.localCentralizerBorel K v (Matrix.GeneralLinearGroup.scalar (Fin 2) b * diagUnits2 a 1)))
        (J : ℂ),
        AutomorphicForm.IsWeightedOrbitalIntegral K v
            (Matrix.GeneralLinearGroup.scalar (Fin 2) b * diagUnits2 a 1) τ fv J → J ≠ 0 → a ∈ C := by
  classical
  set h : GL (Fin 2) (v.adicCompletion K) → (v.adicCompletion K) := fun y =>
    Matrix.trace ((y : GL (Fin 2) (v.adicCompletion K)) : Matrix (Fin 2) (Fin 2) (v.adicCompletion K)) ^ 2 *
      (((y⁻¹ : GL (Fin 2) (v.adicCompletion K))) : Matrix (Fin 2) (Fin 2) (v.adicCompletion K)).det with hh
  have hhc : Continuous h :=
    ((Units.continuous_val.matrix_trace).pow 2).mul (Units.continuous_coe_inv.matrix_det)
  have hS : IsCompact (tsupport fv) := hfv.2
  obtain ⟨M, hM⟩ := (hS.image hhc).isBounded.subset_closedBall 0
  set M₁ : ℝ := |M| with hM₁
  have hM₁0 : 0 ≤ M₁ := abs_nonneg M
  set R : ℝ := M₁ + 3 with hR
  set C : Set (v.adicCompletion K)ˣ := Units.embedProduct (v.adicCompletion K) ⁻¹'
    (Metric.closedBall (0 : (v.adicCompletion K)) R ×ˢ (MulOpposite.op '' Metric.closedBall (0 : (v.adicCompletion K)) R)) with hC
  have hCc : IsCompact C := by
    refine Units.isClosedEmbedding_embedProduct.isCompact_preimage ?_
    exact (isCompact_closedBall _ _).prod ((isCompact_closedBall _ _).image MulOpposite.continuous_op)
  refine ⟨C, hCc, ?_⟩
  intro a b τ J hJ hJ0
  obtain ⟨s, hs, hJeq⟩ := hJ
  have hex : ∃ x : GL (Fin 2) (v.adicCompletion K), fv (x⁻¹ * (Matrix.GeneralLinearGroup.scalar (Fin 2) b * diagUnits2 a 1) * x) ≠ 0 := by
    by_contra hall
    push_neg at hall
    apply hJ0
    rw [hJeq]
    simp only [hall, zero_mul, integral_zero]
  obtain ⟨x, hx⟩ := hex
  set y := x⁻¹ * (Matrix.GeneralLinearGroup.scalar (Fin 2) b * diagUnits2 a 1) * x with hy
  have hyS : y ∈ tsupport fv := subset_tsupport _ hx
  have e₁ : Matrix.trace ((y : GL (Fin 2) (v.adicCompletion K)) : Matrix (Fin 2) (Fin 2) (v.adicCompletion K)) = (b : (v.adicCompletion K)) * ((a : (v.adicCompletion K)) + 1) := by
    rw [hy, trace_val_conj, trace_scalar_mul_diagUnits2]
  have e₂ : (((y⁻¹ : GL (Fin 2) (v.adicCompletion K))) : Matrix (Fin 2) (Fin 2) (v.adicCompletion K)).det = ((b⁻¹ : (v.adicCompletion K)ˣ) : (v.adicCompletion K)) ^ 2 * ((a⁻¹ : (v.adicCompletion K)ˣ) : (v.adicCompletion K)) := by
    have hinv : y⁻¹ = x⁻¹ * (Matrix.GeneralLinearGroup.scalar (Fin 2) b * diagUnits2 a 1)⁻¹ * x := by
      rw [hy]; group
    rw [hinv, det_val_conj, det_inv_scalar_mul_diagUnits2]
  have ha0 : (a : (v.adicCompletion K)) ≠ 0 := a.ne_zero
  have hb0 : (b : (v.adicCompletion K)) ≠ 0 := b.ne_zero
  have hyval : h y = (a : (v.adicCompletion K)) + 2 + (a : (v.adicCompletion K))⁻¹ := by
    simp only [hh]
    rw [e₁, e₂, Units.val_inv_eq_inv_val, Units.val_inv_eq_inv_val]
    field_simp
    ring
  have hq : ‖(a : (v.adicCompletion K)) + 2 + (a : (v.adicCompletion K))⁻¹‖ ≤ M₁ := by
    rw [← hyval]
    exact (mem_closedBall_zero_iff.1 (hM ⟨y, hyS, rfl⟩)).trans (le_abs_self M)
  have hq' : ‖(a : (v.adicCompletion K))⁻¹ + 2 + ((a : (v.adicCompletion K))⁻¹)⁻¹‖ ≤ M₁ := by
    rw [inv_inv, show (a : (v.adicCompletion K))⁻¹ + 2 + (a : (v.adicCompletion K)) = (a : (v.adicCompletion K)) + 2 + (a : (v.adicCompletion K))⁻¹ by ring]
    exact hq
  show Units.embedProduct (v.adicCompletion K) a ∈ Metric.closedBall (0 : (v.adicCompletion K)) R ×ˢ (MulOpposite.op '' Metric.closedBall (0 : (v.adicCompletion K)) R)
  refine ⟨mem_closedBall_zero_iff.2 (norm_le_of_norm_add_two_add_inv_le _ _ hM₁0 hq), ?_⟩
  refine ⟨((a⁻¹ : (v.adicCompletion K)ˣ) : (v.adicCompletion K)), mem_closedBall_zero_iff.2 ?_, rfl⟩
  rw [Units.val_inv_eq_inv_val]
  exact norm_le_of_norm_add_two_add_inv_le _ _ hM₁0 hq'
