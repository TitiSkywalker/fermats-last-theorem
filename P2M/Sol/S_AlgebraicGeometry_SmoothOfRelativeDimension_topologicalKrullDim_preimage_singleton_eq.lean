module

public import Mathlib
public import P2M.Sol.S_AlgebraicGeometry_SmoothOfRelativeDimension_le_topologicalKrullDim
public import P2M.Sol.S_AlgebraicGeometry_SmoothOfRelativeDimension_topologicalKrullDim_le
public import P2M.Util

set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_AlgebraicGeometry_SmoothOfRelativeDimension_topologicalKrullDim_preimage_singleton_eq

set_option autoImplicit false

universe u

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry

theorem solution
    {X Y : Scheme.{u}} (f : X ⟶ Y) (n : ℕ) [SmoothOfRelativeDimension n f]
    (y : ↥Y) (hy : (f.base ⁻¹' {y}).Nonempty) :
    topologicalKrullDim ↥(f.base ⁻¹' {y}) = n := by
  haveI := smoothOfRelativeDimension_isStableUnderBaseChange (n := n)
  haveI : SmoothOfRelativeDimension n (f.fiberToSpecResidueField y) :=
    MorphismProperty.pullback_snd (P := @SmoothOfRelativeDimension n) f (Y.fromSpecResidueField y) inferInstance
  have hne : Nonempty ↥(f.fiber y) := by
    obtain ⟨x, hx⟩ := hy
    exact ⟨(f.fiberHomeo y).symm ⟨x, hx⟩⟩
  have h1 : (n : WithBot ℕ∞) ≤ topologicalKrullDim ↥(f.fiber y) :=
    AlgebraicGeometry.SmoothOfRelativeDimension.le_topologicalKrullDim
      (K := ↑(Y.residueField y)) (f.fiberToSpecResidueField y) n
  have h2 : topologicalKrullDim ↥(f.fiber y) ≤ n :=
    AlgebraicGeometry.SmoothOfRelativeDimension.topologicalKrullDim_le
      (K := ↑(Y.residueField y)) (f.fiberToSpecResidueField y) n
  have h3 : topologicalKrullDim ↥(f.fiber y) = topologicalKrullDim ↥(f.base ⁻¹' {y}) :=
    IsHomeomorph.topologicalKrullDim_eq _ (f.fiberHomeo y).isHomeomorph
  rw [← h3]
  exact le_antisymm h2 h1

end S_AlgebraicGeometry_SmoothOfRelativeDimension_topologicalKrullDim_preimage_singleton_eq
end P2MW
end

-- merged from Theorems/Thm_AlgebraicGeometry_SmoothOfRelativeDimension_topologicalKrullDim_preimage_singleton_eq.lean
section
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false

universe u

open CategoryTheory AlgebraicGeometry

theorem AlgebraicGeometry.SmoothOfRelativeDimension.topologicalKrullDim_preimage_singleton_eq
    {X Y : Scheme.{u}} (f : X ⟶ Y) (n : ℕ) [SmoothOfRelativeDimension n f]
    (y : ↥Y) (hy : (f.base ⁻¹' {y}).Nonempty) :
    topologicalKrullDim ↥(f.base ⁻¹' {y}) = n := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_SmoothOfRelativeDimension_topologicalKrullDim_preimage_singleton_eq.solution

end
