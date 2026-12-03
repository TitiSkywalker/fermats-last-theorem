import Mathlib.Algebra.Azumaya.Basic
import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Quandle
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Algebra.Ring.Subring.Order
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.AlgebraicGeometry.AlgClosed.Basic
import Mathlib.AlgebraicGeometry.Modules.Sheaf
import Mathlib.AlgebraicGeometry.Morphisms.FlatRank
import Mathlib.AlgebraicGeometry.Morphisms.QuasiFinite
import Mathlib.AlgebraicGeometry.Morphisms.WeaklyEtale
import Mathlib.AlgebraicTopology.FundamentalGroupoid.SimplyConnected
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Convex.Contractible
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.FiberedCategory.BasedCategory
import Mathlib.CategoryTheory.GradedObject
import Mathlib.CategoryTheory.Groupoid.Discrete
import Mathlib.CategoryTheory.Groupoid.VertexGroup
import Mathlib.CategoryTheory.Limits.SmallComplete
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Normal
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
import Mathlib.GroupTheory.IsPerfect
import Mathlib.ModelTheory.Order
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.SuccPred.Tree
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.Ideal.Quotient.HasFiniteQuotients
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.TotallySplit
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
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Category.Compactum
import Mathlib.Topology.Category.LightProfinite.Basic
import Lean.Meta.Inductive
import Mathlib.Algebra.Azumaya.Defs
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
import Mathlib.Algebra.Category.ModuleCat.Sheaf.Abelian
import Mathlib.Algebra.Category.ModuleCat.Sheaf.Colimits
import Mathlib.Algebra.Category.ModuleCat.Sheaf.PullbackContinuous
import Mathlib.Algebra.Central.End
import Mathlib.Algebra.Central.TensorProduct
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Polynomial.Bivariate
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.AlgebraicGeometry.Artinian
import Mathlib.AlgebraicGeometry.Fiber
import Mathlib.AlgebraicGeometry.Modules.Presheaf
import Mathlib.AlgebraicGeometry.Morphisms.Etale
import Mathlib.AlgebraicGeometry.Morphisms.UniversallyInjective
import Mathlib.AlgebraicTopology.FundamentalGroupoid.FundamentalGroup
import Mathlib.AlgebraicTopology.FundamentalGroupoid.InducedMaps
import Mathlib.AlgebraicTopology.FundamentalGroupoid.PUnit
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Field.Dense
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.Bicategory.Adjunction.Cat
import Mathlib.CategoryTheory.Bicategory.Functor.LocallyDiscrete
import Mathlib.CategoryTheory.FiberedCategory.HomLift
import Mathlib.CategoryTheory.Limits.Shapes.Countable
import Mathlib.CategoryTheory.Monad.Types
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.GrpLimits
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Monoidal.Skeleton
import Mathlib.CategoryTheory.Shift.Basic
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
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
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Finiteness.ModuleFinitePresentation
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Flat.Rank
import Mathlib.RingTheory.Ideal.AssociatedPrime.Finiteness
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.RingHom.QuasiFinite
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.UniqueFactorizationDomain.ClassGroup
import Mathlib.RingTheory.ZariskisMainTheorem
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Category.Profinite.AsLimit
import Mathlib.Topology.Category.Profinite.CofilteredLimit
import Mathlib.Topology.ClopenBox
import Mathlib.Topology.Homotopy.Contractible
import Mathlib.Topology.Sheaves.Module
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_AlgebraicGeometry_finrank_eq_finsum_length_stalk_of_isFinite_of_isAlgClosed

set_option autoImplicit false

universe u v w

open CategoryTheory AlgebraicGeometry

namespace RankSumAux

theorem finrank_eq_length_aux {k : Type u} [Field k] [IsAlgClosed k] (L : Type v) [CommRing L] [Algebra k L] [IsLocalRing L]
    [Module.Finite k L] (n : ℕ) :
    ∀ (M : Type w) [AddCommGroup M] [Module L M] [Module k M] [IsScalarTower k L M] [Module.Finite k M],
      Module.finrank k M = n → (Module.finrank k M : ℕ∞) = Module.length L M := by
  induction n using Nat.strong_induction_on with
  | _ n ih =>
  intro M _ _ _ _ _ hn
  by_cases hM : Subsingleton M
  · rw [Module.length_eq_zero, Module.finrank_zero_of_subsingleton, Nat.cast_zero]
  · haveI : Nontrivial M := not_subsingleton_iff_nontrivial.mp hM
    haveI : IsArtinian L M := isArtinian_of_tower k (inferInstance : IsArtinian k M)
    haveI : IsAtomic (Submodule L M) :=
      isAtomic_of_orderBot_wellFounded_lt (wellFounded_lt : WellFounded ((· < ·) : Submodule L M → Submodule L M → Prop))
    obtain ⟨N, hNat⟩ := IsAtomic.exists_atom (Submodule L M)
    haveI hN : IsSimpleModule L N := isSimpleModule_iff_isAtom.mpr hNat

    obtain ⟨I, hI, ⟨e⟩⟩ := isSimpleModule_iff_quot_maximal.mp hN
    have hIm : I = IsLocalRing.maximalIdeal L := IsLocalRing.eq_maximalIdeal hI
    have hN1 : Module.finrank k N = 1 := by
      letI : Field (L ⧸ I) := Ideal.Quotient.field I
      haveI : Module.Finite k (L ⧸ I) :=
        Module.Finite.of_surjective (Ideal.Quotient.mkₐ k I).toLinearMap (Ideal.Quotient.mkₐ_surjective k I)
      haveI : Algebra.IsIntegral k (L ⧸ I) := Algebra.IsIntegral.of_finite k (L ⧸ I)
      have hb := IsAlgClosed.algebraMap_bijective_of_isIntegral (k := k) (K := L ⧸ I)
      have h1 : Module.finrank k (L ⧸ I) = 1 := by
        rw [← (AlgEquiv.ofBijective (Algebra.ofId k (L ⧸ I)) hb).toLinearEquiv.finrank_eq, Module.finrank_self]
      rw [← h1]
      exact (e.restrictScalars k).finrank_eq
    have hNlen : Module.length L N = 1 := Module.length_eq_one L N

    have hq : Module.finrank k (M ⧸ N) = Module.finrank k M - Module.finrank k N := Submodule.finrank_quotient N
    have hpos : 0 < Module.finrank k M := Module.finrank_pos
    have hlt : Module.finrank k (M ⧸ N) < n := by rw [hq, hN1, ← hn]; omega
    have ihq := ih _ hlt (M ⧸ N) rfl

    have hadd : Module.length L M = Module.length L N + Module.length L (M ⧸ N) :=
      Module.length_eq_add_of_exact N.subtype N.mkQ N.injective_subtype (Submodule.mkQ_surjective N) (LinearMap.exact_subtype_mkQ N)
    rw [hadd, hNlen, ← ihq, hq, hN1]
    have : (Module.finrank k M : ℕ∞) = ((1 + (Module.finrank k M - 1) : ℕ) : ℕ∞) := by congr 1; omega
    rw [this, Nat.cast_add, Nat.cast_one]

theorem finrank_eq_length {k : Type u} [Field k] [IsAlgClosed k] (L : Type v) [CommRing L] [Algebra k L] [IsLocalRing L]
    [Module.Finite k L] : (Module.finrank k L : ℕ∞) = Module.length L L :=
  finrank_eq_length_aux L (Module.finrank k L) L rfl

theorem finrank_eq_sum_length_localization {k : Type u} [Field k] [IsAlgClosed k] (S : Type v) [CommRing S] [Algebra k S]
    [Module.Finite k S] [Fintype (PrimeSpectrum S)] :
    (Module.finrank k S : ℕ∞) =
      ∑ p : PrimeSpectrum S, Module.length (Localization.AtPrime p.asIdeal) (Localization.AtPrime p.asIdeal) := by
  haveI : IsArtinianRing S := isArtinian_of_tower k inferInstance
  rw [IsArtinianRing.finrank_eq_sum_primeSpectrum S k, Nat.cast_sum]
  refine Finset.sum_congr rfl fun p _ => ?_
  haveI : Module.Finite k (Localization.AtPrime p.asIdeal) :=
    Module.Finite.of_surjective (Algebra.algHom k S (Localization.AtPrime p.asIdeal)).toLinearMap
      (IsArtinianRing.localization_surjective p.asIdeal.primeCompl (Localization.AtPrime p.asIdeal))
  exact finrank_eq_length (Localization.AtPrime p.asIdeal)

theorem length_self_eq_of_ringEquiv {A : Type v} {B : Type w} [CommRing A] [CommRing B] (e : A ≃+* B) :
    Module.length A A = Module.length B B := by
  letI : Algebra A B := e.toRingHom.toAlgebra
  have h1 : Module.length A B = Module.length B B :=
    Module.length_eq_of_surjective (S := A) (R := B) (M := B) e.surjective
  rw [← h1]

  let l : B ≃ₗ[A] A :=
    { toFun := e.symm, invFun := e, map_add' := fun x y => by simp,
      map_smul' := fun a x => by
        show e.symm (e a * x) = a * e.symm x
        rw [map_mul, RingEquiv.symm_apply_apply],
      left_inv := fun x => by simp, right_inv := fun x => by simp }
  exact (LinearEquiv.length_eq l).symm

end RankSumAux

namespace RankSumBridge

variable {k : Type u} [Field k]

theorem finrank_sections_eq {C : Scheme.{u}} (z : C ⟶ Spec (CommRingCat.of k)) [IsFinite z] [Flat z] [IsAffine C]
    (n : ℕ) (hrank : ∀ s : ↥(Spec (CommRingCat.of k)), z.finrank s = n) :
    letI : Algebra k Γ(C, ⊤) := ((Scheme.ΓSpecIso (CommRingCat.of k)).inv ≫ z.appTop).hom.toAlgebra
    Module.Finite k Γ(C, ⊤) ∧ Module.finrank k Γ(C, ⊤) = n := by
  set φ : CommRingCat.of k ⟶ Γ(C, ⊤) := (Scheme.ΓSpecIso (CommRingCat.of k)).inv ≫ z.appTop with hφ
  letI alg : Algebra k Γ(C, ⊤) := φ.hom.toAlgebra
  have hbij : Function.Bijective (Scheme.ΓSpecIso (CommRingCat.of k)).inv.hom :=
    ConcreteCategory.bijective_of_isIso (Scheme.ΓSpecIso (CommRingCat.of k)).inv
  have hFin : φ.hom.Finite := by
    show (z.appTop.hom.comp (Scheme.ΓSpecIso (CommRingCat.of k)).inv.hom).Finite
    exact z.finite_appTop.comp (RingHom.Finite.of_surjective _ hbij.surjective)
  have hFlat : φ.hom.Flat := by
    show (z.appTop.hom.comp (Scheme.ΓSpecIso (CommRingCat.of k)).inv.hom).Flat
    exact (RingHom.Flat.of_bijective hbij).comp z.flat_appTop
  have hfin : Module.Finite k Γ(C, ⊤) := hFin
  refine ⟨hfin, ?_⟩
  have hz : z = C.isoSpec.hom ≫ Spec.map φ := by
    rw [hφ, Spec.map_comp, ← Category.assoc, Scheme.isoSpec_hom_naturality, Category.assoc,
      Scheme.isoSpec_Spec_hom, ← Spec.map_comp, Iso.inv_hom_id, Spec.map_id, Category.comp_id]
  haveI : IsFinite (Spec.map φ) := (IsFinite.SpecMap_iff φ).2 hFin
  haveI : Flat (Spec.map φ) := Flat.SpecMap_iff.2 hFlat
  obtain ⟨s⟩ := (inferInstance : Nonempty ↥(Spec (CommRingCat.of k)))
  have h1 := hrank s
  rw [hz, Scheme.Hom.finrank_comp_left_of_isIso, Scheme.Hom.finrank_SpecMap_eq_finrank hFin hFlat] at h1
  have h2 : φ.hom.finrank s = Module.finrank k Γ(C, ⊤) := by
    have : φ.hom = algebraMap k Γ(C, ⊤) := rfl
    rw [this, RingHom.finrank_algebraMap, Module.rankAtStalk_eq_finrank_of_free]
    rfl
  rw [← h2, h1]

theorem flat_of_field {C : Scheme.{u}} (z : C ⟶ Spec (CommRingCat.of k)) [IsFinite z] : Flat z := by
  haveI : IsAffine C := isAffine_of_isAffineHom z
  set φ : CommRingCat.of k ⟶ Γ(C, ⊤) := (Scheme.ΓSpecIso (CommRingCat.of k)).inv ≫ z.appTop with hφ
  have hFlat : φ.hom.Flat := by
    letI : Algebra k Γ(C, ⊤) := φ.hom.toAlgebra
    have : Module.Flat k Γ(C, ⊤) := inferInstance
    exact this
  have hz : z = C.isoSpec.hom ≫ Spec.map φ := by
    rw [hφ, Spec.map_comp, ← Category.assoc, Scheme.isoSpec_hom_naturality, Category.assoc,
      Scheme.isoSpec_Spec_hom, ← Spec.map_comp, Iso.inv_hom_id, Spec.map_id, Category.comp_id]
  haveI : Flat (Spec.map φ) := Flat.SpecMap_iff.2 hFlat
  rw [hz]; infer_instance

end RankSumBridge

open RankSumAux RankSumBridge in
theorem solution
    {k : Type u} [Field k] [IsAlgClosed k] {X : Scheme.{u}} (f : X ⟶ Spec (CommRingCat.of k)) [IsFinite f]
    (s : ↥(Spec (CommRingCat.of k))) :
    (f.finrank s : ℕ∞) =
      ∑ᶠ x : {x : Spec (CommRingCat.of k) ⟶ X // x ≫ f = 𝟙 (Spec (CommRingCat.of k))},
        Module.length (X.presheaf.stalk (x.1.base (IsLocalRing.closedPoint k)))
          (X.presheaf.stalk (x.1.base (IsLocalRing.closedPoint k))) := by
  classical
  haveI : IsAffine X := isAffine_of_isAffineHom f
  haveI : Flat f := flat_of_field f

  haveI : Subsingleton ↥(Spec (CommRingCat.of k)) := inferInstanceAs (Subsingleton (PrimeSpectrum k))
  obtain ⟨hfinS, hrank⟩ := finrank_sections_eq f (f.finrank s) (fun s' => by rw [Subsingleton.elim s' s])
  letI alg : Algebra k Γ(X, ⊤) := ((Scheme.ΓSpecIso (CommRingCat.of k)).inv ≫ f.appTop).hom.toAlgebra
  haveI : Module.Finite k Γ(X, ⊤) := hfinS
  haveI : IsArtinianRing Γ(X, ⊤) := isArtinian_of_tower k inferInstance
  haveI : Fintype (PrimeSpectrum Γ(X, ⊤)) := Fintype.ofFinite _

  rw [← hrank, finrank_eq_sum_length_localization (k := k) Γ(X, ⊤)]

  haveI : IsLocallyArtinian X := IsLocallyArtinian.of_locallyQuasiFinite f
  have hcl : closedPoints X = Set.univ := closedPoints_eq_univ

  have hU : IsAffineOpen (⊤ : X.Opens) := isAffineOpen_top X
  let E₁ : {x : Spec (CommRingCat.of k) ⟶ X // x ≫ f = 𝟙 (Spec (CommRingCat.of k))} ≃ ↥(⊤ : X.Opens) :=
    (pointEquivClosedPoint f).trans
      ⟨fun x => ⟨x.1, trivial⟩, fun x => ⟨x.1, hcl.symm ▸ Set.mem_univ _⟩, fun x => rfl, fun x => rfl⟩
  let E₂ : ↥(⊤ : X.Opens) ≃ PrimeSpectrum Γ(X, ⊤) := (Scheme.homeoOfIso hU.isoSpec).toEquiv
  let E := E₁.trans E₂
  haveI : Fintype {x : Spec (CommRingCat.of k) ⟶ X // x ≫ f = 𝟙 (Spec (CommRingCat.of k))} := Fintype.ofEquiv _ E.symm
  rw [finsum_eq_sum_of_fintype, ← Equiv.sum_comp E]
  refine Finset.sum_congr rfl fun y _ => ?_

  have hEy : y.1.base (IsLocalRing.closedPoint k) = (E₁ y).1 := rfl
  have hpy : E y = hU.primeIdealOf (E₁ y) := rfl
  haveI := hU.isLocalization_stalk (E₁ y)
  rw [hEy, hpy]
  exact length_self_eq_of_ringEquiv (IsLocalization.algEquiv (hU.primeIdealOf (E₁ y)).asIdeal.primeCompl
      (Localization.AtPrime (hU.primeIdealOf (E₁ y)).asIdeal) (X.presheaf.stalk (E₁ y).1)).toRingEquiv

end S_AlgebraicGeometry_finrank_eq_finsum_length_stalk_of_isFinite_of_isAlgClosed
end P2MW

-- merged from Theorems/Thm_AlgebraicGeometry_finrank_eq_finsum_length_stalk_of_isFinite_of_isAlgClosed.lean
section
set_option autoImplicit false

universe u

open CategoryTheory AlgebraicGeometry

theorem AlgebraicGeometry.finrank_eq_finsum_length_stalk_of_isFinite_of_isAlgClosed
    {k : Type u} [Field k] [IsAlgClosed k] {X : Scheme.{u}} (f : X ⟶ Spec (CommRingCat.of k)) [IsFinite f]
    (s : ↥(Spec (CommRingCat.of k))) :
    (f.finrank s : ℕ∞) =
      ∑ᶠ x : {x : Spec (CommRingCat.of k) ⟶ X // x ≫ f = 𝟙 (Spec (CommRingCat.of k))},
        Module.length (X.presheaf.stalk (x.1.base (IsLocalRing.closedPoint k)))
          (X.presheaf.stalk (x.1.base (IsLocalRing.closedPoint k))) := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_finrank_eq_finsum_length_stalk_of_isFinite_of_isAlgClosed.solution

end
