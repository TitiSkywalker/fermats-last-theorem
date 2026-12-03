import Mathlib.Algebra.AffineMonoid.Basic
import Mathlib.Algebra.Azumaya.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Polynomial.Eval.Irreducible
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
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
import Mathlib.Data.Num.Lemmas
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.FieldTheory.PurelyInseparable.Exponent
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Manifold.Sheaf.LocallyRingedSpace
import Mathlib.GroupTheory.IsPerfect
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.Extension.Well
import Mathlib.Order.Grade
import Mathlib.RingTheory.Artinian.Instances
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Henselian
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
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Category.LightProfinite.Basic
import Lean.Meta.Inductive
import Mathlib.Algebra.Azumaya.Defs
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
import Mathlib.Algebra.Central.End
import Mathlib.Algebra.Central.TensorProduct
import Mathlib.Algebra.Divisibility.Prod
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Polynomial.Bivariate
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.AlgebraicGeometry.Limits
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
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Limits.Shapes.Countable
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
import Mathlib.Data.Nat.Bitwise
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Data.Nat.PSub
import Mathlib.Data.Nat.Size
import Mathlib.Data.Num.Bitwise
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.Geometry.Manifold.Sheaf.Smooth
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.LinearDisjoint
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Padics.PadicNumbers
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Equiv
import Mathlib.RingTheory.Etale.Field
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Flat.Rank
import Mathlib.RingTheory.Ideal.AssociatedPrime.Finiteness
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleModule.Isotypic
import Mathlib.RingTheory.SimpleRing.Congr
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.SimpleRing.Matrix
import Mathlib.RingTheory.Smooth.Flat
import Mathlib.RingTheory.UniqueFactorizationDomain.ClassGroup
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.SetTheory.Ordinal.Rank
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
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

namespace P2MW.S_IsDiscreteValuationRing_exists_finite_etale_dvr_map_maximalIdeal_eq_residueField_algEquiv

set_option autoImplicit false

universe u v

open Polynomial

namespace UnramifiedExtensionOfDVR

theorem key
    (R : Type u) [CommRing R] [IsLocalRing R] (F : R[X]) :
    ∀ p : R[X], AdjoinRoot.quotEquivQuotMap F (IsLocalRing.maximalIdeal R)
        (Ideal.Quotient.mk _ (AdjoinRoot.mk F p)) = AdjoinRoot.mk (F.map (IsLocalRing.residue R)) (p.map (IsLocalRing.residue R)) :=
  fun p => AdjoinRoot.quotEquivQuotMap_apply_mk F p (IsLocalRing.maximalIdeal R)

end UnramifiedExtensionOfDVR

theorem solution
    (R : Type u) [CommRing R] [IsDomain R] [IsDiscreteValuationRing R]
    (k' : Type v) [Field k'] [Algebra (IsLocalRing.ResidueField R) k'] [FiniteDimensional (IsLocalRing.ResidueField R) k']
    [Algebra.IsSeparable (IsLocalRing.ResidueField R) k'] :
    ∃ (R' : Type u) (_ : CommRing R') (_ : IsDomain R') (_ : IsDiscreteValuationRing R') (_ : Algebra R R')
      (_ : Module.Finite R R') (_ : Algebra.Etale R R') (_ : Module.FaithfullyFlat R R')
      (_ : IsLocalHom (algebraMap R R')),
      Ideal.map (algebraMap R R') (IsLocalRing.maximalIdeal R) = IsLocalRing.maximalIdeal R' ∧
      Nonempty (k' ≃ₐ[IsLocalRing.ResidueField R] IsLocalRing.ResidueField R') := by
  classical

  let pb := Field.powerBasisOfFiniteOfSeparable (IsLocalRing.ResidueField R) k'
  have hint : IsIntegral (IsLocalRing.ResidueField R) pb.gen := IsIntegral.of_finite _ _
  set g : (IsLocalRing.ResidueField R)[X] := minpoly (IsLocalRing.ResidueField R) pb.gen with hg
  have hgm : g.Monic := minpoly.monic hint
  have hgi : Irreducible g := minpoly.irreducible hint
  have hgs : g.Separable := Algebra.IsSeparable.isSeparable (IsLocalRing.ResidueField R) pb.gen
  have hgdeg : 0 < g.degree := minpoly.degree_pos hint
  obtain ⟨F, hFg, hFdeg, hFm⟩ := Polynomial.lifts_and_degree_eq_and_monic
    ((Polynomial.mem_lifts g).2 (Polynomial.map_surjective _ IsLocalRing.residue_surjective g)) hgm

  have hFdeg0 : F.degree ≠ 0 := by rw [hFdeg]; exact ne_of_gt hgdeg
  haveI : Nontrivial (AdjoinRoot F) := AdjoinRoot.nontrivial F hFdeg0
  haveI : Module.Finite R (AdjoinRoot F) := Module.Finite.of_basis (AdjoinRoot.powerBasis' hFm).basis
  haveI : Module.Free R (AdjoinRoot F) := Module.Free.of_basis (AdjoinRoot.powerBasis' hFm).basis
  haveI : Module.FaithfullyFlat R (AdjoinRoot F) := inferInstance
  haveI hfact : Fact (Irreducible (F.map (IsLocalRing.residue R))) := ⟨by rw [hFg]; exact hgi⟩

  set 𝔪' : Ideal (AdjoinRoot F) := Ideal.map (algebraMap R (AdjoinRoot F)) (IsLocalRing.maximalIdeal R) with h𝔪'
  have h𝔪'of : 𝔪' = Ideal.map (AdjoinRoot.of F) (IsLocalRing.maximalIdeal R) := by
    rw [h𝔪', AdjoinRoot.algebraMap_eq]

  let θ₀ : (AdjoinRoot F ⧸ 𝔪') ≃+* AdjoinRoot (F.map (IsLocalRing.residue R)) :=
    (Ideal.quotEquivOfEq h𝔪'of).trans (AdjoinRoot.quotEquivQuotMap F (IsLocalRing.maximalIdeal R)).toRingEquiv
  have hθ₀ : ∀ p : R[X], θ₀ (Ideal.Quotient.mk 𝔪' (AdjoinRoot.mk F p)) =
      AdjoinRoot.mk (F.map (IsLocalRing.residue R)) (p.map (IsLocalRing.residue R)) := by
    intro p
    show AdjoinRoot.quotEquivQuotMap F (IsLocalRing.maximalIdeal R)
      (Ideal.quotEquivOfEq h𝔪'of (Ideal.Quotient.mk 𝔪' (AdjoinRoot.mk F p))) = _
    rw [Ideal.quotEquivOfEq_mk]
    exact UnramifiedExtensionOfDVR.key R F p
  have hfield : IsField (AdjoinRoot F ⧸ 𝔪') :=
    MulEquiv.isField (Field.toIsField (AdjoinRoot (F.map (IsLocalRing.residue R)))) θ₀.toMulEquiv
  have hmax : 𝔪'.IsMaximal := Ideal.Quotient.maximal_of_isField _ hfield

  haveI : Algebra.IsIntegral R (AdjoinRoot F) := Algebra.IsIntegral.of_finite R _
  haveI hloc : IsLocalRing (AdjoinRoot F) := by
    refine IsLocalRing.of_unique_max_ideal ⟨𝔪', hmax, fun M hM => ?_⟩
    haveI := hM
    have hc : (M.comap (algebraMap R (AdjoinRoot F))) = IsLocalRing.maximalIdeal R :=
      IsLocalRing.eq_maximalIdeal (Ideal.isMaximal_comap_of_isIntegral_of_isMaximal M)
    have hle : 𝔪' ≤ M := by
      rw [h𝔪', ← hc]; exact Ideal.map_comap_le
    exact (hmax.eq_of_le hM.ne_top hle).symm
  have hmR' : IsLocalRing.maximalIdeal (AdjoinRoot F) = 𝔪' := (IsLocalRing.eq_maximalIdeal hmax).symm
  haveI hlh : IsLocalHom (algebraMap R (AdjoinRoot F)) :=
    ((IsLocalRing.local_hom_TFAE (algebraMap R (AdjoinRoot F))).out 0 2).mpr (by rw [← h𝔪', hmR'])

  have hunit : ∀ p : R[X], AdjoinRoot.mk (F.map (IsLocalRing.residue R)) (p.map (IsLocalRing.residue R)) ≠ 0 →
      IsUnit (AdjoinRoot.mk F p) := by
    intro p hp
    by_contra hnu
    have hmem : AdjoinRoot.mk F p ∈ IsLocalRing.maximalIdeal (AdjoinRoot F) :=
      (IsLocalRing.mem_maximalIdeal _).2 (mem_nonunits_iff.2 hnu)
    rw [hmR'] at hmem
    have h0 : Ideal.Quotient.mk 𝔪' (AdjoinRoot.mk F p) = 0 := Ideal.Quotient.eq_zero_iff_mem.2 hmem
    apply hp
    rw [← hθ₀ p, h0, map_zero]

  have hderiv : IsUnit (AdjoinRoot.mk F (derivative F)) := by
    apply hunit
    rw [← Polynomial.derivative_map]
    have hfs : (F.map (IsLocalRing.residue R)).Separable := by rw [hFg]; exact hgs
    obtain ⟨a, b, hab⟩ := hfs
    intro h0
    have h1 : AdjoinRoot.mk (F.map (IsLocalRing.residue R))
        (a * F.map (IsLocalRing.residue R) + b * derivative (F.map (IsLocalRing.residue R))) = 1 := by
      rw [hab, map_one]
    rw [map_add, map_mul, map_mul, AdjoinRoot.mk_self, mul_zero, zero_add, h0, mul_zero] at h1
    exact zero_ne_one h1

  have hFi : Irreducible F := hFm.irreducible_of_irreducible_map (IsLocalRing.residue R) F (by rw [hFg]; exact hgi)
  haveI hdom : IsDomain (AdjoinRoot F) := AdjoinRoot.isDomain_of_prime hFi.prime

  haveI : IsNoetherianRing (AdjoinRoot F) := Algebra.FiniteType.isNoetherianRing R (AdjoinRoot F)
  obtain ⟨ϖ, hϖ⟩ := (inferInstance : (IsLocalRing.maximalIdeal R).IsPrincipal)
  have hϖ0 : ϖ ≠ 0 := by
    rintro rfl
    apply IsDiscreteValuationRing.not_a_field R
    rw [hϖ]
    exact Submodule.span_zero_singleton R
  have hgen : IsLocalRing.maximalIdeal (AdjoinRoot F) = Ideal.span {algebraMap R (AdjoinRoot F) ϖ} := by
    rw [hmR', h𝔪', hϖ]
    show Ideal.map (algebraMap R (AdjoinRoot F)) (Ideal.span {ϖ}) = _
    rw [Ideal.map_span, Set.image_singleton]
  have hnf : ¬ IsField (AdjoinRoot F) := by
    rw [IsLocalRing.isField_iff_maximalIdeal_eq, hgen, Ideal.span_singleton_eq_bot, AdjoinRoot.algebraMap_eq]
    intro h
    exact hϖ0 (AdjoinRoot.of.injective_of_degree_ne_zero hFdeg0 (by rw [h, map_zero]))
  have hpr : (IsLocalRing.maximalIdeal (AdjoinRoot F)).IsPrincipal := ⟨⟨algebraMap R (AdjoinRoot F) ϖ, hgen⟩⟩
  haveI hdvr : IsDiscreteValuationRing (AdjoinRoot F) :=
    ((IsDiscreteValuationRing.TFAE (AdjoinRoot F) hnf).out 0 4).mpr hpr

  obtain ⟨u, hu⟩ := hderiv.exists_right_inv
  obtain ⟨p₁, rfl⟩ := AdjoinRoot.mk_surjective u
  have hdvd : F ∣ derivative F * p₁ - 1 := by
    rw [← AdjoinRoot.mk_eq_zero, map_sub, map_mul, hu, map_one, sub_self]
  obtain ⟨q, hq⟩ := hdvd
  let P : StandardEtalePair R :=
    ⟨F, hFm, 1, p₁, -q, 0, by rw [pow_zero, mul_neg, ← hq]; ring⟩
  have hP1 : Submonoid.powers (AdjoinRoot.mk P.f P.g) ≤ IsUnit.submonoid (AdjoinRoot F) := by
    refine Submonoid.powers_le.2 ?_
    show IsUnit (AdjoinRoot.mk F 1)
    rw [map_one]; exact isUnit_one
  let e₁ : P.Ring ≃ₐ[R] Localization.Away (AdjoinRoot.mk P.f P.g) := P.equivAwayAdjoinRoot
  let e₂ : AdjoinRoot F ≃ₐ[AdjoinRoot F] Localization.Away (AdjoinRoot.mk P.f P.g) :=
    IsLocalization.atUnits (AdjoinRoot F) (Submonoid.powers (AdjoinRoot.mk P.f P.g)) hP1
  let e : P.Ring ≃ₐ[R] AdjoinRoot F := e₁.trans (e₂.restrictScalars R).symm
  haveI : Algebra.IsStandardEtale R (AdjoinRoot F) := Algebra.IsStandardEtale.of_equiv e
  haveI het : Algebra.Etale R (AdjoinRoot F) := inferInstance

  have hθ : ∀ x : IsLocalRing.ResidueField R,
      ((Ideal.quotEquivOfEq hmR').trans θ₀) (algebraMap (IsLocalRing.ResidueField R) (IsLocalRing.ResidueField (AdjoinRoot F)) x) =
        algebraMap (IsLocalRing.ResidueField R) (AdjoinRoot (F.map (IsLocalRing.residue R))) x := by
    intro x
    obtain ⟨r, rfl⟩ := IsLocalRing.residue_surjective x
    rw [IsLocalRing.ResidueField.algebraMap_residue, AdjoinRoot.algebraMap_eq, AdjoinRoot.algebraMap_eq]
    show θ₀ (Ideal.quotEquivOfEq hmR' (Ideal.Quotient.mk (IsLocalRing.maximalIdeal (AdjoinRoot F)) (AdjoinRoot.mk F (C r)))) =
      AdjoinRoot.mk (F.map (IsLocalRing.residue R)) (C (IsLocalRing.residue R r))
    rw [Ideal.quotEquivOfEq_mk, hθ₀, Polynomial.map_C]
  let θ : IsLocalRing.ResidueField (AdjoinRoot F) ≃ₐ[IsLocalRing.ResidueField R] AdjoinRoot (F.map (IsLocalRing.residue R)) :=
    AlgEquiv.ofRingEquiv (f := (Ideal.quotEquivOfEq hmR').trans θ₀) hθ
  have h₁ : aeval (AdjoinRoot.root (F.map (IsLocalRing.residue R))) (minpoly (IsLocalRing.ResidueField R) pb.gen) = 0 := by
    rw [← hg, ← hFg, AdjoinRoot.aeval_eq, AdjoinRoot.mk_self]
  have h₂ : aeval pb.gen (F.map (IsLocalRing.residue R)) = 0 := by
    rw [hFg]; exact minpoly.aeval _ _
  let e₃ : AdjoinRoot (F.map (IsLocalRing.residue R)) ≃ₐ[IsLocalRing.ResidueField R] k' := AdjoinRoot.equiv' _ pb h₁ h₂
  exact ⟨AdjoinRoot F, inferInstance, hdom, hdvr, inferInstance, inferInstance, het, inferInstance, hlh,
    by rw [← h𝔪', hmR'], ⟨(θ.trans e₃).symm⟩⟩

end S_IsDiscreteValuationRing_exists_finite_etale_dvr_map_maximalIdeal_eq_residueField_algEquiv
end P2MW

-- merged from Theorems/Thm_IsDiscreteValuationRing_exists_finite_etale_dvr_map_maximalIdeal_eq_residueField_algEquiv.lean
section
set_option autoImplicit false

universe u v

theorem IsDiscreteValuationRing.exists_finite_etale_dvr_map_maximalIdeal_eq_residueField_algEquiv
    (R : Type u) [CommRing R] [IsDomain R] [IsDiscreteValuationRing R]
    (k' : Type v) [Field k'] [Algebra (IsLocalRing.ResidueField R) k'] [FiniteDimensional (IsLocalRing.ResidueField R) k']
    [Algebra.IsSeparable (IsLocalRing.ResidueField R) k'] :
    ∃ (R' : Type u) (_ : CommRing R') (_ : IsDomain R') (_ : IsDiscreteValuationRing R') (_ : Algebra R R')
      (_ : Module.Finite R R') (_ : Algebra.Etale R R') (_ : Module.FaithfullyFlat R R')
      (_ : IsLocalHom (algebraMap R R')),
      Ideal.map (algebraMap R R') (IsLocalRing.maximalIdeal R) = IsLocalRing.maximalIdeal R' ∧
      Nonempty (k' ≃ₐ[IsLocalRing.ResidueField R] IsLocalRing.ResidueField R') := by p2m_exact_reverting @_root_.P2MW.S_IsDiscreteValuationRing_exists_finite_etale_dvr_map_maximalIdeal_eq_residueField_algEquiv.solution

end
