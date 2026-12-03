import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.IsFormallyReal
import Mathlib.AlgebraicGeometry.Group.Affine
import Mathlib.AlgebraicGeometry.Modules.Sheaf
import Mathlib.AlgebraicGeometry.Morphisms.Proper
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Bicategory.Span.Basic
import Mathlib.CategoryTheory.FiberedCategory.BasedCategory
import Mathlib.CategoryTheory.GradedObject
import Mathlib.CategoryTheory.Groupoid.Discrete
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Quiver.ReflQuiver
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.WittVector.IsPoly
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
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Category.TopCat.GrothendieckTopology
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CommHopfAlgCat
import Mathlib.Algebra.Category.ModuleCat.Sheaf.Abelian
import Mathlib.Algebra.Category.ModuleCat.Sheaf.Colimits
import Mathlib.Algebra.Category.ModuleCat.Sheaf.PullbackContinuous
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.AlgebraicGeometry.IdealSheaf.Functorial
import Mathlib.AlgebraicGeometry.Modules.Presheaf
import Mathlib.AlgebraicGeometry.Morphisms.FlatRank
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
import Mathlib.CategoryTheory.Bicategory.Adjunction.Cat
import Mathlib.CategoryTheory.Bicategory.Functor.LocallyDiscrete
import Mathlib.CategoryTheory.Category.Bipointed
import Mathlib.CategoryTheory.FiberedCategory.HomLift
import Mathlib.CategoryTheory.LocallyCartesianClosed.ChosenPullbacksAlong
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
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
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Category.TopCat.ULift
import Mathlib.Topology.Sheaves.Module
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Definitions.Def_AlgebraicGeometry_RelEffCartierDiv
import P2M.Util
namespace P2MW.S_AlgebraicGeometry_Scheme_IdealSheafData_comap_ker_subschemeIota_comp_mapOnProdOver_eq_and_saturated_of_isDiscreteValuationRing

set_option autoImplicit false

universe u

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry

namespace LABody

p2m_open "AlgebraicGeometry.Scheme"

section DVR

variable {O : Type u} [CommRing O] [IsDomain O] [IsDiscreteValuationRing O]
  (T' : Type u) [Field T'] [Algebra O T'] [IsFractionRing O T']

theorem isLocalizationAway_of_irreducible {ϖ : O} (hϖ : Irreducible ϖ) : IsLocalization.Away ϖ T' where
  map_units := fun ⟨y, hy⟩ => by
    obtain ⟨n, rfl⟩ := hy
    exact IsUnit.mk0 _ (by
      rw [map_pow]
      exact pow_ne_zero _ (fun h => hϖ.ne_zero ((IsFractionRing.injective O T') (by rw [h, map_zero]))))
  surj := fun z => by
    obtain ⟨a, b, hb, rfl⟩ := IsFractionRing.div_surjective (A := O) z
    have hb0 : b ≠ 0 := nonZeroDivisors.ne_zero hb
    obtain ⟨n, u, rfl⟩ := IsDiscreteValuationRing.eq_unit_mul_pow_irreducible hb0 hϖ
    refine ⟨⟨a * ↑u⁻¹, ⟨ϖ ^ n, n, rfl⟩⟩, ?_⟩
    have hb' : algebraMap O T' (↑u * ϖ ^ n) ≠ 0 := fun h =>
      hb0 ((IsFractionRing.injective O T') (by rw [h, map_zero]))
    change algebraMap O T' a / algebraMap O T' (↑u * ϖ ^ n) * algebraMap O T' (ϖ ^ n) =
      algebraMap O T' (a * ↑u⁻¹)
    rw [div_mul_eq_mul_div, div_eq_iff hb', ← map_mul, ← map_mul]
    congr 1
    rw [show a * ↑u⁻¹ * (↑u * ϖ ^ n) = a * (↑u⁻¹ * ↑u) * ϖ ^ n by ring, Units.inv_mul, mul_one]
  exists_of_eq := fun {a b} h => ⟨1, by rw [IsFractionRing.injective O T' h]⟩

theorem isOpenImmersion_specMap_algebraMap :
    IsOpenImmersion (Spec.map (CommRingCat.ofHom (algebraMap O T'))) := by
  obtain ⟨ϖ, hϖ⟩ := IsDiscreteValuationRing.exists_irreducible O
  haveI := isLocalizationAway_of_irreducible T' hϖ
  exact IsOpenImmersion.of_isLocalization ϖ

end DVR

end LABody

open LABody in

theorem solution
    {𝒞 S : Scheme.{u}} {f : 𝒞 ⟶ S}
    {O : Type u} [CommRing O] [IsDomain O] [IsDiscreteValuationRing O] (g : Spec (CommRingCat.of O) ⟶ S)
    (T' : Type u) [Field T'] [Algebra O T'] [IsFractionRing O T']
    {gT : Spec (CommRingCat.of T') ⟶ S} (hψ : Spec.map (CommRingCat.ofHom (algebraMap O T')) ≫ g = gT)
    (I : (pullback f gT).IdealSheafData) :
    ((I.subschemeι ≫ mapOnProdOver f (Spec.map (CommRingCat.ofHom (algebraMap O T'))) hψ).ker).comap
        (mapOnProdOver f (Spec.map (CommRingCat.ofHom (algebraMap O T'))) hψ) = I ∧
      ∀ (ϖ : O), Irreducible ϖ → ∀ (U : (pullback f g).affineOpens) (s : Γ(pullback f g, U)),
        (pullback f g).presheaf.map (homOfLE (le_top : (U : (pullback f g).Opens) ≤ ⊤)).op
            ((pullback.snd f g).appTop ((Scheme.ΓSpecIso (CommRingCat.of O)).inv ϖ)) * s ∈
            (I.subschemeι ≫ mapOnProdOver f (Spec.map (CommRingCat.ofHom (algebraMap O T'))) hψ).ker.ideal U →
          s ∈ (I.subschemeι ≫ mapOnProdOver f (Spec.map (CommRingCat.ofHom (algebraMap O T'))) hψ).ker.ideal U := by
  classical

  let ψ : Spec (CommRingCat.of T') ⟶ Spec (CommRingCat.of O) := Spec.map (CommRingCat.ofHom (algebraMap O T'))
  haveI hψo : IsOpenImmersion ψ := isOpenImmersion_specMap_algebraMap T'
  let X := pullback f g
  let q : X ⟶ Spec (CommRingCat.of O) := pullback.snd f g
  let gen : pullback f gT ⟶ X := mapOnProdOver f ψ hψ
  have Hgen : IsPullback gen (pullback.snd f gT) q ψ := isPullback_mapOnProdOver f ψ hψ
  haveI : IsOpenImmersion gen := MorphismProperty.of_isPullback Hgen.flip hψo
  haveI : QuasiCompact gen := MorphismProperty.of_isPullback Hgen.flip inferInstance
  let ι := I.subschemeι
  let h : I.subscheme ⟶ X := ι ≫ gen
  haveI : QuasiCompact h := inferInstance
  let J : X.IdealSheafData := h.ker

  have hJE : J.comap gen = I := by
    apply Scheme.IdealSheafData.ext
    funext W

    have L2 := Scheme.ker_ideal_of_isPullback_of_isOpenImmersion J.subschemeι
      (pullback.fst gen J.subschemeι) (pullback.snd gen J.subschemeι) gen (IsPullback.of_hasPullback gen J.subschemeι) W

    have L1 := Scheme.ker_ideal_of_isPullback_of_isOpenImmersion h
      (pullback.snd h gen) (pullback.fst h gen) gen (IsPullback.of_hasPullback h gen).flip W
    have hfst : pullback.fst h gen ≫ ι = pullback.snd h gen := by
      rw [← cancel_mono gen, Category.assoc]
      exact pullback.condition
    haveI : IsIso (pullback.fst h gen) := pullback_snd_iso_of_left_factors_mono ι gen
    have hk : (pullback.snd h gen).ker = I := by
      rw [← hfst, Scheme.Hom.ker_comp_of_isIso, Scheme.IdealSheafData.ker_subschemeι]
    change (J.comap gen).ideal W = I.ideal W
    rw [← hk, L1]
    change ((pullback.fst gen J.subschemeι).ker).ideal W = _
    rw [L2, Scheme.IdealSheafData.ker_subschemeι]

  have hsat : ∀ (ϖ : O), Irreducible ϖ → ∀ (U : X.affineOpens) (s : Γ(X, U)),
      X.presheaf.map (homOfLE (le_top : (U : X.Opens) ≤ ⊤)).op (q.appTop ((Scheme.ΓSpecIso (CommRingCat.of O)).inv ϖ)) * s
        ∈ J.ideal U → s ∈ J.ideal U := by
    intro ϖ hϖ U s hs
    rw [Scheme.Hom.ker_apply] at hs ⊢
    rw [RingHom.mem_ker, map_mul] at hs
    rw [RingHom.mem_ker]

    have hunit : IsUnit ((h.app U).hom (X.presheaf.map (homOfLE (le_top : (U : X.Opens) ≤ ⊤)).op
        (q.appTop ((Scheme.ΓSpecIso (CommRingCat.of O)).inv ϖ)))) := by
      have nat := congrArg (fun k => (CommRingCat.Hom.hom k) (q.appTop ((Scheme.ΓSpecIso (CommRingCat.of O)).inv ϖ)))
        (h.naturality (homOfLE (le_top : (U : X.Opens) ≤ ⊤)).op)
      simp only [CommRingCat.hom_comp, RingHom.coe_comp, Function.comp_apply] at nat
      erw [nat]
      refine IsUnit.map _ ?_
      have hcomp : h.appTop (q.appTop ((Scheme.ΓSpecIso (CommRingCat.of O)).inv ϖ)) =
          (ι ≫ pullback.snd f gT).appTop (ψ.appTop ((Scheme.ΓSpecIso (CommRingCat.of O)).inv ϖ)) := by
        have e1 : h ≫ q = (ι ≫ pullback.snd f gT) ≫ ψ := by
          simp only [h, gen, q, Category.assoc, mapOnProdOver_snd]
        have e2 := congrArg (fun k => (CommRingCat.Hom.hom k) ((Scheme.ΓSpecIso (CommRingCat.of O)).inv ϖ))
          (show q.appTop ≫ h.appTop = ψ.appTop ≫ (ι ≫ pullback.snd f gT).appTop by
            rw [← Scheme.Hom.comp_appTop, ← Scheme.Hom.comp_appTop, e1])
        simpa only [CommRingCat.hom_comp, RingHom.coe_comp, Function.comp_apply] using e2
      change IsUnit ((CommRingCat.Hom.hom (Scheme.Hom.appTop h)) _)
      erw [hcomp]
      refine IsUnit.map _ ?_
      have hψϖ : ψ.appTop ((Scheme.ΓSpecIso (CommRingCat.of O)).inv ϖ) =
          (Scheme.ΓSpecIso (CommRingCat.of T')).inv (algebraMap O T' ϖ) := by
        have e3 := congrArg (fun k => (CommRingCat.Hom.hom k) ϖ)
          (Scheme.ΓSpecIso_inv_naturality (CommRingCat.ofHom (algebraMap O T')))
        simp only [CommRingCat.hom_comp, RingHom.coe_comp, Function.comp_apply, CommRingCat.hom_ofHom] at e3
        exact e3.symm
      erw [hψϖ]
      refine IsUnit.map _ ?_
      exact IsUnit.mk0 _ (fun h0 => hϖ.ne_zero ((IsFractionRing.injective O T') (by rw [h0, map_zero])))
    exact (hunit.mul_right_eq_zero).mp hs
  exact ⟨hJE, hsat⟩
