module
public import Mathlib
public import Definitions.Def_GaloisRep_AdZero
public import Definitions.Def_GroupCohomology_TangentSpace
public import Definitions.Def_ExtEndgame_ProductionDatum
public import Definitions.Def_GaloisRep_LocalFlatClasses
public import Definitions.Def_HopfAlgebra_CartierDual
public import P2M.Util
public import P2M.Sol.S_ResidualGaloisRep_nonempty_localFlatClassesAd_linearEquiv_of_dualTwist
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open CategoryTheory groupCohomology TrivSqZeroExt ExtCitation

theorem ResidualGaloisRep.nonempty_localFlatClassesAd_linearEquiv_of_dualTwist
    {k : Type} [Field k] [Finite k] (p : ℕ) [Fact p.Prime] (hp2 : p ≠ 2) [CharP k p]
    [Algebra ℤ_[p] (ZMod p)] (hker : RingHom.ker (algebraMap ℤ_[p] (ZMod p)) = Ideal.span {(p : ℤ_[p])})
    (ρbar : ResidualGaloisRep k)
    (ρbar' : ResidualGaloisRep k) (η : ρbar'.V ≃ₗ[k] Module.Dual k ρbar.V)
    (hη : ∀ (g : AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ) (w : ρbar'.V),
      η (ρbar'.ρ g w) =
        (ZMod.castHom (dvd_refl p) k ((cycloChar p g : (ZMod p)ˣ) : ZMod p)) • ((η w) ∘ₗ (ρbar.ρ g⁻¹))) :
    Nonempty ((ρbar.localFlatClassesAd p) ≃ₗ[k] (ρbar'.localFlatClassesAd p)) := by p2m_exact_reverting @_root_.P2MW.S_ResidualGaloisRep_nonempty_localFlatClassesAd_linearEquiv_of_dualTwist.solution
