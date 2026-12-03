import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.AlgebraicGeometry.Morphisms.Flat
import Mathlib.AlgebraicTopology.ModelCategory.Basic
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Bernstein
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.GrothendieckCategory.Basic
import Mathlib.CategoryTheory.Enriched.Limits.HasConicalTerminal
import Mathlib.CategoryTheory.FiberedCategory.BasedCategory
import Mathlib.CategoryTheory.Galois.Basic
import Mathlib.CategoryTheory.Groupoid.Grpd.Basic
import Mathlib.CategoryTheory.Groupoid.VertexGroup
import Mathlib.CategoryTheory.IsoCat
import Mathlib.CategoryTheory.Limits.Shapes.Preorder.HasIterationOfShape
import Mathlib.CategoryTheory.Limits.SmallComplete
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Normal
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Pi.Monoidal
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Presentable.LocallyPresentable
import Mathlib.CategoryTheory.RegularCategory.Basic
import Mathlib.CategoryTheory.Sites.LocalSite
import Mathlib.CategoryTheory.Subobject.Classifier.Defs
import Mathlib.CategoryTheory.Triangulated.Pretriangulated
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Quiver.ReflQuiver
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Nat.Choose.Multinomial
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.SuccPred.Tree
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.WittVector.IsPoly
import Mathlib.Tactic.Linarith.NNRealPreprocessor
import Mathlib.Tactic.Monotonicity.Lemmas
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
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.Morphisms.Affine
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.ModelCategory.Instances
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.Subobject
import Mathlib.CategoryTheory.Abelian.Transfer
import Mathlib.CategoryTheory.Adjunction.AdjointFunctorTheorems
import Mathlib.CategoryTheory.Adjunction.Triple
import Mathlib.CategoryTheory.Enriched.Limits.HasConicalProducts
import Mathlib.CategoryTheory.FiberedCategory.HomLift
import Mathlib.CategoryTheory.Functor.ReflectsIso.Balanced
import Mathlib.CategoryTheory.Limits.Elements
import Mathlib.CategoryTheory.Limits.FintypeCat
import Mathlib.CategoryTheory.Limits.Shapes.Preorder.Basic
import Mathlib.CategoryTheory.Monad.Types
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.GrpLimits
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Presentable.CardinalFilteredPresentation
import Mathlib.CategoryTheory.SingleObj
import Mathlib.CategoryTheory.Sites.Coherent.Basic
import Mathlib.CategoryTheory.Sites.GlobalSections
import Mathlib.CategoryTheory.Sites.Point.Skyscraper
import Mathlib.CategoryTheory.Subobject.Presheaf
import Mathlib.CategoryTheory.Triangulated.TriangleShift
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.List.ToFinsupp
import Mathlib.Data.Nat.Factorial.DoubleFactorial
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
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
import Mathlib.Order.Interval.Set.InitialSeg
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Polynomial.Bernstein
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.RingHom.FaithfullyFlat
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.ContinuousMap.Polynomial
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_AlgebraicGeometry_epi_morphismRestrict_of_isPullback_of_flat

set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry

namespace DominanceBC13

open TopologicalSpace Opposite

theorem injective_comp {R S T : CommRingCat.{0}} (f : R ⟶ S) (g : S ⟶ T)
    (hf : Function.Injective f) (hg : Function.Injective g) : Function.Injective (f ≫ g) := by
  intro a b h
  simp only [CommRingCat.comp_apply] at h
  exact hf (hg h)

theorem injective_of_injective_comp {R S T : CommRingCat.{0}} (f : R ⟶ S) (g : S ⟶ T)
    (h : Function.Injective (f ≫ g)) : Function.Injective f := by
  intro a b hab
  apply h
  simp only [CommRingCat.comp_apply, hab]

theorem injective_map_eqToHom_op {X : Scheme.{0}} {W₁ W₂ : X.Opens} (h : W₁ = W₂) :
    Function.Injective (X.presheaf.map (eqToHom h).op) := by
  subst h
  intro a b hab
  simpa using hab

theorem c_eq_of_mk_eq_mk {X Y : PresheafedSpace CommRingCat.{0}} {b : (X : TopCat) ⟶ (Y : TopCat)}
    {c₁ c₂ : Y.presheaf ⟶ b _* X.presheaf}
    (e : (⟨b, c₁⟩ : X ⟶ Y) = ⟨b, c₂⟩) : c₁ = c₂ := by
  cases e
  rfl

theorem epi_of_base_surjective_of_mono_c_app
    {X Y : PresheafedSpace CommRingCat.{0}} (f : X ⟶ Y)
    (h₁ : Function.Surjective f.base) (h₂ : ∀ U, Mono (f.c.app U)) : Epi f := by
  constructor
  intro Z ⟨g, gc⟩ ⟨h, hc⟩ e
  have eb := congr_arg PresheafedSpace.Hom.base e
  simp only [PresheafedSpace.comp_base] at eb
  haveI : Epi f.base := (TopCat.epi_iff_surjective _).mpr h₁
  obtain rfl : g = h := (cancel_epi f.base).mp eb
  have ec : gc ≫ (TopCat.Presheaf.pushforward _ g).map f.c =
      hc ≫ (TopCat.Presheaf.pushforward _ g).map f.c :=
    c_eq_of_mk_eq_mk (b := f.base ≫ g) e
  haveI : ∀ U, Mono (((TopCat.Presheaf.pushforward CommRingCat.{0} g).map f.c).app U) :=
    fun U ↦ h₂ _
  haveI : Mono ((TopCat.Presheaf.pushforward CommRingCat.{0} g).map f.c) :=
    NatTrans.mono_of_mono_app _
  obtain rfl : gc = hc := (cancel_mono _).mp ec
  rfl

theorem epi_of_surjective_of_injective_app {X Y : Scheme.{0}} (f : X ⟶ Y) [Surjective f]
    (hinj : ∀ V : Y.Opens, Function.Injective (f.app V)) : Epi f := by
  apply Functor.epi_of_epi_map Scheme.forgetToLocallyRingedSpace
  apply Functor.epi_of_epi_map LocallyRingedSpace.forgetToSheafedSpace
  apply Functor.epi_of_epi_map SheafedSpace.forgetToPresheafedSpace
  apply epi_of_base_surjective_of_mono_c_app _ ‹Surjective f›.surj
  intro U
  exact ConcreteCategory.mono_of_injective _ (hinj U.unop)

theorem epi_morphismRestrict_of_surjective_of_injective_app
    {X Y : Scheme.{0}} (f : X ⟶ Y) [Surjective f]
    (hinj : ∀ V : Y.Opens, Function.Injective (f.app V)) (U : Y.Opens) : Epi (f ∣_ U) := by
  haveI : Surjective (f ∣_ U) := IsZariskiLocalAtTarget.restrict ‹Surjective f› U
  refine epi_of_surjective_of_injective_app (f ∣_ U) fun V ↦ ?_
  rw [morphismRestrict_app]
  exact injective_comp _ _ (hinj _) (injective_map_eqToHom_op (image_morphismRestrict_preimage f U V))

theorem injective_app_of_forall_epi_morphismRestrict
    {X Y : Scheme.{0}} (p : X ⟶ Y) (hp : ∀ U : Y.Opens, Epi (p ∣_ U)) (V : Y.Opens) :
    Function.Injective (p.app V) := by
  have h1 : Mono (p ∣_ V).appTop := by
    haveI := Functor.preservesEpimorphisms_of_adjunction ΓSpec.adjunction
    haveI := hp V
    have h : Epi (Scheme.Γ.rightOp.map (p ∣_ V)) := inferInstance
    have h' : Mono (Scheme.Γ.map (p ∣_ V).op) := (op_epi_iff _).mp h
    rwa [Scheme.Γ_map_op] at h'
  have h2 : Function.Injective (p ∣_ V).appTop :=
    ConcreteCategory.injective_of_mono_of_preservesPullback _
  rw [morphismRestrict_appTop] at h2
  have h3 : Function.Injective (p.app (V.ι ''ᵁ ⊤)) := injective_of_injective_comp _ _ h2
  rwa [Scheme.Opens.ι_image_top] at h3

theorem injective_app_of_isPullback_of_flat
    {X Y X' Y' : Scheme.{0}} (p : X ⟶ Y) [IsAffineHom p] (f : Y' ⟶ Y) [Flat f]
    (p' : X' ⟶ Y') (q : X' ⟶ X) (sq : IsPullback q p' p f)
    (hp : ∀ V : Y.Opens, Function.Injective (p.app V)) (V' : Y'.Opens) :
    Function.Injective (p'.app V') := by

  have key : ∀ {W : Y.Opens} (_ : IsAffineOpen W) {W' : Y'.Opens} (_ : IsAffineOpen W')
      (_ : W' ≤ f ⁻¹ᵁ W), Function.Injective (p'.app W') := by
    intro W hW W' hW' hle
    have hpW : IsAffineOpen (p ⁻¹ᵁ W) := hW.preimage p
    haveI hiso := isIso_pushoutSection_of_isAffineOpen sq hle (le_refl (p ⁻¹ᵁ W)) rfl hW hW' hpW
    have h1 : pushout.inr _ _ ≫ pushoutSection sq hle (le_refl (p ⁻¹ᵁ W)) rfl =
        p'.appLE W' (q ⁻¹ᵁ (p ⁻¹ᵁ W) ⊓ p' ⁻¹ᵁ W') inf_le_right :=
      pushout.inr_desc _ _ _
    have h2 : Function.Injective (p'.appLE W' (q ⁻¹ᵁ (p ⁻¹ᵁ W) ⊓ p' ⁻¹ᵁ W') inf_le_right) := by
      rw [← h1]
      refine injective_comp _ _ ?_ (ConcreteCategory.injective_of_mono_of_preservesPullback _)
      refine CommRingCat.inr_injective_of_flat _ _ ?_ (f.flat_appLE hW hW' hle)
      rw [Scheme.Hom.appLE_eq_app]
      exact hp W
    rw [Scheme.Hom.appLE] at h2
    exact injective_of_injective_comp _ _ h2

  intro s t hst
  apply Y'.IsSheaf.section_ext
  intro y hy
  obtain ⟨_, ⟨W, hW, rfl⟩, hyW, -⟩ :=
    Y.isBasis_affineOpens.exists_subset_of_mem_open (Set.mem_univ (f y)) isOpen_univ
  obtain ⟨_, ⟨W', hW', rfl⟩, hyW', hW'le⟩ :=
    Y'.isBasis_affineOpens.exists_subset_of_mem_open (a := y) (show y ∈ (f ⁻¹ᵁ W ⊓ V' : Y'.Opens)
      from ⟨hyW, hy⟩) (f ⁻¹ᵁ W ⊓ V').isOpen
  have hW'le' : W' ≤ f ⁻¹ᵁ W ⊓ V' := hW'le
  refine ⟨W', hW'le'.trans inf_le_right, hyW', ?_⟩
  apply key hW hW' (hW'le'.trans inf_le_left)
  rw [← CommRingCat.comp_apply, ← CommRingCat.comp_apply, p'.naturality, CommRingCat.comp_apply,
    CommRingCat.comp_apply, hst]

end DominanceBC13

open DominanceBC13 in

theorem solution
    {X Y X' Y' : Scheme.{0}} (p : X ⟶ Y) [IsAffineHom p] [Surjective p]
    (f : Y' ⟶ Y) [Flat f] (p' : X' ⟶ Y') (q : X' ⟶ X) (sq : IsPullback q p' p f)
    (hp : ∀ U : Y.Opens, Epi (p ∣_ U)) (U' : Y'.Opens) : Epi (p' ∣_ U') := by
  haveI : Surjective p' := MorphismProperty.of_isPullback (P := @Surjective) sq ‹Surjective p›
  exact epi_morphismRestrict_of_surjective_of_injective_app p'
    (injective_app_of_isPullback_of_flat p f p' q sq (injective_app_of_forall_epi_morphismRestrict p hp)) U'

end S_AlgebraicGeometry_epi_morphismRestrict_of_isPullback_of_flat
end P2MW

-- merged from Theorems/Thm_AlgebraicGeometry_epi_morphismRestrict_of_isPullback_of_flat.lean
section
set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry
theorem AlgebraicGeometry.epi_morphismRestrict_of_isPullback_of_flat
    {X Y X' Y' : Scheme.{0}} (p : X ⟶ Y) [IsAffineHom p] [Surjective p]
    (f : Y' ⟶ Y) [Flat f] (p' : X' ⟶ Y') (q : X' ⟶ X) (sq : IsPullback q p' p f)
    (hp : ∀ U : Y.Opens, Epi (p ∣_ U)) (U' : Y'.Opens) : Epi (p' ∣_ U') := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_epi_morphismRestrict_of_isPullback_of_flat.solution

end
