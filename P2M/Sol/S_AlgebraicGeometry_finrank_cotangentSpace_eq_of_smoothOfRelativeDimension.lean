import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Modules.Sheaf
import Mathlib.AlgebraicGeometry.Morphisms.Smooth
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.FiberedCategory.BasedCategory
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Quiver.ReflQuiver
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Manifold.Sheaf.LocallyRingedSpace
import Mathlib.GroupTheory.IsPerfect
import Mathlib.LinearAlgebra.TensorProduct.Graded.External
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.NumberField.Cyclotomic.Ideal
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.TotallySplit
import Mathlib.RingTheory.WittVector.Isocrystal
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
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.ModuleCat.Sheaf.Abelian
import Mathlib.Algebra.Category.ModuleCat.Sheaf.Colimits
import Mathlib.Algebra.Category.ModuleCat.Sheaf.PullbackContinuous
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Polynomial.Bivariate
import Mathlib.AlgebraicGeometry.FunctionField
import Mathlib.AlgebraicGeometry.Modules.Presheaf
import Mathlib.AlgebraicGeometry.Morphisms.Flat
import Mathlib.AlgebraicGeometry.Noetherian
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.CategoryTheory.Bicategory.Adjunction.Cat
import Mathlib.CategoryTheory.Bicategory.Functor.LocallyDiscrete
import Mathlib.CategoryTheory.FiberedCategory.HomLift
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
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
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.Cyclotomic.Basic
import Mathlib.NumberTheory.NumberField.Ideal.KummerDedekind
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Category.PartOrd
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Flat.Rank
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Polynomial.Cyclotomic.Factorization
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.RingHom.LocallyStandardSmooth
import Mathlib.RingTheory.RootsOfUnity.CyclotomicUnits
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.Smooth.Field
import Mathlib.RingTheory.WittVector.FrobeniusFractionField
import Mathlib.Topology.Algebra.LinearMapCompletion
import Mathlib.Topology.Sheaves.Module
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_AlgebraicGeometry_finrank_cotangentSpace_eq_of_smoothOfRelativeDimension

set_option autoImplicit false

open CategoryTheory AlgebraicGeometry TopologicalSpace Opposite TensorProduct

universe u

namespace P2mCotDim

theorem finrank_cotangentSpace_eq_of_isLocalization
    {R A S : Type u} [CommRing R] [CommRing A] [CommRing S] [IsLocalRing S]
    [Algebra R A] [Algebra A S] [Algebra R S] [IsScalarTower R A S]
    (M : Submonoid A) [IsLocalization M S] [Nontrivial A]
    (m : ℕ) [Algebra.IsStandardSmoothOfRelativeDimension m R A]
    (hres : Function.Bijective (algebraMap R (IsLocalRing.ResidueField S))) :
    Module.finrank (IsLocalRing.ResidueField S) (IsLocalRing.CotangentSpace S) = m := by
  set κ := IsLocalRing.ResidueField S
  haveI : Algebra.IsStandardSmooth R A := Algebra.IsStandardSmoothOfRelativeDimension.isStandardSmooth m
  haveI : Algebra.FormallySmooth R A := Algebra.Smooth.formallySmooth
  haveI : Algebra.FormallySmooth A S := Algebra.FormallySmooth.of_isLocalization M
  haveI : Algebra.FormallySmooth R S := Algebra.FormallySmooth.comp R A S
  haveI : Algebra.FormallyEtale A S := Algebra.FormallyEtale.of_isLocalization M
  have hsurj : Function.Surjective (algebraMap S κ) := Ideal.Quotient.mk_surjective
  haveI : Algebra.FormallySmooth R κ :=
    Algebra.FormallySmooth.of_equiv (AlgEquiv.ofBijective (Algebra.ofId R κ) hres)

  have hinj : Function.Injective (KaehlerDifferential.kerCotangentToTensor R S κ) :=
    (Algebra.FormallySmooth.kerCotangentToTensor_injective_iff (R := R) (P := S) (A := κ) hsurj).mpr
      inferInstance
  haveI : Subsingleton (Ω[κ⁄R]) := KaehlerDifferential.subsingleton_of_surjective R κ hres.2
  have hsurjK : Function.Surjective (KaehlerDifferential.kerCotangentToTensor R S κ) := fun y =>
    (KaehlerDifferential.exact_kerCotangentToTensor_mapBaseChange R S κ hsurj y).mp (Subsingleton.elim _ _)
  let e₁ : (RingHom.ker (algebraMap S κ)).Cotangent ≃ₗ[S] κ ⊗[S] Ω[S⁄R] :=
    LinearEquiv.ofBijective _ ⟨hinj, hsurjK⟩
  have hker : IsLocalRing.maximalIdeal S = RingHom.ker (algebraMap S κ) := by
    rw [IsLocalRing.ResidueField.algebraMap_eq, IsLocalRing.ker_residue]
  let e₀ : IsLocalRing.CotangentSpace S ≃ₗ[S] (RingHom.ker (algebraMap S κ)).Cotangent :=
    Ideal.Cotangent.equivOfEq _ _ hker
  let e : IsLocalRing.CotangentSpace S ≃ₗ[κ] κ ⊗[S] Ω[S⁄R] :=
    (e₀.trans e₁).extendScalarsOfSurjective hsurj

  let ebc : S ⊗[A] Ω[A⁄R] ≃ₗ[S] Ω[S⁄R] := KaehlerDifferential.tensorKaehlerEquivOfFormallyEtale R A S
  haveI : Module.Free S (Ω[S⁄R]) := Module.Free.of_equiv ebc
  have hA : Module.finrank A (Ω[A⁄R]) = m :=
    Module.finrank_eq_of_rank_eq (Algebra.IsStandardSmoothOfRelativeDimension.rank_kaehlerDifferential m)
  have hS : Module.finrank S (Ω[S⁄R]) = m := by
    rw [← ebc.finrank_eq, Module.finrank_baseChange, hA]
  rw [e.finrank_eq, Module.finrank_baseChange, hS]

theorem surjective_residueFieldMap_of_section {X Y : Scheme.{u}} (f : X ⟶ Y) (z : Y ⟶ X)
    (hz : z ≫ f = 𝟙 Y) (y : Y) :
    Function.Surjective (f.residueFieldMap (z.base y)) := by
  have h1 : (z ≫ f).residueFieldMap y = f.residueFieldMap (z.base y) ≫ z.residueFieldMap y :=
    Scheme.residueFieldMap_comp z f y
  have hy : (z ≫ f).base y = (𝟙 Y : Y ⟶ Y).base y := by rw [hz]
  set ε := Y.residueFieldCongr hy with hε
  have h2 : (z ≫ f).residueFieldMap y = ε.hom ≫ (𝟙 Y : Y ⟶ Y).residueFieldMap y :=
    Scheme.Hom.residueFieldMap_congr hz y
  have key : f.residueFieldMap (z.base y) ≫ z.residueFieldMap y = ε.hom ≫ (𝟙 Y : Y ⟶ Y).residueFieldMap y :=
    h1.symm.trans h2
  rw [Scheme.residueFieldMap_id] at key
  intro c
  refine ⟨ε.inv (z.residueFieldMap y c), ?_⟩
  apply (z.residueFieldMap y).hom.injective
  have h3 := congrArg (fun φ => φ.hom (ε.inv (z.residueFieldMap y c))) key
  simp only [CommRingCat.hom_comp, RingHom.coe_comp, Function.comp_apply] at h3
  rw [h3]
  change (ε.inv ≫ ε.hom ≫ 𝟙 _).hom (z.residueFieldMap y c) = _
  rw [Iso.inv_hom_id_assoc]
  rfl

theorem surjective_evaluation_top_Spec_field (K : Type u) [Field K] (y : Spec (CommRingCat.of K)) :
    Function.Surjective ((Spec (CommRingCat.of K)).evaluation ⊤ y trivial) := by
  have hy : y.asIdeal = ⊥ := Ideal.eq_bot_of_prime _
  haveI : y.asIdeal.IsMaximal := by rw [hy]; exact Ideal.bot_isMaximal
  have hs : Function.Surjective (algebraMap K y.asIdeal.ResidueField) :=
    Ideal.algebraMap_residueField_surjective _
  have key := Scheme.Spec.algebraMap_residueFieldIso_inv (CommRingCat.of K) y
  have h1 : Function.Surjective ((Scheme.ΓSpecIso (CommRingCat.of K)).inv ≫
      (Spec (CommRingCat.of K)).presheaf.germ ⊤ y trivial ≫ (Spec (CommRingCat.of K)).residue y) := by
    rw [← key]
    simp only [CommRingCat.hom_comp, RingHom.coe_comp]
    exact (Scheme.Spec.residueFieldIso (CommRingCat.of K) y).symm.commRingCatIsoToRingEquiv.surjective.comp hs
  intro c
  obtain ⟨a, ha⟩ := h1 c
  exact ⟨(Scheme.ΓSpecIso (CommRingCat.of K)).inv a, ha⟩

theorem main {K : Type u} [Field K] {X : Scheme.{u}} (f : X ⟶ Spec (CommRingCat.of K)) (n : ℕ)
    [SmoothOfRelativeDimension n f]
    (z : Spec (CommRingCat.of K) ⟶ X) (hz : z ≫ f = 𝟙 (Spec (CommRingCat.of K))) :
    Module.finrank
        (IsLocalRing.ResidueField (X.presheaf.stalk (z.base (IsLocalRing.closedPoint K))))
        (IsLocalRing.CotangentSpace (X.presheaf.stalk (z.base (IsLocalRing.closedPoint K)))) = n := by
  set x : X := z.base (IsLocalRing.closedPoint K) with hxdef

  obtain ⟨U, hU, V, hV, hxV, e, hstd⟩ :=
    SmoothOfRelativeDimension.exists_isStandardSmoothOfRelativeDimension (n := n) (f := f) x
  obtain rfl : U = ⊤ := by
    refine eq_top_iff.mpr fun p _ => ?_
    rw [Subsingleton.elim p (f.base x)]
    exact e hxV

  set R : Type u := ↥(Γ(Spec (CommRingCat.of K), (⊤ : (Spec (CommRingCat.of K)).Opens))) with hR
  set A : Type u := ↥(Γ(X, V)) with hA
  set S : Type u := ↥(X.presheaf.stalk x) with hS
  let φ : R →+* A := (f.appLE ⊤ V e).hom
  letI algRA : Algebra R A := φ.toAlgebra
  letI algAS : Algebra A S := X.presheaf.algebra_section_stalk (⟨x, hxV⟩ : V)
  letI algRS : Algebra R S := ((algebraMap A S).comp φ).toAlgebra
  haveI : IsScalarTower R A S := IsScalarTower.of_algebraMap_eq (fun _ => rfl)
  haveI : IsLocalization.AtPrime S (hV.primeIdealOf ⟨x, hxV⟩).asIdeal := hV.isLocalization_stalk ⟨x, hxV⟩
  have hstdn : Algebra.IsStandardSmoothOfRelativeDimension n R A := hstd
  haveI : Nonempty V := ⟨⟨x, hxV⟩⟩
  haveI : Nontrivial A := inferInstance

  have hcomp : algebraMap R (IsLocalRing.ResidueField S) =
      (f.residueFieldMap x).hom.comp ((Spec (CommRingCat.of K)).evaluation ⊤ (f.base x) trivial).hom := by
    have h1 : algebraMap R (IsLocalRing.ResidueField S) =
        (f.appLE ⊤ V e ≫ X.presheaf.germ V x hxV ≫ X.residue x).hom := by
      rw [IsScalarTower.algebraMap_eq R S (IsLocalRing.ResidueField S), IsLocalRing.ResidueField.algebraMap_eq]
      rfl
    rw [h1, ← CommRingCat.hom_comp, Scheme.evaluation_naturality f x (V := ⊤) trivial]
    congr 1
    simp only [Scheme.Hom.appLE, Category.assoc]
    rw [TopCat.Presheaf.germ_res_assoc]
    rfl
  have hres : Function.Bijective (algebraMap R (IsLocalRing.ResidueField S)) := by
    constructor
    ·
      let ιK := Scheme.ΓSpecIso (CommRingCat.of K)
      have hfac : algebraMap R (IsLocalRing.ResidueField S) =
          ((algebraMap R (IsLocalRing.ResidueField S)).comp ιK.inv.hom).comp ιK.hom.hom := by
        ext r
        simp only [RingHom.coe_comp, Function.comp_apply]
        rw [← CommRingCat.comp_apply, Iso.hom_inv_id]
        rfl
      rw [hfac]
      exact (RingHom.injective ((algebraMap R (IsLocalRing.ResidueField S)).comp ιK.inv.hom)).comp
        ιK.commRingCatIsoToRingEquiv.injective
    · rw [hcomp]
      exact (surjective_residueFieldMap_of_section f z hz _).comp
        (surjective_evaluation_top_Spec_field K (f.base x))
  exact finrank_cotangentSpace_eq_of_isLocalization (hV.primeIdealOf ⟨x, hxV⟩).asIdeal.primeCompl n hres

end P2mCotDim

theorem solution
    {K : Type u} [Field K] {X : Scheme.{u}} (f : X ⟶ Spec (CommRingCat.of K)) (n : ℕ)
    [SmoothOfRelativeDimension n f]
    (z : Spec (CommRingCat.of K) ⟶ X) (hz : z ≫ f = 𝟙 (Spec (CommRingCat.of K))) :
    Module.finrank
        (IsLocalRing.ResidueField (X.presheaf.stalk (z.base (IsLocalRing.closedPoint K))))
        (IsLocalRing.CotangentSpace (X.presheaf.stalk (z.base (IsLocalRing.closedPoint K)))) = n :=
  P2mCotDim.main f n z hz

end S_AlgebraicGeometry_finrank_cotangentSpace_eq_of_smoothOfRelativeDimension
end P2MW

-- merged from Theorems/Thm_AlgebraicGeometry_finrank_cotangentSpace_eq_of_smoothOfRelativeDimension.lean
section
set_option autoImplicit false

universe u

open CategoryTheory AlgebraicGeometry

theorem AlgebraicGeometry.finrank_cotangentSpace_eq_of_smoothOfRelativeDimension
    {K : Type u} [Field K] {X : Scheme.{u}} (f : X ⟶ Spec (CommRingCat.of K)) (n : ℕ)
    [SmoothOfRelativeDimension n f]
    (z : Spec (CommRingCat.of K) ⟶ X) (hz : z ≫ f = 𝟙 (Spec (CommRingCat.of K))) :
    Module.finrank
        (IsLocalRing.ResidueField (X.presheaf.stalk (z.base (IsLocalRing.closedPoint K))))
        (IsLocalRing.CotangentSpace (X.presheaf.stalk (z.base (IsLocalRing.closedPoint K)))) = n := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_finrank_cotangentSpace_eq_of_smoothOfRelativeDimension.solution

end
