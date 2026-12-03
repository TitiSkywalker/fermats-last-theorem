import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.ResidueField
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Manifold.Sheaf.LocallyRingedSpace
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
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
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.AlgebraicGeometry.EllipticCurve.Affine.Point
import Mathlib.AlgebraicGeometry.Stalk
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finite.Card
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.Geometry.Manifold.Sheaf.Smooth
import Mathlib.Geometry.RingedSpace.LocallyRingedSpace.ResidueField
import Mathlib.GroupTheory.ClassEquation
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.ModularForms.QExpansion
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Convolution
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.Valuation.RamificationGroup
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.ModCases
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Definitions.Def_GaloisRep_Flat
import Theorems.Thm_GaloisRep_isLocalization_ratLocalizedAt
namespace P2MW.S_GaloisRep_ratLocalizedAt_exists_specMap_comp_eq_fromSpecResidueField

set_option autoImplicit false

open AlgebraicGeometry CategoryTheory

theorem solution
    (ℓ : ℕ) [Fact ℓ.Prime] (s : Spec (CommRingCat.of ℤ)) (hs : s.asIdeal = Ideal.span {(ℓ : ℤ)}) :
    ∃ φ : ↥(GaloisRep.ratLocalizedAt ℓ) →+* (Spec (CommRingCat.of ℤ)).residueField s,
      Function.Surjective φ ∧ φ (ℓ : ↥(GaloisRep.ratLocalizedAt ℓ)) = 0 ∧
      Spec.map (CommRingCat.ofHom φ) ≫
          Spec.map (CommRingCat.ofHom (algebraMap ℤ ↥(GaloisRep.ratLocalizedAt ℓ))) =
        (Spec (CommRingCat.of ℤ)).fromSpecResidueField s := by
  have hp : ℓ.Prime := Fact.out
  haveI hprime : (Ideal.span {(ℓ : ℤ)}).IsPrime := by
    rw [Ideal.span_singleton_prime (by exact_mod_cast hp.ne_zero)]
    exact Nat.prime_iff_prime_int.mp hp
  haveI : IsLocalization.AtPrime (GaloisRep.ratLocalizedAt ℓ) (Ideal.span {(ℓ : ℤ)}) :=
    GaloisRep.isLocalization_ratLocalizedAt hp
  have hM : s.asIdeal.primeCompl = (Ideal.span {(ℓ : ℤ)}).primeCompl := by
    ext x
    show x ∈ s.asIdeal.primeCompl ↔ x ∈ (Ideal.span {(ℓ : ℤ)}).primeCompl
    rw [Ideal.mem_primeCompl_iff, Ideal.mem_primeCompl_iff, hs]
  haveI hloc : IsLocalization.AtPrime (GaloisRep.ratLocalizedAt ℓ) s.asIdeal := by
    show IsLocalization s.asIdeal.primeCompl (GaloisRep.ratLocalizedAt ℓ)
    rw [hM]
    exact this
  set R : Type := ↥(GaloisRep.ratLocalizedAt ℓ)
  let L : Type := Localization.AtPrime s.asIdeal
  let K : Type := s.asIdeal.ResidueField
  let e : R ≃ₐ[ℤ] L := IsLocalization.algEquiv s.asIdeal.primeCompl R L
  let φ₀ : R →+* K := (IsLocalRing.residue L).comp e.toAlgHom.toRingHom
  let ι := Scheme.Spec.residueFieldIso (CommRingCat.of ℤ) s
  let φ : R →+* (Spec (CommRingCat.of ℤ)).residueField s := ι.inv.hom.comp φ₀
  refine ⟨φ, ?_, ?_, ?_⟩
  ·
    apply (ι.commRingCatIsoToRingEquiv.symm.surjective).comp
    exact (IsLocalRing.residue_surjective).comp e.surjective
  ·
    show ι.inv.hom (IsLocalRing.residue L (e (ℓ : R))) = 0
    have he : e (ℓ : R) = algebraMap ℤ L (ℓ : ℤ) := by
      rw [show (ℓ : R) = algebraMap ℤ R (ℓ : ℤ) from (map_natCast (algebraMap ℤ R) ℓ).symm,
        AlgEquiv.commutes]
    rw [he, (IsLocalRing.residue_eq_zero_iff _).mpr, map_zero]
    apply (IsLocalization.AtPrime.to_map_mem_maximal_iff L s.asIdeal (ℓ : ℤ)).mpr
    rw [hs]
    exact Ideal.mem_span_singleton_self _
  ·
    rw [← Spec.map_comp, ← CommRingCat.ofHom_comp]
    have hcomp : φ.comp (algebraMap ℤ R) = ι.inv.hom.comp (algebraMap ℤ K) := RingHom.ext_int _ _
    rw [hcomp, CommRingCat.ofHom_comp, CommRingCat.ofHom_hom, Spec.map_comp]
    exact Scheme.Spec.map_residueFieldIso_inv_eq_fromSpecResidueField (CommRingCat.of ℤ) s
