import Definitions.Def_AutomorphicForm_IsotypicCuspSpace
import Definitions.Def_AutomorphicForm_ArchDerivCasimirComplex
import Definitions.Def_AutomorphicForm_ArchDerivCasimirComplexAPI
import Theorems.Thm_AutomorphicForm_su2Derivs_stable_and_hasDerivAt_and_exists_sum_hasCircleWeightAt_of_finiteDimensional
import Theorems.Thm_AutomorphicForm_archDerivAtComplex_commutator_of_isArchSmoothAtComplex
import Theorems.Thm_Module_End_exists_primitive_strings_basis_of_sl2_of_iSup_eigenspace_eq_top
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.LinearAlgebra.Eigenspace.Triangularizable
import Mathlib.Topology.Algebra.Module.FiniteDimension
import Mathlib.Analysis.Calculus.MeanValue
import Mathlib.Analysis.Calculus.Deriv.Slope
import Mathlib.Analysis.SpecialFunctions.Complex.Arg
import Mathlib.Analysis.Complex.RealDeriv
import Mathlib.Tactic.Module
import Mathlib.Tactic.NoncommRing
import P2M.Util
namespace P2MW.S_AutomorphicForm_exists_su2Strings_of_finiteDimensional_of_isArchSmoothAtComplex

set_option autoImplicit false

p2m_open "NumberField AutomorphicForm P2MW.S_AutomorphicForm_exists_su2Strings_of_finiteDimensional_of_isArchSmoothAtComplex.AutomorphicForm NumberField.InfinitePlace NumberField.InfinitePlace.Completion"

open Filter Topology Complex

namespace AutomorphicForm
p2m_export "AutomorphicForm" "rowIsometryInclAt₀ AdelicGL2 rowIsometrySubgroup₀ mem_rowIsometrySubgroup₀_iff archComplexGLAt archComplexLiftAt archComplexLiftAt_of_det_ne_zero isOpen_setOf_det_ne_zero_complex IsArchSmoothAtComplex ArchDirComplex splitTorusGL2Complex archFlowMatrixComplex archFlowAtComplex archFlowAtComplex_zero archFlowAtComplex_add archDerivAtComplex circleGL2 archCircleAt HasCircleWeightAt glEquivOfRingEquiv map_mem_rowIsometrySubgroup₀_of_normPreserving splitTorusGL2Complex_coe archDirMatrixComplex archComplexLiftAt_mul_archComplexGLAt hasDerivAt_of_symm_mul_archFlowMatrixComplex of_symm_mul_archFlowMatrixComplex_zero archComplexLiftAt_of_symm_one archDerivAtComplex_add archDerivAtComplex_smul circleGL2_coe su2Derivs_stable_and_hasDerivAt_and_exists_sum_hasCircleWeightAt_of_finiteDimensional archDerivAtComplex_commutator_of_isArchSmoothAtComplex"
namespace RepCoreKS
p2m_open "AutomorphicForm"

theorem hasDerivAt_const_mul_ofReal (μ : ℂ) (s : ℝ) :
    HasDerivAt (fun t : ℝ => μ * (t : ℂ)) μ s := by
  simpa using (Complex.ofRealCLM.hasDerivAt (x := s)).const_mul μ

theorem hasDerivAt_cexp_neg_const_mul_ofReal (μ : ℂ) (s : ℝ) :
    HasDerivAt (fun t : ℝ => exp (-(μ * (t : ℂ)))) (exp (-(μ * (s : ℂ))) * (-μ)) s :=
  (hasDerivAt_const_mul_ofReal μ s).neg.cexp

theorem scalar_ode_forced (μ c : ℂ) (u : ℝ → ℂ)
    (hu : ∀ s : ℝ, HasDerivAt u (μ * u s + c * exp (μ * (s : ℂ))) s) (s : ℝ) :
    u s = exp (μ * (s : ℂ)) * (u 0 + c * (s : ℂ)) := by
  set v : ℝ → ℂ := fun t => exp (-(μ * (t : ℂ))) * u t - c * (t : ℂ) with hv
  have hv' : ∀ t : ℝ, HasDerivAt v 0 t := by
    intro t
    have key : exp (-(μ * (t : ℂ))) * exp (μ * (t : ℂ)) = 1 := by
      rw [← Complex.exp_add]; simp
    have h := ((hasDerivAt_cexp_neg_const_mul_ofReal μ t).mul (hu t)).sub (hasDerivAt_const_mul_ofReal c t)
    refine h.congr_deriv ?_
    linear_combination c * key
  have hconst := is_const_of_deriv_eq_zero (fun t => (hv' t).differentiableAt) (fun t => (hv' t).deriv) s 0
  have hv0 : v 0 = u 0 := by simp [hv]
  have key : exp (μ * (s : ℂ)) * exp (-(μ * (s : ℂ))) = 1 := by
    rw [← Complex.exp_add]; simp
  have e1 : exp (-(μ * (s : ℂ))) * u s = u 0 + c * (s : ℂ) := by
    rw [← hv0, ← hconst]
    simp only [hv]
    ring
  calc u s = (exp (μ * (s : ℂ)) * exp (-(μ * (s : ℂ)))) * u s := by rw [key, one_mul]
    _ = exp (μ * (s : ℂ)) * (exp (-(μ * (s : ℂ))) * u s) := by ring
    _ = exp (μ * (s : ℂ)) * (u 0 + c * (s : ℂ)) := by rw [e1]

section Engine

variable {G : Type*} (Y : Submodule ℂ (G → ℂ)) (D : (G → ℂ) → (G → ℂ))
  (hD : ∀ y ∈ Y, D y ∈ Y)
  (hadd : ∀ y₁ ∈ Y, ∀ y₂ ∈ Y, D (y₁ + y₂) = D y₁ + D y₂)
  (hsmul : ∀ (c : ℂ), ∀ y ∈ Y, D (c • y) = c • D y)

def restr : Module.End ℂ Y where
  toFun y := ⟨D y, hD y y.2⟩
  map_add' y₁ y₂ := by
    apply Subtype.ext
    show D ((y₁ : G → ℂ) + y₂) = D y₁ + D y₂
    exact hadd _ y₁.2 _ y₂.2
  map_smul' c y := by
    apply Subtype.ext
    show D (c • (y : G → ℂ)) = c • D y
    exact hsmul c _ y.2

variable (T : ℝ → G → G)
  (hder : ∀ y ∈ Y, ∀ (g : G) (s : ℝ), HasDerivAt (fun t : ℝ => y (T t g)) (D y (T s g)) s)
  (hT0 : ∀ g : G, T 0 g = g) (hT2π : ∀ g : G, T (2 * Real.pi) g = g)

include hder hT0 in
theorem eigen_flow {μ : ℂ} {y : G → ℂ} (hy : y ∈ Y) (hμ : D y = μ • y) (g : G) (s : ℝ) :
    y (T s g) = exp (μ * (s : ℂ)) * y g := by
  have h := scalar_ode_forced μ 0 (fun t => y (T t g)) (fun t => by
    have := hder y hy g t
    rw [hμ] at this
    simpa using this) s
  simpa [hT0] using h

variable [FiniteDimensional ℂ Y]

end Engine

section EngineExtras

variable {G : Type*} (Y : Submodule ℂ (G → ℂ)) (D : (G → ℂ) → (G → ℂ))

variable (T : ℝ → G → G)
  (hder : ∀ y ∈ Y, ∀ (g : G) (s : ℝ), HasDerivAt (fun t : ℝ => y (T t g)) (D y (T s g)) s)
  (hT0 : ∀ g : G, T 0 g = g)

end EngineExtras

end AutomorphicForm.RepCoreKS

noncomputable section

namespace AutomorphicForm
p2m_export "AutomorphicForm" "rowIsometryInclAt₀ AdelicGL2 rowIsometrySubgroup₀ mem_rowIsometrySubgroup₀_iff archComplexGLAt archComplexLiftAt archComplexLiftAt_of_det_ne_zero isOpen_setOf_det_ne_zero_complex IsArchSmoothAtComplex ArchDirComplex splitTorusGL2Complex archFlowMatrixComplex archFlowAtComplex archFlowAtComplex_zero archFlowAtComplex_add archDerivAtComplex circleGL2 archCircleAt HasCircleWeightAt glEquivOfRingEquiv map_mem_rowIsometrySubgroup₀_of_normPreserving splitTorusGL2Complex_coe archDirMatrixComplex archComplexLiftAt_mul_archComplexGLAt hasDerivAt_of_symm_mul_archFlowMatrixComplex of_symm_mul_archFlowMatrixComplex_zero archComplexLiftAt_of_symm_one archDerivAtComplex_add archDerivAtComplex_smul circleGL2_coe su2Derivs_stable_and_hasDerivAt_and_exists_sum_hasCircleWeightAt_of_finiteDimensional archDerivAtComplex_commutator_of_isArchSmoothAtComplex"
namespace RepCoreKS
p2m_open "AutomorphicForm"

open Matrix AutomorphicForm.WindowedSiegel

section ComplexPlace

variable {F : Type} [Field F] [NumberField F] {w : InfinitePlace F} (hw : w.IsComplex)

def rotR (s : ℝ) : Fin 2 → Fin 2 → ℂ :=
  !![(Real.cos s : ℂ), -(Real.sin s : ℂ); (Real.sin s : ℂ), (Real.cos s : ℂ)]

def rotS (s : ℝ) : Fin 2 → Fin 2 → ℂ :=
  !![(Real.cos s : ℂ), (Real.sin s : ℂ) * Complex.I; (Real.sin s : ℂ) * Complex.I, (Real.cos s : ℂ)]

theorem hasDerivAt_flow {φ : AdelicGL2 (𝓞 F) F → ℂ} (hφ : IsArchSmoothAtComplex hw φ) (d : ArchDirComplex)
    (g : AdelicGL2 (𝓞 F) F) (t : ℝ) :
    HasDerivAt (fun s : ℝ => φ (g * archFlowAtComplex hw d s))
      (archDerivAtComplex hw d φ (g * archFlowAtComplex hw d t)) t := by
  have h0 : HasDerivAt (fun s : ℝ => φ ((g * archFlowAtComplex hw d t) * archFlowAtComplex hw d s))
      (archDerivAtComplex hw d φ (g * archFlowAtComplex hw d t)) 0 :=
    (hφ.differentiableAt_flow d (g * archFlowAtComplex hw d t)).hasDerivAt
  have hsub : HasDerivAt (fun s : ℝ => s - t) 1 t := by simpa using (hasDerivAt_id t).sub_const t
  have h0' : HasDerivAt (fun s : ℝ => φ ((g * archFlowAtComplex hw d t) * archFlowAtComplex hw d s))
      (archDerivAtComplex hw d φ (g * archFlowAtComplex hw d t)) ((fun s : ℝ => s - t) t) := by
    simp only [sub_self]; exact h0
  have h1 := HasDerivAt.scomp (𝕜 := ℝ) t (h := fun s : ℝ => s - t) h0' hsub
  rw [one_smul] at h1
  refine h1.congr_of_eventuallyEq (Eventually.of_forall fun s => ?_)
  show φ (g * archFlowAtComplex hw d s) = φ (g * archFlowAtComplex hw d t * archFlowAtComplex hw d (s - t))
  have hst : t + (s - t) = s := by ring
  rw [mul_assoc, ← archFlowAtComplex_add, hst]

omit hw in
theorem circleGL2_eq_splitTorusGL2Complex {ζ : ℂˣ} {θ : ℝ} (h : Complex.exp (θ * Complex.I) = ζ) :
    circleGL2 ζ = splitTorusGL2Complex ((θ : ℂ) * Complex.I) := by
  apply Units.ext
  rw [circleGL2_coe, splitTorusGL2Complex_coe]
  have h1 : ((ζ⁻¹ : ℂˣ) : ℂ) = Complex.exp (-((θ : ℂ) * Complex.I)) := by
    rw [Units.val_inv_eq_inv_val, ← h, Complex.exp_neg]
  rw [h1, ← h]

theorem archCircleAt_eq_archFlowAtComplex {ζ : ℂˣ} {θ : ℝ} (h : Complex.exp (θ * Complex.I) = ζ) :
    archCircleAt hw ζ = archFlowAtComplex hw .iH θ := by
  show archComplexGLAt hw (circleGL2 ζ) = archComplexGLAt hw (splitTorusGL2Complex ((θ : ℂ) * Complex.I))
  rw [circleGL2_eq_splitTorusGL2Complex h]

theorem hasCircleWeightAt_of_eigen {Y : Submodule ℂ (AdelicGL2 (𝓞 F) F → ℂ)}
    (hYs : ∀ y ∈ Y, IsArchSmoothAtComplex hw y)
    {y : AdelicGL2 (𝓞 F) F → ℂ} (hy : y ∈ Y) {m : ℤ}
    (hμ : archDerivAtComplex hw .iH y = (Complex.I * (m : ℂ)) • y) : HasCircleWeightAt hw m y := by
  intro ζ hζ g
  obtain ⟨θ, hθ⟩ := (Complex.norm_eq_one_iff (ζ : ℂ)).1 hζ
  have hflow := eigen_flow Y (archDerivAtComplex hw .iH) (fun s g => g * archFlowAtComplex hw .iH s)
    (fun y hy g s => hasDerivAt_flow hw (hYs y hy) .iH g s)
    (fun g => by show g * archFlowAtComplex hw .iH 0 = g; rw [archFlowAtComplex_zero, mul_one]) hy hμ g θ
  rw [archCircleAt_eq_archFlowAtComplex hw hθ, hflow, ← hθ, ← Complex.exp_int_mul]
  congr 1
  congr 1
  ring

end ComplexPlace

end AutomorphicForm.RepCoreKS

end

noncomputable section

namespace AutomorphicForm
p2m_export "AutomorphicForm" "rowIsometryInclAt₀ AdelicGL2 rowIsometrySubgroup₀ mem_rowIsometrySubgroup₀_iff archComplexGLAt archComplexLiftAt archComplexLiftAt_of_det_ne_zero isOpen_setOf_det_ne_zero_complex IsArchSmoothAtComplex ArchDirComplex splitTorusGL2Complex archFlowMatrixComplex archFlowAtComplex archFlowAtComplex_zero archFlowAtComplex_add archDerivAtComplex circleGL2 archCircleAt HasCircleWeightAt glEquivOfRingEquiv map_mem_rowIsometrySubgroup₀_of_normPreserving splitTorusGL2Complex_coe archDirMatrixComplex archComplexLiftAt_mul_archComplexGLAt hasDerivAt_of_symm_mul_archFlowMatrixComplex of_symm_mul_archFlowMatrixComplex_zero archComplexLiftAt_of_symm_one archDerivAtComplex_add archDerivAtComplex_smul circleGL2_coe su2Derivs_stable_and_hasDerivAt_and_exists_sum_hasCircleWeightAt_of_finiteDimensional archDerivAtComplex_commutator_of_isArchSmoothAtComplex"
namespace RepCoreAux
p2m_open "AutomorphicForm"

open AutomorphicForm.RepCoreKS

variable {F : Type} [Field F] [NumberField F] {w : InfinitePlace F} (hw : w.IsComplex)

def D0 (y : AdelicGL2 (𝓞 F) F → ℂ) : AdelicGL2 (𝓞 F) F → ℂ := archDerivAtComplex hw .iH y

def D1 (y : AdelicGL2 (𝓞 F) F → ℂ) : AdelicGL2 (𝓞 F) F → ℂ := archDerivAtComplex hw .Fm y - archDerivAtComplex hw .E y

def D2 (y : AdelicGL2 (𝓞 F) F → ℂ) : AdelicGL2 (𝓞 F) F → ℂ := archDerivAtComplex hw .iE y + archDerivAtComplex hw .iFm y

theorem archDerivAtComplex_sub' {φ ψ : AdelicGL2 (𝓞 F) F → ℂ} (hφ : IsArchSmoothAtComplex hw φ)
    (hψ : IsArchSmoothAtComplex hw ψ) (d : ArchDirComplex) :
    archDerivAtComplex hw d (φ - ψ) = archDerivAtComplex hw d φ - archDerivAtComplex hw d ψ := by
  rw [sub_eq_add_neg, archDerivAtComplex_add hφ hψ.neg, ← neg_one_smul ℂ ψ, archDerivAtComplex_smul, neg_one_smul,
    ← sub_eq_add_neg]

theorem D0_add {φ ψ : AdelicGL2 (𝓞 F) F → ℂ} (hφ : IsArchSmoothAtComplex hw φ) (hψ : IsArchSmoothAtComplex hw ψ) :
    D0 hw (φ + ψ) = D0 hw φ + D0 hw ψ := archDerivAtComplex_add hφ hψ _
theorem D0_smul (c : ℂ) (φ : AdelicGL2 (𝓞 F) F → ℂ) : D0 hw (c • φ) = c • D0 hw φ := archDerivAtComplex_smul hw _ c φ
theorem D1_add {φ ψ : AdelicGL2 (𝓞 F) F → ℂ} (hφ : IsArchSmoothAtComplex hw φ) (hψ : IsArchSmoothAtComplex hw ψ) :
    D1 hw (φ + ψ) = D1 hw φ + D1 hw ψ := by
  unfold D1; rw [archDerivAtComplex_add hφ hψ, archDerivAtComplex_add hφ hψ]; abel
theorem D1_smul (c : ℂ) (φ : AdelicGL2 (𝓞 F) F → ℂ) : D1 hw (c • φ) = c • D1 hw φ := by
  unfold D1; rw [archDerivAtComplex_smul, archDerivAtComplex_smul, smul_sub]
theorem D2_add {φ ψ : AdelicGL2 (𝓞 F) F → ℂ} (hφ : IsArchSmoothAtComplex hw φ) (hψ : IsArchSmoothAtComplex hw ψ) :
    D2 hw (φ + ψ) = D2 hw φ + D2 hw ψ := by
  unfold D2; rw [archDerivAtComplex_add hφ hψ, archDerivAtComplex_add hφ hψ]; abel
theorem D2_smul (c : ℂ) (φ : AdelicGL2 (𝓞 F) F → ℂ) : D2 hw (c • φ) = c • D2 hw φ := by
  unfold D2; rw [archDerivAtComplex_smul, archDerivAtComplex_smul, smul_add]

theorem comm01 {y : AdelicGL2 (𝓞 F) F → ℂ} (hy : IsArchSmoothAtComplex hw y) :
    D0 hw (D1 hw y) - D1 hw (D0 hw y) = (-2 : ℂ) • D2 hw y := by
  obtain ⟨-, -, -, -, -, -, -, c8, c9, -, -, -, -, -, -⟩ :=
    AutomorphicForm.archDerivAtComplex_commutator_of_isArchSmoothAtComplex F hw y hy
  unfold D0 D1 D2
  rw [archDerivAtComplex_sub' hw (hy.archDerivAtComplex _) (hy.archDerivAtComplex _)]
  funext g
  have h8 := congrFun c8 g
  have h9 := congrFun c9 g
  simp only [Pi.sub_apply, Pi.add_apply, Pi.smul_apply, smul_eq_mul] at h8 h9 ⊢
  linear_combination h9 - h8

theorem comm02 {y : AdelicGL2 (𝓞 F) F → ℂ} (hy : IsArchSmoothAtComplex hw y) :
    D0 hw (D2 hw y) - D2 hw (D0 hw y) = (2 : ℂ) • D1 hw y := by
  obtain ⟨-, -, -, -, -, -, -, -, -, c10, c11, -, -, -, -⟩ :=
    AutomorphicForm.archDerivAtComplex_commutator_of_isArchSmoothAtComplex F hw y hy
  unfold D0 D1 D2
  rw [archDerivAtComplex_add (hy.archDerivAtComplex _) (hy.archDerivAtComplex _)]
  funext g
  have h10 := congrFun c10 g
  have h11 := congrFun c11 g
  simp only [Pi.sub_apply, Pi.add_apply, Pi.smul_apply, smul_eq_mul] at h10 h11 ⊢
  linear_combination h10 + h11

theorem comm12 {y : AdelicGL2 (𝓞 F) F → ℂ} (hy : IsArchSmoothAtComplex hw y) :
    D1 hw (D2 hw y) - D2 hw (D1 hw y) = (-2 : ℂ) • D0 hw y := by
  obtain ⟨-, -, -, -, -, c6, c7, -, -, -, -, -, -, c14, c15⟩ :=
    AutomorphicForm.archDerivAtComplex_commutator_of_isArchSmoothAtComplex F hw y hy
  unfold D0 D1 D2
  rw [archDerivAtComplex_add (hy.archDerivAtComplex _) (hy.archDerivAtComplex _),
    archDerivAtComplex_add (hy.archDerivAtComplex _) (hy.archDerivAtComplex _),
    archDerivAtComplex_sub' hw (hy.archDerivAtComplex _) (hy.archDerivAtComplex _),
    archDerivAtComplex_sub' hw (hy.archDerivAtComplex _) (hy.archDerivAtComplex _)]
  funext g
  have h6 := congrFun c6 g
  have h7 := congrFun c7 g
  have h14 := congrFun c14 g
  have h15 := congrFun c15 g
  simp only [Pi.sub_apply, Pi.add_apply, Pi.smul_apply, Pi.zero_apply, smul_eq_mul] at h6 h7 h14 h15 ⊢
  linear_combination -h7 + h15 - h14 - h6

theorem main (F : Type) [Field F] [NumberField F] {w : InfinitePlace F} (hw : w.IsComplex)
    (Y : Submodule ℂ (AdelicGL2 (𝓞 F) F → ℂ)) [FiniteDimensional ℂ Y]
    (hYs : ∀ y ∈ Y, IsArchSmoothAtComplex hw y)
    (hYK : ∀ (k : rowIsometrySubgroup₀ w.Completion), ∀ y ∈ Y,
      (fun g => y (g * rowIsometryInclAt₀ F w k)) ∈ Y) :
    ∃ (m : ℕ) (n : Fin m → ℕ) (x : Fin m → ℕ → (AdelicGL2 (𝓞 F) F → ℂ)),
      (∀ s p, x s p ∈ Y) ∧
      (∀ s p, n s < p → x s p = 0) ∧
      LinearIndependent ℂ (fun sp : (Σ s : Fin m, Fin (n s + 1)) => x sp.1 sp.2) ∧
      (∀ y ∈ Y, ∃ coef : (s : Fin m) → Fin (n s + 1) → ℂ, y = ∑ s, ∑ p : Fin (n s + 1), coef s p • x s p) ∧
      (∀ s p, D0 hw (x s p) = (Complex.I * ((n s : ℂ) - 2 * (p : ℂ))) • x s p) ∧
      (∀ s p, D1 hw (x s p) = x s (p + 1) - ((p : ℂ) * ((n s : ℂ) + 1 - (p : ℂ))) • x s (p - 1)) ∧
      (∀ s p, D2 hw (x s p) = Complex.I • (x s (p + 1) + ((p : ℂ) * ((n s : ℂ) + 1 - (p : ℂ))) • x s (p - 1))) ∧
      (∀ s p, p ≤ n s → HasCircleWeightAt hw ((n s : ℤ) - 2 * (p : ℤ)) (x s p)) := by
  classical

  have hK : (∀ y ∈ Y, D0 hw y ∈ Y ∧ D1 hw y ∈ Y ∧ D2 hw y ∈ Y) ∧
      (∀ y ∈ Y, ∀ (g : AdelicGL2 (𝓞 F) F) (s : ℝ),
        HasDerivAt (fun t : ℝ => y (g * archFlowAtComplex hw .iH t)) (D0 hw y (g * archFlowAtComplex hw .iH s)) s ∧
        HasDerivAt (fun t : ℝ => y (g * archComplexLiftAt hw (rotR t))) (D1 hw y (g * archComplexLiftAt hw (rotR s))) s ∧
        HasDerivAt (fun t : ℝ => y (g * archComplexLiftAt hw (rotS t))) (D2 hw y (g * archComplexLiftAt hw (rotS s))) s) ∧
      (∀ S : Submodule ℂ (AdelicGL2 (𝓞 F) F → ℂ), S ≤ Y →
        (∀ y ∈ S, D0 hw y ∈ S ∧ D1 hw y ∈ S ∧ D2 hw y ∈ S) →
        ∀ y ∈ S, ∀ s : ℝ, (fun g => y (g * archFlowAtComplex hw .iH s)) ∈ S ∧
          (fun g => y (g * archComplexLiftAt hw (rotR s))) ∈ S ∧
          (fun g => y (g * archComplexLiftAt hw (rotS s))) ∈ S) ∧
      (∀ y ∈ Y, ∃ (ms : Finset ℤ) (ys : ℤ → (AdelicGL2 (𝓞 F) F → ℂ)),
        (∀ m ∈ ms, ys m ∈ Y ∧ HasCircleWeightAt hw m (ys m) ∧ D0 hw (ys m) = (Complex.I * (m : ℂ)) • ys m) ∧
        y = ∑ m ∈ ms, ys m) :=
    AutomorphicForm.su2Derivs_stable_and_hasDerivAt_and_exists_sum_hasCircleWeightAt_of_finiteDimensional F hw Y hYs hYK
  obtain ⟨hstab, -, -, hdec⟩ := hK

  let r0 : Module.End ℂ Y := restr Y (D0 hw) (fun y hy => (hstab y hy).1)
    (fun y₁ h₁ y₂ h₂ => D0_add hw (hYs _ h₁) (hYs _ h₂)) (fun c y _ => D0_smul hw c y)
  let r1 : Module.End ℂ Y := restr Y (D1 hw) (fun y hy => (hstab y hy).2.1)
    (fun y₁ h₁ y₂ h₂ => D1_add hw (hYs _ h₁) (hYs _ h₂)) (fun c y _ => D1_smul hw c y)
  let r2 : Module.End ℂ Y := restr Y (D2 hw) (fun y hy => (hstab y hy).2.2)
    (fun y₁ h₁ y₂ h₂ => D2_add hw (hYs _ h₁) (hYs _ h₂)) (fun c y _ => D2_smul hw c y)
  have r0c : ∀ v : Y, ((r0 v : Y) : AdelicGL2 (𝓞 F) F → ℂ) = D0 hw v := fun v => rfl
  have r1c : ∀ v : Y, ((r1 v : Y) : AdelicGL2 (𝓞 F) F → ℂ) = D1 hw v := fun v => rfl
  have r2c : ∀ v : Y, ((r2 v : Y) : AdelicGL2 (𝓞 F) F → ℂ) = D2 hw v := fun v => rfl

  have R01 : r0 * r1 = r1 * r0 + (-2 : ℂ) • r2 := by
    apply LinearMap.ext; intro v; apply Subtype.ext
    simp only [Module.End.mul_apply, LinearMap.add_apply, LinearMap.smul_apply, Submodule.coe_add, Submodule.coe_smul,
      r0c, r1c, r2c]
    have h := comm01 hw (hYs _ v.2)
    rw [sub_eq_iff_eq_add'] at h
    rw [h]
  have R02 : r0 * r2 = r2 * r0 + (2 : ℂ) • r1 := by
    apply LinearMap.ext; intro v; apply Subtype.ext
    simp only [Module.End.mul_apply, LinearMap.add_apply, LinearMap.smul_apply, Submodule.coe_add, Submodule.coe_smul,
      r0c, r1c, r2c]
    have h := comm02 hw (hYs _ v.2)
    rw [sub_eq_iff_eq_add'] at h
    rw [h]
  have R12 : r1 * r2 = r2 * r1 + (-2 : ℂ) • r0 := by
    apply LinearMap.ext; intro v; apply Subtype.ext
    simp only [Module.End.mul_apply, LinearMap.add_apply, LinearMap.smul_apply, Submodule.coe_add, Submodule.coe_smul,
      r0c, r1c, r2c]
    have h := comm12 hw (hYs _ v.2)
    rw [sub_eq_iff_eq_add'] at h
    rw [h]

  obtain ⟨hH, hHdef⟩ : ∃ T : Module.End ℂ Y, T = (-Complex.I) • r0 := ⟨_, rfl⟩
  obtain ⟨eE, eEdef⟩ : ∃ T : Module.End ℂ Y, T = (-(1 / 2 : ℂ)) • (r1 + Complex.I • r2) := ⟨_, rfl⟩
  obtain ⟨fF, fFdef⟩ : ∃ T : Module.End ℂ Y, T = (1 / 2 : ℂ) • (r1 + (-Complex.I) • r2) := ⟨_, rfl⟩
  have hhe : hH ∘ₗ eE - eE ∘ₗ hH = (2 : ℂ) • eE := by
    have key : hH * eE = (2 : ℂ) • eE + eE * hH := by
      rw [hHdef, eEdef]
      simp only [smul_mul_assoc, mul_smul_comm, mul_add, add_mul, smul_add, smul_smul, R01, R02]
      match_scalars <;> norm_num [Complex.ext_iff]
    apply LinearMap.ext; intro v; apply Subtype.ext
    have kv := congrArg (fun T : Module.End ℂ Y => ((T v : Y) : AdelicGL2 (𝓞 F) F → ℂ)) key
    simp only [Module.End.mul_apply, LinearMap.add_apply, LinearMap.smul_apply, Submodule.coe_add,
      Submodule.coe_smul] at kv
    simp only [LinearMap.sub_apply, LinearMap.comp_apply, LinearMap.smul_apply, Submodule.coe_sub, Submodule.coe_smul]
    rw [kv]; module
  have hhf : hH ∘ₗ fF - fF ∘ₗ hH = -((2 : ℂ) • fF) := by
    have key : hH * fF = (-2 : ℂ) • fF + fF * hH := by
      rw [hHdef, fFdef]
      simp only [smul_mul_assoc, mul_smul_comm, mul_add, add_mul, smul_add, smul_smul, R01, R02]
      match_scalars <;> norm_num [Complex.ext_iff]
    apply LinearMap.ext; intro v; apply Subtype.ext
    have kv := congrArg (fun T : Module.End ℂ Y => ((T v : Y) : AdelicGL2 (𝓞 F) F → ℂ)) key
    simp only [Module.End.mul_apply, LinearMap.add_apply, LinearMap.smul_apply, Submodule.coe_add,
      Submodule.coe_smul] at kv
    simp only [LinearMap.sub_apply, LinearMap.comp_apply, LinearMap.smul_apply, LinearMap.neg_apply, Submodule.coe_sub,
      Submodule.coe_smul, Submodule.coe_neg]
    rw [kv]; module
  have hef : eE ∘ₗ fF - fF ∘ₗ eE = hH := by
    have key : eE * fF = hH + fF * eE := by
      rw [hHdef, eEdef, fFdef]
      simp only [smul_mul_assoc, mul_smul_comm, mul_add, add_mul, smul_add, smul_smul, R12]
      match_scalars <;> norm_num [Complex.ext_iff]
    apply LinearMap.ext; intro v; apply Subtype.ext
    have kv := congrArg (fun T : Module.End ℂ Y => ((T v : Y) : AdelicGL2 (𝓞 F) F → ℂ)) key
    simp only [Module.End.mul_apply, LinearMap.add_apply, Submodule.coe_add] at kv
    simp only [LinearMap.sub_apply, LinearMap.comp_apply, Submodule.coe_sub]
    rw [kv]; module

  have hdiag : ⨆ μ : ℂ, Module.End.eigenspace hH μ = ⊤ := by
    rw [eq_top_iff]
    rintro v -
    obtain ⟨ms, ys, hys, hsum⟩ := hdec v v.2
    have hmem : ∀ m ∈ ms, ys m ∈ (⨆ μ : ℂ, Module.End.eigenspace hH μ).map Y.subtype := by
      intro m hm
      obtain ⟨hY, -, hD⟩ := hys m hm
      refine ⟨⟨ys m, hY⟩, ?_, rfl⟩
      apply Submodule.mem_iSup_of_mem (m : ℂ)
      rw [Module.End.mem_eigenspace_iff]
      apply Subtype.ext
      rw [hHdef]
      simp only [LinearMap.smul_apply, Submodule.coe_smul, r0c]
      rw [hD, smul_smul]
      congr 1
      rw [← mul_assoc, neg_mul, Complex.I_mul_I, neg_neg, one_mul]
    have hv : (v : AdelicGL2 (𝓞 F) F → ℂ) ∈ (⨆ μ : ℂ, Module.End.eigenspace hH μ).map Y.subtype := by
      rw [hsum]; exact Submodule.sum_mem _ hmem
    obtain ⟨v', hv', hvv⟩ := hv
    have : v' = v := Subtype.ext hvv
    rwa [this] at hv'

  obtain ⟨r, t, n, hprim, hlad, hli, hspan⟩ :=
    Module.End.exists_primitive_strings_basis_of_sl2_of_iSup_eigenspace_eq_top Y eE fF hH hhe hhf hef hdiag

  have er1 : r1 + eE = fF := by
    rw [eEdef, fFdef]
    simp only [smul_add, smul_smul]
    match_scalars <;> norm_num [Complex.ext_iff]
  have er2 : r2 = Complex.I • (fF + eE) := by
    rw [eEdef, fFdef]
    simp only [smul_add, smul_smul]
    match_scalars <;> norm_num [Complex.ext_iff]
  have er0 : ∀ v : Y, r0 v = Complex.I • hH v := by
    intro v
    rw [hHdef, LinearMap.smul_apply, smul_smul, mul_neg, Complex.I_mul_I, neg_neg, one_smul]

  have hzero : ∀ s (p : ℕ), n s < p → (fF ^ p) (t s) = 0 := by
    intro s p hp
    obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_lt hp
    rw [show n s + k + 1 = k + (n s + 1) by ring, pow_add, Module.End.mul_apply, (hprim s).2.2, map_zero]
  have hY0 : ∀ s (p : ℕ), r0 ((fF ^ p) (t s)) = (Complex.I * ((n s : ℂ) - 2 * (p : ℂ))) • (fF ^ p) (t s) := by
    intro s p
    by_cases hp : p ≤ n s
    · rw [er0, (hlad s p hp).1, smul_smul]
    · push Not at hp
      rw [hzero s p hp, map_zero, smul_zero]
  have hYe : ∀ s (p : ℕ), eE ((fF ^ p) (t s)) = ((p : ℂ) * ((n s : ℂ) + 1 - (p : ℂ))) • (fF ^ (p - 1)) (t s) := by
    intro s p
    rcases p with _ | q
    · simp [(hprim s).1]
    · by_cases hq : q ≤ n s
      · rw [(hlad s q hq).2, Nat.add_sub_cancel]
        congr 1; push_cast; ring
      · push Not at hq
        rw [hzero s (q + 1) (by omega), map_zero, Nat.add_sub_cancel, hzero s q hq, smul_zero]
  have hYf : ∀ s (p : ℕ), fF ((fF ^ p) (t s)) = (fF ^ (p + 1)) (t s) := by
    intro s p; rw [pow_succ', Module.End.mul_apply]
  have hY1 : ∀ s (p : ℕ), r1 ((fF ^ p) (t s)) =
      (fF ^ (p + 1)) (t s) - ((p : ℂ) * ((n s : ℂ) + 1 - (p : ℂ))) • (fF ^ (p - 1)) (t s) := by
    intro s p
    rw [show r1 ((fF ^ p) (t s)) = fF ((fF ^ p) (t s)) - eE ((fF ^ p) (t s)) from
      eq_sub_of_add_eq (by rw [← LinearMap.add_apply, er1]), hYf, hYe]
  have hY2 : ∀ s (p : ℕ), r2 ((fF ^ p) (t s)) =
      Complex.I • ((fF ^ (p + 1)) (t s) + ((p : ℂ) * ((n s : ℂ) + 1 - (p : ℂ))) • (fF ^ (p - 1)) (t s)) := by
    intro s p
    rw [show r2 ((fF ^ p) (t s)) = Complex.I • (fF ((fF ^ p) (t s)) + eE ((fF ^ p) (t s))) by
      rw [LinearMap.congr_fun er2 ((fF ^ p) (t s)), LinearMap.smul_apply, LinearMap.add_apply], hYf, hYe]

  refine ⟨r, n, fun s p => (((fF ^ p) (t s) : Y) : AdelicGL2 (𝓞 F) F → ℂ), fun s p => ((fF ^ p) (t s)).2,
    fun s p hp => by show (((fF ^ p) (t s) : Y) : AdelicGL2 (𝓞 F) F → ℂ) = 0; rw [hzero s p hp]; simp,
    ?_, ?_, ?_, ?_, ?_, ?_⟩
  ·
    exact hli.map' Y.subtype (Submodule.ker_subtype Y)
  ·
    intro y hy
    have hmem : (⟨y, hy⟩ : Y) ∈ Submodule.span ℂ
        (Set.range (fun x : (Σ i : Fin r, Fin (n i + 1)) => (fF ^ (x.2 : ℕ)) (t x.1))) := by
      rw [hspan]; trivial
    obtain ⟨c, hc⟩ := (Submodule.mem_span_range_iff_exists_fun ℂ).1 hmem
    refine ⟨fun s p => c ⟨s, p⟩, ?_⟩
    have h := congrArg (Subtype.val : Y → (AdelicGL2 (𝓞 F) F → ℂ)) hc
    simp only [Submodule.coe_sum, Submodule.coe_smul] at h
    rw [← h, Fintype.sum_sigma]
  · intro s p
    have h := congrArg (Subtype.val : Y → (AdelicGL2 (𝓞 F) F → ℂ)) (hY0 s p)
    simp only [Submodule.coe_smul] at h
    exact h
  · intro s p
    have h := congrArg (Subtype.val : Y → (AdelicGL2 (𝓞 F) F → ℂ)) (hY1 s p)
    simp only [Submodule.coe_smul, Submodule.coe_sub] at h
    exact h
  · intro s p
    have h := congrArg (Subtype.val : Y → (AdelicGL2 (𝓞 F) F → ℂ)) (hY2 s p)
    simp only [Submodule.coe_smul, Submodule.coe_add] at h
    exact h
  · intro s p hp
    refine hasCircleWeightAt_of_eigen hw hYs ((fF ^ p) (t s)).2 ?_
    have h := congrArg (Subtype.val : Y → (AdelicGL2 (𝓞 F) F → ℂ)) (hY0 s p)
    simp only [Submodule.coe_smul] at h
    rw [show ((((n s : ℤ) - 2 * (p : ℤ) : ℤ)) : ℂ) = (n s : ℂ) - 2 * (p : ℂ) by push_cast; ring]
    exact h

end AutomorphicForm.RepCoreAux

end

theorem solution
    (F : Type) [Field F] [NumberField F] {w : InfinitePlace F} (hw : w.IsComplex)
    (Y : Submodule ℂ (AdelicGL2 (𝓞 F) F → ℂ)) [FiniteDimensional ℂ Y]
    (hYs : ∀ y ∈ Y, IsArchSmoothAtComplex hw y)
    (hYK : ∀ (k : rowIsometrySubgroup₀ w.Completion), ∀ y ∈ Y,
      (fun g => y (g * rowIsometryInclAt₀ F w k)) ∈ Y) :
    ∃ (m : ℕ) (n : Fin m → ℕ) (x : Fin m → ℕ → (AdelicGL2 (𝓞 F) F → ℂ)),
      (∀ s p, x s p ∈ Y) ∧
      (∀ s p, n s < p → x s p = 0) ∧
      LinearIndependent ℂ (fun sp : (Σ s : Fin m, Fin (n s + 1)) => x sp.1 sp.2) ∧
      (∀ y ∈ Y, ∃ coef : (s : Fin m) → Fin (n s + 1) → ℂ, y = ∑ s, ∑ p : Fin (n s + 1), coef s p • x s p) ∧
      (∀ s p, archDerivAtComplex hw .iH (x s p) = (Complex.I * ((n s : ℂ) - 2 * (p : ℂ))) • x s p) ∧
      (∀ s p, archDerivAtComplex hw .Fm (x s p) - archDerivAtComplex hw .E (x s p) =
        x s (p + 1) - ((p : ℂ) * ((n s : ℂ) + 1 - (p : ℂ))) • x s (p - 1)) ∧
      (∀ s p, archDerivAtComplex hw .iE (x s p) + archDerivAtComplex hw .iFm (x s p) =
        Complex.I • (x s (p + 1) + ((p : ℂ) * ((n s : ℂ) + 1 - (p : ℂ))) • x s (p - 1))) ∧
      (∀ s p, p ≤ n s → HasCircleWeightAt hw ((n s : ℤ) - 2 * (p : ℤ)) (x s p)) := by
  exact AutomorphicForm.RepCoreAux.main F hw Y hYs hYK
