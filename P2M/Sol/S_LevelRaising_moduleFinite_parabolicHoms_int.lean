module
public import Definitions.Def_ModularCurve_PeriodMap
public import Mathlib.LinearAlgebra.Matrix.FixedDetMatrices
public import Mathlib.GroupTheory.Schreier
public import Mathlib.RingTheory.Finiteness.Basic
public import Mathlib.RingTheory.Noetherian.Basic
public import Mathlib.NumberTheory.ModularForms.CongruenceSubgroups
public import P2M.Util
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_LevelRaising_moduleFinite_parabolicHoms_int

set_option Elab.async false
set_option Elab.async true
set_option autoImplicit false

open scoped MatrixGroups

namespace LevelRaisingAux
namespace FiniteSupply

private scoped instance instGroupFG_SL2Z : Group.FG SL(2, ℤ) :=
  Group.fg_iff.mpr ⟨{ModularGroup.S, ModularGroup.T}, SpecialLinearGroup.SL2Z_generators,
    Set.toFinite _⟩

private scoped instance instGroupFG_Gamma0 (M : ℕ) [NeZero M] : Group.FG (CongruenceSubgroup.Gamma0 M) :=
  inferInstance

section
variable {G : Type*} [Group G]

private def evalOn (S : Set G) : (Additive G →+ ℤ) →ₗ[ℤ] (S → ℤ) where
  toFun f s := f (Additive.ofMul (s : G))
  map_add' _ _ := rfl
  map_smul' _ _ := rfl

private theorem evalOn_injective {S : Set G} (hS : Subgroup.closure S = ⊤) :
    Function.Injective (evalOn S) := by
  intro f g hfg
  have h : AddMonoidHom.toMultiplicativeRight f = AddMonoidHom.toMultiplicativeRight g := by
    refine MonoidHom.eq_of_eqOn_dense hS fun s hs => ?_
    have := congr_fun hfg ⟨s, hs⟩
    simp only [evalOn, LinearMap.coe_mk, AddHom.coe_mk] at this
    simp only [AddMonoidHom.toMultiplicativeRight_apply_apply, this]
  exact AddMonoidHom.toMultiplicativeRight.injective h

private scoped instance moduleFinite_addChar_int [Group.FG G] : Module.Finite ℤ (Additive G →+ ℤ) := by
  obtain ⟨S, hS, hSfin⟩ := Group.fg_iff.mp ‹Group.FG G›
  haveI : Finite S := hSfin
  exact Module.Finite.of_injective (evalOn S) (evalOn_injective hS)

end

private scoped instance moduleFinite_parabolicHoms (M : ℕ) [NeZero M] :
    Module.Finite ℤ (ModularCurve.Period.parabolicHoms ℤ (CongruenceSubgroup.Gamma0 M) ℤ) :=
  haveI : IsNoetherian ℤ (Additive (CongruenceSubgroup.Gamma0 M) →+ ℤ) := isNoetherian_of_isNoetherianRing_of_finite ℤ _
  Module.Finite.of_injective (ModularCurve.Period.parabolicHoms ℤ (CongruenceSubgroup.Gamma0 M) ℤ).subtype
    (Submodule.injective_subtype _)

end LevelRaisingAux.FiniteSupply
p2m_reactivate "P2MW.S_LevelRaising_moduleFinite_parabolicHoms_int.LevelRaisingAux P2MW.S_LevelRaising_moduleFinite_parabolicHoms_int.LevelRaisingAux.FiniteSupply"
p2m_reactivate "P2MW.S_LevelRaising_moduleFinite_parabolicHoms_int.LevelRaisingAux"

theorem solution (M : ℕ) [NeZero M] :
    Module.Finite ℤ (ModularCurve.Period.parabolicHoms ℤ (CongruenceSubgroup.Gamma0 M) ℤ) :=
  LevelRaisingAux.FiniteSupply.moduleFinite_parabolicHoms M

