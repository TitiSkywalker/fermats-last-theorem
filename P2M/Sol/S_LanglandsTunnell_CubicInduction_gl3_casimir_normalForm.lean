import Mathlib.Algebra.Category.MonCat.FilteredColimits
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Analysis.CStarAlgebra.Classes
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
import Mathlib.GroupTheory.Nilpotent
import Mathlib.LinearAlgebra.RootSystem.Defs
import Mathlib.MeasureTheory.Function.Holder
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.PiTensorProduct
import Mathlib.RingTheory.WittVector.IsPoly
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib
import Definitions.Def_AutomorphicForm_HeckeEigensystem
import P2M.Util

namespace P2MW.S_LanglandsTunnell_CubicInduction_gl3_casimir_normalForm

set_option autoImplicit false

open IsDedekindDomain NumberField AutomorphicForm

theorem solution
    {A : Type*} [Ring A] [Algebra ℂ A] (e : Fin 3 → Fin 3 → A)
    (he : ∀ i j k l : Fin 3,
      e i j * e k l - e k l * e i j = (if j = k then e i l else 0) - (if l = i then e k j else 0)) :
    (∑ i : Fin 3, ∑ j : Fin 3, e i j * e j i =
      (e 0 0 * e 0 0 + e 1 1 * e 1 1 + e 2 2 * e 2 2 - 2 • e 0 0 + 2 • e 2 2) +
        (e 0 1 * (2 • e 1 0) + e 0 2 * (2 • e 2 0) + e 1 2 * (2 • e 2 1))) ∧
    (∑ i : Fin 3, ∑ j : Fin 3, ∑ k : Fin 3, e i j * (e j k * e k i) =
      (e 0 0 * e 0 0 * e 0 0 + e 1 1 * e 1 1 * e 1 1 + e 2 2 * e 2 2 * e 2 2
        - 2 • (e 0 0 * e 0 0) + e 1 1 * e 1 1 + 4 • (e 2 2 * e 2 2)
        - (e 0 0 * e 1 1 + e 0 0 * e 2 2 + e 1 1 * e 2 2)
        - 2 • e 0 0 - 2 • e 1 1 + 4 • e 2 2) +
      (e 0 1 * (3 • (e 0 0 * e 1 0 + e 1 1 * e 1 0 + e 1 2 * e 2 0)) +
        e 0 2 * (3 • (e 0 0 * e 2 0 + e 1 0 * e 2 1 + e 2 0 + e 2 2 * e 2 0)) +
        e 1 2 * (3 • (e 1 1 * e 2 1 + 2 • e 2 1 + e 2 2 * e 2 1)))) := by
  have r1001 : (e 1 0 * e 0 1 - e 0 1 * e 1 0 - (e 1 1 - e 0 0)) = 0 := by
    have h := he 1 0 0 1
    rw [sub_eq_zero]
    simpa using h
  have r2002 : (e 2 0 * e 0 2 - e 0 2 * e 2 0 - (e 2 2 - e 0 0)) = 0 := by
    have h := he 2 0 0 2
    rw [sub_eq_zero]
    simpa using h
  have r2112 : (e 2 1 * e 1 2 - e 1 2 * e 2 1 - (e 2 2 - e 1 1)) = 0 := by
    have h := he 2 1 1 2
    rw [sub_eq_zero]
    simpa using h
  have r0001 : (e 0 0 * e 0 1 - e 0 1 * e 0 0 - (e 0 1)) = 0 := by
    have h := he 0 0 0 1
    rw [sub_eq_zero]
    simpa using h
  have r0002 : (e 0 0 * e 0 2 - e 0 2 * e 0 0 - (e 0 2)) = 0 := by
    have h := he 0 0 0 2
    rw [sub_eq_zero]
    simpa using h
  have r1000 : (e 1 0 * e 0 0 - e 0 0 * e 1 0 - (e 1 0)) = 0 := by
    have h := he 1 0 0 0
    rw [sub_eq_zero]
    simpa using h
  have r2000 : (e 2 0 * e 0 0 - e 0 0 * e 2 0 - (e 2 0)) = 0 := by
    have h := he 2 0 0 0
    rw [sub_eq_zero]
    simpa using h
  have r2110 : (e 2 1 * e 1 0 - e 1 0 * e 2 1 - (e 2 0)) = 0 := by
    have h := he 2 1 1 0
    rw [sub_eq_zero]
    simpa using h
  have r1002 : (e 1 0 * e 0 2 - e 0 2 * e 1 0 - (e 1 2)) = 0 := by
    have h := he 1 0 0 2
    rw [sub_eq_zero]
    simpa using h
  have r1112 : (e 1 1 * e 1 2 - e 1 2 * e 1 1 - (e 1 2)) = 0 := by
    have h := he 1 1 1 2
    rw [sub_eq_zero]
    simpa using h
  have r2001 : (e 2 0 * e 0 1 - e 0 1 * e 2 0 - (e 2 1)) = 0 := by
    have h := he 2 0 0 1
    rw [sub_eq_zero]
    simpa using h
  have r2111 : (e 2 1 * e 1 1 - e 1 1 * e 2 1 - (e 2 1)) = 0 := by
    have h := he 2 1 1 1
    rw [sub_eq_zero]
    simpa using h
  have r1011 : (e 1 0 * e 1 1 - e 1 1 * e 1 0 - (-e 1 0)) = 0 := by
    have h := he 1 0 1 1
    rw [sub_eq_zero]
    simpa using h
  have r1101 : (e 1 1 * e 0 1 - e 0 1 * e 1 1 - (-e 0 1)) = 0 := by
    have h := he 1 1 0 1
    rw [sub_eq_zero]
    simpa using h
  have r1100 : (e 1 1 * e 0 0 - e 0 0 * e 1 1 - (0)) = 0 := by
    have h := he 1 1 0 0
    rw [sub_eq_zero]
    simpa using h
  have r1201 : (e 1 2 * e 0 1 - e 0 1 * e 1 2 - (-e 0 2)) = 0 := by
    have h := he 1 2 0 1
    rw [sub_eq_zero]
    simpa using h
  have r2012 : (e 2 0 * e 1 2 - e 1 2 * e 2 0 - (-e 1 0)) = 0 := by
    have h := he 2 0 1 2
    rw [sub_eq_zero]
    simpa using h
  have r2022 : (e 2 0 * e 2 2 - e 2 2 * e 2 0 - (-e 2 0)) = 0 := by
    have h := he 2 0 2 2
    rw [sub_eq_zero]
    simpa using h
  have r2102 : (e 2 1 * e 0 2 - e 0 2 * e 2 1 - (-e 0 1)) = 0 := by
    have h := he 2 1 0 2
    rw [sub_eq_zero]
    simpa using h
  have r2122 : (e 2 1 * e 2 2 - e 2 2 * e 2 1 - (-e 2 1)) = 0 := by
    have h := he 2 1 2 2
    rw [sub_eq_zero]
    simpa using h
  have r2202 : (e 2 2 * e 0 2 - e 0 2 * e 2 2 - (-e 0 2)) = 0 := by
    have h := he 2 2 0 2
    rw [sub_eq_zero]
    simpa using h
  have r2200 : (e 2 2 * e 0 0 - e 0 0 * e 2 2 - (0)) = 0 := by
    have h := he 2 2 0 0
    rw [sub_eq_zero]
    simpa using h
  have r2212 : (e 2 2 * e 1 2 - e 1 2 * e 2 2 - (-e 1 2)) = 0 := by
    have h := he 2 2 1 2
    rw [sub_eq_zero]
    simpa using h
  have r2211 : (e 2 2 * e 1 1 - e 1 1 * e 2 2 - (0)) = 0 := by
    have h := he 2 2 1 1
    rw [sub_eq_zero]
    simpa using h
  constructor
  · have key : (∑ i : Fin 3, ∑ j : Fin 3, e i j * e j i) - ((e 0 0 * e 0 0 + e 1 1 * e 1 1 + e 2 2 * e 2 2 - 2 • e 0 0 + 2 • e 2 2) + (e 0 1 * (2 • e 1 0) + e 0 2 * (2 • e 2 0) + e 1 2 * (2 • e 2 1))) =
        ((e 1 0 * e 0 1 - e 0 1 * e 1 0 - (e 1 1 - e 0 0))) + ((e 2 0 * e 0 2 - e 0 2 * e 2 0 - (e 2 2 - e 0 0))) + ((e 2 1 * e 1 2 - e 1 2 * e 2 1 - (e 2 2 - e 1 1))) := by
      simp only [Fin.sum_univ_three, Fin.isValue, nsmul_eq_mul, Nat.cast_ofNat]
      noncomm_ring
    rw [r1001, r2002, r2112] at key
    rw [← sub_eq_zero, key]
    simp
  · have key : (∑ i : Fin 3, ∑ j : Fin 3, ∑ k : Fin 3, e i j * (e j k * e k i)) - ((e 0 0 * e 0 0 * e 0 0 + e 1 1 * e 1 1 * e 1 1 + e 2 2 * e 2 2 * e 2 2 - 2 • (e 0 0 * e 0 0) + e 1 1 * e 1 1 + 4 • (e 2 2 * e 2 2) - (e 0 0 * e 1 1 + e 0 0 * e 2 2 + e 1 1 * e 2 2) - 2 • e 0 0 - 2 • e 1 1 + 4 • e 2 2) + (e 0 1 * (3 • (e 0 0 * e 1 0 + e 1 1 * e 1 0 + e 1 2 * e 2 0)) + e 0 2 * (3 • (e 0 0 * e 2 0 + e 1 0 * e 2 1 + e 2 0 + e 2 2 * e 2 0)) + e 1 2 * (3 • (e 1 1 * e 2 1 + 2 • e 2 1 + e 2 2 * e 2 1)))) =
        2 * ((e 0 0 * e 0 1 - e 0 1 * e 0 0 - (e 0 1)) * e 1 0) + 2 * ((e 0 0 * e 0 2 - e 0 2 * e 0 0 - (e 0 2)) * e 2 0) + (e 0 1 * (e 1 0 * e 0 0 - e 0 0 * e 1 0 - (e 1 0))) + (e 0 2 * (e 2 0 * e 0 0 - e 0 0 * e 2 0 - (e 2 0))) + (e 0 2 * (e 2 1 * e 1 0 - e 1 0 * e 2 1 - (e 2 0))) + ((e 1 0 * e 0 0 - e 0 0 * e 1 0 - (e 1 0)) * e 0 1) + ((e 1 0 * e 0 1 - e 0 1 * e 1 0 - (e 1 1 - e 0 0)) * e 1 1) + 2 * ((e 1 0 * e 0 2 - e 0 2 * e 1 0 - (e 1 2)) * e 2 1) + (e 1 1 * (e 1 0 * e 0 1 - e 0 1 * e 1 0 - (e 1 1 - e 0 0))) + 2 * ((e 1 1 * e 1 2 - e 1 2 * e 1 1 - (e 1 2)) * e 2 1) + (e 1 2 * (e 2 0 * e 0 1 - e 0 1 * e 2 0 - (e 2 1))) + (e 1 2 * (e 2 1 * e 1 1 - e 1 1 * e 2 1 - (e 2 1))) + ((e 2 0 * e 0 0 - e 0 0 * e 2 0 - (e 2 0)) * e 0 2) + ((e 2 0 * e 0 1 - e 0 1 * e 2 0 - (e 2 1)) * e 1 2) + ((e 2 0 * e 0 2 - e 0 2 * e 2 0 - (e 2 2 - e 0 0)) * e 2 2) + ((e 2 1 * e 1 0 - e 1 0 * e 2 1 - (e 2 0)) * e 0 2) + ((e 2 1 * e 1 1 - e 1 1 * e 2 1 - (e 2 1)) * e 1 2) + ((e 2 1 * e 1 2 - e 1 2 * e 2 1 - (e 2 2 - e 1 1)) * e 2 2) + (e 2 2 * (e 2 0 * e 0 2 - e 0 2 * e 2 0 - (e 2 2 - e 0 0))) + (e 2 2 * (e 2 1 * e 1 2 - e 1 2 * e 2 1 - (e 2 2 - e 1 1))) + (e 0 0 * (e 1 0 * e 0 1 - e 0 1 * e 1 0 - (e 1 1 - e 0 0))) + (e 0 1 * (e 1 0 * e 1 1 - e 1 1 * e 1 0 - (-e 1 0))) + ((e 1 1 * e 0 1 - e 0 1 * e 1 1 - (-e 0 1)) * e 1 0) - ((e 1 1 * e 0 0 - e 0 0 * e 1 1 - (0))) + ((e 1 2 * e 0 1 - e 0 1 * e 1 2 - (-e 0 2)) * e 2 0) + (e 0 0 * (e 2 0 * e 0 2 - e 0 2 * e 2 0 - (e 2 2 - e 0 0))) + 2 * ((e 2 0 * e 0 2 - e 0 2 * e 2 0 - (e 2 2 - e 0 0))) + (e 0 1 * (e 2 0 * e 1 2 - e 1 2 * e 2 0 - (-e 1 0))) + 2 * ((e 2 1 * e 1 2 - e 1 2 * e 2 1 - (e 2 2 - e 1 1))) + (e 0 2 * (e 2 0 * e 2 2 - e 2 2 * e 2 0 - (-e 2 0))) + (e 1 0 * (e 2 1 * e 0 2 - e 0 2 * e 2 1 - (-e 0 1))) + (e 1 1 * (e 2 1 * e 1 2 - e 1 2 * e 2 1 - (e 2 2 - e 1 1))) + (e 1 2 * (e 2 1 * e 2 2 - e 2 2 * e 2 1 - (-e 2 1))) + ((e 2 2 * e 0 2 - e 0 2 * e 2 2 - (-e 0 2)) * e 2 0) - ((e 2 2 * e 0 0 - e 0 0 * e 2 2 - (0))) + ((e 2 2 * e 1 2 - e 1 2 * e 2 2 - (-e 1 2)) * e 2 1) - ((e 2 2 * e 1 1 - e 1 1 * e 2 2 - (0))) := by
      simp only [Fin.sum_univ_three, Fin.isValue, nsmul_eq_mul, Nat.cast_ofNat]
      noncomm_ring
    rw [r1001, r2002, r2112, r0001, r0002, r1000, r2000, r2110, r1002, r1112, r2001, r2111, r1011, r1101, r1100, r1201, r2012, r2022, r2102, r2122, r2202, r2200, r2212, r2211] at key
    rw [← sub_eq_zero, key]
    simp

end S_LanglandsTunnell_CubicInduction_gl3_casimir_normalForm
end P2MW

-- merged from Theorems/Thm_LanglandsTunnell_CubicInduction_gl3_casimir_normalForm.lean
section
set_option autoImplicit false

open IsDedekindDomain NumberField AutomorphicForm

theorem LanglandsTunnell.CubicInduction.gl3_casimir_normalForm
    {A : Type*} [Ring A] [Algebra ℂ A] (e : Fin 3 → Fin 3 → A)
    (he : ∀ i j k l : Fin 3,
      e i j * e k l - e k l * e i j = (if j = k then e i l else 0) - (if l = i then e k j else 0)) :
    (∑ i : Fin 3, ∑ j : Fin 3, e i j * e j i =
      (e 0 0 * e 0 0 + e 1 1 * e 1 1 + e 2 2 * e 2 2 - 2 • e 0 0 + 2 • e 2 2) +
        (e 0 1 * (2 • e 1 0) + e 0 2 * (2 • e 2 0) + e 1 2 * (2 • e 2 1))) ∧
    (∑ i : Fin 3, ∑ j : Fin 3, ∑ k : Fin 3, e i j * (e j k * e k i) =
      (e 0 0 * e 0 0 * e 0 0 + e 1 1 * e 1 1 * e 1 1 + e 2 2 * e 2 2 * e 2 2
        - 2 • (e 0 0 * e 0 0) + e 1 1 * e 1 1 + 4 • (e 2 2 * e 2 2)
        - (e 0 0 * e 1 1 + e 0 0 * e 2 2 + e 1 1 * e 2 2)
        - 2 • e 0 0 - 2 • e 1 1 + 4 • e 2 2) +
      (e 0 1 * (3 • (e 0 0 * e 1 0 + e 1 1 * e 1 0 + e 1 2 * e 2 0)) +
        e 0 2 * (3 • (e 0 0 * e 2 0 + e 1 0 * e 2 1 + e 2 0 + e 2 2 * e 2 0)) +
        e 1 2 * (3 • (e 1 1 * e 2 1 + 2 • e 2 1 + e 2 2 * e 2 1)))) := by p2m_exact_reverting @_root_.P2MW.S_LanglandsTunnell_CubicInduction_gl3_casimir_normalForm.solution

end
