module
public import Mathlib
public import Definitions.Def_TwoChartCech_GluedLines
public import Theorems.Thm_TwoChartCech_exists_linearEquiv_gluedLinesM0_of_invertible
public import Theorems.Thm_TwoChartCech_exists_linearEquiv_gluedLinesM1_of_invertible
public import Theorems.Thm_LaurentPolynomial_isUnit_iff_exists_C_mul_T
public import Theorems.Thm_Module_Invertible_of_ringEquiv
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_TwoChartCech_exists_linearEquiv_gluedLinesSections_of_invertible

set_option autoImplicit false
set_option synthInstance.maxHeartbeats 800000
set_option maxHeartbeats 3200000

p2m_open "TwoChartCech P2MW.S_TwoChartCech_exists_linearEquiv_gluedLinesSections_of_invertible.TwoChartCech LaurentPolynomial"
open scoped TensorProduct

universe u

noncomputable section

namespace TwoChartCech
p2m_export "TwoChartCech" "levalUnit polyPart invPolyPart gluedLinesOverlap gluedLinesCover GluedCond GluedCond.zero GluedCond.mul gluedLinesM01 gluedLinesM0 gluedLinesM1 gluedLinesSections Cover Sections exists_linearEquiv_gluedLinesM0_of_invertible exists_linearEquiv_gluedLinesM1_of_invertible"
p2m_open "TwoChartCech"
namespace GluedLinesModel

variable {k : Type u} [Field k] {s : ℕ}

variable (a b : Fin s → kˣ) (ha : Function.Injective a) (hb : Function.Injective b)

section BaseChange

abbrev A0s (k : Type u) [Field k] {s : ℕ} (a b : Fin s → kˣ) : Subalgebra k (k[T;T⁻¹] × k[T;T⁻¹]) :=
  gluedLinesOverlap k a b ⊓ (polyPart k).prod (polyPart k)
abbrev A01s (k : Type u) [Field k] {s : ℕ} (a b : Fin s → kˣ) : Subalgebra k (k[T;T⁻¹] × k[T;T⁻¹]) :=
  gluedLinesOverlap k a b

@[reducible] def algebraA0A01 : Algebra ↥(A0s k a b) ↥(A01s k a b) :=
  (Subalgebra.inclusion (inf_le_left : A0s k a b ≤ A01s k a b)).toRingHom.toAlgebra

attribute [local instance] algebraA0A01

scoped instance isScalarTower_A0_A01_amb :
    IsScalarTower ↥(A0s k a b) ↥(A01s k a b) (k[T;T⁻¹] × k[T;T⁻¹]) :=
  ⟨fun r t v => show ((r : k[T;T⁻¹] × k[T;T⁻¹]) * (t : k[T;T⁻¹] × k[T;T⁻¹])) * v =
      (r : k[T;T⁻¹] × k[T;T⁻¹]) * ((t : k[T;T⁻¹] × k[T;T⁻¹]) * v) from mul_assoc _ _ _⟩

end BaseChange

section Hom

end Hom

section BaseChange1

abbrev A1s (k : Type u) [Field k] {s : ℕ} (a b : Fin s → kˣ) : Subalgebra k (k[T;T⁻¹] × k[T;T⁻¹]) :=
  gluedLinesOverlap k a b ⊓ (invPolyPart k).prod (invPolyPart k)

@[reducible] def algebraA1A01 : Algebra ↥(A1s k a b) ↥(A01s k a b) :=
  (Subalgebra.inclusion (inf_le_left : A1s k a b ≤ A01s k a b)).toRingHom.toAlgebra

attribute [local instance] algebraA1A01

scoped instance isScalarTower_A1_A01_amb :
    IsScalarTower ↥(A1s k a b) ↥(A01s k a b) (k[T;T⁻¹] × k[T;T⁻¹]) :=
  ⟨fun r t v => show ((r : k[T;T⁻¹] × k[T;T⁻¹]) * (t : k[T;T⁻¹] × k[T;T⁻¹])) * v =
      (r : k[T;T⁻¹] × k[T;T⁻¹]) * ((t : k[T;T⁻¹] × k[T;T⁻¹]) * v) from mul_assoc _ _ _⟩

end BaseChange1

end GluedLinesModel
p2m_reactivate "P2MW.S_TwoChartCech_exists_linearEquiv_gluedLinesSections_of_invertible.TwoChartCech.GluedLinesModel"
end TwoChartCech
p2m_reactivate "P2MW.S_TwoChartCech_exists_linearEquiv_gluedLinesSections_of_invertible.TwoChartCech.GluedLinesModel P2MW.S_TwoChartCech_exists_linearEquiv_gluedLinesSections_of_invertible.TwoChartCech"

end
p2m_reactivate "P2MW.S_TwoChartCech_exists_linearEquiv_gluedLinesSections_of_invertible.TwoChartCech.GluedLinesModel P2MW.S_TwoChartCech_exists_linearEquiv_gluedLinesSections_of_invertible.TwoChartCech"

