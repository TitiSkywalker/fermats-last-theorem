module

public import Mathlib
public import P2M.Sol.S_Matrix_GeneralLinearGroup_modularCharacter_fin_two_eq_one
public import Mathlib.MeasureTheory.Measure.Haar.Unique
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Defs
public import Mathlib.Topology.Instances.Matrix
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_Matrix_GeneralLinearGroup_isMulRightInvariant_of_isHaarMeasure_fin_two

set_option autoImplicit false

open MeasureTheory MeasureTheory.Measure

namespace SolGL2HaarUnimodular

theorem map_mul_right_eq_self
    {F : Type*} [Field F] [TopologicalSpace F] [IsTopologicalRing F]
    [LocallyCompactSpace (GL (Fin 2) F)] [SecondCountableTopology (GL (Fin 2) F)]
    [MeasurableSpace (GL (Fin 2) F)] [BorelSpace (GL (Fin 2) F)]
    (μ : Measure (GL (Fin 2) F)) [μ.IsHaarMeasure] (g : GL (Fin 2) F) :
    Measure.map (· * g) μ = μ := by

  rw [isMulLeftInvariant_eq_smul (Measure.map (· * g) μ) μ,
    ← modularCharacterFun_eq_haarScalarFactor μ g]
  have hΔ : modularCharacterFun g = 1 :=
    Matrix.GeneralLinearGroup.modularCharacter_fin_two_eq_one g
  rw [hΔ, one_smul]

end SolGL2HaarUnimodular

theorem solution
    {F : Type*} [Field F] [CharZero F] [TopologicalSpace F] [IsTopologicalRing F]
    [LocallyCompactSpace (GL (Fin 2) F)] [SecondCountableTopology (GL (Fin 2) F)]
    [MeasurableSpace (GL (Fin 2) F)] [BorelSpace (GL (Fin 2) F)]
    (μ : Measure (GL (Fin 2) F)) [μ.IsHaarMeasure] :
    μ.IsMulRightInvariant :=
  ⟨fun g => SolGL2HaarUnimodular.map_mul_right_eq_self μ g⟩

end S_Matrix_GeneralLinearGroup_isMulRightInvariant_of_isHaarMeasure_fin_two
end P2MW
end

-- merged from Theorems/Thm_Matrix_GeneralLinearGroup_isMulRightInvariant_of_isHaarMeasure_fin_two.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

open MeasureTheory Matrix

theorem Matrix.GeneralLinearGroup.isMulRightInvariant_of_isHaarMeasure_fin_two
    {F : Type*} [Field F] [CharZero F] [TopologicalSpace F] [IsTopologicalRing F]
    [LocallyCompactSpace (GL (Fin 2) F)] [SecondCountableTopology (GL (Fin 2) F)]
    [MeasurableSpace (GL (Fin 2) F)] [BorelSpace (GL (Fin 2) F)]
    (μ : Measure (GL (Fin 2) F)) [μ.IsHaarMeasure] :
    μ.IsMulRightInvariant := by p2m_exact_reverting @_root_.P2MW.S_Matrix_GeneralLinearGroup_isMulRightInvariant_of_isHaarMeasure_fin_two.solution

end
