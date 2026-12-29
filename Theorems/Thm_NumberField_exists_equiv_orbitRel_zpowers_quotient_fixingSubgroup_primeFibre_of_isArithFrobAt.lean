module
public import Mathlib.NumberTheory.RamificationInertia.HilbertTheory
public import Mathlib.RingTheory.Frobenius
public import Mathlib.FieldTheory.Normal.Closure
public import Mathlib.GroupTheory.Perm.Sign
public import Definitions.Def_LanglandsTunnell_RankinSelbergEuler
public import P2M.Util
public import P2M.Sol.S_NumberField_exists_equiv_orbitRel_zpowers_quotient_fixingSubgroup_primeFibre_of_isArithFrobAt
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open IsDedekindDomain NumberField LanglandsTunnell.RankinSelberg
open scoped Pointwise

theorem NumberField.exists_equiv_orbitRel_zpowers_quotient_fixingSubgroup_primeFibre_of_isArithFrobAt
    (E L : Type) [Field E] [NumberField E] [Field L] [NumberField L] [Algebra E L] [IsGalois E L]
    (K : IntermediateField E L)
    (v : HeightOneSpectrum (𝓞 E)) (hv : Ideal.ramificationIdxIn v.asIdeal (𝓞 L) = 1)
    (Q : HeightOneSpectrum (𝓞 L)) (hQ : Q.under (𝓞 E) = v)
    (σ : L ≃ₐ[E] L) (hσ : IsArithFrobAt (𝓞 E) σ Q.asIdeal) :
    ∃ e : MulAction.orbitRel.Quotient (Subgroup.zpowers σ) ((L ≃ₐ[E] L) ⧸ K.fixingSubgroup) ≃ primeFibre E K v,
      ∀ x : (L ≃ₐ[E] L) ⧸ K.fixingSubgroup,
        Nat.card (MulAction.orbit (Subgroup.zpowers σ) x) =
          v.asIdeal.inertiaDeg' ((e (Quotient.mk _ x) : HeightOneSpectrum (𝓞 K)).asIdeal) := by p2m_exact_reverting @_root_.P2MW.S_NumberField_exists_equiv_orbitRel_zpowers_quotient_fixingSubgroup_primeFibre_of_isArithFrobAt.solution
