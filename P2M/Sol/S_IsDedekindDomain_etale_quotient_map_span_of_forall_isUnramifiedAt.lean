import Mathlib.Algebra.AffineMonoid.Basic
import Mathlib.Algebra.Azumaya.Basic
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.Module.StablyFree.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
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
import Mathlib.NumberTheory.NumberField.Cyclotomic.Ideal
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.Finiteness.ModuleFinitePresentation
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.RingHom.Surjective
import Mathlib.RingTheory.SimpleModule.WedderburnArtin
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.TotallySplit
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
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Lean.Meta.Inductive
import Mathlib.Algebra.Azumaya.Defs
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
import Mathlib.Algebra.Central.End
import Mathlib.Algebra.Central.TensorProduct
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Polynomial.Bivariate
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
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
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Etale.Field
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Flat.Rank
import Mathlib.RingTheory.Ideal.AssociatedPrime.Finiteness
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Polynomial.Cyclotomic.Factorization
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.RootsOfUnity.CyclotomicUnits
import Mathlib.RingTheory.SimpleModule.Isotypic
import Mathlib.RingTheory.SimpleRing.Congr
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.SimpleRing.Matrix
import Mathlib.RingTheory.Smooth.Flat
import Mathlib.RingTheory.UniqueFactorizationDomain.ClassGroup
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_IsDedekindDomain_etale_quotient_map_span_of_forall_isUnramifiedAt

set_option autoImplicit false

open Polynomial Algebra

universe u

namespace HpoolG2

variable {k : Type u} [Field k] {B : Type u} [CommRing B] [Algebra k[X] B]

theorem formallyUnramified_quotient_of_forall {R : Type*} [CommRing R] [Algebra R B] (I : Ideal B)
    (hunr : ∀ (P : Ideal B) [P.IsPrime], I ≤ P → Algebra.IsUnramifiedAt R P) :
    Algebra.FormallyUnramified R (B ⧸ I) := by
  rw [Algebra.formallyUnramified_iff_forall]
  intro Q

  let P : Ideal B := Q.1.comap (Ideal.Quotient.mk I)
  haveI : P.IsPrime := Ideal.comap_isPrime _ _
  have hIP : I ≤ P := fun x hx => by
    show Ideal.Quotient.mk I x ∈ Q.1
    rw [Ideal.Quotient.eq_zero_iff_mem.2 hx]; exact Q.1.zero_mem
  haveI : Algebra.IsUnramifiedAt R P := hunr P hIP

  let φ : Localization.AtPrime P →+* Localization.AtPrime Q.1 :=
    Localization.localRingHom P Q.1 (Ideal.Quotient.mk I) rfl
  have hφ : Function.Surjective φ :=
    RingHom.surjective_localRingHom_of_surjective (Ideal.Quotient.mk I) Ideal.Quotient.mk_surjective Q.1
  have hφalg : ∀ r : R, φ (algebraMap R _ r) = algebraMap R _ r := by
    intro r
    rw [IsScalarTower.algebraMap_apply R B (Localization.AtPrime P), Localization.localRingHom_to_map,
      IsScalarTower.algebraMap_apply R (B ⧸ I) (Localization.AtPrime Q.1)]
    rfl
  let φa : Localization.AtPrime P →ₐ[R] Localization.AtPrime Q.1 :=
    { φ with commutes' := hφalg }
  exact Algebra.FormallyUnramified.of_surjective φa hφ

end HpoolG2

open HpoolG2 in
theorem solution
    {k : Type u} [Field k] (B : Type u) [CommRing B] [IsDedekindDomain B]
    [Algebra k[X] B] [Algebra k B] [IsScalarTower k k[X] B] [Module.Finite k[X] B] [NoZeroSMulDivisors k[X] B]
    (h : k[X]) (hirr : Irreducible h) (hsep : h.Separable)
    (hunr : ∀ (P : Ideal B) [P.IsPrime], P ≠ ⊥ → Ideal.span {h} ≤ P.comap (algebraMap k[X] B) →
      Algebra.IsUnramifiedAt k[X] P) :
    Algebra.Etale k (B ⧸ Ideal.map (algebraMap k[X] B) (Ideal.span {h})) := by
  classical
  set I : Ideal B := Ideal.map (algebraMap k[X] B) (Ideal.span {h}) with hI
  have h0 : h ≠ 0 := hirr.ne_zero
  have hinj : Function.Injective (algebraMap k[X] B) := FaithfulSMul.algebraMap_injective k[X] B

  have hU : Algebra.FormallyUnramified k[X] (B ⧸ I) := by
    refine formallyUnramified_quotient_of_forall I (fun P _ hIP => ?_)
    have hhP : algebraMap k[X] B h ∈ P := hIP (Ideal.mem_map_of_mem _ (Ideal.mem_span_singleton_self h))
    have hP0 : P ≠ ⊥ := fun hP => by
      rw [hP, Ideal.mem_bot, map_eq_zero_iff _ hinj] at hhP; exact h0 hhP
    refine hunr P hP0 ?_
    rw [Ideal.span_singleton_le_iff_mem, Ideal.mem_comap]; exact hhP

  set 𝔪 : Ideal k[X] := I.comap (algebraMap k[X] B) with h𝔪
  have hle : Ideal.span {h} ≤ 𝔪 := Ideal.le_comap_map.trans (le_of_eq rfl)
  haveI hmax : (Ideal.span {h}).IsMaximal := PrincipalIdealRing.isMaximal_of_irreducible hirr

  haveI : Algebra.FiniteType k B := Algebra.FiniteType.trans (S := k[X]) inferInstance inferInstance
  haveI : Algebra.FiniteType k (B ⧸ I) := Algebra.FiniteType.of_surjective (IsScalarTower.toAlgHom k B (B ⧸ I)) Ideal.Quotient.mk_surjective
  haveI : Algebra.FinitePresentation k (B ⧸ I) := (Algebra.FinitePresentation.of_finiteType (R := k) (A := B ⧸ I)).mp inferInstance
  by_cases hItop : I = ⊤
  ·
    haveI : Subsingleton (B ⧸ I) := Ideal.Quotient.subsingleton_iff.2 hItop
    haveI : Algebra.FormallyUnramified k (B ⧸ I) :=
      Algebra.FormallyUnramified.of_surjective (Algebra.ofId k (B ⧸ I)) (fun b => ⟨0, Subsingleton.elim _ _⟩)
    exact ⟨Algebra.FormallyEtale.of_formallyUnramified_of_field k (B ⧸ I), inferInstance⟩
  · have h𝔪ne : 𝔪 ≠ ⊤ := by
      intro htop
      apply hItop
      rw [Ideal.eq_top_iff_one]
      have : (1 : k[X]) ∈ 𝔪 := by rw [htop]; trivial
      simpa using (Ideal.mem_comap.1 this)
    have h𝔪eq : 𝔪 = Ideal.span {h} := (hmax.eq_of_le h𝔪ne hle).symm
    haveI : 𝔪.IsMaximal := h𝔪eq ▸ hmax
    letI : Field (k[X] ⧸ 𝔪) := Ideal.Quotient.field 𝔪

    haveI : Fact (Irreducible h) := ⟨hirr⟩
    have hsepK : Algebra.IsSeparable k (k[X] ⧸ 𝔪) := by
      have e : (k[X] ⧸ 𝔪) ≃ₐ[k] AdjoinRoot h := Ideal.quotientEquivAlgOfEq k h𝔪eq
      haveI : Algebra.IsSeparable k (AdjoinRoot h) := by
        have hroot : IsSeparable k (AdjoinRoot.root h) := by
          refine hsep.of_dvd (minpoly.dvd k (AdjoinRoot.root h) ?_)
          rw [AdjoinRoot.aeval_eq, AdjoinRoot.mk_self]
        have htop : IntermediateField.adjoin k ({AdjoinRoot.root h} : Set (AdjoinRoot h)) = ⊤ := by
          rw [← IntermediateField.toSubalgebra_injective.eq_iff, IntermediateField.top_toSubalgebra]
          exact top_le_iff.mp ((AdjoinRoot.adjoinRoot_eq_top (f := h)).symm.le.trans (IntermediateField.algebra_adjoin_le_adjoin k _))
        haveI : Algebra.IsSeparable k (IntermediateField.adjoin k ({AdjoinRoot.root h} : Set (AdjoinRoot h))) :=
          (IntermediateField.isSeparable_adjoin_simple_iff_isSeparable k (AdjoinRoot h)).2 hroot
        exact AlgEquiv.Algebra.isSeparable ((IntermediateField.equivOfEq htop).trans IntermediateField.topEquiv)
      exact AlgEquiv.Algebra.isSeparable e.symm
    haveI : Algebra.FormallyUnramified k (k[X] ⧸ 𝔪) := by
      haveI := hsepK; exact Algebra.FormallyUnramified.of_isSeparable k (k[X] ⧸ 𝔪)

    haveI : Algebra.FormallyUnramified (k[X] ⧸ 𝔪) (B ⧸ I) :=
      Algebra.FormallyUnramified.of_restrictScalars k[X] (k[X] ⧸ 𝔪) (B ⧸ I)
    haveI : IsScalarTower k (k[X] ⧸ 𝔪) (B ⧸ I) := IsScalarTower.of_algebraMap_eq (fun x => by
      rw [IsScalarTower.algebraMap_apply k k[X] (B ⧸ I), IsScalarTower.algebraMap_apply k k[X] (k[X] ⧸ 𝔪),
        IsScalarTower.algebraMap_apply k[X] (k[X] ⧸ 𝔪) (B ⧸ I)])
    haveI : Algebra.FormallyUnramified k (B ⧸ I) := Algebra.FormallyUnramified.comp k (k[X] ⧸ 𝔪) (B ⧸ I)
    exact ⟨Algebra.FormallyEtale.of_formallyUnramified_of_field k (B ⧸ I), inferInstance⟩

end S_IsDedekindDomain_etale_quotient_map_span_of_forall_isUnramifiedAt
end P2MW

-- merged from Theorems/Thm_IsDedekindDomain_etale_quotient_map_span_of_forall_isUnramifiedAt.lean
section
set_option autoImplicit false

open Polynomial TensorProduct

universe u

theorem IsDedekindDomain.etale_quotient_map_span_of_forall_isUnramifiedAt
    {k : Type u} [Field k] (B : Type u) [CommRing B] [IsDedekindDomain B]
    [Algebra k[X] B] [Algebra k B] [IsScalarTower k k[X] B] [Module.Finite k[X] B] [NoZeroSMulDivisors k[X] B]
    (h : k[X]) (hirr : Irreducible h) (hsep : h.Separable)
    (hunr : ∀ (P : Ideal B) [P.IsPrime], P ≠ ⊥ → Ideal.span {h} ≤ P.comap (algebraMap k[X] B) →
      Algebra.IsUnramifiedAt k[X] P) :
    Algebra.Etale k (B ⧸ Ideal.map (algebraMap k[X] B) (Ideal.span {h})) := by p2m_exact_reverting @_root_.P2MW.S_IsDedekindDomain_etale_quotient_map_span_of_forall_isUnramifiedAt.solution

end
