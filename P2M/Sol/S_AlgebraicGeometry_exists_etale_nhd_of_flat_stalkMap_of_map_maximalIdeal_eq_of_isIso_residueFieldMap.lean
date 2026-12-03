import Mathlib.Algebra.AffineMonoid.Basic
import Mathlib.Algebra.Azumaya.Basic
import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.Module.StablyFree.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Artinian
import Mathlib.AlgebraicGeometry.Modules.Sheaf
import Mathlib.AlgebraicGeometry.Morphisms.Etale
import Mathlib.AlgebraicGeometry.QuasiAffine
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Action.Concrete
import Mathlib.CategoryTheory.Countable
import Mathlib.CategoryTheory.FiberedCategory.BasedCategory
import Mathlib.CategoryTheory.GradedObject
import Mathlib.CategoryTheory.Groupoid.Discrete
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Quiver.ReflQuiver
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Computability.Primrec.Basic
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.FieldTheory.PurelyInseparable.Exponent
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Manifold.Sheaf.LocallyRingedSpace
import Mathlib.GroupTheory.IsPerfect
import Mathlib.GroupTheory.MonoidLocalization.Order
import Mathlib.LinearAlgebra.Matrix.Nonsingular
import Mathlib.ModelTheory.Order
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LocalField.Basic
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.Extension.Well
import Mathlib.Order.Grade
import Mathlib.RingTheory.DedekindDomain.Instances
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.Finiteness.ModuleFinitePresentation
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
import Mathlib.RingTheory.Unramified.LocalStructure
import Mathlib.Tactic.ENatToNat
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
import Mathlib.Topology.Algebra.Nonarchimedean.TotallyDisconnected
import Mathlib.Topology.Category.Compactum
import Mathlib.Topology.Compactness.Paracompact
import Mathlib.Topology.Connected.Separation
import Mathlib.Topology.ExtremallyDisconnected
import Mathlib.Topology.MetricSpace.Ultra.TotallySeparated
import Mathlib.Topology.Order.LawsonTopology
import Mathlib.Topology.Order.Priestley
import Mathlib.Topology.Separation.AlexandrovDiscrete
import Mathlib.Topology.Separation.Connected
import Mathlib.Topology.Separation.Lemmas
import Mathlib.Topology.Separation.LinearUpperLowerSetTopology
import Mathlib.Topology.UniformSpace.Uniformizable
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
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.AlgebraicGeometry.Modules.Presheaf
import Mathlib.AlgebraicGeometry.Morphisms.FormallyUnramified
import Mathlib.AlgebraicGeometry.Morphisms.Smooth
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
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.Bicategory.Adjunction.Cat
import Mathlib.CategoryTheory.Bicategory.Functor.LocallyDiscrete
import Mathlib.CategoryTheory.FiberedCategory.HomLift
import Mathlib.CategoryTheory.Limits.MorphismProperty
import Mathlib.CategoryTheory.Monad.Types
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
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
import Mathlib.Geometry.Manifold.Sheaf.Smooth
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
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.CountableDenseLinearOrder
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.DedekindDomain.PID
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Etale.StandardEtale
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
import Mathlib.RingTheory.Valuation.DiscreteValuativeRel
import Mathlib.RingTheory.ZariskisMainTheorem
import Mathlib.SetTheory.Ordinal.Rank
import Mathlib.Topology.Algebra.LinearMapCompletion
import Mathlib.Topology.Algebra.Module.Compact
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Algebra.Valued.LocallyCompact
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Order.ScottTopology
import Mathlib.Topology.Separation.CompletelyRegular
import Mathlib.Topology.Sheaves.Module
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_AlgebraicGeometry_exists_etale_nhd_of_flat_stalkMap_of_map_maximalIdeal_eq_of_isIso_residueFieldMap

set_option autoImplicit false

universe u

p2m_open "CategoryTheory CategoryTheory.Limits AlgebraicGeometry P2MW.S_AlgebraicGeometry_exists_etale_nhd_of_flat_stalkMap_of_map_maximalIdeal_eq_of_isIso_residueFieldMap.AlgebraicGeometry"

section RingLevel

p2m_open "Algebra P2MW.S_AlgebraicGeometry_exists_etale_nhd_of_flat_stalkMap_of_map_maximalIdeal_eq_of_isIso_residueFieldMap.Algebra CategoryTheory.Algebra IsLocalRing TensorProduct Algebra.TensorProduct"

namespace Algebra p2m_export "Algebra" "FormallySmooth FormallyEtale.of_formallyUnramified_and_formallySmooth IsEtaleAt EssFiniteType isPushout_of_isLocalization ofId FormallyUnramified.of_map_maximalIdeal FormallySmooth.of_formallySmooth_residueField_tensor IsPushout algebraMap FormallyUnramified FormallyUnramified.comp algebraMapSubmonoid IsPushout.equiv FormallyEtale Smooth IsSmoothAt Etale exists_etale_of_isEtaleAt FormallyEtale.of_formallyUnramified_of_field IsSmoothAt.of_formallySmooth_fiber IsUnramifiedAt FinitePresentation" end Algebra
p2m_open_scoped "Algebra" in

theorem Algebra.isEtaleAt_of_isUnramifiedAt_of_flat_localization
    {R S : Type*} [CommRing R] [CommRing S] [Algebra R S] [Algebra.FinitePresentation R S]
    (q : Ideal S) [q.IsPrime] [Module.Flat R (Localization.AtPrime q)] [Algebra.IsUnramifiedAt R q] :
    Algebra.IsEtaleAt R q := by
  let p := q.under R
  let Rp := Localization.AtPrime p
  let Sp := Localization (algebraMapSubmonoid S p.primeCompl)
  let Sq := Localization.AtPrime q
  let := Localization.AtPrime.algebraOfLiesOver p q
  let f : Sp →ₐ[S] Sq := IsLocalization.liftAlgHom (M := algebraMapSubmonoid S p.primeCompl)
        (f := Algebra.ofId _ _) (by
      rintro ⟨_, x, hx, rfl⟩
      have h__af := (IsLocalization.map_units (M := q.primeCompl) Sq ⟨algebraMap _ _ x,
        by simp_all [q.over_def p]⟩)
      simp at h__af
      exact h__af)
  algebraize [f.toRingHom]
  have : IsScalarTower R Sp Sq := .to₁₃₄ _ S _ _
  have : IsScalarTower Rp Sp Sq := .of_algebraMap_eq' <| by
    apply IsLocalization.ringHom_ext p.primeCompl
    simp only [RingHom.comp_assoc, ← IsScalarTower.algebraMap_eq]
  have : IsLocalization (algebraMapSubmonoid Sp q.primeCompl) Sq :=
    .isLocalization_of_submonoid_le _ _ (algebraMapSubmonoid S p.primeCompl) _
    (by rintro _ ⟨x, hx, rfl⟩; simp_all [q.over_def p])
  have : FinitePresentation Rp Sp := by
    have : Algebra.IsPushout R Rp S Sp :=
      .symm <| Algebra.isPushout_of_isLocalization p.primeCompl _ _ _
    exact .equiv (Algebra.IsPushout.equiv R Rp S Sp)
  have : Module.Flat Rp Sq := (Module.flat_iff_of_isLocalization Rp p.primeCompl Sq).mpr inferInstance
  have : FormallyUnramified Rp Sq := .of_restrictScalars R _ _
  have : EssFiniteType R Sq := inferInstance
  have : EssFiniteType Rp Sq := .of_comp R _ _
  have : FormallySmooth (ResidueField Rp) (ResidueField Rp ⊗[Rp] Sq) := by
    have := FormallyEtale.of_formallyUnramified_of_field (ResidueField Rp) (ResidueField Rp ⊗[Rp] Sq)
    infer_instance
  have := FormallySmooth.of_formallySmooth_residueField_tensor
    (R := Rp) (S := Sq) (P := Sp) (algebraMapSubmonoid _ q.primeCompl)
  have : FormallySmooth R Sq := .comp R Rp Sq
  exact FormallyEtale.of_formallyUnramified_and_formallySmooth

end RingLevel

namespace AlgebraicGeometry
p2m_export "AlgebraicGeometry" "Scheme.Hom.resLE_comp_ι HasRingHomProperty.iff_of_isAffine LocallyOfFiniteType.stalkMap Surjective Scheme.Hom IsAffineOpen.toSpecΓ_fromSpec IsAffine IsAffineOpen.isoSpec_hom LocallyOfFiniteType Scheme Smooth arrowResLEAppIso Flat IsAffineOpen.comap_primeIdealOf_appLE Etale Scheme.Hom.mem_preimage IsAffineOpen.arrowStalkMapIso over_def IsAffineOpen.primeIdealOf IsAffineOpen FormallyUnramified Scheme.Hom.appLE_map LocallyOfFinitePresentation HasRingHomProperty Scheme.Hom.comp_apply"
p2m_open "AlgebraicGeometry"

set_option backward.isDefEq.respectTransparency false in

theorem exists_etale_nhd_of_flat_of_formallyUnramified_stalkMap
    {U S : Scheme.{u}} (f : U ⟶ S) [LocallyOfFinitePresentation f] (x : U)
    (hflat : (f.stalkMap x).hom.Flat) (H : (f.stalkMap x).hom.FormallyUnramified) :
    ∃ V : U.Opens, x ∈ V ∧ Etale (V.ι ≫ f) := by
  obtain ⟨_, ⟨U₀, hU₀, rfl⟩, hxU, -⟩ :=
    S.isBasis_affineOpens.exists_subset_of_mem_open (Set.mem_univ (f x)) isOpen_univ
  obtain ⟨_, ⟨V₀, hV₀, rfl⟩, hxV, hVU⟩ :=
    U.isBasis_affineOpens.exists_subset_of_mem_open hxU (U₀.2.preimage f.continuous)
  have hfp := f.finitePresentation_appLE hU₀ hV₀ hVU
  algebraize [(f.appLE U₀ V₀ hVU).hom]
  let p := (hU₀.primeIdealOf ⟨f x, hVU hxV⟩).asIdeal
  let q := (hV₀.primeIdealOf ⟨x, hxV⟩).asIdeal
  have : q.LiesOver p :=
    ⟨congr($(IsAffineOpen.comap_primeIdealOf_appLE U₀ hU₀ V₀ hV₀ hVU hxV).1).symm⟩
  have hunr : Algebra.IsUnramifiedAt Γ(S, U₀) q := by
    let := Localization.AtPrime.algebraOfLiesOver p q
    have : Algebra.FormallyUnramified (Localization.AtPrime p) (Localization.AtPrime q) := by
      rw [← RingHom.formallyUnramified_algebraMap]
      exact (RingHom.FormallyUnramified.respectsIso.arrow_mk_iso_iff
        (IsAffineOpen.arrowStalkMapIso f U₀ hU₀ V₀ hV₀ hVU hxV)).mp H
    exact Algebra.FormallyUnramified.comp Γ(S, U₀) (Localization.AtPrime p) _
  have hfl : Module.Flat Γ(S, U₀) (Localization.AtPrime q) := by
    let := Localization.AtPrime.algebraOfLiesOver p q
    have : Module.Flat (Localization.AtPrime p) (Localization.AtPrime q) := by
      rw [← RingHom.flat_algebraMap_iff]
      exact (RingHom.Flat.respectsIso.arrow_mk_iso_iff
        (IsAffineOpen.arrowStalkMapIso f U₀ hU₀ V₀ hV₀ hVU hxV)).mp hflat
    exact Module.Flat.trans Γ(S, U₀) (Localization.AtPrime p) (Localization.AtPrime q)
  have : Algebra.IsEtaleAt Γ(S, U₀) q := Algebra.isEtaleAt_of_isUnramifiedAt_of_flat_localization q
  obtain ⟨r, hrq, hr⟩ := Algebra.exists_etale_of_isEtaleAt (R := Γ(S, U₀)) q
  have hxr : x ∈ U.basicOpen r := by
    rwa [← PrimeSpectrum.mem_basicOpen, IsAffineOpen.primeIdealOf,
      ← hV₀.fromSpec_preimage_basicOpen, Scheme.Hom.mem_preimage, ← Scheme.Hom.comp_apply,
      IsAffineOpen.isoSpec_hom, IsAffineOpen.toSpecΓ_fromSpec] at hrq
  refine ⟨U.basicOpen r, hxr, ?_⟩
  have e : U.basicOpen r ≤ f ⁻¹ᵁ U₀ := (U.basicOpen_le r).trans hVU
  have hEt : (f.appLE U₀ (U.basicOpen r) e).hom.Etale := by
    have := hV₀.isLocalization_basicOpen r
    rw [← RingHom.etale_algebraMap] at hr
    convert!
      RingHom.Etale.respectsIso.1 _
        (IsLocalization.algEquiv (.powers r) _ Γ(U, U.basicOpen r)).toRingEquiv hr
    ext
    dsimp
    simp only [IsScalarTower.algebraMap_apply Γ(S, U₀) Γ(U, V₀) (Localization _),
      IsLocalization.map_eq, AlgEquiv.commutes]
    simp only [RingHom.algebraMap_toAlgebra, RingHomCompTriple.comp_apply,
      ← ConcreteCategory.comp_apply, Scheme.Hom.appLE_map]
  have : IsAffine _ := hU₀
  have : IsAffine _ := hV₀.basicOpen r
  have : Etale (f.resLE U₀ (U.basicOpen r) e) := by
    rw [HasRingHomProperty.iff_of_isAffine (P := @Etale)]
    exact (RingHom.Etale.respectsIso.arrow_mk_iso_iff (arrowResLEAppIso f U₀ _ e)).mpr hEt
  rw [← Scheme.Hom.resLE_comp_ι f e]
  infer_instance

theorem formallyUnramified_stalkMap_of_map_maximalIdeal_eq_of_surjective
    {U S : Scheme.{u}} (f : U ⟶ S) [LocallyOfFiniteType f] (x : U)
    (hmax : Ideal.map (f.stalkMap x).hom (IsLocalRing.maximalIdeal (S.presheaf.stalk (f x))) =
      IsLocalRing.maximalIdeal (U.presheaf.stalk x))
    (hres : Function.Surjective (f.residueFieldMap x)) :
    (f.stalkMap x).hom.FormallyUnramified := by
  algebraize [(f.stalkMap x).hom]
  have : IsLocalHom (algebraMap (S.presheaf.stalk (f x)) (U.presheaf.stalk x)) :=
    inferInstanceAs <| IsLocalHom (f.stalkMap x).hom
  have : Algebra.EssFiniteType (S.presheaf.stalk (f x)) (U.presheaf.stalk x) := by
    rw [← RingHom.essFiniteType_algebraMap, RingHom.algebraMap_toAlgebra]
    exact LocallyOfFiniteType.stalkMap f x
  have hsep : Algebra.IsSeparable (IsLocalRing.ResidueField (S.presheaf.stalk (f x)))
      (IsLocalRing.ResidueField (U.presheaf.stalk x)) := by
    refine ⟨fun a ↦ ?_⟩
    obtain ⟨c, hc⟩ := hres a
    obtain ⟨c, rfl⟩ := IsLocalRing.residue_surjective c
    have : algebraMap (IsLocalRing.ResidueField (S.presheaf.stalk (f x)))
        (IsLocalRing.ResidueField (U.presheaf.stalk x)) (IsLocalRing.residue _ c) = a := hc
    rw [← this]
    exact isSeparable_algebraMap _
  change (algebraMap (S.presheaf.stalk (f x)) (U.presheaf.stalk x)).FormallyUnramified
  rw [RingHom.formallyUnramified_algebraMap]
  exact Algebra.FormallyUnramified.of_map_maximalIdeal hmax

end AlgebraicGeometry

theorem solution
    {U S : Scheme.{u}} (f : U ⟶ S) [LocallyOfFinitePresentation f] (x : U)
    (hflat : (f.stalkMap x).hom.Flat)
    (hmax : Ideal.map (f.stalkMap x).hom (IsLocalRing.maximalIdeal (S.presheaf.stalk (f x))) =
      IsLocalRing.maximalIdeal (U.presheaf.stalk x))
    [IsIso (f.residueFieldMap x)] :
    ∃ V : U.Opens, x ∈ V ∧ Etale (V.ι ≫ f) :=
  AlgebraicGeometry.exists_etale_nhd_of_flat_of_formallyUnramified_stalkMap f x hflat
    (AlgebraicGeometry.formallyUnramified_stalkMap_of_map_maximalIdeal_eq_of_surjective f x hmax
      (ConcreteCategory.bijective_of_isIso (f.residueFieldMap x)).2)

end S_AlgebraicGeometry_exists_etale_nhd_of_flat_stalkMap_of_map_maximalIdeal_eq_of_isIso_residueFieldMap
end P2MW

-- merged from Theorems/Thm_AlgebraicGeometry_exists_etale_nhd_of_flat_stalkMap_of_map_maximalIdeal_eq_of_isIso_residueFieldMap.lean
section
set_option autoImplicit false

universe u

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry

theorem AlgebraicGeometry.exists_etale_nhd_of_flat_stalkMap_of_map_maximalIdeal_eq_of_isIso_residueFieldMap
    {U S : Scheme.{u}} (f : U ⟶ S) [LocallyOfFinitePresentation f] (x : U)
    (hflat : (f.stalkMap x).hom.Flat)
    (hmax : Ideal.map (f.stalkMap x).hom (IsLocalRing.maximalIdeal (S.presheaf.stalk (f x))) =
      IsLocalRing.maximalIdeal (U.presheaf.stalk x))
    [IsIso (f.residueFieldMap x)] :
    ∃ V : U.Opens, x ∈ V ∧ Etale (V.ι ≫ f) := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_exists_etale_nhd_of_flat_stalkMap_of_map_maximalIdeal_eq_of_isIso_residueFieldMap.solution

end
