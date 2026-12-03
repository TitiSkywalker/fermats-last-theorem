import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.AlgebraicGeometry.Morphisms.FinitePresentation
import Mathlib.AlgebraicGeometry.Morphisms.Flat
import Mathlib.AlgebraicGeometry.Morphisms.Proper
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.FiberedCategory.BasedCategory
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Quiver.ReflQuiver
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.Tactic.Linarith.NNRealPreprocessor
import Mathlib.Tactic.NormNum.Irrational
import Mathlib.Tactic.NormNum.IsCoprime
import Mathlib.Tactic.NormNum.IsSquare
import Mathlib.Tactic.NormNum.LegendreSymbol
import Mathlib.Tactic.NormNum.ModEq
import Mathlib.Tactic.NormNum.NatFib
import Mathlib.Tactic.NormNum.NatLog
import Mathlib.Tactic.NormNum.NatSqrt
import Mathlib.Tactic.NormNum.Ordinal
import Mathlib.Tactic.NormNum.Parity
import Mathlib.Tactic.NormNum.Prime
import Mathlib.Tactic.NormNum.RealSqrt
import Mathlib.Topology.Category.Compactum
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Ring.Under.Limits
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.Morphisms.Finite
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.FiberedCategory.HomLift
import Mathlib.CategoryTheory.Monad.Types
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Category.PartOrd
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.RingHom.FaithfullyFlat
import Mathlib.RingTheory.RingHom.FinitePresentation
import Mathlib.RingTheory.Spectrum.Prime.Chevalley
import Mathlib.Topology.Category.Profinite.Basic
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_AlgebraicGeometry_exists_mem_and_isIso_pullbackMap_opens_of_forall_exists_isIso_morphismRestrict

set_option autoImplicit false
open CategoryTheory CategoryTheory.Limits AlgebraicGeometry

namespace K63H2

theorem exists_mem_and_preimage_le_of_isClosedMap {X Y : Scheme.{0}} (q : X ⟶ Y)
    (hq : IsClosedMap q.base) (y : Y) (W : X.Opens) (hW : ∀ x : X, q.base x = y → x ∈ W) :
    ∃ V : Y.Opens, y ∈ V ∧ q ⁻¹ᵁ V ≤ W := by
  refine ⟨⟨(q.base '' (W : Set X)ᶜ)ᶜ, (hq _ W.isOpen.isClosed_compl).isOpen_compl⟩, ?_, ?_⟩
  · rintro ⟨x, hx, hxy⟩
    exact hx (hW x hxy)
  · intro x hx
    by_contra hxW
    exact hx ⟨x, hxW, rfl⟩

theorem isPullback_fst_map_fst {X Y Z W : Scheme.{0}} (p : Z ⟶ Y) (q : X ⟶ Y) (h : Z ⟶ X)
    (w : h ≫ q = p) (g : W ⟶ Y) :
    IsPullback (pullback.fst p g)
      (pullback.map p g q g h (𝟙 _) (𝟙 _)
        (by rw [Category.comp_id, w]) (by rw [Category.comp_id, Category.id_comp]))
      h (pullback.fst q g) := by
  refine IsPullback.of_bot (v₂₁ := pullback.snd q g) (v₂₂ := q) (h₃₁ := g) ?_ ?_
    (IsPullback.of_hasPullback q g)
  · have e1 : pullback.map p g q g h (𝟙 _) (𝟙 _)
          (by rw [Category.comp_id, w]) (by rw [Category.comp_id, Category.id_comp]) ≫ pullback.snd q g =
        pullback.snd p g := by rw [pullback.lift_snd, Category.comp_id]
    rw [e1, w]
    exact IsPullback.of_hasPullback p g
  · rw [pullback.lift_fst]

end K63H2

theorem solution
    {X Y Z : Scheme.{0}} (p : Z ⟶ Y) (q : X ⟶ Y) (h : Z ⟶ X) (w : h ≫ q = p)
    [IsProper p] [Flat p] [LocallyOfFinitePresentation p]
    [IsProper q] [Flat q] [LocallyOfFinitePresentation q]
    (y : Y) (hD : ∀ x : X, q.base x = y → ∃ D : X.Opens, x ∈ D ∧ IsIso (h ∣_ D)) :
    ∃ V : Y.Opens, y ∈ V ∧
      IsIso (pullback.map p V.ι q V.ι h (𝟙 _) (𝟙 _)
          (by rw [Category.comp_id, w]) (by rw [Category.comp_id, Category.id_comp])) := by
  classical

  choose D hxD hDi using fun x : {x : X // q.base x = y} => hD x.1 x.2
  let W : X.Opens := ⨆ x : {x : X // q.base x = y}, D x
  have hW : ∀ x : X, q.base x = y → x ∈ W := fun x hx =>
    TopologicalSpace.Opens.mem_iSup.mpr ⟨⟨x, hx⟩, hxD ⟨x, hx⟩⟩

  obtain ⟨V, hyV, hVW⟩ := K63H2.exists_mem_and_preimage_le_of_isClosedMap q q.isClosedMap y W hW
  refine ⟨V, hyV, ?_⟩

  set hV := pullback.map p V.ι q V.ι h (𝟙 _) (𝟙 _)
      (by rw [Category.comp_id, w]) (by rw [Category.comp_id, Category.id_comp]) with hhV
  let E : {x : X // q.base x = y} → (pullback q V.ι).Opens := fun x => pullback.fst q V.ι ⁻¹ᵁ D x
  have hcover : ⨆ x, E x = ⊤ := by
    refine top_unique fun z _ => ?_
    rw [TopologicalSpace.Opens.mem_iSup]
    have hz : pullback.fst q V.ι z ∈ W := by
      apply hVW
      show q.base (pullback.fst q V.ι z) ∈ V
      rw [← Scheme.Hom.comp_apply, pullback.condition, Scheme.Hom.comp_apply]
      exact (pullback.snd q V.ι z).2
    obtain ⟨x, hx⟩ := TopologicalSpace.Opens.mem_iSup.mp hz
    exact ⟨x, hx⟩
  rw [← MorphismProperty.isomorphisms.iff]
  refine IsZariskiLocalAtTarget.of_iSup_eq_top (P := MorphismProperty.isomorphisms Scheme) E hcover fun x => ?_

  have sq2 : IsPullback (pullback.fst p V.ι) hV h (pullback.fst q V.ι) := by
    rw [hhV]; exact K63H2.isPullback_fst_map_fst p q h w V.ι
  have big : IsPullback (hV ∣_ E x) ((hV ⁻¹ᵁ E x).ι ≫ pullback.fst p V.ι) ((E x).ι ≫ pullback.fst q V.ι) h :=
    (isPullback_morphismRestrict hV (E x)).paste_vert sq2.flip
  have hsubE : Set.range ((E x).ι ≫ pullback.fst q V.ι).base ⊆ Set.range (D x).ι.base := by
    rintro _ ⟨z, rfl⟩
    rw [Scheme.Opens.range_ι]
    exact z.2
  let u : ((E x : (pullback q V.ι).Opens) : Scheme.{0}) ⟶ (D x : X.Opens) :=
    IsOpenImmersion.lift (D x).ι ((E x).ι ≫ pullback.fst q V.ι) hsubE
  have hu : u ≫ (D x).ι = (E x).ι ≫ pullback.fst q V.ι := IsOpenImmersion.lift_fac _ _ _
  have hsubF : Set.range ((hV ⁻¹ᵁ E x).ι ≫ pullback.fst p V.ι).base ⊆ Set.range (h ⁻¹ᵁ D x).ι.base := by
    rintro _ ⟨z, rfl⟩
    rw [Scheme.Opens.range_ι]
    show h.base (((hV ⁻¹ᵁ E x).ι ≫ pullback.fst p V.ι).base z) ∈ D x
    have key : ((hV ⁻¹ᵁ E x).ι ≫ pullback.fst p V.ι) ≫ h = (hV ∣_ E x) ≫ (E x).ι ≫ pullback.fst q V.ι :=
      big.w.symm
    rw [← Scheme.Hom.comp_apply, key, Scheme.Hom.comp_apply, Scheme.Hom.comp_apply]
    exact ((hV ∣_ E x).base z).2
  let f' : ((hV ⁻¹ᵁ E x : (pullback p V.ι).Opens) : Scheme.{0}) ⟶ (h ⁻¹ᵁ D x : Z.Opens) :=
    IsOpenImmersion.lift (h ⁻¹ᵁ D x).ι ((hV ⁻¹ᵁ E x).ι ≫ pullback.fst p V.ι) hsubF
  have hf' : f' ≫ (h ⁻¹ᵁ D x).ι = (hV ⁻¹ᵁ E x).ι ≫ pullback.fst p V.ι := IsOpenImmersion.lift_fac _ _ _
  have sq : IsPullback f' (hV ∣_ E x) (h ∣_ D x) u := by
    refine IsPullback.of_right (h₁₂ := (h ⁻¹ᵁ D x).ι) (v₁₃ := h) (h₂₂ := (D x).ι) ?_ ?_
      (isPullback_morphismRestrict h (D x)).flip
    · rw [hf', hu]; exact big.flip
    · have hVfst : hV ≫ pullback.fst q V.ι = pullback.fst p V.ι ≫ h := by rw [hhV, pullback.lift_fst]
      rw [← cancel_mono (D x).ι, Category.assoc, morphismRestrict_ι, ← Category.assoc, hf', Category.assoc,
        Category.assoc, hu, ← Category.assoc (hV ∣_ E x), morphismRestrict_ι, Category.assoc, hVfst]
  haveI := hDi x
  exact MorphismProperty.of_isPullback (P := MorphismProperty.isomorphisms Scheme) sq
    ((MorphismProperty.isomorphisms.iff _).mpr inferInstance)

end S_AlgebraicGeometry_exists_mem_and_isIso_pullbackMap_opens_of_forall_exists_isIso_morphismRestrict
end P2MW

-- merged from Theorems/Thm_AlgebraicGeometry_exists_mem_and_isIso_pullbackMap_opens_of_forall_exists_isIso_morphismRestrict.lean
section
set_option autoImplicit false
open CategoryTheory CategoryTheory.Limits AlgebraicGeometry

theorem AlgebraicGeometry.exists_mem_and_isIso_pullbackMap_opens_of_forall_exists_isIso_morphismRestrict
    {X Y Z : Scheme.{0}} (p : Z ⟶ Y) (q : X ⟶ Y) (h : Z ⟶ X) (w : h ≫ q = p)
    [IsProper p] [Flat p] [LocallyOfFinitePresentation p]
    [IsProper q] [Flat q] [LocallyOfFinitePresentation q]
    (y : Y) (hD : ∀ x : X, q.base x = y → ∃ D : X.Opens, x ∈ D ∧ IsIso (h ∣_ D)) :
    ∃ V : Y.Opens, y ∈ V ∧
      IsIso (pullback.map p V.ι q V.ι h (𝟙 _) (𝟙 _)
          (by rw [Category.comp_id, w]) (by rw [Category.comp_id, Category.id_comp])) := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_exists_mem_and_isIso_pullbackMap_opens_of_forall_exists_isIso_morphismRestrict.solution

end
