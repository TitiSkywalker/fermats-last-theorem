import Mathlib.AlgebraicGeometry.EllipticCurve.Affine.Point
import Mathlib.RingTheory.DedekindDomain.Dvr
import Mathlib.FieldTheory.IsAlgClosed.Basic
import P2M.Util
import Mathlib.Algebra.AffineMonoid.Basic
import Mathlib.Algebra.Azumaya.Basic
import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicGeometry.Noetherian
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.MarkovCategory.Positive
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.FieldTheory.PurelyInseparable.Exponent
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.Category.Semilat
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.Etale.StandardEtale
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
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Ring.Compact
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Category.LightProfinite.Basic
import Mathlib.Algebra.Azumaya.Defs
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
import Mathlib.Algebra.Central.End
import Mathlib.Algebra.Central.TensorProduct
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.AlgebraicGeometry.Morphisms.FinitePresentation
import Mathlib.AlgebraicGeometry.Morphisms.Immersion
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
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.CopyDiscardCategory.Deterministic
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Limits.Shapes.Countable
import Mathlib.CategoryTheory.MarkovCategory.Basic
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Monoidal.Skeleton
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
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Etale.Field
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Flat.Rank
import Mathlib.RingTheory.Ideal.AssociatedPrime.Finiteness
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LocalRing.Quotient
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleModule.Isotypic
import Mathlib.RingTheory.SimpleRing.Congr
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.SimpleRing.Matrix
import Mathlib.RingTheory.Smooth.Flat
import Mathlib.RingTheory.UniqueFactorizationDomain.ClassGroup
import Mathlib.Topology.Algebra.Module.Compact
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Category.Profinite.AsLimit
import Mathlib.Topology.Category.Profinite.CofilteredLimit
import Mathlib.Topology.ClopenBox
import Mathlib.Topology.Separation.Connected

namespace P2MW.S_WeierstrassCurve_Affine_CoordinateRing_isDedekindDomain

p2m_open "Polynomial WeierstrassCurve P2MW.S_WeierstrassCurve_Affine_CoordinateRing_isDedekindDomain.WeierstrassCurve WeierstrassCurve.Affine P2MW.S_WeierstrassCurve_Affine_CoordinateRing_isDedekindDomain.WeierstrassCurve.Affine WeierstrassCurve.Affine.CoordinateRing P2MW.S_WeierstrassCurve_Affine_CoordinateRing_isDedekindDomain.WeierstrassCurve.Affine.CoordinateRing"
open scoped Polynomial.Bivariate

local macro "C_simp" : tactic =>
  `(tactic| simp only [map_ofNat, C_0, C_1, C_neg, C_add, C_sub, C_mul, C_pow])

namespace WeierstrassCurve
p2m_export "WeierstrassCurve" "Affine a₃ a₁ map Affine.CoordinateRing mk a₄ a₂ toAffine Affine.Point Δ"
namespace Affine
p2m_export "WeierstrassCurve.Affine" "Equation negY CoordinateRing map evalEval_polynomialX Nonsingular Point evalEval_polynomialY equation_iff_nonsingular CoordinateRing.basis equation_iff polynomial"
namespace CoordinateRing
p2m_export "WeierstrassCurve.Affine.CoordinateRing" "XYIdeal quotientXYIdealEquiv XClass_ne_zero YClass mk map XClass"
namespace DetInfra
p2m_open "WeierstrassCurve.Affine.CoordinateRing WeierstrassCurve.Affine WeierstrassCurve"

open IsLocalRing

variable {F : Type*} [Field F] {W : Affine F}

lemma XYIdeal_eq_map (x : F) (y : F[X]) :
    XYIdeal W x y = Ideal.map (mk W) (Ideal.span {C (X - C x), Y - C y}) := by
  simp only [XYIdeal, XClass, YClass, ← Set.image_pair, ← Ideal.map_span]

lemma mk_mem_XYIdeal_of_evalEval_eq_zero (x y : F) {p : F[X][Y]} (hp : p.evalEval x y = 0) :
    mk W p ∈ XYIdeal W x (C y) := by
  rw [XYIdeal_eq_map]
  exact Ideal.mem_map_of_mem _ (mem_span_C_X_sub_C_X_sub_C_iff_eval_eval_eq_zero.mpr hp)

lemma mk_mem_XYIdeal_iff' {x y : F} (h : W.Equation x y) (p : F[X][Y]) :
    mk W p ∈ XYIdeal W x (C y) ↔ p.evalEval x y = 0 := by
  refine ⟨fun hp => ?_, mk_mem_XYIdeal_of_evalEval_eq_zero x y⟩
  rw [XYIdeal_eq_map, Ideal.mem_map_iff_of_surjective _ AdjoinRoot.mk_surjective] at hp
  obtain ⟨q, hq, hqp⟩ := hp
  obtain ⟨r, hr⟩ := AdjoinRoot.mk_eq_mk.mp hqp
  have hW : W.polynomial ∈ Ideal.span {C (X - C x), Y - C (C y)} :=
    mem_span_C_X_sub_C_X_sub_C_iff_eval_eval_eq_zero.mpr h
  have : p = q - W.polynomial * r := by rw [← hr]; ring
  rw [this]
  exact mem_span_C_X_sub_C_X_sub_C_iff_eval_eval_eq_zero.mp
    (Ideal.sub_mem _ hq (Ideal.mul_mem_right _ _ hW))

lemma isMaximal_XYIdeal' {x y : F} (h : W.Equation x y) : (XYIdeal W x (C y)).IsMaximal :=
  Ideal.Quotient.maximal_of_isField _ <|
    MulEquiv.isField (Field.toIsField F) (quotientXYIdealEquiv (W' := W) h).toMulEquiv

lemma XYIdeal_ne_bot (x : F) (y : F[X]) : XYIdeal W x y ≠ ⊥ := fun h0 =>
  XClass_ne_zero (W' := W) x <| by
    have : XClass W x ∈ XYIdeal W x y := Ideal.subset_span (by simp)
    rwa [h0, Ideal.mem_bot] at this

theorem isMaximal_iff_exists_eq_XYIdeal' [IsAlgClosed F] (I : Ideal W.CoordinateRing) :
    I.IsMaximal ↔ ∃ x y : F, W.Equation x y ∧ I = XYIdeal W x (C y) := by
  constructor
  · intro hI
    letI := Ideal.Quotient.field I
    have : Module.Finite F (W.CoordinateRing ⧸ I) :=
      finite_of_finite_type_of_isJacobsonRing F _
    have hbij := IsAlgClosed.algebraMap_bijective_of_isIntegral (k := F)
      (K := W.CoordinateRing ⧸ I)
    obtain ⟨x, hx⟩ := hbij.2 (Ideal.Quotient.mk I (mk W (C X)))
    obtain ⟨y, hy⟩ := hbij.2 (Ideal.Quotient.mk I (mk W Y))
    have hxI : XClass W x ∈ I := by
      rw [← Ideal.Quotient.eq_zero_iff_mem]
      simp only [XClass, map_sub, ← hx, sub_eq_zero]
      rfl
    have hyI : YClass W (C y) ∈ I := by
      rw [← Ideal.Quotient.eq_zero_iff_mem]
      simp only [YClass, map_sub, ← hy, sub_eq_zero]
      rfl
    have hle : XYIdeal W x (C y) ≤ I :=
      Ideal.span_le.mpr (Set.insert_subset_iff.mpr ⟨hxI, Set.singleton_subset_iff.mpr hyI⟩)
    have heq : W.Equation x y := by
      by_contra hne
      refine hI.ne_top (I.eq_top_of_isUnit_mem (hle <| mk_mem_XYIdeal_of_evalEval_eq_zero x y
        (p := W.polynomial - C (C (W.polynomial.evalEval x y))) ?_) ?_)
      · simp only [evalEval_sub, evalEval_CC, sub_self]
      · rw [map_sub, AdjoinRoot.mk_self, zero_sub, IsUnit.neg_iff]
        exact (Ne.isUnit hne).map (algebraMap F W.CoordinateRing)
    exact ⟨x, y, heq, ((isMaximal_XYIdeal' heq).eq_of_le hI.ne_top hle).symm⟩
  · rintro ⟨x, y, h, rfl⟩
    exact isMaximal_XYIdeal' h

lemma span_pair_eq_span_singleton_of_mul_eq {R : Type*} [CommRing R] {a b c u : R}
    (hu : IsUnit u) (h : b * u = a * c) : Ideal.span {a, b} = Ideal.span {a} := by
  refine le_antisymm (Ideal.span_le.mpr <| Set.insert_subset_iff.mpr
    ⟨Ideal.mem_span_singleton_self a, Set.singleton_subset_iff.mpr ?_⟩)
    (Ideal.span_mono <| Set.singleton_subset_iff.mpr <| Set.mem_insert _ _)
  obtain ⟨u, rfl⟩ := hu
  exact Ideal.mem_span_singleton'.mpr ⟨c * ↑u⁻¹, by
    rw [show c * ↑u⁻¹ * a = a * c * ↑u⁻¹ by ring, ← h, Units.mul_inv_cancel_right]⟩

lemma map_XYIdeal {S : Type*} [CommRing S] (f : W.CoordinateRing →+* S) (x : F) (y : F[X]) :
    (XYIdeal W x y).map f = Ideal.span {f (XClass W x), f (YClass W y)} := by
  rw [XYIdeal, Ideal.map_span, Set.image_pair]

theorem isPrincipal_maximalIdeal_localization {x y : F} (h : W.Nonsingular x y)
    [(XYIdeal W x (C y)).IsPrime] :
    (maximalIdeal (Localization.AtPrime (XYIdeal W x (C y)))).IsPrincipal := by
  set L := Localization.AtPrime (XYIdeal W x (C y))
  have hI : maximalIdeal L =
      Ideal.span {algebraMap _ L (XClass W x), algebraMap _ L (YClass W (C y))} := by
    rw [← Localization.AtPrime.map_eq_maximalIdeal, map_XYIdeal]

  set g : F[X][Y] := C (X ^ 2 + C (x + W.a₂) * X + C (x ^ 2 + W.a₂ * x + W.a₄)) - C (C W.a₁) * Y
    with hg
  have key : YClass W (C y) * YClass W (C (W.negY x y)) = XClass W x * mk W g := by
    simp only [YClass, XClass, ← map_mul]
    exact AdjoinRoot.mk_eq_mk.mpr ⟨1, by
      linear_combination (norm := (rw [hg, negY, polynomial]; C_simp; ring1))
        congr_arg C (congr_arg C ((equation_iff ..).mp h.left).symm)⟩
  have key' : algebraMap _ L (YClass W (C y)) * algebraMap _ L (YClass W (C (W.negY x y))) =
      algebraMap _ L (XClass W x) * algebraMap _ L (mk W g) := by
    rw [← map_mul, ← map_mul, key]
  have hmem : ∀ p : F[X][Y], mk W p ∈ XYIdeal W x (C y) ↔ p.evalEval x y = 0 :=
    mk_mem_XYIdeal_iff' h.left
  rcases h.right with hx | hy
  ·
    have hgu : IsUnit (algebraMap _ L (mk W g)) := by
      rw [IsLocalization.AtPrime.isUnit_to_map_iff L (XYIdeal W x (C y))]
      intro (hgI : mk W g ∈ XYIdeal W x (C y))
      apply hx
      have h0 := (hmem g).mp hgI
      rw [evalEval_polynomialX]
      simp only [hg, evalEval_sub, evalEval_mul, evalEval_C, evalEval_X, eval_add, eval_mul,
        eval_pow, eval_C, eval_X] at h0
      linear_combination -h0
    refine ⟨⟨algebraMap _ L (YClass W (C y)), ?_⟩⟩
    rw [hI, Ideal.span_insert, sup_comm, ← Ideal.span_insert]
    exact span_pair_eq_span_singleton_of_mul_eq hgu key'.symm
  ·
    have hyu : IsUnit (algebraMap _ L (YClass W (C (W.negY x y)))) := by
      rw [IsLocalization.AtPrime.isUnit_to_map_iff L (XYIdeal W x (C y))]
      intro (hyI : mk W (Y - C (C (W.negY x y))) ∈ XYIdeal W x (C y))
      apply hy
      have h0 := (hmem _).mp hyI
      rw [evalEval_polynomialY]
      simp only [evalEval_sub, evalEval_CC, evalEval_X, negY] at h0
      linear_combination h0
    refine ⟨⟨algebraMap _ L (XClass W x), ?_⟩⟩
    rw [hI]
    exact span_pair_eq_span_singleton_of_mul_eq hyu key'

theorem isDiscreteValuationRing_localization_XYIdeal' {x y : F} (h : W.Nonsingular x y)
    [(XYIdeal W x (C y)).IsPrime] :
    IsDiscreteValuationRing (Localization.AtPrime (XYIdeal W x (C y))) := by
  have hnf := IsLocalization.AtPrime.not_isField W.CoordinateRing (XYIdeal_ne_bot x (C y))
    (Localization.AtPrime (XYIdeal W x (C y)))
  haveI : IsNoetherianRing (Localization.AtPrime (XYIdeal W x (C y))) :=
    IsLocalization.isNoetherianRing (XYIdeal W x (C y)).primeCompl _ inferInstance
  exact ((IsDiscreteValuationRing.TFAE _ hnf).out 0 4).mpr
    (isPrincipal_maximalIdeal_localization h)

scoped instance : Module.Finite F[X] W.CoordinateRing := Module.Finite.of_basis (CoordinateRing.basis W)

lemma isMaximal_of_isPrime_of_ne_bot (P : Ideal W.CoordinateRing) [P.IsPrime] (hP : P ≠ ⊥) :
    P.IsMaximal :=
  Ideal.isMaximal_of_isIntegral_of_isMaximal_comap (R := F[X]) P <|
    IsPrime.to_maximal_ideal (Ideal.under_ne_bot F[X] hP)

theorem isDedekindDomain_of_isAlgClosed' [IsAlgClosed F] [W.IsElliptic] :
    IsDedekindDomain W.CoordinateRing := by
  have : IsDedekindDomainDvr W.CoordinateRing := by
    refine ⟨fun P hP hPp => ?_⟩
    have hmax : P.IsMaximal := isMaximal_of_isPrime_of_ne_bot P hP
    obtain ⟨x, y, hxy, rfl⟩ := (isMaximal_iff_exists_eq_XYIdeal' P).mp hmax
    exact isDiscreteValuationRing_localization_XYIdeal' (equation_iff_nonsingular.mp hxy)
  infer_instance

end WeierstrassCurve.Affine.CoordinateRing.DetInfra
p2m_reactivate "P2MW.S_WeierstrassCurve_Affine_CoordinateRing_isDedekindDomain.WeierstrassCurve P2MW.S_WeierstrassCurve_Affine_CoordinateRing_isDedekindDomain.WeierstrassCurve.Affine P2MW.S_WeierstrassCurve_Affine_CoordinateRing_isDedekindDomain.WeierstrassCurve.Affine.CoordinateRing P2MW.S_WeierstrassCurve_Affine_CoordinateRing_isDedekindDomain.WeierstrassCurve.Affine.CoordinateRing.DetInfra"
p2m_reactivate "P2MW.S_WeierstrassCurve_Affine_CoordinateRing_isDedekindDomain.WeierstrassCurve P2MW.S_WeierstrassCurve_Affine_CoordinateRing_isDedekindDomain.WeierstrassCurve.Affine P2MW.S_WeierstrassCurve_Affine_CoordinateRing_isDedekindDomain.WeierstrassCurve.Affine.CoordinateRing"
p2m_reactivate "P2MW.S_WeierstrassCurve_Affine_CoordinateRing_isDedekindDomain.WeierstrassCurve P2MW.S_WeierstrassCurve_Affine_CoordinateRing_isDedekindDomain.WeierstrassCurve.Affine"
p2m_reactivate "P2MW.S_WeierstrassCurve_Affine_CoordinateRing_isDedekindDomain.WeierstrassCurve"

open WeierstrassCurve.Affine.CoordinateRing.DetInfra

theorem solution {K : Type*} [Field K] [IsAlgClosed K] (W : WeierstrassCurve K) [W.IsElliptic] : IsDedekindDomain W.toAffine.CoordinateRing :=
  isDedekindDomain_of_isAlgClosed' (W := W.toAffine)

end S_WeierstrassCurve_Affine_CoordinateRing_isDedekindDomain
end P2MW

-- merged from Theorems/Thm_WeierstrassCurve_Affine_CoordinateRing_isDedekindDomain.lean
section
open Polynomial WeierstrassCurve WeierstrassCurve.Affine WeierstrassCurve.Affine.CoordinateRing
open scoped Polynomial.Bivariate
theorem WeierstrassCurve.Affine.CoordinateRing.isDedekindDomain {K : Type*} [Field K] [IsAlgClosed K] (W : WeierstrassCurve K) [W.IsElliptic] : IsDedekindDomain W.toAffine.CoordinateRing := by p2m_exact_reverting @_root_.P2MW.S_WeierstrassCurve_Affine_CoordinateRing_isDedekindDomain.solution

end
