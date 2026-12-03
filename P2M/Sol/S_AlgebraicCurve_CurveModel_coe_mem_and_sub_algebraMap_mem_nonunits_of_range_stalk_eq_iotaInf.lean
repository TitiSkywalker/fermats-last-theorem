import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Basic
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Quiver.ReflQuiver
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Manifold.Sheaf.LocallyRingedSpace
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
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
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.AlgebraicGeometry.AlgClosed.Basic
import Mathlib.AlgebraicGeometry.Morphisms.Etale
import Mathlib.AlgebraicGeometry.ValuativeCriterion
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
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
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.MeasureTheory.Measure.FiniteMeasure
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Interval.Basic
import Mathlib.RepresentationTheory.Homological.GroupCohomology.Basic
import Mathlib.RepresentationTheory.Invariants
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.Valuation.Discrete.IsDiscreteValuationRing
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Definitions.Def_AlgebraicCurve_CurveModelConstruction
import P2M.Util
namespace P2MW.S_AlgebraicCurve_CurveModel_coe_mem_and_sub_algebraMap_mem_nonunits_of_range_stalk_eq_iotaInf

set_option autoImplicit false
set_option synthInstance.maxHeartbeats 1600000
set_option maxHeartbeats 6400000

p2m_open "CategoryTheory AlgebraicGeometry IntermediateField AlgebraicCurve P2MW.S_AlgebraicCurve_CurveModel_coe_mem_and_sub_algebraMap_mem_nonunits_of_range_stalk_eq_iotaInf.AlgebraicCurve AlgebraicCurve.CurveModel P2MW.S_AlgebraicCurve_CurveModel_coe_mem_and_sub_algebraMap_mem_nonunits_of_range_stalk_eq_iotaInf.AlgebraicCurve.CurveModel"

noncomputable section

namespace AlgebraicCurve
p2m_export "AlgebraicCurve" "CurveModel Place"
namespace CurveModel
p2m_export "AlgebraicCurve.CurveModel" "inclInf glued ιInf ιU ιU_eq' gluedFunctionFieldEquiv range_ffEquiv_symm_comp_algebraMap_stalk chartRing"
namespace CentreSP
p2m_open "AlgebraicCurve.CurveModel AlgebraicCurve"

universe u

variable (K : Type u) [Field K] {L : Type u} [Field L] [Algebra K L] (t : L) [Fact (t ≠ 0)]
  [FiniteDimensional ↥K⟮t⟯ L]

theorem spec_map_base_closedPoint_asIdeal {A : Type u} [CommRing A] (χ : A →+* K) :
    ((Spec.map (CommRingCat.ofHom χ)).base (IsLocalRing.closedPoint K)).asIdeal = RingHom.ker χ := by
  rw [Spec.map_base]
  show (PrimeSpectrum.comap (CommRingCat.ofHom χ).hom (IsLocalRing.closedPoint K)).asIdeal = _
  rw [PrimeSpectrum.comap_asIdeal, CommRingCat.hom_ofHom, RingHom.ker_eq_comap_bot]
  congr 1
  exact (IsLocalRing.closedPoint K).asIdeal.eq_bot_of_prime

theorem chart
    (A : Subalgebra K L) (i : ↥A →ₐ[K] ↥(chartRing K ({t, t⁻¹} : Set L)))
    (hi : ∀ a : A, (i a : L) = a)
    (ιA : Spec (CommRingCat.of ↥A) ⟶ glued K t) [IsOpenImmersion ιA]
    [IsOpenImmersion (Spec.map (CommRingCat.ofHom i.toRingHom))]
    (comm : Spec.map (CommRingCat.ofHom i.toRingHom) ≫ ιA = ιU K t)
    (P : closedPoints (glued K t) → Place K L)
    (hPst : ∀ x : closedPoints (glued K t),
      (((gluedFunctionFieldEquiv K t).symm : (glued K t).functionField ≃+* L).toRingHom.comp
          (algebraMap ((glued K t).presheaf.stalk x.1) (glued K t).functionField)).range =
        (P x).toValuationSubring.toSubring)
    (χ : ↥A →ₐ[K] K) (z : closedPoints (glued K t))
    (hz : z.1 = ιA.base ((Spec.map (CommRingCat.ofHom χ.toRingHom)).base
      (IsLocalRing.closedPoint K))) (c : ↥A) :
    (c : L) ∈ (P z).toValuationSubring ∧
      (c : L) - algebraMap K L (χ c) ∈ (P z).toValuationSubring.nonunits := by
  obtain ⟨z₁, hzc⟩ := z
  subst hz

  have hset : ∀ y : L, y ∈ (P ⟨_, hzc⟩).toValuationSubring ↔
      ∃ a b : A, b ∉ RingHom.ker χ.toRingHom ∧ y = (a : L) * ((b : A) : L)⁻¹ := by
    intro y
    have h1 := range_ffEquiv_symm_comp_algebraMap_stalk K t A i hi ιA comm
      ((Spec.map (CommRingCat.ofHom χ.toRingHom)).base (IsLocalRing.closedPoint K))
    rw [spec_map_base_closedPoint_asIdeal] at h1
    have h2 := hPst ⟨_, hzc⟩
    rw [← ValuationSubring.mem_toSubring, ← h2, ← SetLike.mem_coe]
    show y ∈ ((((gluedFunctionFieldEquiv K t).symm : (glued K t).functionField ≃+* L).toRingHom.comp
        (algebraMap ((glued K t).presheaf.stalk
          (ιA.base ((Spec.map (CommRingCat.ofHom χ.toRingHom)).base (IsLocalRing.closedPoint K))))
          (glued K t).functionField)).range : Set L) ↔ _
    rw [h1]
    rfl
  have hker : ∀ a : A, a ∈ RingHom.ker χ.toRingHom ↔ χ a = 0 := fun a => RingHom.mem_ker
  have hone : (1 : A) ∉ RingHom.ker χ.toRingHom := by
    rw [hker, map_one]; exact one_ne_zero

  have hmem : ∀ a : A, (a : L) ∈ (P ⟨_, hzc⟩).toValuationSubring := fun a =>
    (hset _).mpr ⟨a, 1, hone, by simp⟩
  refine ⟨hmem c, ?_⟩

  set e : A := c - algebraMap K A (χ c) with he
  have heker : e ∈ RingHom.ker χ.toRingHom := by
    rw [hker, he, map_sub, AlgHom.commutes, Algebra.algebraMap_self, RingHom.id_apply, sub_self]
  have hecoe : (e : L) = (c : L) - algebraMap K L (χ c) := by
    rw [he, Subalgebra.coe_sub, IsScalarTower.algebraMap_apply K A L]
    rfl
  rw [← hecoe, ValuationSubring.mem_nonunits_iff_exists_mem_maximalIdeal]
  refine ⟨hmem e, ?_⟩
  rw [IsLocalRing.mem_maximalIdeal, mem_nonunits_iff]
  intro hunit
  obtain ⟨u, hu⟩ := hunit.exists_right_inv
  obtain ⟨a, b, hb, hab⟩ := (hset (u : L)).mp u.2
  have hb0 : ((b : A) : L) ≠ 0 := by
    intro h0
    apply hb
    rw [hker, show b = 0 from Subtype.ext h0, map_zero]

  have h1 : (e : L) * (u : L) = 1 := by
    have := congrArg (fun w : (P ⟨_, hzc⟩).toValuationSubring => (w : L)) hu
    simp only [MulMemClass.coe_mul, OneMemClass.coe_one] at this
    exact this
  rw [hab] at h1
  have h2 : ((e * a : A) : L) = ((b : A) : L) := by
    rw [Subalgebra.coe_mul]
    field_simp at h1
    linear_combination h1
  have h3 : e * a = b := Subtype.ext h2
  apply hb
  rw [← h3]
  exact Ideal.mul_mem_right _ _ heker

end AlgebraicCurve.CurveModel.CentreSP

end

universe u

open _root_.AlgebraicCurve.CurveModel _root_.P2MW.S_AlgebraicCurve_CurveModel_coe_mem_and_sub_algebraMap_mem_nonunits_of_range_stalk_eq_iotaInf.AlgebraicCurve.CurveModel in

theorem solution
    (K : Type u) [Field K] {L : Type u} [Field L] [Algebra K L] (t : L) [Fact (t ≠ 0)]
    [FiniteDimensional ↥K⟮t⟯ L]
    (P : closedPoints (glued K t) → Place K L)
    (hPst : ∀ x : closedPoints (glued K t),
      (((gluedFunctionFieldEquiv K t).symm : (glued K t).functionField ≃+* L).toRingHom.comp
          (algebraMap ((glued K t).presheaf.stalk x.1) (glued K t).functionField)).range =
        (P x).toValuationSubring.toSubring)
    (χ : ↥(chartRing K ({t⁻¹} : Set L)) →ₐ[K] K)
    (z : closedPoints (glued K t))
    (hz : z.1 = (ιInf K t).base ((Spec.map (CommRingCat.ofHom χ.toRingHom)).base
      (IsLocalRing.closedPoint K))) :
    ∀ c : ↥(chartRing K ({t⁻¹} : Set L)),
      (c : L) ∈ (P z).toValuationSubring ∧
        (c : L) - algebraMap K L (χ c) ∈ (P z).toValuationSubring.nonunits := fun c =>
  AlgebraicCurve.CurveModel.CentreSP.chart K t (chartRing K ({t⁻¹} : Set L)) (inclInf K t)
    (fun _ => rfl) (ιInf K t) (ιU_eq' K t).symm P hPst χ z hz c
