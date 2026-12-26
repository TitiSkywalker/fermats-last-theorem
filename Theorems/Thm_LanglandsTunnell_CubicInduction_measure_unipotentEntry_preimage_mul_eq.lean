module
public import Definitions.Def_UnramifiedWhittaker_HeckeRecursion
public import Definitions.Def_AutomorphicForm_LocalOrbitalBase
public import Definitions.Def_LanglandsTunnell_CubicInduction_LocalZeta31
public import Definitions.Def_LanglandsTunnell_RSCarrier
public import Definitions.Def_LanglandsTunnell_CubicLambda
public import Definitions.Def_M4aHerbrand_GenuineDescent
public import Definitions.Def_AutomorphicForm_SmoothingKernel
public import Definitions.Def_LanglandsTunnell_CubicInduction_PrincipalSeries3
public import Definitions.Def_LanglandsTunnell_CubicInduction_MirabolicMajorant
public import P2M.Util
public import P2M.Sol.S_LanglandsTunnell_CubicInduction_measure_unipotentEntry_preimage_mul_eq
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open IsDedekindDomain NumberField MeasureTheory AutomorphicForm

theorem LanglandsTunnell.CubicInduction.measure_unipotentEntry_preimage_mul_eq (v : HeightOneSpectrum (𝓞 ℚ)) :
    letI := localGLBorel ℚ v
    ∀ (μN : Measure ↥(unipotentGL2Hom (R := v.adicCompletion ℚ)).range) [μN.IsHaarMeasure] (u : (v.adicCompletion ℚ)ˣ),
      μN ((fun y : ↥(unipotentGL2Hom (R := v.adicCompletion ℚ)).range =>
            ((y : GL (Fin 2) (v.adicCompletion ℚ)) : Matrix (Fin 2) (Fin 2) (v.adicCompletion ℚ)) 0 1) ⁻¹'
          ((fun z => ((u⁻¹ : (v.adicCompletion ℚ)ˣ) : v.adicCompletion ℚ) * z) ⁻¹'
            {z : v.adicCompletion ℚ | Valued.v z ≤ 1})) =
        (LanglandsTunnell.TateLocal.modulus ((u : (v.adicCompletion ℚ)ˣ) : v.adicCompletion ℚ) : ENNReal) *
          μN ((fun y : ↥(unipotentGL2Hom (R := v.adicCompletion ℚ)).range =>
            ((y : GL (Fin 2) (v.adicCompletion ℚ)) : Matrix (Fin 2) (Fin 2) (v.adicCompletion ℚ)) 0 1) ⁻¹'
            {z : v.adicCompletion ℚ | Valued.v z ≤ 1}) := by p2m_exact_reverting @_root_.P2MW.S_LanglandsTunnell_CubicInduction_measure_unipotentEntry_preimage_mul_eq.solution
