module
public import Definitions.Def_LanglandsTunnell_CubicInduction_SlabL2Cusp
public import P2M.Util
public import P2M.Sol.S_LanglandsTunnell_CubicInduction_SlabL2_continuousLinearMap_eq_of_forall_toL2_eq
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open Matrix IsDedekindDomain NumberField AutomorphicForm MeasureTheory

theorem LanglandsTunnell.CubicInduction.SlabL2.continuousLinearMap_eq_of_forall_toL2_eq
    (ω : (AdeleRing (𝓞 ℚ) ℚ)ˣ →* ℂˣ) (a b : ℝ) (Φ₀ : Set (AdelicGL 3 (𝓞 ℚ) ℚ))
    {E : Type*} [AddCommGroup E] [Module ℂ E] [TopologicalSpace E] [T2Space E]
    (T T' : ↥(cuspidalSubspace ω a b Φ₀) →L[ℂ] E)
    (_h : ∀ (F : AdelicGL 3 (𝓞 ℚ) ℚ → ℂ) (hF : F ∈ cuspFunctions ω a b Φ₀),
      T ⟨toL2 ω a b Φ₀ ⟨F, hF.1⟩, toL2_mem_cuspidalSubspace_of_mem_cuspFunctions ω a b Φ₀ hF⟩ =
        T' ⟨toL2 ω a b Φ₀ ⟨F, hF.1⟩, toL2_mem_cuspidalSubspace_of_mem_cuspFunctions ω a b Φ₀ hF⟩) :
    T = T' := by p2m_exact_reverting @_root_.P2MW.S_LanglandsTunnell_CubicInduction_SlabL2_continuousLinearMap_eq_of_forall_toL2_eq.solution
