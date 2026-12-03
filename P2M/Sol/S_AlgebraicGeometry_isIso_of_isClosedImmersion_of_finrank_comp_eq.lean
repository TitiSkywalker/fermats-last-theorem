import Mathlib.Algebra.AffineMonoid.Basic
import Mathlib.Algebra.Azumaya.Basic
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.Module.StablyFree.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicGeometry.Morphisms.WeaklyEtale
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Action.Concrete
import Mathlib.CategoryTheory.FiberedCategory.BasedCategory
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Quiver.ReflQuiver
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Manifold.Sheaf.LocallyRingedSpace
import Mathlib.GroupTheory.IsPerfect
import Mathlib.LinearAlgebra.Matrix.Nonsingular
import Mathlib.ModelTheory.Order
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.Extension.Well
import Mathlib.Order.Grade
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.Ideal.Quotient.HasFiniteQuotients
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleModule.WedderburnArtin
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.TotallySplit
import Mathlib.RingTheory.WittVector.IsPoly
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
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Topology.Category.LightProfinite.Basic
import Mathlib.Topology.Category.TopCat.GrothendieckTopology
import Lean.Meta.Inductive
import Mathlib.Algebra.Azumaya.Defs
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
import Mathlib.Algebra.Central.End
import Mathlib.Algebra.Central.TensorProduct
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Polynomial.Bivariate
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.AlgebraicGeometry.Morphisms.Etale
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Order
import Mathlib.Analysis.CStarAlgebra.SpecialFunctions.PosPart
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Field.Dense
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.FiberedCategory.HomLift
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Limits.Shapes.Countable
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Monoidal.Skeleton
import Mathlib.CategoryTheory.Sites.Canonical
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.Geometry.Manifold.Sheaf.Smooth
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.LinearDisjoint
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.ModelTheory.Complexity
import Mathlib.ModelTheory.Fraisse
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Padics.PadicNumbers
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.CountableDenseLinearOrder
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Finiteness.ModuleFinitePresentation
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Flat.Rank
import Mathlib.RingTheory.Ideal.AssociatedPrime.Finiteness
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleModule.Isotypic
import Mathlib.RingTheory.SimpleRing.Congr
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.SimpleRing.Matrix
import Mathlib.RingTheory.UniqueFactorizationDomain.ClassGroup
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.SetTheory.Ordinal.Rank
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Topology.Category.Profinite.AsLimit
import Mathlib.Topology.Category.Profinite.CofilteredLimit
import Mathlib.Topology.Category.TopCat.ULift
import Mathlib.Topology.ClopenBox
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util
import Mathlib.AlgebraicGeometry.Morphisms.FlatRank

namespace P2MW.S_AlgebraicGeometry_isIso_of_isClosedImmersion_of_finrank_comp_eq

set_option autoImplicit false

universe u

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry

namespace RankCountAux

lemma injective_of_surjective_of_rankAtStalk_eq
    {R A B : Type*} [CommRing R] [AddCommGroup A] [Module R A] [AddCommGroup B] [Module R B]
    [Module.Finite R A] [Module.Flat R A] [Module.Finite R B] [Module.Flat R B]
    (ψ : A →ₗ[R] B) (hψ : Function.Surjective ψ)
    (h : ∀ p : PrimeSpectrum R, Module.rankAtStalk A p = Module.rankAtStalk B p) :
    Function.Injective ψ := by
  apply injective_of_localized_maximal
  intro J hJ
  haveI hA : Module.Free (Localization.AtPrime J) (LocalizedModule J.primeCompl A) :=
    Module.free_of_flat_of_isLocalRing
  haveI hB : Module.Free (Localization.AtPrime J) (LocalizedModule J.primeCompl B) :=
    Module.free_of_flat_of_isLocalRing
  have hrank : Module.finrank (Localization.AtPrime J) (LocalizedModule J.primeCompl A) =
      Module.finrank (Localization.AtPrime J) (LocalizedModule J.primeCompl B) := by
    simpa [Module.rankAtStalk] using h ⟨J, hJ.isPrime⟩
  let e := (LinearEquiv.ofFinrankEq _ _ hrank).symm
  let F := LocalizedModule.map J.primeCompl ψ
  have hF : Function.Surjective F := IsLocalizedModule.map_surjective _ _ _ _ hψ
  have hinj : Function.Injective (e.toLinearMap.comp F) :=
    OrzechProperty.injective_of_surjective_endomorphism _ (e.surjective.comp hF)
  intro x y hxy
  exact hinj (congrArg e hxy)

end RankCountAux

open RankCountAux

theorem solution
    {X Y S : Scheme.{u}} (i : X ⟶ Y) (g : Y ⟶ S) (f : X ⟶ S) (w : i ≫ g = f)
    [IsClosedImmersion i] [IsFinite g] [Flat g] [LocallyOfFinitePresentation g]
    [Flat f] [LocallyOfFinitePresentation f]
    (h : ∀ s : ↥S, f.finrank s = g.finrank s) :
    IsIso i := by
  wlog hS : ∃ R, S = Spec R generalizing X Y S
  · let 𝒰 := S.affineCover
    rw [← MorphismProperty.isomorphisms.iff,
      IsZariskiLocalAtTarget.iff_of_openCover (P := .isomorphisms Scheme) (𝒰.pullback₁ g)]
    intro j
    have hfin : IsFinite f := by rw [← w]; infer_instance
    let V : pullback g (𝒰.f j) ⟶ Y := pullback.fst g (𝒰.f j)
    let i' : pullback i V ⟶ pullback g (𝒰.f j) := pullback.snd i V
    let g' : pullback g (𝒰.f j) ⟶ 𝒰.X j := pullback.snd g (𝒰.f j)
    have sq : IsPullback (i' ≫ g') (pullback.fst i V) (𝒰.f j) (i ≫ g) :=
      (IsPullback.of_hasPullback i V).flip.paste_horiz (IsPullback.of_hasPullback g (𝒰.f j)).flip
    rw [w] at sq
    haveI hflat' : Flat (i' ≫ g') := MorphismProperty.of_isPullback sq.flip inferInstance
    haveI hlofp' : LocallyOfFinitePresentation (i' ≫ g') :=
      MorphismProperty.of_isPullback sq.flip inferInstance
    have h' : ∀ s, (i' ≫ g').finrank s = g'.finrank s := fun s ↦ by
      rw [Scheme.Hom.finrank_of_isPullback _ _ _ _ sq.flip, Scheme.Hom.finrank_pullback_snd]
      exact h _
    simp only [MorphismProperty.isomorphisms.iff]
    exact this i' g' (i' ≫ g') rfl h' ⟨_, rfl⟩
  obtain ⟨R, rfl⟩ := hS
  wlog hY : ∃ A, Y = Spec A generalizing X Y
  · haveI hYaff : IsAffine Y := isAffine_of_isAffineHom g
    rw [← isIso_comp_right_iff i Y.isoSpec.hom]
    refine this (i ≫ Y.isoSpec.hom) (Y.isoSpec.inv ≫ g) f (by simp [w]) (fun s ↦ ?_) ⟨_, rfl⟩
    rw [Scheme.Hom.finrank_comp_left_of_isIso]
    exact h s
  obtain ⟨A, rfl⟩ := hY
  wlog hX : ∃ B, X = Spec B generalizing X
  · haveI hXaff : IsAffine X := isAffine_of_isAffineHom i
    haveI hfinf : IsFinite f := by rw [← w]; infer_instance
    rw [← isIso_comp_left_iff X.isoSpec.inv i]
    refine this (f := X.isoSpec.inv ≫ f) (i := X.isoSpec.inv ≫ i) (by simp [w]) (fun s ↦ ?_) ⟨_, rfl⟩
    rw [Scheme.Hom.finrank_comp_left_of_isIso]
    exact h s
  obtain ⟨B, rfl⟩ := hX
  obtain ⟨ψ, rfl⟩ := Spec.map_surjective i
  obtain ⟨φ, rfl⟩ := Spec.map_surjective g
  obtain ⟨θ, rfl⟩ := Spec.map_surjective f
  have hθ : θ = φ ≫ ψ := Spec.map_injective (by rw [Spec.map_comp, w])
  have hψsurj : Function.Surjective ψ.hom := by
    have H := (IsClosedImmersion.isAffine_surjective_of_isAffine (Spec.map ψ)).2
    have e : ψ = (Scheme.ΓSpecIso A).inv ≫ (Spec.map ψ).appTop ≫ (Scheme.ΓSpecIso B).hom := by
      simp
    rw [e]
    simp only [CommRingCat.hom_comp, RingHom.coe_comp]
    exact (ConcreteCategory.bijective_of_isIso (Scheme.ΓSpecIso B).hom).2.comp
      (H.comp (ConcreteCategory.bijective_of_isIso (Scheme.ΓSpecIso A).inv).2)
  have hfin : IsFinite (Spec.map θ) := by rw [← w]; infer_instance
  simp only [IsFinite.SpecMap_iff, Flat.SpecMap_iff, LocallyOfFinitePresentation.SpecMap_iff] at *
  have h' : ∀ p, θ.hom.finrank p = φ.hom.finrank p := fun p ↦ by
    have := h p
    rwa [Scheme.Hom.finrank_SpecMap_eq_finrank ‹θ.hom.Finite› ‹θ.hom.Flat›,
      Scheme.Hom.finrank_SpecMap_eq_finrank ‹φ.hom.Finite› ‹φ.hom.Flat›] at this
  algebraize [φ.hom, θ.hom]
  have hrk : ∀ p, Module.rankAtStalk (R := R) A p = Module.rankAtStalk (R := R) B p := fun p ↦ by
    have := h' p
    simp only [RingHom.finrank] at this
    exact this.symm
  let ψₗ : A →ₗ[R] B :=
    { toFun := ψ.hom
      map_add' := fun a b ↦ map_add _ a b
      map_smul' := fun r a ↦ by
        simp only [RingHom.id_apply, Algebra.smul_def, RingHom.algebraMap_toAlgebra, map_mul, hθ,
          CommRingCat.hom_comp, RingHom.coe_comp, Function.comp_apply] }
  have hinj : Function.Injective ψ.hom :=
    injective_of_surjective_of_rankAtStalk_eq ψₗ hψsurj hrk
  haveI hiso : IsIso ψ := (ConcreteCategory.isIso_iff_bijective ψ).mpr ⟨hinj, hψsurj⟩
  infer_instance

end S_AlgebraicGeometry_isIso_of_isClosedImmersion_of_finrank_comp_eq
end P2MW

-- merged from Theorems/Thm_AlgebraicGeometry_isIso_of_isClosedImmersion_of_finrank_comp_eq.lean
section
set_option autoImplicit false

universe u

open CategoryTheory AlgebraicGeometry

theorem AlgebraicGeometry.isIso_of_isClosedImmersion_of_finrank_comp_eq
    {X Y S : Scheme.{u}} (i : X ⟶ Y) (g : Y ⟶ S) (f : X ⟶ S) (w : i ≫ g = f)
    [IsClosedImmersion i] [IsFinite g] [Flat g] [LocallyOfFinitePresentation g]
    [Flat f] [LocallyOfFinitePresentation f]
    (h : ∀ s : ↥S, f.finrank s = g.finrank s) :
    IsIso i := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_isIso_of_isClosedImmersion_of_finrank_comp_eq.solution

end
