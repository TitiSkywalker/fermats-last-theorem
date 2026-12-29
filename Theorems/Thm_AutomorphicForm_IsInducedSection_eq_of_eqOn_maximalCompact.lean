module
public import Definitions.Def_AutomorphicForm_ProductionPinsGeneral
public import Definitions.Def_AutomorphicForm_InducedSection
public import Definitions.Def_AutomorphicForm_RowIsometryInvariance
public import Definitions.Def_AutomorphicForm_PeterssonIntegral
public import Mathlib.MeasureTheory.Group.FundamentalDomain
public import P2M.Util
public import P2M.Sol.S_AutomorphicForm_IsInducedSection_eq_of_eqOn_maximalCompact
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
attribute [-simp] LocalGL2.coe_localRepSome LocalGL2.coe_diagPi LocalGL2.coe_localRepInf LocalGL2.coe_localRepSome_inv LocalGL2.coe_unipotentInt LocalGL2.coe_weylInt LocalGL2.coe_diagPi_inv LocalGL2.transposeGL_val LocalGL2.transposeGL_one LocalGL2.swapUnit_val

set_option autoImplicit false

open MeasureTheory NumberField NumberField.AdelicHaar NumberField.AdelicLevel NumberField.AdelicBox NumberField.TateGlobal
open AutomorphicForm AutomorphicForm.WindowedSiegel AutomorphicForm.SiegelCovering IsDedekindDomain

attribute [local instance] NumberField.AdelicHaar.glBorel NumberField.AdelicHaar.borelSpace_glBorel

theorem AutomorphicForm.IsInducedSection.eq_of_eqOn_maximalCompact
    (K : Type) [Field K] [NumberField K]
    (χ₁ χ₂ : (AdeleRing (𝓞 K) K)ˣ →* ℂˣ) (φ φ' : AdelicGL2 (𝓞 K) K → ℂ)
    (hφ : IsInducedSection (𝓞 K) K χ₁ χ₂ φ) (hφ' : IsInducedSection (𝓞 K) K χ₁ χ₂ φ')
    (h : ∀ k : AdelicGL2 (𝓞 K) K, glFin (𝓞 K) K k ∈ finiteIntegralGL2 (𝓞 K) K →
      (∀ w : InfinitePlace K, IsRowIsometry (archComponent K w (glArch (𝓞 K) K k))) → φ k = φ' k) :
    φ = φ' := by p2m_exact_reverting @_root_.P2MW.S_AutomorphicForm_IsInducedSection_eq_of_eqOn_maximalCompact.solution
