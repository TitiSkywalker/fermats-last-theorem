module
public import Mathlib
public import Definitions.Def_AutomorphicForm_ArchWeightCharTransport
public import P2M.Util
public import P2M.Sol.S_AutomorphicForm_exists_eq_archWeightCharReal_of_hasArchCharacterAt_of_continuous
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open NumberField AutomorphicForm AutomorphicForm.WindowedSiegel NumberField.InfinitePlace
  NumberField.InfinitePlace.Completion

theorem AutomorphicForm.exists_eq_archWeightCharReal_of_hasArchCharacterAt_of_continuous
    (F : Type) [Field F] [NumberField F] (w : InfinitePlace F) (hw : w.IsReal)
    (χ : rowIsometrySubgroup₀ ℝ →* ℂˣ) (φ : AdelicGL2 (𝓞 F) F → ℂ) (hφ : Continuous φ)
    (hφ0 : ∃ g : AdelicGL2 (𝓞 F) F, φ g ≠ 0)
    (hχ : HasArchCharacterAt₀ F w
      (χ.comp (rowIsometrySubgroup₀Map (ringEquivRealOfIsReal hw) (norm_ringEquivRealOfIsReal hw)))
      φ) :
    ∃ n : ℤ, χ = archWeightCharℝ n := by p2m_exact_reverting @_root_.P2MW.S_AutomorphicForm_exists_eq_archWeightCharReal_of_hasArchCharacterAt_of_continuous.solution
