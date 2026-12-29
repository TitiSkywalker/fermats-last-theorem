module
public import Mathlib
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section

set_option autoImplicit false
set_option maxHeartbeats 1600000
set_option synthInstance.maxHeartbeats 600000

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry RingHom

noncomputable section

universe u

namespace AlgebraicGeometry

namespace KwSmoothIrredRelDimConstantEngine

section SchemeLevel

variable {X Y : Scheme.{u}}

theorem kw_exists_relDim_appLE_top_of_relDim
    (g : X ⟶ Y) [IsAffine Y] (n : ℕ) [hg : SmoothOfRelativeDimension n g] (x : X) :
    ∃ (V : X.Opens) (_ : IsAffineOpen V), x ∈ V ∧
      (g.appLE ⊤ V le_top).hom.IsStandardSmoothOfRelativeDimension n := by
  obtain ⟨_, ⟨V₀, hV₀, rfl⟩, hxV₀, -⟩ :=
    X.isBasis_affineOpens.exists_subset_of_mem_open (Set.mem_univ x) isOpen_univ
  have hloc : RingHom.Locally (RingHom.IsStandardSmoothOfRelativeDimension n)
      (g.appLE ⊤ V₀ le_top).hom :=
    HasRingHomProperty.appLE (@SmoothOfRelativeDimension n) g hg
      ⟨⊤, isAffineOpen_top Y⟩ ⟨V₀, hV₀⟩ le_top
  obtain ⟨T, hTspan, hT⟩ := hloc
  have hcov : V₀ ≤ ⨆ t : T, X.basicOpen (t : Γ(X, V₀)) :=
    (hV₀.self_le_iSup_basicOpen_iff).mpr hTspan
  obtain ⟨t, hxt⟩ : ∃ t : T, x ∈ X.basicOpen (t : Γ(X, V₀)) := by
    have := hcov hxV₀
    simpa [TopologicalSpace.Opens.mem_iSup] using this
  refine ⟨X.basicOpen (t : Γ(X, V₀)), hV₀.basicOpen _, hxt, ?_⟩
  haveI := hV₀.isLocalization_basicOpen (t : Γ(X, V₀))
  have hfac : g.appLE ⊤ V₀ le_top ≫ X.presheaf.map (homOfLE (X.basicOpen_le _)).op
      = g.appLE ⊤ (X.basicOpen (t : Γ(X, V₀))) le_top := g.appLE_map _ _
  rw [← hfac, CommRingCat.hom_comp]
  have hres := isStandardSmoothOfRelativeDimension_respectsIso.left _
    (IsLocalization.algEquiv (.powers (t : Γ(X, V₀))) (Localization.Away (t : Γ(X, V₀)))
      Γ(X, X.basicOpen (t : Γ(X, V₀)))).toRingEquiv (hT t t.2)
  convert hres using 2
  rw [← RingHom.comp_assoc]; congr 1
  exact ((IsLocalization.algEquiv (.powers (t : Γ(X, V₀))) (Localization.Away (t : Γ(X, V₀)))
    Γ(X, X.basicOpen (t : Γ(X, V₀)))).toAlgHom.comp_algebraMap).symm

theorem kw_appLE_top_opensImage {W : X.Opens} {g : X ⟶ Y} [IsAffine Y]
    {V : (W : Scheme.{u}).Opens} {n : ℕ}
    (h : ((W.ι ≫ g).appLE ⊤ V le_top).hom.IsStandardSmoothOfRelativeDimension n) :
    (g.appLE ⊤ (W.ι ''ᵁ V) le_top).hom.IsStandardSmoothOfRelativeDimension n := by
  have hle : V ≤ W.ι ⁻¹ᵁ (W.ι ''ᵁ V) := (Scheme.Hom.preimage_image_eq W.ι V).ge
  have hcomp : g.appLE ⊤ (W.ι ''ᵁ V) le_top ≫ W.ι.appLE (W.ι ''ᵁ V) V hle
      = (W.ι ≫ g).appLE ⊤ V le_top := Scheme.Hom.appLE_comp_appLE _ _ _ _ _ _ _
  haveI hiso : IsIso (W.ι.appLE (W.ι ''ᵁ V) V hle) := by
    have heq : W.ι.appLE (W.ι ''ᵁ V) V hle
        = W.ι.app (W.ι ''ᵁ V) ≫
          (W : Scheme.{u}).presheaf.map
            (eqToHom (Scheme.Hom.preimage_image_eq W.ι V).symm).op := by
      simp only [Scheme.Hom.appLE]; congr 1
    rw [heq]; exact IsIso.comp_isIso
  have heq2 : g.appLE ⊤ (W.ι ''ᵁ V) le_top
      = (W.ι ≫ g).appLE ⊤ V le_top ≫ inv (W.ι.appLE (W.ι ''ᵁ V) V hle) := by
    rw [← hcomp, Category.assoc, IsIso.hom_inv_id, Category.comp_id]
  rw [heq2, CommRingCat.hom_comp]
  exact isStandardSmoothOfRelativeDimension_respectsIso.left _
    (asIso (W.ι.appLE (W.ι ''ᵁ V) V hle)).symm.commRingCatIsoToRingEquiv h

end SchemeLevel

end KwSmoothIrredRelDimConstantEngine

end AlgebraicGeometry

namespace AlgebraicGeometry.KwSmoothIrredRelDimConstantEngine

end AlgebraicGeometry.KwSmoothIrredRelDimConstantEngine

end

