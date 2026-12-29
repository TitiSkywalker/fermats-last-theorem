module
public import Definitions.Def_AutomorphicForm_CentreCutSiegelSet
public import P2M.Util
public import P2M.Sol.S_AutomorphicForm_exists_iUnion_centreCutSiegelSet_mem_nhds
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open NumberField NumberField.AdelicLevel NumberField.AdelicVolume AutomorphicForm AutomorphicForm.WindowedSiegel
open scoped Topology

theorem AutomorphicForm.exists_iUnion_centreCutSiegelSet_mem_nhds (F : Type) [Field F] [NumberField F] (g : AdelicGL2 (𝓞 F) F) :
    ∃ (c u d₁ d₂ : ℝ) (T : Finset (AdelicGL2 (𝓞 F) F)), 0 < c ∧ 0 < d₁ ∧
      (⋃ x ∈ T, (· * x) '' centreCutSiegelSet F c u d₁ d₂) ∈ 𝓝 g := by p2m_exact_reverting @_root_.P2MW.S_AutomorphicForm_exists_iUnion_centreCutSiegelSet_mem_nhds.solution
