import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.AlgebraicGeometry.PullbackCarrier
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.FiberedCategory.BasedCategory
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Basic
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Quiver.ReflQuiver
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.RingTheory.LittleWedderburn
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
import Mathlib.Topology.Category.TopCat.GrothendieckTopology
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Ring.LinearAlgebra
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.ResidueField
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.FiberedCategory.HomLift
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Types.Basic
import Mathlib.CategoryTheory.Sites.Canonical
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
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
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.Topology.Category.TopCat.ULift
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_AlgebraicGeometry_exists_comp_openInclusion_eq_openInclusion_comp_of_local_lift

set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry

universe u

theorem CAux.surjective_specMap {R S : Type u} [CommRing R] [CommRing S] (f : R →+* S)
    (hf : Function.Surjective f) (hnil : ∀ x ∈ RingHom.ker f, IsNilpotent x) :
    Surjective (Spec.map (CommRingCat.ofHom f)) := by
  refine ⟨fun x => ?_⟩
  have hx : x ∈ Set.range (PrimeSpectrum.comap f) := by
    rw [range_comap_of_surjective _ f hf]
    refine (PrimeSpectrum.mem_zeroLocus x _).mpr ?_
    intro t ht
    obtain ⟨n, hn⟩ := hnil t ht
    exact x.2.mem_of_pow_mem n (by rw [hn]; exact x.asIdeal.zero_mem)
  obtain ⟨y, hy⟩ := hx
  exact ⟨y, hy⟩

theorem solution
    {T' T : Type u} [CommRing T'] [CommRing T] (π : T' →+* T) (hπ : Function.Surjective π)
    (hker : IsNilpotent (RingHom.ker π))
    {A₀ X₀ Y Z : Scheme.{u}}
    (U : A₀.Opens) (g : (U : Scheme.{u}) ⟶ Y)
    (O : A₀.Opens → Y.Opens) (hO : ∀ W : A₀.Opens, g ⁻¹ᵁ O W = U.ι ⁻¹ᵁ W)
    (fX₀ : X₀ ⟶ Spec (CommRingCat.of T))
    (V : X₀.Opens) (gZ : (V : Scheme.{u}) ⟶ Z) (qZ : Z ⟶ Spec (CommRingCat.of T'))
    (hgZ : IsPullback gZ (V.ι ≫ fX₀) qZ (Spec.map (CommRingCat.ofHom π)))
    (OX : X₀.Opens → Z.Opens) (hOX : ∀ W : X₀.Opens, gZ ⁻¹ᵁ OX W = V.ι ⁻¹ᵁ W)
    (h₀ : X₀ ⟶ A₀) (hV : V ≤ h₀ ⁻¹ᵁ U)
    (hZ : Z ⟶ Y) (hhZg : gZ ≫ hZ = X₀.homOfLE hV ≫ (h₀ ∣_ U) ≫ g)
    (WX : X₀.Opens) (WA : A₀.Opens) (hWW : WX ≤ h₀ ⁻¹ᵁ WA) :
    ∃ η : (↑(OX WX) : Scheme.{u}) ⟶ ↑(O WA), η ≫ (O WA).ι = (OX WX).ι ≫ hZ := by
  classical

  haveI : Surjective (Spec.map (CommRingCat.ofHom π)) := by
    refine CAux.surjective_specMap π hπ (fun x hx => ?_)
    obtain ⟨n, hn⟩ := hker
    refine ⟨n, ?_⟩
    have hx' : x ^ n ∈ RingHom.ker π ^ n := Ideal.pow_mem_pow hx n
    rw [hn] at hx'
    exact (Submodule.mem_bot _).mp hx'
  haveI : Surjective gZ := MorphismProperty.of_isPullback hgZ.flip inferInstance

  have hrange : Set.range ((OX WX).ι ≫ hZ).base ⊆ Set.range (O WA).ι.base := by
    rw [Scheme.Opens.range_ι]
    rintro _ ⟨z, rfl⟩

    obtain ⟨v, hv⟩ := gZ.surjective ((OX WX).ι.base z)
    have hvW : v ∈ (gZ ⁻¹ᵁ OX WX : Set _) := by
      show gZ.base v ∈ (OX WX : Set Z)
      rw [hv, ← Scheme.Opens.range_ι (OX WX)]; exact ⟨z, rfl⟩
    rw [hOX] at hvW

    have h1 : ((OX WX).ι ≫ hZ).base z = hZ.base (gZ.base v) := by
      rw [Scheme.Hom.comp_base, TopCat.comp_app, hv]
    rw [h1, ← TopCat.comp_app, ← Scheme.Hom.comp_base, hhZg]
    simp only [Scheme.Hom.comp_base, TopCat.comp_app]

    have h2 : (X₀.homOfLE hV ≫ (h₀ ∣_ U)).base v ∈ (g ⁻¹ᵁ O WA : Set _) := by
      rw [hO]
      show ((X₀.homOfLE hV ≫ (h₀ ∣_ U)) ≫ U.ι).base v ∈ (WA : Set A₀)
      rw [Category.assoc, morphismRestrict_ι, ← Category.assoc, Scheme.homOfLE_ι, Scheme.Hom.comp_base,
        TopCat.comp_app]
      exact hWW hvW
    simpa [Scheme.Hom.comp_base] using h2
  exact ⟨IsOpenImmersion.lift (O WA).ι ((OX WX).ι ≫ hZ) hrange, IsOpenImmersion.lift_fac _ _ _⟩

end S_AlgebraicGeometry_exists_comp_openInclusion_eq_openInclusion_comp_of_local_lift
end P2MW

-- merged from Theorems/Thm_AlgebraicGeometry_exists_comp_openInclusion_eq_openInclusion_comp_of_local_lift.lean
section
set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry

universe u

theorem AlgebraicGeometry.exists_comp_openInclusion_eq_openInclusion_comp_of_local_lift
    {T' T : Type u} [CommRing T'] [CommRing T] (π : T' →+* T) (hπ : Function.Surjective π)
    (hker : IsNilpotent (RingHom.ker π))
    {A₀ X₀ Y Z : Scheme.{u}}
    (U : A₀.Opens) (g : (U : Scheme.{u}) ⟶ Y)
    (O : A₀.Opens → Y.Opens) (hO : ∀ W : A₀.Opens, g ⁻¹ᵁ O W = U.ι ⁻¹ᵁ W)
    (fX₀ : X₀ ⟶ Spec (CommRingCat.of T))
    (V : X₀.Opens) (gZ : (V : Scheme.{u}) ⟶ Z) (qZ : Z ⟶ Spec (CommRingCat.of T'))
    (hgZ : IsPullback gZ (V.ι ≫ fX₀) qZ (Spec.map (CommRingCat.ofHom π)))
    (OX : X₀.Opens → Z.Opens) (hOX : ∀ W : X₀.Opens, gZ ⁻¹ᵁ OX W = V.ι ⁻¹ᵁ W)
    (h₀ : X₀ ⟶ A₀) (hV : V ≤ h₀ ⁻¹ᵁ U)
    (hZ : Z ⟶ Y) (hhZg : gZ ≫ hZ = X₀.homOfLE hV ≫ (h₀ ∣_ U) ≫ g)
    (WX : X₀.Opens) (WA : A₀.Opens) (hWW : WX ≤ h₀ ⁻¹ᵁ WA) :
    ∃ η : (↑(OX WX) : Scheme.{u}) ⟶ ↑(O WA), η ≫ (O WA).ι = (OX WX).ι ≫ hZ := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_exists_comp_openInclusion_eq_openInclusion_comp_of_local_lift.solution

end
