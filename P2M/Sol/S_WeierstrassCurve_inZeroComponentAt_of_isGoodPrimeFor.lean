module
public import Definitions.Def_FLTPrelim_Modularity
public import Definitions.Def_FLTPrelim_Ramification
public import Definitions.Def_EllipticCurve_ZeroComponentAt
public import Theorems.Thm_WeierstrassCurve_nonsingular_residue_of_isGoodPrimeFor
public import Theorems.Thm_WeierstrassCurve_mem_valuationSubring_of_equation
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_WeierstrassCurve_inZeroComponentAt_of_isGoodPrimeFor

set_option autoImplicit false

open WeierstrassCurve WeierstrassCurve.Affine WeierstrassCurve.Affine.Point

theorem solution (W : WeierstrassCurve ℤ) {ℓ : ℕ} (hℓ : ℓ.Prime) (hgood : W.IsGoodPrimeFor ℓ) (A : ValuationSubring (AlgebraicClosure ℚ)) (hA : A.LiesOverPrime ℓ) (P : ((W.map (Int.castRingHom ℚ))⁄(AlgebraicClosure ℚ)).Point) : W.InZeroComponentAt A P := by
  rcases P with _ | ⟨x, y, h⟩
  · exact Or.inl rfl
  · by_cases hx : x ∈ A
    · have hy : y ∈ A := WeierstrassCurve.mem_valuationSubring_of_equation W A h.left hx
      exact Or.inr ⟨x, y, h, rfl, Or.inr ⟨hx, hy,
        WeierstrassCurve.nonsingular_residue_of_isGoodPrimeFor W hℓ hgood A hA h.left hx hy⟩⟩
    · exact Or.inr ⟨x, y, h, rfl, Or.inl hx⟩
