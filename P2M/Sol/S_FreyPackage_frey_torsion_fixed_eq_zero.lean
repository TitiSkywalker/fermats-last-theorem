import Theorems.Thm_WeierstrassCurve_Affine_Point_exists_baseChange_eq_of_forall_smul_eq
import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Limits.Shapes.ConcreteCategory
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Data.FinEnum
import Mathlib.FieldTheory.PurelyInseparable.Exponent
import Mathlib.GroupTheory.IsPerfect
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Theorems.Thm_FreyPackage_freyCurve_rational_p_torsion_eq_zero
namespace P2MW.S_FreyPackage_frey_torsion_fixed_eq_zero

open WeierstrassCurve WeierstrassCurve.Affine WeierstrassCurve.Affine.Point

theorem solution (P : FreyPackage) (x : Submodule.torsionBy ℤ (P.freyCurve⁄(AlgebraicClosure ℚ)).Point P.p)
    (hx : ∀ σ : (AlgebraicClosure ℚ) ≃ₐ[ℚ] (AlgebraicClosure ℚ), σ • x = x) : x = 0 := by
  classical

  haveI hG : IsGalois ℚ (AlgebraicClosure ℚ) := by
    have h : @IsGalois ℚ _ (AlgebraicClosure ℚ) _ (AlgebraicClosure.instAlgebra ℚ) := inferInstance
    exact h
  have hx' : ∀ σ : (AlgebraicClosure ℚ) ≃ₐ[ℚ] (AlgebraicClosure ℚ),
      σ • (x : (P.freyCurve⁄(AlgebraicClosure ℚ)).Point) = x := fun σ =>
    congrArg Subtype.val (hx σ)
  obtain ⟨y, hy⟩ := Point.exists_baseChange_eq_of_forall_smul_eq P.freyCurve
    (x : (P.freyCurve⁄(AlgebraicClosure ℚ)).Point) hx'
  have hpx : (P.p : ℤ) • (x : (P.freyCurve⁄(AlgebraicClosure ℚ)).Point) = 0 :=
    (Submodule.mem_torsionBy_iff _ _).mp x.2
  have hpy : P.p • y = 0 := by
    apply Point.map_injective (Algebra.ofId ℚ (AlgebraicClosure ℚ))
    rw [map_nsmul, _root_.map_zero]
    change P.p • (Point.baseChange ℚ (AlgebraicClosure ℚ) y) = 0
    rw [hy, ← natCast_zsmul]
    exact hpx
  have hy0 : y = 0 := P.freyCurve_rational_p_torsion_eq_zero y hpy
  apply Subtype.ext
  change (x : (P.freyCurve⁄(AlgebraicClosure ℚ)).Point) = 0
  rw [← hy, hy0, _root_.map_zero]
