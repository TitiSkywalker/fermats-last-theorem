import Mathlib.Algebra.Category.ModuleCat.ChangeOfRings
import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Quandle
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.Subring.Order
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.Analysis.CStarAlgebra.Classes
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Bernstein
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Action.Concrete
import Mathlib.CategoryTheory.Bicategory.Product
import Mathlib.CategoryTheory.Limits.Shapes.ConcreteCategory
import Mathlib.CategoryTheory.Limits.Sifted
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Nat.Choose.Multinomial
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.FieldTheory.PurelyInseparable.Exponent
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.GroupTheory.SpecificGroups.KleinFour
import Mathlib.ModelTheory.Order
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.RamificationInertia.Galois
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.OmegaCompletePartialOrder
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleModule.WedderburnArtin
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.TotallySplit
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
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.Category.ModuleCat.Colimits
import Mathlib.Algebra.Category.ModuleCat.Limits
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.PEmptyInstances
import Mathlib.Algebra.Polynomial.Bivariate
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.Bicategory.Functor.StrictPseudofunctor
import Mathlib.CategoryTheory.FintypeCat
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Limits.IsConnected
import Mathlib.CategoryTheory.Limits.Preserves.Bifunctor
import Mathlib.CategoryTheory.Limits.Preserves.FunctorCategory
import Mathlib.CategoryTheory.Limits.Shapes.Multiequalizer
import Mathlib.CategoryTheory.Limits.Types.Coproducts
import Mathlib.CategoryTheory.Limits.Types.Pullbacks
import Mathlib.CategoryTheory.Linear.LinearFunctor
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.Closed.Types
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.ExternalProduct.Basic
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Monoidal.Limits.Preserves
import Mathlib.CategoryTheory.Products.Associator
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Combinatorics.SimpleGraph.Walk.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.List.ToFinsupp
import Mathlib.Data.Nat.Factorial.DoubleFactorial
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.Matrix.Hadamard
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
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Basic
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Etale.Field
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Flat.Rank
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.Invariant.Galois
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Polynomial.Bernstein
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleModule.Isotypic
import Mathlib.RingTheory.SimpleRing.Congr
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.SimpleRing.Matrix
import Mathlib.RingTheory.Smooth.Flat
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Topology.Algebra.NonUnitalStarAlgebra
import Mathlib.Topology.Algebra.StarSubalgebra
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.ContinuousMap.Polynomial
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Ideal_isSeparable_quotient_of_forall_prime_not_dvd_card_inertia

set_option autoImplicit false

open scoped Pointwise

attribute [local instance] Ideal.Quotient.field in
theorem solution
    {R S : Type*} [CommRing R] [IsDedekindDomain R] [CommRing S] [IsDedekindDomain S]
    [Algebra R S] [Module.Finite R S] [Module.IsTorsionFree R S]
    {G : Type*} [Group G] [Finite G] [MulSemiringAction G S] [IsGaloisGroup G R S]
    (p : Ideal R) [p.IsMaximal] (hp : p ≠ ⊥) (P : Ideal S) [P.IsMaximal] [P.LiesOver p]
    (hI : ∀ ℓ : ℕ, ℓ.Prime → (ℓ : R ⧸ p) = 0 → ¬ ℓ ∣ Nat.card ↥(P.inertia G)) :
    Algebra.IsSeparable (R ⧸ p) (S ⧸ P) := by
  classical
  haveI hnormal : Normal (R ⧸ p) (S ⧸ P) := Ideal.Quotient.normal (A := R) G p P
  haveI : Module.Finite R (S ⧸ P) := inferInstance
  haveI hfin : Module.Finite (R ⧸ p) (S ⧸ P) := Module.Finite.of_restrictScalars_finite R (R ⧸ p) (S ⧸ P)
  haveI : FiniteDimensional (R ⧸ p) (S ⧸ P) := hfin

  have h1 := Ideal.ncard_primesOver_mul_ramificationIdxIn_mul_inertiaDegIn p S G
  have h2 : (p.primesOver S).ncard * Nat.card ↥(MulAction.stabilizer G P) = Nat.card G := by
    rw [← Algebra.IsInvariant.orbit_eq_primesOver R S G p P]
    simpa using Nat.card_congr (MulAction.orbitProdStabilizerEquivGroup G P)
  have hN : (p.primesOver S).ncard ≠ 0 := IsDedekindDomain.primesOver_ncard_ne_zero p S
  have hD : Nat.card ↥(MulAction.stabilizer G P) = p.ramificationIdxIn S * p.inertiaDegIn S := by
    refine mul_right_injective₀ hN ?_
    dsimp only
    rw [h2, ← h1]

  have hDI : Nat.card ↥(MulAction.stabilizer G P) = Nat.card ↥(P.inertia G) * Nat.card ((S ⧸ P) ≃ₐ[R ⧸ p] (S ⧸ P)) := by
    have hidx : Subgroup.index _ = _ := Nat.card_congr (Ideal.Quotient.stabilizerQuotientInertiaEquiv G p P).toEquiv
    rw [← hidx, ← ((P.inertia G).subgroupOf (MulAction.stabilizer G P)).card_mul_index,
      Nat.card_congr (Subgroup.subgroupOfEquivOfLe (Ideal.inertia_le_stabilizer (M := G) P)).toEquiv]
    rfl

  have hA : Nat.card ((S ⧸ P) ≃ₐ[R ⧸ p] (S ⧸ P)) = Field.finSepDegree (R ⧸ p) (S ⧸ P) := by
    rw [Field.finSepDegree_eq_of_isAlgClosed (R ⧸ p) (S ⧸ P) (AlgebraicClosure (S ⧸ P))]
    exact (Nat.card_congr (Normal.algHomEquivAut (R ⧸ p) (AlgebraicClosure (S ⧸ P)) (S ⧸ P))).symm

  have hf : p.inertiaDegIn S = Module.finrank (R ⧸ p) (S ⧸ P) := by
    rw [Ideal.inertiaDegIn_eq_inertiaDeg p P G, Ideal.inertiaDeg_eq_of_isMaximal p P]
  have hsi := Field.finSepDegree_mul_finInsepDegree (R ⧸ p) (S ⧸ P)

  have hIe : Nat.card ↥(P.inertia G) = p.ramificationIdxIn S * Field.finInsepDegree (R ⧸ p) (S ⧸ P) := by
    have hs0 : Field.finSepDegree (R ⧸ p) (S ⧸ P) ≠ 0 := NeZero.ne _
    apply mul_left_injective₀ hs0

    calc Nat.card ↥(P.inertia G) * Field.finSepDegree (R ⧸ p) (S ⧸ P)
        = Nat.card ↥(MulAction.stabilizer G P) := by rw [hDI, hA]
      _ = p.ramificationIdxIn S * (Field.finSepDegree (R ⧸ p) (S ⧸ P) * Field.finInsepDegree (R ⧸ p) (S ⧸ P)) := by
          rw [hD, hf, hsi]
      _ = p.ramificationIdxIn S * Field.finInsepDegree (R ⧸ p) (S ⧸ P) * Field.finSepDegree (R ⧸ p) (S ⧸ P) := by ring
  have hdvd : Field.finInsepDegree (R ⧸ p) (S ⧸ P) ∣ Nat.card ↥(P.inertia G) := ⟨p.ramificationIdxIn S, by rw [hIe, mul_comm]⟩

  rw [isSeparable_iff_finInsepDegree_eq_one]
  obtain ⟨c, hc⟩ := CharP.exists (R ⧸ p)
  rcases CharP.char_is_prime_or_zero (R ⧸ p) c with hprime | h0
  · haveI : ExpChar (R ⧸ p) c := ExpChar.prime hprime
    obtain ⟨n, hn⟩ := finInsepDegree_eq_pow (R ⧸ p) (S ⧸ P) c
    rcases n with _ | m
    · simpa using hn
    · exfalso
      apply hI c hprime (CharP.cast_eq_zero (R ⧸ p) c)
      exact dvd_trans (hn ▸ dvd_pow_self c (Nat.succ_ne_zero m) : c ∣ Field.finInsepDegree (R ⧸ p) (S ⧸ P)) hdvd
  · subst h0
    haveI : CharZero (R ⧸ p) := CharP.charP_to_charZero (R ⧸ p)
    obtain ⟨n, hn⟩ := finInsepDegree_eq_pow (R ⧸ p) (S ⧸ P) 1
    simpa using hn

end S_Ideal_isSeparable_quotient_of_forall_prime_not_dvd_card_inertia
end P2MW

-- merged from Theorems/Thm_Ideal_isSeparable_quotient_of_forall_prime_not_dvd_card_inertia.lean
section
set_option autoImplicit false

open scoped Pointwise

theorem Ideal.isSeparable_quotient_of_forall_prime_not_dvd_card_inertia
    {R S : Type*} [CommRing R] [IsDedekindDomain R] [CommRing S] [IsDedekindDomain S]
    [Algebra R S] [Module.Finite R S] [Module.IsTorsionFree R S]
    {G : Type*} [Group G] [Finite G] [MulSemiringAction G S] [IsGaloisGroup G R S]
    (p : Ideal R) [p.IsMaximal] (hp : p ≠ ⊥) (P : Ideal S) [P.IsMaximal] [P.LiesOver p]
    (hI : ∀ ℓ : ℕ, ℓ.Prime → (ℓ : R ⧸ p) = 0 → ¬ ℓ ∣ Nat.card ↥(P.inertia G)) :
    Algebra.IsSeparable (R ⧸ p) (S ⧸ P) := by p2m_exact_reverting @_root_.P2MW.S_Ideal_isSeparable_quotient_of_forall_prime_not_dvd_card_inertia.solution

end
