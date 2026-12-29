module
public import Mathlib
public import Definitions.Def_AlgebraicCurve_SemistableModel
public import P2M.Util
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_AlgebraicGeometry_mem_smoothLocus_of_forall_mem_localRing_eq_algebraMap_mul_of_perfectField

set_option autoImplicit false

p2m_open "CategoryTheory AlgebraicGeometry P2MW.S_AlgebraicGeometry_mem_smoothLocus_of_forall_mem_localRing_eq_algebraMap_mul_of_perfectField.AlgebraicGeometry IsLocalRing AlgebraicCurve TensorProduct"

noncomputable section

namespace AlgebraicGeometry
p2m_export "AlgebraicGeometry" "Spec.map_comp Spec.map_apply Scheme.Hom Spec IsIntegral Spec.map Scheme.toSpecΓ_naturality Scheme Flat Spec.structureSheaf isAffineOpen_top Scheme.toSpecΓ_apply toSpecΓ_SpecMap_ΓSpecIso_inv IsAffineOpen LocallyOfFinitePresentation Scheme.Hom.germ_stalkMap toSpecΓ Scheme.Hom.comp_apply Scheme.Hom.appLE geometrically Scheme.ΓSpecIso"
namespace GenSmoothCritAux
p2m_open "AlgebraicGeometry"

section Algebra

variable {R : Type*} [CommRing R] [IsLocalRing R]
variable {S : Type*} [CommRing S] [IsLocalRing S] [Algebra R S]

end Algebra

universe u

end AlgebraicGeometry.GenSmoothCritAux

end
