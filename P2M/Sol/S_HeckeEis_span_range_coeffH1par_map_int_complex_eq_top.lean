module
public import Mathlib
public import Definitions.Def_HeckeEis_BinaryFormRep
public import Definitions.Def_Gamma0CoeffCohomology
public import Theorems.Thm_HeckeEis_exists_basis_coeffH1par_int_complex
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_HeckeEis_span_range_coeffH1par_map_int_complex_eq_top

set_option autoImplicit false

namespace HeckeEis
p2m_export "HeckeEis" "BinaryForm binaryFormRepSL coeffParabolicCocycles coeffH1par coeffH1parMk exists_basis_coeffH1par_int_complex"
namespace C2Cor
p2m_open "HeckeEis"

theorem span_eq_top_of_bases {A B : Type*} [AddCommGroup A] [AddCommGroup B] [Module ℂ B] {t : ℕ}
    (b : Module.Basis (Fin t) ℤ A) (c : Module.Basis (Fin t) ℂ B) (Φ : A →+ B) (h : ∀ i, c i = Φ (b i)) :
    Submodule.span ℂ (Set.range Φ) = ⊤ := by
  classical
  rw [eq_top_iff]
  intro X _
  rw [← c.sum_repr X]
  exact Submodule.sum_mem _ fun i _ => Submodule.smul_mem _ _ (Submodule.subset_span ⟨b i, (h i).symm⟩)

end HeckeEis.C2Cor

open scoped MatrixGroups in

theorem solution (n N : ℕ) [NeZero N]
    (Φ : HeckeEis.coeffH1par ((HeckeEis.binaryFormRepSL ℤ n).comp (CongruenceSubgroup.Gamma0 N).subtype) →+ HeckeEis.coeffH1par ((HeckeEis.binaryFormRepSL ℂ n).comp (CongruenceSubgroup.Gamma0 N).subtype))
    (hΦ : ∀ z : ↥(HeckeEis.coeffParabolicCocycles ((HeckeEis.binaryFormRepSL ℤ n).comp (CongruenceSubgroup.Gamma0 N).subtype)),
      ∃ w : ↥(HeckeEis.coeffParabolicCocycles ((HeckeEis.binaryFormRepSL ℂ n).comp (CongruenceSubgroup.Gamma0 N).subtype)),
        (∀ g : CongruenceSubgroup.Gamma0 N, ((w : CongruenceSubgroup.Gamma0 N → ↥(HeckeEis.BinaryForm ℂ n)) g : MvPolynomial (Fin 2) ℂ)
            = MvPolynomial.map (Int.castRingHom ℂ)
                (((z : CongruenceSubgroup.Gamma0 N → ↥(HeckeEis.BinaryForm ℤ n)) g : MvPolynomial (Fin 2) ℤ))) ∧
        Φ (HeckeEis.coeffH1parMk _ z) = HeckeEis.coeffH1parMk _ w) :
    Submodule.span ℂ (Set.range Φ) = ⊤ := by
  obtain ⟨t, b, c, h⟩ := HeckeEis.exists_basis_coeffH1par_int_complex n N Φ hΦ
  exact HeckeEis.C2Cor.span_eq_top_of_bases b c Φ h

