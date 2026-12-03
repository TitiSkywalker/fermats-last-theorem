import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.SpecialFunctions.Bernstein
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Basic
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Nat.Choose.Multinomial
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.RingTheory.DualNumber
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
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
import Mathlib.Topology.Sheaves.Init
import Mathlib.Algebra.DualNumber
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.EllipticCurve.Affine.Point
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Types.Basic
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finite.Card
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.List.ToFinsupp
import Mathlib.Data.Nat.Factorial.DoubleFactorial
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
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
import Mathlib.RingTheory.Bialgebra.Basic
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Polynomial.Bernstein
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.Valuation.RamificationGroup
import Mathlib.Tactic.ModCases
import Mathlib.Topology.ContinuousMap.Polynomial
import Definitions.Def_GaloisRep_Adic

set_option autoImplicit false

noncomputable section

namespace GaloisRep

open IsLocalRing

variable (𝒪 : Type) [CommRing 𝒪] [IsLocalRing 𝒪]

structure IsArtinianTestAlgebra (A : Type) [CommRing A] [IsLocalRing A] [Algebra 𝒪 A] : Prop where
  isLocalHom : IsLocalHom (algebraMap 𝒪 A)
  residue_surjective : Function.Surjective (IsLocalRing.residue A ∘ algebraMap 𝒪 A)
  isArtinian : IsArtinianRing A

structure IsDeformationCondition
    (𝒟 : ∀ ⦃A : Type⦄ [CommRing A] [IsLocalRing A] [Algebra 𝒪 A], GaloisRepAdic A → Prop) :
    Prop where

  of_isEquiv : ∀ ⦃A : Type⦄ [CommRing A] [IsLocalRing A] [Algebra 𝒪 A],
    IsArtinianTestAlgebra 𝒪 A → ∀ ⦃ρ ρ' : GaloisRepAdic A⦄, ρ.IsEquiv ρ' → 𝒟 ρ → 𝒟 ρ'

  baseChangeAlong : ∀ ⦃A B : Type⦄ [CommRing A] [IsLocalRing A] [Algebra 𝒪 A]
    [CommRing B] [IsLocalRing B] [Algebra 𝒪 B],
    IsArtinianTestAlgebra 𝒪 A → IsArtinianTestAlgebra 𝒪 B →
    ∀ (φ : A →ₐ[𝒪] B) (hφ : IsLocalHom (φ : A →+* B)) ⦃ρ : GaloisRepAdic A⦄,
      𝒟 ρ → 𝒟 (ρ.baseChangeAlong (φ : A →+* B) hφ)

  of_baseChangeAlong_injective : ∀ ⦃A B : Type⦄ [CommRing A] [IsLocalRing A] [Algebra 𝒪 A]
    [CommRing B] [IsLocalRing B] [Algebra 𝒪 B],
    IsArtinianTestAlgebra 𝒪 A → IsArtinianTestAlgebra 𝒪 B →
    ∀ (φ : A →ₐ[𝒪] B) (hφ : IsLocalHom (φ : A →+* B)), Function.Injective φ →
      ∀ ⦃ρ : GaloisRepAdic A⦄, 𝒟 (ρ.baseChangeAlong (φ : A →+* B) hφ) → 𝒟 ρ

  of_fibreProduct : ∀ ⦃A B C P : Type⦄ [CommRing A] [IsLocalRing A] [Algebra 𝒪 A]
    [CommRing B] [IsLocalRing B] [Algebra 𝒪 B] [CommRing C] [IsLocalRing C] [Algebra 𝒪 C]
    [CommRing P] [IsLocalRing P] [Algebra 𝒪 P],
    IsArtinianTestAlgebra 𝒪 A → IsArtinianTestAlgebra 𝒪 B → IsArtinianTestAlgebra 𝒪 C →
    IsArtinianTestAlgebra 𝒪 P →
    ∀ (f : A →ₐ[𝒪] C) (g : B →ₐ[𝒪] C) (pA : P →ₐ[𝒪] A) (pB : P →ₐ[𝒪] B)
      (hpA : IsLocalHom (pA : P →+* A)) (hpB : IsLocalHom (pB : P →+* B)),
      f.comp pA = g.comp pB →
      Function.Injective (fun x => (pA x, pB x)) →
      (∀ a b, f a = g b → ∃ x, pA x = a ∧ pB x = b) →
      ∀ ⦃ρ : GaloisRepAdic P⦄,
        𝒟 (ρ.baseChangeAlong (pA : P →+* A) hpA) → 𝒟 (ρ.baseChangeAlong (pB : P →+* B) hpB) → 𝒟 ρ

  iff_forall_surjective : ∀ ⦃A : Type⦄ [CommRing A] [IsLocalRing A] [IsNoetherianRing A]
    [IsAdicComplete (maximalIdeal A) A] [Algebra 𝒪 A],
    IsLocalHom (algebraMap 𝒪 A) → Function.Surjective (IsLocalRing.residue A ∘ algebraMap 𝒪 A) →
    ∀ (ρ : GaloisRepAdic A),
      𝒟 ρ ↔ ∀ ⦃B : Type⦄ [CommRing B] [IsLocalRing B] [Algebra 𝒪 B], IsArtinianTestAlgebra 𝒪 B →
        ∀ (q : A →ₐ[𝒪] B) (hq : IsLocalHom (q : A →+* B)), Function.Surjective q →
          𝒟 (ρ.baseChangeAlong (q : A →+* B) hq)

def TangentFinite (ρbar : ResidualGaloisRep (ResidueField 𝒪))
    (𝒟 : ∀ ⦃A : Type⦄ [CommRing A] [IsLocalRing A] [Algebra 𝒪 A], GaloisRepAdic A → Prop) : Prop :=
  letI : Algebra 𝒪 (DualNumber (ResidueField 𝒪)) :=
    ((algebraMap (ResidueField 𝒪) (DualNumber (ResidueField 𝒪))).comp
      (algebraMap 𝒪 (ResidueField 𝒪))).toAlgebra
  letI : Algebra (ResidueField 𝒪) (ResidueField (DualNumber (ResidueField 𝒪))) :=
    ((IsLocalRing.residue (DualNumber (ResidueField 𝒪))).comp
      (algebraMap (ResidueField 𝒪) (DualNumber (ResidueField 𝒪)))).toAlgebra
  Finite (Quotient (⟨fun ρ ρ' : {ρ : GaloisRepAdic (DualNumber (ResidueField 𝒪)) //
      𝒟 ρ ∧ ρ.residual.IsEquiv (ρbar.baseChange (ResidueField (DualNumber (ResidueField 𝒪)))) } =>
      ρ.1.IsEquiv ρ'.1, ⟨fun ρ => ⟨GaloisRepAdic.Equiv.refl ρ.1⟩,
        fun ⟨e⟩ => ⟨e.symm⟩, fun ⟨e⟩ ⟨e'⟩ => ⟨e.trans e'⟩⟩⟩ : Setoid _))

end GaloisRep

end
