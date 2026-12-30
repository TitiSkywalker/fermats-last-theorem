module
public import Mathlib
public import Definitions.Def_ModularCurve_WeierstrassLevelCarrier
public import Definitions.Def_ModularCurve_WeierstrassGamma0Sqf
public import Definitions.Def_AlgebraicCurve_SymmetricPower
public import Definitions.Def_ModularCurve_JqCoeff
public import Definitions.Def_WeierstrassCurve_DrinfeldLevelFunctor
public import P2M.Util
public import P2M.Sol.S_WeierstrassCurve_IsTwoKernel_exists_moduleFinite_represents
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

universe u

open Polynomial

theorem WeierstrassCurve.IsTwoKernel.exists_moduleFinite_represents
    {B : Type u} [CommRing B] (W : WeierstrassCurve B) (h2 : IsUnit ((2 : ℕ) : B)) :
    ∃ (C : Type u) (_ : CommRing C) (_ : Algebra B C) (_ : Module.Finite B C) (hᵤ : Polynomial C)
      (_ : (W.map (algebraMap B C)).IsTwoKernel hᵤ),
      ∀ (T : Type u) [CommRing T] (φ : B →+* T) (h : Polynomial T),
        (W.map φ).IsTwoKernel h ↔
          ∃! ψ : C →+* T, ψ.comp (algebraMap B C) = φ ∧ hᵤ.map ψ = h := by p2m_exact_reverting @_root_.P2MW.S_WeierstrassCurve_IsTwoKernel_exists_moduleFinite_represents.solution
