module
public import Definitions.Def_AutomorphicForm_WeightedOrbitalRelation
public import Definitions.Def_LanglandsTunnell_CubicInduction_TorusValues
public import P2M.Util
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_AutomorphicForm_exists_isCompact_forall_ratio_mem_of_isWeightedOrbitalIntegralOn_infiniteAdeleRing_scalar_mul_diagUnits2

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
      fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply]
    rw [hd]

    apply Units.ext
    have h : ((Matrix.GeneralLinearGroup.scalar (Fin 2) b⁻¹ : GL (Fin 2) R) : Matrix (Fin 2) (Fin 2) R) =
        Matrix.scalar (Fin 2) ((b⁻¹ : Rˣ) : R) := rfl
    simp only [Units.val_mul]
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
    (K : Type) [Field K] [NumberField K]
    (ν : @Measure (GL (Fin 2) (InfiniteAdeleRing K)) (AutomorphicForm.glBorelOf (InfiniteAdeleRing K)))
    (wt : GL (Fin 2) (InfiniteAdeleRing K) → ℝ)
    (fa : GL (Fin 2) (InfiniteAdeleRing K) → ℂ) (hfa : HasCompactSupport fa) :
    ∃ C : Set (InfiniteAdeleRing K)ˣ, IsCompact C ∧
      ∀ (a b : (InfiniteAdeleRing K)ˣ)
        (τ : Measure (Subgroup.centralizer
            ({Matrix.GeneralLinearGroup.scalar (Fin 2) b * diagUnits2 a 1} : Set (GL (Fin 2) (InfiniteAdeleRing K)))))
        (J : ℂ),
        AutomorphicForm.IsWeightedOrbitalIntegralOn (InfiniteAdeleRing K) ν wt
            (Matrix.GeneralLinearGroup.scalar (Fin 2) b * diagUnits2 a 1) τ fa J → J ≠ 0 → a ∈ C := by
  classical
  set h : GL (Fin 2) (InfiniteAdeleRing K) → (InfiniteAdeleRing K) := fun y =>
    Matrix.trace ((y : GL (Fin 2) (InfiniteAdeleRing K)) : Matrix (Fin 2) (Fin 2) (InfiniteAdeleRing K)) ^ 2 *
      (((y⁻¹ : GL (Fin 2) (InfiniteAdeleRing K))) : Matrix (Fin 2) (Fin 2) (InfiniteAdeleRing K)).det with hh
  have hhc : Continuous h :=
    ((Units.continuous_val.matrix_trace).pow 2).mul (Units.continuous_coe_inv.matrix_det)
  have hS : IsCompact (tsupport fa) := hfa
  set C₁ := h '' tsupport fa with hC₁
  have hC₁c : IsCompact C₁ := hS.image hhc

  have hproper : ∀ w : InfinitePlace K, ProperSpace w.Completion := by
    intro w
    have key : ∀ {β : Type} [MetricSpace β] [ProperSpace β] (e : w.Completion ≃ᵢ β), ProperSpace w.Completion := by
      intro β _ _ e
      refine ⟨fun x r => ?_⟩
      rw [← e.toHomeomorph.isCompact_image, IsometryEquiv.coe_toHomeomorph, e.image_closedBall]
      exact isCompact_closedBall _ _
    rcases w.isReal_or_isComplex with hw | hw
    · exact key (NumberField.InfinitePlace.Completion.isometryEquivRealOfIsReal hw)
    · exact key (NumberField.InfinitePlace.Completion.isometryEquivComplexOfIsComplex hw)
  have hbdd : ∀ w : InfinitePlace K, ∃ Mw : ℝ, (fun x : (InfiniteAdeleRing K) => x w) '' C₁ ⊆ Metric.closedBall 0 Mw :=
    fun w => (hC₁c.image (continuous_apply w)).isBounded.subset_closedBall 0
  choose Mw hMw using hbdd
  set R : InfinitePlace K → ℝ := fun w => |Mw w|  + 3 with hR
  set S : Set (InfiniteAdeleRing K) := Set.pi Set.univ fun w => Metric.closedBall (0 : w.Completion) (R w) with hSdef
  have hSc : IsCompact S := by
    haveI := hproper
    exact isCompact_univ_pi fun w => isCompact_closedBall (0 : w.Completion) (R w)
  set C : Set (InfiniteAdeleRing K)ˣ := Units.embedProduct (InfiniteAdeleRing K) ⁻¹' (S ×ˢ (MulOpposite.op '' S)) with hC
  have hCc : IsCompact C := by
    refine Units.isClosedEmbedding_embedProduct.isCompact_preimage ?_
    exact hSc.prod (hSc.image MulOpposite.continuous_op)
  refine ⟨C, hCc, ?_⟩
  intro a b τ J hJ hJ0
  obtain ⟨s, hs, hJeq⟩ := hJ
  have hex : ∃ x : GL (Fin 2) (InfiniteAdeleRing K), fa (x⁻¹ * (Matrix.GeneralLinearGroup.scalar (Fin 2) b * diagUnits2 a 1) * x) ≠ 0 := by
    by_contra hall
    push_neg at hall
    apply hJ0
    rw [hJeq]
    simp only [hall, zero_mul, integral_zero]
  obtain ⟨x, hx⟩ := hex
  set y := x⁻¹ * (Matrix.GeneralLinearGroup.scalar (Fin 2) b * diagUnits2 a 1) * x with hy
  have hyS : y ∈ tsupport fa := subset_tsupport _ hx
  have e₁ : Matrix.trace ((y : GL (Fin 2) (InfiniteAdeleRing K)) : Matrix (Fin 2) (Fin 2) (InfiniteAdeleRing K)) = (b : (InfiniteAdeleRing K)) * ((a : (InfiniteAdeleRing K)) + 1) := by
    rw [hy, trace_val_conj, trace_scalar_mul_diagUnits2]
  have e₂ : (((y⁻¹ : GL (Fin 2) (InfiniteAdeleRing K))) : Matrix (Fin 2) (Fin 2) (InfiniteAdeleRing K)).det = ((b⁻¹ : (InfiniteAdeleRing K)ˣ) : (InfiniteAdeleRing K)) ^ 2 * ((a⁻¹ : (InfiniteAdeleRing K)ˣ) : (InfiniteAdeleRing K)) := by
    have hinv : y⁻¹ = x⁻¹ * (Matrix.GeneralLinearGroup.scalar (Fin 2) b * diagUnits2 a 1)⁻¹ * x := by
      rw [hy]; group
    rw [hinv, det_val_conj, det_inv_scalar_mul_diagUnits2]
  have hyval : h y = ((b : (InfiniteAdeleRing K)) * ((a : (InfiniteAdeleRing K)) + 1)) ^ 2 * (((b⁻¹ : (InfiniteAdeleRing K)ˣ) : (InfiniteAdeleRing K)) ^ 2 * ((a⁻¹ : (InfiniteAdeleRing K)ˣ) : (InfiniteAdeleRing K))) := by
    simp only [hh]
    rw [e₁, e₂]
  have hyC : h y ∈ C₁ := ⟨y, hyS, rfl⟩
  have hainv : ∀ w : InfinitePlace K, ((a⁻¹ : (InfiniteAdeleRing K)ˣ) : (InfiniteAdeleRing K)) w * (a : (InfiniteAdeleRing K)) w = 1 := by
    intro w
    show ((a⁻¹ * a : (InfiniteAdeleRing K)ˣ) : (InfiniteAdeleRing K)) w = 1
    rw [inv_mul_cancel]; rfl
  have hbinv : ∀ w : InfinitePlace K, ((b⁻¹ : (InfiniteAdeleRing K)ˣ) : (InfiniteAdeleRing K)) w * (b : (InfiniteAdeleRing K)) w = 1 := by
    intro w
    show ((b⁻¹ * b : (InfiniteAdeleRing K)ˣ) : (InfiniteAdeleRing K)) w = 1
    rw [inv_mul_cancel]; rfl
  have hw : ∀ w : InfinitePlace K, ‖(a : (InfiniteAdeleRing K)) w‖ ≤ R w ∧ ‖((a⁻¹ : (InfiniteAdeleRing K)ˣ) : (InfiniteAdeleRing K)) w‖ ≤ R w := by
    intro w
    have ha0 : (a : (InfiniteAdeleRing K)) w ≠ 0 := fun h0 => by simpa [h0] using hainv w
    have hb0 : (b : (InfiniteAdeleRing K)) w ≠ 0 := fun h0 => by simpa [h0] using hbinv w
    have hai : ((a⁻¹ : (InfiniteAdeleRing K)ˣ) : (InfiniteAdeleRing K)) w = ((a : (InfiniteAdeleRing K)) w)⁻¹ := eq_inv_of_mul_eq_one_left (hainv w)
    have hbi : ((b⁻¹ : (InfiniteAdeleRing K)ˣ) : (InfiniteAdeleRing K)) w = ((b : (InfiniteAdeleRing K)) w)⁻¹ := eq_inv_of_mul_eq_one_left (hbinv w)
    have hM₁0 : 0 ≤ |Mw w| := abs_nonneg _
    have hval : h y w = (a : (InfiniteAdeleRing K)) w + 2 + ((a : (InfiniteAdeleRing K)) w)⁻¹ := by
      rw [hyval]
      show ((b : (InfiniteAdeleRing K)) w * ((a : (InfiniteAdeleRing K)) w + 1)) ^ 2 * (((b⁻¹ : (InfiniteAdeleRing K)ˣ) : (InfiniteAdeleRing K)) w ^ 2 * ((a⁻¹ : (InfiniteAdeleRing K)ˣ) : (InfiniteAdeleRing K)) w) = _
      rw [hai, hbi]
      field_simp
      ring
    have hq : ‖(a : (InfiniteAdeleRing K)) w + 2 + ((a : (InfiniteAdeleRing K)) w)⁻¹‖ ≤ |Mw w| := by
      rw [← hval]
      exact (mem_closedBall_zero_iff.1 (hMw w ⟨h y, hyC, rfl⟩)).trans (le_abs_self _)
    have hq' : ‖((a : (InfiniteAdeleRing K)) w)⁻¹ + 2 + (((a : (InfiniteAdeleRing K)) w)⁻¹)⁻¹‖ ≤ |Mw w| := by
      rw [inv_inv, show ((a : (InfiniteAdeleRing K)) w)⁻¹ + 2 + (a : (InfiniteAdeleRing K)) w = (a : (InfiniteAdeleRing K)) w + 2 + ((a : (InfiniteAdeleRing K)) w)⁻¹ by ring]
      exact hq
    refine ⟨norm_le_of_norm_add_two_add_inv_le _ _ hM₁0 hq, ?_⟩
    rw [hai]
    exact norm_le_of_norm_add_two_add_inv_le _ _ hM₁0 hq'
  show Units.embedProduct (InfiniteAdeleRing K) a ∈ S ×ˢ (MulOpposite.op '' S)
  refine ⟨?_, ⟨((a⁻¹ : (InfiniteAdeleRing K)ˣ) : (InfiniteAdeleRing K)), ?_, rfl⟩⟩
  · show (a : (InfiniteAdeleRing K)) ∈ S
    exact fun w _ => mem_closedBall_zero_iff.2 (hw w).1
  · show ((a⁻¹ : (InfiniteAdeleRing K)ˣ) : (InfiniteAdeleRing K)) ∈ S
    exact fun w _ => mem_closedBall_zero_iff.2 (hw w).2
