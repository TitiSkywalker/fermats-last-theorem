import Mathlib.Algebra.Azumaya.Basic
import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Action.Concrete
import Mathlib.CategoryTheory.MarkovCategory.Positive
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.FieldTheory.PurelyInseparable.Exponent
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Manifold.Sheaf.LocallyRingedSpace
import Mathlib.GroupTheory.IsPerfect
import Mathlib.LinearAlgebra.RootSystem.Defs
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.AdicCompletion.LocalRing
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.Ideal.Quotient.HasFiniteQuotients
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.TotallySplit
import Mathlib.RingTheory.Trace.Quotient
import Mathlib.RingTheory.WittVector.Compare
import Mathlib.RingTheory.WittVector.Complete
import Mathlib.RingTheory.WittVector.DiscreteValuationRing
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
import Mathlib.Topology.Category.LightProfinite.Basic
import Lean.Meta.Inductive
import Mathlib.Algebra.Azumaya.Defs
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
import Mathlib.Algebra.Central.End
import Mathlib.Algebra.Central.TensorProduct
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.PEmptyInstances
import Mathlib.Algebra.Polynomial.Bivariate
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.AlgebraicGeometry.Limits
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
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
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
import Mathlib.CategoryTheory.Preadditive.SingleObj
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Computability.Encoding
import Mathlib.Computability.TuringMachine.StackTuringMachine
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Matrix.DMatrix
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.Geometry.Manifold.Sheaf.Smooth
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.LinearAlgebra.LinearDisjoint
import Mathlib.LinearAlgebra.PerfectPairing.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.LinearAlgebra.Reflection
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Padics.RingHoms
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RingTheory.AdicCompletion.Completeness
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Etale.Field
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Flat.Rank
import Mathlib.RingTheory.Ideal.AssociatedPrime.Finiteness
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.IntegralClosure.IntegralRestrict
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.LocalRing.Quotient
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.Smooth.Flat
import Mathlib.RingTheory.UniqueFactorizationDomain.ClassGroup
import Mathlib.RingTheory.WittVector.Domain
import Mathlib.RingTheory.WittVector.MulCoeff
import Mathlib.RingTheory.WittVector.Teichmuller
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.LinearMapCompletion
import Mathlib.Topology.Category.Profinite.AsLimit
import Mathlib.Topology.Category.Profinite.CofilteredLimit
import Mathlib.Topology.ClopenBox
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_WittVector_exists_isDiscreteValuationRing_charZero_residueField_ringEquiv_ringHom_and_sq_eq_of_isAlgClosed

set_option autoImplicit false
set_option linter.unusedSectionVars false

open Polynomial

namespace T1L1DVR

section Adic

variable {R : Type*} [CommRing R] (I : Ideal R)

theorem isAdicComplete_of_linearEquiv {M N : Type*} [AddCommGroup M] [Module R M]
    [AddCommGroup N] [Module R N] (e : M ≃ₗ[R] N) [h : IsAdicComplete I M] :
    IsAdicComplete I N := by
  rw [← AdicCompletion.of_bijective_iff]
  have hM := (AdicCompletion.of_bijective_iff (I := I) (M := M)).mpr h
  have key : (AdicCompletion.of I N : N → AdicCompletion I N) =
      AdicCompletion.congr I e ∘ AdicCompletion.of I M ∘ e.symm := by
    funext x
    simp [AdicCompletion.congr_apply, AdicCompletion.map_of]
  rw [key]
  exact (AdicCompletion.congr I e).bijective.comp (hM.comp e.symm.bijective)

theorem isAdicComplete_pi (ι : Type*) [Fintype ι] [DecidableEq ι] [h : IsAdicComplete I R] :
    IsAdicComplete I (ι → R) := by
  rw [← AdicCompletion.of_bijective_iff]
  have hR := (AdicCompletion.of_bijective_iff (I := I) (M := R)).mpr h
  let e := AdicCompletion.piEquivOfFintype I (fun _ : ι => R)
  let F : (ι → R) → (ι → AdicCompletion I R) := fun x j => AdicCompletion.of I R (x j)
  have hF : Function.Bijective F := by
    constructor
    · intro x y hxy
      funext j
      exact hR.1 (congrFun hxy j)
    · intro y
      refine ⟨fun j => (hR.2 (y j)).choose, funext fun j => (hR.2 (y j)).choose_spec⟩
  have key : ∀ x, e (AdicCompletion.of I (ι → R) x) = F x := by
    intro x
    funext j
    simp [e, F, AdicCompletion.piEquivOfFintype_apply, AdicCompletion.pi, LinearMap.pi_apply,
      AdicCompletion.map_of]
  have key' : (AdicCompletion.of I (ι → R) : (ι → R) → _) = e.symm ∘ F := by
    funext x
    apply e.injective
    simp [key]
  rw [key']
  exact e.symm.bijective.comp hF

theorem isAdicComplete_of_sq {M : Type*} [AddCommGroup M] [Module R M] (J : Ideal R)
    [h : IsAdicComplete (J ^ 2) M] : IsAdicComplete J M := by
  have hH := isHausdorff_iff.mp h.toIsHausdorff
  have hP := isPrecomplete_iff.mp h.toIsPrecomplete
  haveI : IsHausdorff J M := isHausdorff_iff.mpr fun x hx => hH x fun n => by
    rw [← pow_mul]; exact hx (2 * n)
  haveI : IsPrecomplete J M := isPrecomplete_iff.mpr fun f hf => by
    obtain ⟨L, hL⟩ := hP (fun n => f (2 * n)) fun {m n} hmn => by
      rw [← pow_mul]; exact hf (by omega)
    refine ⟨L, fun n => ?_⟩
    have h1 : f n ≡ f (2 * n) [SMOD J ^ n • (⊤ : Submodule R M)] := hf (by omega)
    have h2 : f (2 * n) ≡ L [SMOD J ^ n • (⊤ : Submodule R M)] :=
      SModEq.mono (Submodule.smul_mono_left (by
        rw [← pow_mul]; exact Ideal.pow_le_pow_right (by omega))) (hL n)
    exact h1.trans h2
  exact ⟨⟩

end Adic

section Witt

variable (p : ℕ) [Fact p.Prime] (k : Type) [Field k] [IsAlgClosed k] [CharP k p]

local notation "𝕎" => WittVector p k

noncomputable def fromPadicInt : ℤ_[p] →+* 𝕎 :=
  (WittVector.map (ZMod.castHom (dvd_refl p) k)).comp (WittVector.equiv p).symm.toRingHom

theorem fromPadicInt_injective : Function.Injective (fromPadicInt p k) :=
  (WittVector.map_injective _ (ZMod.castHom (dvd_refl p) k).injective).comp
    (WittVector.equiv p).symm.injective

scoped instance charZero_witt : CharZero 𝕎 :=
  charZero_of_injective_ringHom (fromPadicInt_injective p k)

theorem p_ne_zero : (p : 𝕎) ≠ 0 := (WittVector.irreducible p : Irreducible (p : 𝕎)).ne_zero

theorem p_prime : Prime (p : 𝕎) :=
  UniqueFactorizationMonoid.irreducible_iff_prime.mp (WittVector.irreducible p)

theorem span_p_isMaximal : (Ideal.span {(p : 𝕎)}).IsMaximal :=
  Ideal.Quotient.maximal_of_isField _
    (MulEquiv.isField (Field.toIsField k) (WittVector.quotientPEquiv (p := p) (k := k)).toMulEquiv)

theorem maximalIdeal_eq : IsLocalRing.maximalIdeal 𝕎 = Ideal.span {(p : 𝕎)} :=
  (IsLocalRing.eq_maximalIdeal (span_p_isMaximal p k)).symm

noncomputable def residueEquiv : IsLocalRing.ResidueField 𝕎 ≃+* k :=
  (Ideal.quotEquivOfEq (maximalIdeal_eq p k)).trans WittVector.quotientPEquiv

theorem residueEquiv_residue (w : 𝕎) :
    residueEquiv p k (IsLocalRing.residue 𝕎 w) = WittVector.constantCoeff w := by
  simp only [residueEquiv, IsLocalRing.residue_def]
  rfl

end Witt

section Eis

variable (p : ℕ) [Fact p.Prime] (k : Type) [Field k] [IsAlgClosed k] [CharP k p]

local notation "𝕎" => WittVector p k

noncomputable def poly : Polynomial 𝕎 := X ^ 2 - C (p : 𝕎)

theorem poly_monic : (poly p k).Monic := monic_X_pow_sub_C _ two_ne_zero

theorem poly_natDegree : (poly p k).natDegree = 2 := by
  rw [poly, natDegree_X_pow_sub_C]

theorem poly_coeff_zero : (poly p k).coeff 0 = -(p : 𝕎) := by
  simp [poly, coeff_sub, coeff_X_pow]

theorem poly_coeff_one : (poly p k).coeff 1 = 0 := by
  simp [poly, coeff_sub, coeff_X_pow]

theorem poly_isEisensteinAt : (poly p k).IsEisensteinAt (Ideal.span {(p : 𝕎)}) where
  leading := by
    rw [show (poly p k).leadingCoeff = 1 from poly_monic p k]
    exact fun h => (span_p_isMaximal p k).ne_top ((Ideal.eq_top_iff_one _).mpr h)
  mem := by
    intro n hn
    rw [poly_natDegree] at hn
    interval_cases n
    · rw [poly_coeff_zero]; exact neg_mem_iff.mpr (Ideal.mem_span_singleton_self _)
    · rw [poly_coeff_one]; exact Submodule.zero_mem _
  notMem := by
    rw [poly_coeff_zero, neg_mem_iff, Ideal.span_singleton_pow, Ideal.mem_span_singleton]
    rintro ⟨w, hw⟩
    have hirr : Irreducible (p : 𝕎) := WittVector.irreducible p
    apply hirr.not_isUnit
    have : (p : 𝕎) * (1 - p * w) = 0 := by rw [mul_sub, mul_one, ← mul_assoc, ← pow_two, ← hw, sub_self]
    rcases mul_eq_zero.mp this with h | h
    · exact absurd h (p_ne_zero p k)
    · exact isUnit_iff_exists_inv.mpr ⟨w, by linear_combination -h⟩

theorem poly_prime : Prime (poly p k) := by
  have hirr : Irreducible (poly p k) :=
    (poly_isEisensteinAt p k).irreducible
      ((Ideal.span_singleton_prime (p_ne_zero p k)).mpr (p_prime p k))
      (Polynomial.Monic.isPrimitive (poly_monic p k)) (by rw [poly_natDegree]; norm_num)
  exact UniqueFactorizationMonoid.irreducible_iff_prime.mp hirr

abbrev O : Type := AdjoinRoot (poly p k)

scoped instance isDomain_O : IsDomain (O p k) := AdjoinRoot.isDomain_of_prime (poly_prime p k)

theorem of_injective : Function.Injective (AdjoinRoot.of (poly p k)) :=
  AdjoinRoot.of.injective_of_degree_ne_zero (by
    rw [Polynomial.degree_eq_natDegree (Polynomial.Monic.ne_zero (poly_monic p k)), poly_natDegree]
    norm_num)

scoped instance charZero_O : CharZero (O p k) := charZero_of_injective_ringHom (of_injective p k)

noncomputable def varpi : O p k := AdjoinRoot.root (poly p k)

theorem varpi_sq : varpi p k * varpi p k = AdjoinRoot.of (poly p k) (p : 𝕎) := by
  have h : AdjoinRoot.mk (poly p k) (X ^ 2 - C (p : 𝕎)) = 0 := AdjoinRoot.mk_self
  rw [map_sub, map_pow, AdjoinRoot.mk_X, AdjoinRoot.mk_C, sub_eq_zero, pow_two] at h
  exact h

theorem varpi_ne_zero : varpi p k ≠ 0 := by
  intro h
  have := varpi_sq p k
  rw [h, zero_mul, eq_comm, ← map_zero (AdjoinRoot.of (poly p k))] at this
  exact p_ne_zero p k (of_injective p k this)

noncomputable def phi : O p k →+* k :=
  AdjoinRoot.lift (WittVector.constantCoeff : 𝕎 →+* k) 0 (by
    rw [eval₂_at_zero, poly_coeff_zero, map_neg, map_natCast, CharP.cast_eq_zero, neg_zero])

theorem phi_of (w : 𝕎) : phi p k (AdjoinRoot.of (poly p k) w) = WittVector.constantCoeff w :=
  AdjoinRoot.lift_of _

theorem phi_varpi : phi p k (varpi p k) = 0 := AdjoinRoot.lift_root _

theorem phi_surjective : Function.Surjective (phi p k) := fun a => by
  obtain ⟨w, hw⟩ := WittVector.constantCoeff_surjective p a
  exact ⟨AdjoinRoot.of (poly p k) w, by rw [phi_of, hw]⟩

theorem ker_phi : RingHom.ker (phi p k) = Ideal.span {varpi p k} := by
  apply le_antisymm
  · intro z hz
    rw [RingHom.mem_ker] at hz
    obtain ⟨g, rfl⟩ := AdjoinRoot.mk_surjective z
    simp only [phi, AdjoinRoot.lift_mk, eval₂_at_zero] at hz

    have h0 : g.coeff 0 ∈ Ideal.span {(p : 𝕎)} :=
      (WittVector.mem_span_p_iff_coeff_zero_eq_zero _).mpr hz
    obtain ⟨w, hw⟩ := Ideal.mem_span_singleton'.mp h0
    rw [← X_mul_divX_add g, map_add, map_mul, AdjoinRoot.mk_X, AdjoinRoot.mk_C, ← hw, map_mul,
      ← varpi_sq]
    refine Ideal.add_mem _ (Ideal.mul_mem_right _ _ (Ideal.mem_span_singleton_self _)) ?_
    rw [mul_comm (AdjoinRoot.of _ w), mul_assoc]
    exact Ideal.mul_mem_right _ _ (Ideal.mem_span_singleton_self _)
  · rw [Ideal.span_le, Set.singleton_subset_iff, SetLike.mem_coe, RingHom.mem_ker]
    exact phi_varpi p k

theorem span_varpi_isMaximal : (Ideal.span {varpi p k}).IsMaximal := by
  rw [← ker_phi]
  exact RingHom.ker_isMaximal_of_surjective (phi p k) (phi_surjective p k)

scoped instance finite_O : Module.Finite 𝕎 (O p k) :=
  Module.Finite.of_basis (AdjoinRoot.powerBasis' (poly_monic p k)).basis

theorem eq_span_varpi_of_isMaximal (N : Ideal (O p k)) [hN : N.IsMaximal] :
    N = Ideal.span {varpi p k} := by
  have hc : (Ideal.comap (algebraMap 𝕎 (O p k)) N).IsMaximal :=
    Ideal.isMaximal_comap_of_isIntegral_of_isMaximal N
  have hcp : (p : 𝕎) ∈ Ideal.comap (algebraMap 𝕎 (O p k)) N := by
    rw [IsLocalRing.eq_maximalIdeal hc, maximalIdeal_eq]
    exact Ideal.mem_span_singleton_self _
  rw [Ideal.mem_comap, AdjoinRoot.algebraMap_eq, ← varpi_sq] at hcp
  have hϖ : varpi p k ∈ N := (hN.isPrime.mem_or_mem hcp).elim id id
  exact ((span_varpi_isMaximal p k).eq_of_le hN.ne_top
    ((Ideal.span_singleton_le_iff_mem _).mpr hϖ)).symm

scoped instance isLocalRing_O : IsLocalRing (O p k) :=
  IsLocalRing.of_unique_max_ideal ⟨Ideal.span {varpi p k}, span_varpi_isMaximal p k,
    fun N hN => @eq_span_varpi_of_isMaximal p _ k _ _ _ N hN⟩

theorem maximalIdeal_O : IsLocalRing.maximalIdeal (O p k) = Ideal.span {varpi p k} :=
  (IsLocalRing.eq_maximalIdeal (span_varpi_isMaximal p k)).symm

theorem not_isField_O : ¬IsField (O p k) := by
  rw [IsLocalRing.isField_iff_maximalIdeal_eq, maximalIdeal_O, Ideal.span_singleton_eq_bot]
  exact varpi_ne_zero p k

scoped instance isDVR_O : IsDiscreteValuationRing (O p k) := by
  have hpr : (IsLocalRing.maximalIdeal (O p k)).IsPrincipal :=
    ⟨⟨varpi p k, by rw [maximalIdeal_O]⟩⟩
  exact ((IsDiscreteValuationRing.TFAE (O p k) (not_isField_O p k)).out 0 4).mpr hpr

scoped instance isAdicComplete_O :
    IsAdicComplete (IsLocalRing.maximalIdeal (O p k)) (O p k) := by

  have h1 : IsAdicComplete (Ideal.span {(p : 𝕎)}) (Fin (poly p k).natDegree → 𝕎) :=
    isAdicComplete_pi _ _
  have h2 : IsAdicComplete (Ideal.span {(p : 𝕎)}) (O p k) :=
    isAdicComplete_of_linearEquiv (Ideal.span {(p : 𝕎)}) (h := h1)
      (AdjoinRoot.powerBasis' (poly_monic p k)).basis.equivFun.symm

  have h3 : IsAdicComplete ((Ideal.span {(p : 𝕎)}).map (algebraMap 𝕎 (O p k))) (O p k) :=
    @IsAdicComplete.mk _ _ _ _ _ _
      (IsHausdorff.map_algebraMap_iff.mpr h2.toIsHausdorff)
      (IsPrecomplete.map_algebraMap_iff.mpr h2.toIsPrecomplete)
  have h4 : (Ideal.span {(p : 𝕎)}).map (algebraMap 𝕎 (O p k)) =
      IsLocalRing.maximalIdeal (O p k) ^ 2 := by
    rw [Ideal.map_span, Set.image_singleton, AdjoinRoot.algebraMap_eq, ← varpi_sq, ← pow_two,
      maximalIdeal_O, Ideal.span_singleton_pow]
  rw [h4] at h3
  exact isAdicComplete_of_sq _ (h := h3)

end Eis

end T1L1DVR
p2m_reactivate "P2MW.S_WittVector_exists_isDiscreteValuationRing_charZero_residueField_ringEquiv_ringHom_and_sq_eq_of_isAlgClosed.T1L1DVR"

open T1L1DVR in
theorem solution
    (p : ℕ) [Fact p.Prime] (k : Type) [Field k] [IsAlgClosed k] [CharP k p] :
    ∃ (Onr : Type) (_ : CommRing Onr) (_ : IsDomain Onr) (_ : IsDiscreteValuationRing Onr) (_ : CharZero Onr)
      (_ : Algebra ℤ_[p] Onr)
      (_ : IsAdicComplete (Ideal.span {algebraMap ℤ_[p] Onr (p : ℤ_[p])}) Onr)
      (_ : (Ideal.span {algebraMap ℤ_[p] Onr (p : ℤ_[p])}).IsMaximal)
      (e : IsLocalRing.ResidueField Onr ≃+* k) (ι : WittVector p (GaloisField p 2) →+* Onr)
      (O' : Type) (_ : CommRing O') (_ : IsDomain O') (_ : IsDiscreteValuationRing O') (_ : CharZero O')
      (_ : Algebra Onr O') (_ : IsAdicComplete (IsLocalRing.maximalIdeal O') O')
      (ϖ' : O') (_ : ϖ' ∈ IsLocalRing.maximalIdeal O') (_ : ϖ' * ϖ' = algebraMap Onr O' ((p : ℕ) : Onr))
      (φ' : O' →+* k),
      Function.Surjective φ' ∧ φ'.comp (algebraMap Onr O') = (e : IsLocalRing.ResidueField Onr →+* k).comp (IsLocalRing.residue Onr) := by
  letI alg : Algebra ℤ_[p] (WittVector p k) := (fromPadicInt p k).toAlgebra
  have hp : algebraMap ℤ_[p] (WittVector p k) (p : ℤ_[p]) = (p : WittVector p k) := map_natCast _ p

  letI : Algebra (ZMod p) k := ZMod.algebra k p
  let j : GaloisField p 2 →ₐ[ZMod p] k := IsAlgClosed.lift
  let ι : WittVector p (GaloisField p 2) →+* WittVector p k := WittVector.map j.toRingHom
  refine ⟨WittVector p k, inferInstance, inferInstance, inferInstance, inferInstance, alg,
    ?_, ?_, residueEquiv p k, ι, O p k, inferInstance, inferInstance, inferInstance, inferInstance,
    inferInstance, inferInstance, varpi p k, ?_, ?_, phi p k, phi_surjective p k, ?_⟩
  · rw [hp]; infer_instance
  · rw [hp]; exact span_p_isMaximal p k
  · rw [maximalIdeal_O]; exact Ideal.mem_span_singleton_self _
  · rw [varpi_sq, AdjoinRoot.algebraMap_eq]
  · ext w
    rw [RingHom.comp_apply, RingHom.comp_apply, AdjoinRoot.algebraMap_eq, phi_of]
    exact (residueEquiv_residue p k w).symm

end S_WittVector_exists_isDiscreteValuationRing_charZero_residueField_ringEquiv_ringHom_and_sq_eq_of_isAlgClosed
end P2MW

-- merged from Theorems/Thm_WittVector_exists_isDiscreteValuationRing_charZero_residueField_ringEquiv_ringHom_and_sq_eq_of_isAlgClosed.lean
section
set_option autoImplicit false

theorem WittVector.exists_isDiscreteValuationRing_charZero_residueField_ringEquiv_ringHom_and_sq_eq_of_isAlgClosed
    (p : ℕ) [Fact p.Prime] (k : Type) [Field k] [IsAlgClosed k] [CharP k p] :
    ∃ (Onr : Type) (_ : CommRing Onr) (_ : IsDomain Onr) (_ : IsDiscreteValuationRing Onr) (_ : CharZero Onr)
      (_ : Algebra ℤ_[p] Onr)
      (_ : IsAdicComplete (Ideal.span {algebraMap ℤ_[p] Onr (p : ℤ_[p])}) Onr)
      (_ : (Ideal.span {algebraMap ℤ_[p] Onr (p : ℤ_[p])}).IsMaximal)
      (e : IsLocalRing.ResidueField Onr ≃+* k) (ι : WittVector p (GaloisField p 2) →+* Onr)
      (O' : Type) (_ : CommRing O') (_ : IsDomain O') (_ : IsDiscreteValuationRing O') (_ : CharZero O')
      (_ : Algebra Onr O') (_ : IsAdicComplete (IsLocalRing.maximalIdeal O') O')
      (ϖ' : O') (_ : ϖ' ∈ IsLocalRing.maximalIdeal O') (_ : ϖ' * ϖ' = algebraMap Onr O' ((p : ℕ) : Onr))
      (φ' : O' →+* k),
      Function.Surjective φ' ∧ φ'.comp (algebraMap Onr O') = (e : IsLocalRing.ResidueField Onr →+* k).comp (IsLocalRing.residue Onr) := by p2m_exact_reverting @_root_.P2MW.S_WittVector_exists_isDiscreteValuationRing_charZero_residueField_ringEquiv_ringHom_and_sq_eq_of_isAlgClosed.solution

end
