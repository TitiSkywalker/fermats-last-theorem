module
public import Definitions.Def_ModularCurve_ShimuraCovering
public import Definitions.Def_ModularCurve_GeometricBaseChange
public import P2M.Util
public import P2M.Sol.S_ModularCurve_laurentBaseChange_deck_galois_package
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
set_option autoImplicit false
open ModularCurve AlgebraicCurve
theorem ModularCurve.laurentBaseChange_deck_galois_package
    (L : Type*) [Field L] [Algebra ℚ L] [Algebra.IsAlgebraic ℚ L]
    {F₀ F₁ : IntermediateField ℚ (LaurentSeries ℚ)} (h : F₀ ≤ F₁)
    {Γ : Type*} [Group Γ] [Finite Γ] (δ : Γ →* (F₁ ≃ₐ[ℚ] F₁))
    (hfix : ∀ (g : Γ) (x : F₁), (x : LaurentSeries ℚ) ∈ F₀ → δ g x = x)
    (hgal : ∀ x : F₁, (∀ g : Γ, δ g x = x) → (x : LaurentSeries ℚ) ∈ F₀) :
    (inclusionBar L h).fieldRange
        = IntermediateField.fixedField ((geomAut L F₁).comp δ).range ∧
      FiniteAlong L (inclusionBar L h) ∧
      finrankAlong L (inclusionBar L h) = Nat.card ((geomAut L F₁).comp δ).range := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_laurentBaseChange_deck_galois_package.solution
