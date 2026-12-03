import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Quaternion
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
import Mathlib.GroupTheory.Nilpotent
import Mathlib.LinearAlgebra.RootSystem.Defs
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib
import P2M.Sol.S_Matrix_det_eq_zero_of_isIdempotentElem_of_trace_eq_one
namespace P2MW.S_Matrix_exists_mulVec_eq_and_isUnit_det_of_isIdempotentElem_of_trace_eq_one

set_option autoImplicit false

universe u

theorem solution {A : Type u} [CommRing A] [IsLocalRing A]
    {e : Matrix (Fin 2) (Fin 2) A} (he : e * e = e) (htr : e.trace = 1) :
    ∃ u w : Fin 2 → A, IsUnit (Matrix.of (fun i j => ![u, w] j i)).det ∧
      e.mulVec u = u ∧ e.mulVec w = 0 := by
  have hdet : e.det = 0 := Matrix.det_eq_zero_of_isIdempotentElem_of_trace_eq_one he htr
  have hdet' : e 0 0 * e 1 1 - e 0 1 * e 1 0 = 0 := by rw [← Matrix.det_fin_two]; exact hdet
  have htr' : e 0 0 + e 1 1 = 1 := by rw [← Matrix.trace_fin_two]; exact htr

  have hee : ∀ i j, (e * e) i j = e i j := fun i j => by rw [he]

  rcases IsLocalRing.isUnit_or_isUnit_of_add_one htr' with h00 | h11
  ·
    refine ⟨fun i => e i 0, fun i => (1 - e) i 1, ?_, ?_, ?_⟩
    · have : (Matrix.of (fun i j => ![(fun i => e i 0), (fun i => (1 - e) i 1)] j i)).det = e 0 0 := by
        rw [Matrix.det_fin_two]
        simp [Matrix.of_apply, Matrix.sub_apply, Matrix.one_apply]
        linear_combination (-1 : A) * hdet'
      rw [this]; exact h00
    · ext i
      have := hee i 0
      simp only [Matrix.mul_apply, Fin.sum_univ_two] at this
      simp [Matrix.mulVec, dotProduct, Fin.sum_univ_two, this]
    · ext i
      have h := hee i 1
      simp only [Matrix.mul_apply, Fin.sum_univ_two] at h
      simp [Matrix.mulVec, dotProduct, Fin.sum_univ_two, Matrix.sub_apply, Matrix.one_apply, mul_sub]
      fin_cases i <;> simp at h ⊢ <;> linear_combination (-1 : A) * h
  ·
    refine ⟨fun i => e i 1, fun i => (1 - e) i 0, ?_, ?_, ?_⟩
    · have : (Matrix.of (fun i j => ![(fun i => e i 1), (fun i => (1 - e) i 0)] j i)).det = - e 1 1 := by
        rw [Matrix.det_fin_two]
        simp [Matrix.of_apply, Matrix.sub_apply, Matrix.one_apply]
        linear_combination hdet'
      rw [this]; exact h11.neg
    · ext i
      have := hee i 1
      simp only [Matrix.mul_apply, Fin.sum_univ_two] at this
      simp [Matrix.mulVec, dotProduct, Fin.sum_univ_two, this]
    · ext i
      have h := hee i 0
      simp only [Matrix.mul_apply, Fin.sum_univ_two] at h
      simp [Matrix.mulVec, dotProduct, Fin.sum_univ_two, Matrix.sub_apply, Matrix.one_apply, mul_sub]
      fin_cases i <;> simp at h ⊢ <;> linear_combination (-1 : A) * h
