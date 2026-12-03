import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.LinearAlgebra.TensorProduct.Graded.External
import Mathlib.RepresentationTheory.Rep.Basic
import Mathlib.RingTheory.PicardGroup
import Mathlib
import Definitions.Def_Deformations_MatrixRepresentation
import Definitions.Def_Representation_AbsolutelyIrreducible
import Theorems.Thm_Representation_span_range_eq_top_of_isIrreducible
import P2M.Sol.S_Representation_span_range_baseChange_eq_top_iff
namespace P2MW.S_Representation_span_range_eq_top_of_isAbsolutelyIrreducible_matrix

open scoped TensorProduct

universe u

theorem solution
    {n : Type} [Fintype n] [DecidableEq n] {G : Type u} [Group G] {k : Type u} [Field k]
    (ρ : G →* GL n k) [Representation.IsAbsolutelyIrreducible.{u} (Deformation.matrixRepresentation ρ)] :
    Submodule.span k (Set.range fun g => (ρ g).val) = ⊤ := by
  classical
  set σ : Representation k G (n → k) := Deformation.matrixRepresentation ρ with hσ
  let K := AlgebraicClosure k

  haveI : (Representation.baseChange K σ).IsIrreducible :=
    Representation.IsAbsolutelyIrreducible.absolutelyIrreducible K inferInstance inferInstance

  have hK : Submodule.span K (Set.range fun g => (σ g).baseChange K) = ⊤ := by
    have := Representation.span_range_eq_top_of_isIrreducible (Representation.baseChange K σ)
    exact this

  have hk : Submodule.span k (Set.range ⇑σ) = ⊤ :=
    (Representation.span_range_baseChange_eq_top_iff (K := K) σ).mp hK

  have hrange : Set.range ⇑σ = Matrix.toLin' '' Set.range fun g => (ρ g).val := by
    rw [← Set.range_comp]
    refine congrArg Set.range (funext fun g => ?_)
    simp [hσ, Deformation.matrixRepresentation_apply, Matrix.toLin'_apply']
  set e : Matrix n n k ≃ₗ[k] ((n → k) →ₗ[k] (n → k)) := Matrix.toLin' with he
  have h2 : Submodule.map e.toLinearMap (Submodule.span k (Set.range fun g => (ρ g).val)) = ⊤ := by
    rw [Submodule.map_span, LinearEquiv.coe_toLinearMap, ← hrange]
    exact hk
  have hinj : Function.Injective e.toLinearMap := e.injective
  rw [← Submodule.comap_map_eq_of_injective hinj (Submodule.span k (Set.range fun g => (ρ g).val)), h2,
    Submodule.comap_top]
