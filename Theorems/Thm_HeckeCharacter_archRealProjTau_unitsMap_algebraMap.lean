module
public import Definitions.Def_LanglandsTunnell_ArtinCoreCTM
public import P2M.Util
public import P2M.Sol.S_HeckeCharacter_archRealProjTau_unitsMap_algebraMap
public import Mathlib
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open NumberField IsDedekindDomain Deep.NTSupply HeckeCharacter LanglandsTunnell.P2.Artin
open scoped nonZeroDivisors

theorem HeckeCharacter.archRealProjTau_unitsMap_algebraMap
    (K : Type*) [Field K] [NumberField K] (τ : K →+* ℝ) (α : Kˣ) :
    archRealProjTau K τ (Units.map (algebraMap K (AdeleRing (𝓞 K) K) : K →* AdeleRing (𝓞 K) K) α) = τ α := by p2m_exact_reverting @_root_.P2MW.S_HeckeCharacter_archRealProjTau_unitsMap_algebraMap.solution
