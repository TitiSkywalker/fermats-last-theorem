import Mathlib.Algebra.AffineMonoid.Basic
import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Action.Concrete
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
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.GroupTheory.MonoidLocalization.Order
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.NumberField.Cyclotomic.Ideal
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.AdicCompletion.AsTensorProduct
import Mathlib.RingTheory.AdicCompletion.LocalRing
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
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
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.Category.Bipointed
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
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
import Mathlib.Lean.Elab.Tactic.Basic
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
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RingTheory.AdicCompletion.Completeness
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.AssociatedPrime.Finiteness
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Polynomial.Cyclotomic.Factorization
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.RootsOfUnity.CyclotomicUnits
import Mathlib.RingTheory.UniqueFactorizationDomain.ClassGroup
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Topology.Algebra.LinearMapCompletion
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_IsIntegrallyClosed_localization_atPrime_of_adicCompletion

set_option autoImplicit false

open IsLocalRing Polynomial

set_option synthInstance.maxHeartbeats 1600000
set_option maxHeartbeats 6400000

theorem solution
    (R : Type*) [CommRing R] [IsDomain R] [IsNoetherianRing R] (𝔪 : Ideal R) [𝔪.IsMaximal]
    [IsDomain (AdicCompletion 𝔪 R)] [IsIntegrallyClosed (AdicCompletion 𝔪 R)] :
    IsIntegrallyClosed (Localization.AtPrime 𝔪) := by
  classical
  have hfg : 𝔪.FG := IsNoetherian.noetherian _

  set J : Ideal (AdicCompletion 𝔪 R) := 𝔪.map (algebraMap R (AdicCompletion 𝔪 R)) with hJ
  have hker1 : ∀ x : (AdicCompletion 𝔪 R), AdicCompletion.evalₐ 𝔪 1 x = 0 ↔ x ∈ J := by
    intro x
    rw [hJ]
    have h1 : x ∈ 𝔪.map (algebraMap R (AdicCompletion 𝔪 R)) ↔ x ∈ ((𝔪 ^ 1) • ⊤ : Submodule R (AdicCompletion 𝔪 R)) := by
      rw [pow_one, Ideal.smul_top_eq_map, Submodule.restrictScalars_mem]
    rw [h1, AdicCompletion.pow_smul_top_eq_ker_eval hfg, LinearMap.mem_ker]
    constructor
    · intro h0
      rw [← AdicCompletion.factor_evalₐ_eq_eval 𝔪 x (le_of_eq (by rw [smul_eq_mul, Ideal.mul_top])), h0, map_zero]
    · intro h0
      rw [← AdicCompletion.factor_eval_eq_evalₐ 𝔪 x (le_of_eq (by rw [smul_eq_mul, Ideal.mul_top])), h0, map_zero]
  haveI : (𝔪 ^ 1).IsMaximal := by rw [pow_one]; infer_instance
  have hJker : J = RingHom.ker (AdicCompletion.evalₐ 𝔪 1).toRingHom := by
    ext x; rw [RingHom.mem_ker]; exact (hker1 x).symm
  haveI hJmax : J.IsMaximal := by
    letI : Field (R ⧸ 𝔪 ^ 1) := Ideal.Quotient.field (𝔪 ^ 1)
    rw [hJker]
    exact RingHom.ker_isMaximal_of_surjective _ (AdicCompletion.surjective_evalₐ 𝔪 1)
  haveI : IsAdicComplete J (AdicCompletion 𝔪 R) :=
    (IsAdicComplete.map_algebraMap_iff (I := 𝔪) (S := AdicCompletion 𝔪 R) (M := AdicCompletion 𝔪 R)).mpr (AdicCompletion.isAdicComplete hfg)
  haveI hRhloc : IsLocalRing (AdicCompletion 𝔪 R) := isLocalRing_of_isAdicComplete_maximal J
  have hmaxRh : maximalIdeal (AdicCompletion 𝔪 R) = J := (IsLocalRing.eq_maximalIdeal hJmax).symm
  have hunit : ∀ s ∈ 𝔪.primeCompl, IsUnit (algebraMap R (AdicCompletion 𝔪 R) s) := by
    intro s hs
    by_contra hnu
    have h1 : algebraMap R (AdicCompletion 𝔪 R) s ∈ J := hmaxRh ▸ (IsLocalRing.mem_maximalIdeal _).mpr hnu
    rw [← hker1, AdicCompletion.algebraMap_apply, AdicCompletion.evalₐ_of, Algebra.algebraMap_self, RingHom.id_apply,
      Ideal.Quotient.eq_zero_iff_mem, pow_one] at h1
    exact hs h1

  let j : (Localization.AtPrime 𝔪) →+* (AdicCompletion 𝔪 R) := IsLocalization.lift (M := 𝔪.primeCompl) (g := algebraMap R (AdicCompletion 𝔪 R)) (fun y => hunit y y.2)
  have hj : ∀ r : R, j (algebraMap R (Localization.AtPrime 𝔪) r) = algebraMap R (AdicCompletion 𝔪 R) r := fun r => IsLocalization.lift_eq _ r
  letI algSRh : Algebra (Localization.AtPrime 𝔪) (AdicCompletion 𝔪 R) := j.toAlgebra
  haveI : IsScalarTower R (Localization.AtPrime 𝔪) (AdicCompletion 𝔪 R) := IsScalarTower.of_algebraMap_eq fun r => (hj r).symm
  haveI : Module.Flat (Localization.AtPrime 𝔪) (AdicCompletion 𝔪 R) := (Module.flat_iff_of_isLocalization (Localization.AtPrime 𝔪) 𝔪.primeCompl (AdicCompletion 𝔪 R)).mpr inferInstance
  haveI : IsLocalHom (algebraMap (Localization.AtPrime 𝔪) (AdicCompletion 𝔪 R)) := by
    constructor
    intro x hx
    by_contra hnu
    have hxm : x ∈ maximalIdeal (Localization.AtPrime 𝔪) := (IsLocalRing.mem_maximalIdeal _).mpr hnu
    rw [← Localization.AtPrime.map_eq_maximalIdeal] at hxm
    have : algebraMap (Localization.AtPrime 𝔪) (AdicCompletion 𝔪 R) x ∈ (𝔪.map (algebraMap R (Localization.AtPrime 𝔪))).map (algebraMap (Localization.AtPrime 𝔪) (AdicCompletion 𝔪 R)) := Ideal.mem_map_of_mem _ hxm
    rw [Ideal.map_map, ← IsScalarTower.algebraMap_eq, ← hJ, ← hmaxRh] at this
    exact (IsLocalRing.mem_maximalIdeal _).mp this hx
  haveI : Module.FaithfullyFlat (Localization.AtPrime 𝔪) (AdicCompletion 𝔪 R) := Module.FaithfullyFlat.of_flat_of_isLocalHom
  have hcontr : ∀ I : Ideal (Localization.AtPrime 𝔪), (I.map (algebraMap (Localization.AtPrime 𝔪) (AdicCompletion 𝔪 R))).comap (algebraMap (Localization.AtPrime 𝔪) (AdicCompletion 𝔪 R)) = I :=
    fun I => Ideal.comap_map_eq_self_of_faithfullyFlat I
  have hjinj : Function.Injective (algebraMap (Localization.AtPrime 𝔪) (AdicCompletion 𝔪 R)) := FaithfulSMul.algebraMap_injective (Localization.AtPrime 𝔪) (AdicCompletion 𝔪 R)

  have hjR : ∀ r : R, algebraMap (Localization.AtPrime 𝔪) (AdicCompletion 𝔪 R) (algebraMap R (Localization.AtPrime 𝔪) r) =
      algebraMap R (AdicCompletion 𝔪 R) r := hj
  refine (isIntegrallyClosed_iff (FractionRing R)).mpr fun {x} hx => ?_

  have hRinj : Function.Injective (algebraMap R (AdicCompletion 𝔪 R)) := by
    intro a b hab
    have := hjinj (a₁ := algebraMap R _ a) (a₂ := algebraMap R _ b) (by rw [hjR, hjR]; exact hab)
    exact IsLocalization.injective (Localization.AtPrime 𝔪) 𝔪.primeCompl_le_nonZeroDivisors this
  have hunits : ∀ y : nonZeroDivisors R, IsUnit (((algebraMap (AdicCompletion 𝔪 R) (FractionRing (AdicCompletion 𝔪 R))).comp
      (algebraMap R (AdicCompletion 𝔪 R))) y) := by
    intro y
    apply IsUnit.mk0
    rw [RingHom.comp_apply, map_ne_zero_iff _ (IsFractionRing.injective (AdicCompletion 𝔪 R) (FractionRing (AdicCompletion 𝔪 R))),
      map_ne_zero_iff _ hRinj]
    exact nonZeroDivisors.ne_zero y.2
  let jK : FractionRing R →+* FractionRing (AdicCompletion 𝔪 R) :=
    IsLocalization.lift (M := nonZeroDivisors R)
      (g := (algebraMap (AdicCompletion 𝔪 R) (FractionRing (AdicCompletion 𝔪 R))).comp (algebraMap R (AdicCompletion 𝔪 R))) hunits
  have hjKR : ∀ r : R, jK (algebraMap R (FractionRing R) r) =
      algebraMap (AdicCompletion 𝔪 R) (FractionRing (AdicCompletion 𝔪 R)) (algebraMap R (AdicCompletion 𝔪 R) r) :=
    fun r => IsLocalization.lift_eq _ r
  have hcomm : (algebraMap (AdicCompletion 𝔪 R) (FractionRing (AdicCompletion 𝔪 R))).comp
      (algebraMap (Localization.AtPrime 𝔪) (AdicCompletion 𝔪 R)) = jK.comp (algebraMap (Localization.AtPrime 𝔪) (FractionRing R)) := by
    apply IsLocalization.ringHom_ext 𝔪.primeCompl
    ext r
    simp only [RingHom.comp_apply]
    rw [hjR, ← IsScalarTower.algebraMap_apply R (Localization.AtPrime 𝔪) (FractionRing R), hjKR]
  have hjK : ∀ s : Localization.AtPrime 𝔪, jK (algebraMap (Localization.AtPrime 𝔪) (FractionRing R) s) =
      algebraMap (AdicCompletion 𝔪 R) (FractionRing (AdicCompletion 𝔪 R)) (algebraMap (Localization.AtPrime 𝔪) (AdicCompletion 𝔪 R) s) :=
    fun s => (congrArg (fun φ : Localization.AtPrime 𝔪 →+* _ => φ s) hcomm).symm

  have hint : IsIntegral (AdicCompletion 𝔪 R) (jK x) := by
    obtain ⟨p, hpm, hpx⟩ := hx
    refine ⟨p.map (algebraMap (Localization.AtPrime 𝔪) (AdicCompletion 𝔪 R)), hpm.map _, ?_⟩
    rw [← aeval_def] at hpx ⊢
    rw [← map_aeval_eq_aeval_map hcomm, hpx, map_zero]
  obtain ⟨c, hc⟩ := (isIntegrallyClosed_iff (FractionRing (AdicCompletion 𝔪 R))).mp inferInstance hint

  obtain ⟨a, b, hb, rfl⟩ := IsFractionRing.div_surjective (A := Localization.AtPrime 𝔪) x
  have hb0 : b ≠ 0 := nonZeroDivisors.ne_zero hb
  have hjb0 : algebraMap (AdicCompletion 𝔪 R) (FractionRing (AdicCompletion 𝔪 R)) (algebraMap (Localization.AtPrime 𝔪) (AdicCompletion 𝔪 R) b) ≠ 0 := by
    rw [map_ne_zero_iff _ (IsFractionRing.injective (AdicCompletion 𝔪 R) (FractionRing (AdicCompletion 𝔪 R))), map_ne_zero_iff _ hjinj]
    exact hb0
  have hca : c * algebraMap (Localization.AtPrime 𝔪) (AdicCompletion 𝔪 R) b = algebraMap (Localization.AtPrime 𝔪) (AdicCompletion 𝔪 R) a := by
    apply IsFractionRing.injective (AdicCompletion 𝔪 R) (FractionRing (AdicCompletion 𝔪 R))
    rw [map_mul, hc, map_div₀, hjK, hjK, div_mul_cancel₀ _ hjb0]
  have hab : a ∈ Ideal.span {b} := by
    rw [← hcontr (Ideal.span {b}), Ideal.mem_comap, Ideal.map_span, Set.image_singleton, Ideal.mem_span_singleton]
    exact ⟨c, by rw [mul_comm, hca]⟩
  obtain ⟨d, hd⟩ := Ideal.mem_span_singleton'.mp hab
  refine ⟨d, ?_⟩
  rw [eq_div_iff ((map_ne_zero_iff _ (IsFractionRing.injective (Localization.AtPrime 𝔪) (FractionRing R))).mpr hb0), ← map_mul, hd]

end S_IsIntegrallyClosed_localization_atPrime_of_adicCompletion
end P2MW

-- merged from Theorems/Thm_IsIntegrallyClosed_localization_atPrime_of_adicCompletion.lean
section
set_option autoImplicit false

open IsLocalRing Polynomial

theorem IsIntegrallyClosed.localization_atPrime_of_adicCompletion
    (R : Type*) [CommRing R] [IsDomain R] [IsNoetherianRing R] (𝔪 : Ideal R) [𝔪.IsMaximal]
    [IsDomain (AdicCompletion 𝔪 R)] [IsIntegrallyClosed (AdicCompletion 𝔪 R)] :
    IsIntegrallyClosed (Localization.AtPrime 𝔪) := by p2m_exact_reverting @_root_.P2MW.S_IsIntegrallyClosed_localization_atPrime_of_adicCompletion.solution

end
