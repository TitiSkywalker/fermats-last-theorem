module
public import Definitions.Def_LanglandsTunnell_CubicInduction_CellBumps
public import Definitions.Def_LanglandsTunnell_CubicInduction_MirabolicMajorant
public import Definitions.Def_AutomorphicForm_LocalOrbitalBase
public import Definitions.Def_LanglandsTunnell_CubicInduction_LocalZeta31
public import Definitions.Def_LanglandsTunnell_RSCarrier
public import Definitions.Def_LanglandsTunnell_CubicLambda
public import Definitions.Def_M4aHerbrand_GenuineDescent
public import Definitions.Def_AutomorphicForm_SmoothingKernel
public import Definitions.Def_LanglandsTunnell_LambdaSquared
public import Definitions.Def_LanglandsTunnell_CubicInduction_ArchZeta31
public import Definitions.Def_M4aHerbrand_SIdeleClassGroup
public import Definitions.Def_RatIdele_Normalizer

public import Definitions.Def_LanglandsTunnell_CubicInduction_PrincipalSeries2
public import P2M.Util
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_LanglandsTunnell_RankinSelberg_forall_apply_iotaGL_mul_upperUnipotent3_mul_scalar_mul_eq_of_forall_apply_iotaGL_eq

set_option autoImplicit false

open IsDedekindDomain NumberField AutomorphicForm LanglandsTunnell.RankinSelberg MeasureTheory LanglandsTunnell.TateLocal NumberField.TateGlobal UnramifiedWhittaker LanglandsTunnell.Converse LanglandsTunnell.CubicInduction

open scoped nonZeroDivisors

open scoped Classical

namespace Ws46
namespace E1

open IsDedekindDomain NumberField LanglandsTunnell.CubicInduction UnramifiedWhittaker

variable (p : HeightOneSpectrum (𝓞 ℚ))

theorem upperUnipotent3_split (x y z : p.adicCompletion ℚ) :
    (upperUnipotent3 x y z : LocalGL3 p) = upperUnipotent3 x 0 0 * upperUnipotent3 0 y (z - x * y) := by
  apply Units.ext
  ext i j
  fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_three]

theorem iotaGL_unipotent (x : p.adicCompletion ℚ) : iotaGL (unipotent x) = (upperUnipotent3 x 0 0 : LocalGL3 p) := by
  apply Units.ext
  ext i j
  fin_cases i <;> fin_cases j <;> simp [embedMat2, unipotent, Matrix.GeneralLinearGroup.mkOfDetNeZero]

theorem iotaGL_mul_u (h : GL (Fin 2) (p.adicCompletion ℚ)) (y z : p.adicCompletion ℚ) :
    iotaGL h * (upperUnipotent3 0 y z : LocalGL3 p) =
      upperUnipotent3 0 ((h : Matrix (Fin 2) (Fin 2) (p.adicCompletion ℚ)) 1 0 * z + (h : Matrix (Fin 2) (Fin 2) (p.adicCompletion ℚ)) 1 1 * y)
        ((h : Matrix (Fin 2) (Fin 2) (p.adicCompletion ℚ)) 0 0 * z + (h : Matrix (Fin 2) (Fin 2) (p.adicCompletion ℚ)) 0 1 * y) * iotaGL h := by
  apply Units.ext
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [embedMat2, Matrix.mul_apply, Fin.sum_univ_three] <;> ring

theorem scalar_comm (t : (p.adicCompletion ℚ)ˣ) (k : LocalGL3 p) :
    k * Matrix.GeneralLinearGroup.scalar (Fin 3) t = Matrix.GeneralLinearGroup.scalar (Fin 3) t * k := by
  apply Units.ext
  simp
  ext i j; simp [Matrix.diagonal_mul, mul_comm]

theorem reduce (W : LocalGL3 p → ℂ) (hW : IsGL3PsiWhittakerFn (NumberField.StandardAddChar.psiLocal ℚ p)⁻¹ W)
    (f : ℕ) (hK : ∀ k ∈ congruenceK1 (𝓞 ℚ) ℚ p f, ∀ g : LocalGL3 p, W (g * k) = W g)
    (ω : (p.adicCompletion ℚ)ˣ →* ℂˣ)
    (hω : ∀ (t : (p.adicCompletion ℚ)ˣ) (h : LocalGL3 p), W (Matrix.GeneralLinearGroup.scalar (Fin 3) t * h) = ((ω t : ℂˣ) : ℂ) * W h)
    (h : GL (Fin 2) (p.adicCompletion ℚ)) (x y z : p.adicCompletion ℚ) (t : (p.adicCompletion ℚ)ˣ) (k : LocalGL3 p) (hk : k ∈ congruenceK1 (𝓞 ℚ) ℚ p f) :
    W (iotaGL h * upperUnipotent3 x y z * Matrix.GeneralLinearGroup.scalar (Fin 3) t * k) =
      ((ω t : ℂˣ) : ℂ) *
        ((NumberField.StandardAddChar.psiLocal ℚ p)⁻¹
          (0 + (((h * unipotent x : GL (Fin 2) (p.adicCompletion ℚ)) : Matrix (Fin 2) (Fin 2) (p.adicCompletion ℚ)) 1 0 * (z - x * y) +
            ((h * unipotent x : GL (Fin 2) (p.adicCompletion ℚ)) : Matrix (Fin 2) (Fin 2) (p.adicCompletion ℚ)) 1 1 * y)) *
          W (iotaGL (h * unipotent x))) := by
  rw [hK k hk, scalar_comm, hω, upperUnipotent3_split, ← mul_assoc, ← iotaGL_unipotent, ← map_mul, iotaGL_mul_u, hW]

theorem main
    (W₁ W₂ : LocalGL3 p → ℂ)
    (hW₁ : IsGL3PsiWhittakerFn (NumberField.StandardAddChar.psiLocal ℚ p)⁻¹ W₁)
    (hW₂ : IsGL3PsiWhittakerFn (NumberField.StandardAddChar.psiLocal ℚ p)⁻¹ W₂)
    (f : ℕ)
    (hK₁ : ∀ k ∈ congruenceK1 (𝓞 ℚ) ℚ p f, ∀ g : LocalGL3 p, W₁ (g * k) = W₁ g)
    (hK₂ : ∀ k ∈ congruenceK1 (𝓞 ℚ) ℚ p f, ∀ g : LocalGL3 p, W₂ (g * k) = W₂ g)
    (ω : (p.adicCompletion ℚ)ˣ →* ℂˣ)
    (hω₁ : ∀ (t : (p.adicCompletion ℚ)ˣ) (h : LocalGL3 p),
      W₁ (Matrix.GeneralLinearGroup.scalar (Fin 3) t * h) = ((ω t : ℂˣ) : ℂ) * W₁ h)
    (hω₂ : ∀ (t : (p.adicCompletion ℚ)ˣ) (h : LocalGL3 p),
      W₂ (Matrix.GeneralLinearGroup.scalar (Fin 3) t * h) = ((ω t : ℂˣ) : ℂ) * W₂ h)
    (hι : ∀ h : GL (Fin 2) (p.adicCompletion ℚ), W₁ (iotaGL h) = W₂ (iotaGL h)) :
    ∀ (h : GL (Fin 2) (p.adicCompletion ℚ)) (x y z : p.adicCompletion ℚ) (t : (p.adicCompletion ℚ)ˣ) (k : LocalGL3 p),
      k ∈ congruenceK1 (𝓞 ℚ) ℚ p f →
        W₁ (iotaGL h * upperUnipotent3 x y z * Matrix.GeneralLinearGroup.scalar (Fin 3) t * k) =
          W₂ (iotaGL h * upperUnipotent3 x y z * Matrix.GeneralLinearGroup.scalar (Fin 3) t * k) := by
  intro h x y z t k hk
  rw [reduce p W₁ hW₁ f hK₁ ω hω₁ h x y z t k hk, reduce p W₂ hW₂ f hK₂ ω hω₂ h x y z t k hk, hι]

end Ws46.E1

theorem solution
    (p : HeightOneSpectrum (𝓞 ℚ))
    (W₁ W₂ : LocalGL3 p → ℂ)
    (hW₁ : IsGL3PsiWhittakerFn (NumberField.StandardAddChar.psiLocal ℚ p)⁻¹ W₁)
    (hW₂ : IsGL3PsiWhittakerFn (NumberField.StandardAddChar.psiLocal ℚ p)⁻¹ W₂)
    (f : ℕ)
    (hK₁ : ∀ k ∈ congruenceK1 (𝓞 ℚ) ℚ p f, ∀ g : LocalGL3 p, W₁ (g * k) = W₁ g)
    (hK₂ : ∀ k ∈ congruenceK1 (𝓞 ℚ) ℚ p f, ∀ g : LocalGL3 p, W₂ (g * k) = W₂ g)
    (ω : (p.adicCompletion ℚ)ˣ →* ℂˣ)
    (hω₁ : ∀ (t : (p.adicCompletion ℚ)ˣ) (h : LocalGL3 p),
      W₁ (Matrix.GeneralLinearGroup.scalar (Fin 3) t * h) = ((ω t : ℂˣ) : ℂ) * W₁ h)
    (hω₂ : ∀ (t : (p.adicCompletion ℚ)ˣ) (h : LocalGL3 p),
      W₂ (Matrix.GeneralLinearGroup.scalar (Fin 3) t * h) = ((ω t : ℂˣ) : ℂ) * W₂ h)
    (hι : ∀ h : GL (Fin 2) (p.adicCompletion ℚ), W₁ (iotaGL h) = W₂ (iotaGL h)) :
    ∀ (h : GL (Fin 2) (p.adicCompletion ℚ)) (x y z : p.adicCompletion ℚ) (t : (p.adicCompletion ℚ)ˣ) (k : LocalGL3 p),
      k ∈ congruenceK1 (𝓞 ℚ) ℚ p f →
        W₁ (iotaGL h * upperUnipotent3 x y z * Matrix.GeneralLinearGroup.scalar (Fin 3) t * k) =
          W₂ (iotaGL h * upperUnipotent3 x y z * Matrix.GeneralLinearGroup.scalar (Fin 3) t * k) :=
  Ws46.E1.main p W₁ W₂ hW₁ hW₂ f hK₁ hK₂ ω hω₁ hω₂ hι
