import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.GradedMonoid
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.Classes
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.SpecialFunctions.Bernstein
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Action.Concrete
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Subobject.Lattice
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Nat.Choose.Multinomial
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.SuccPred.Tree
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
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
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Subobject.FactorThru
import Mathlib.CategoryTheory.Subobject.WellPowered
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Computability.Encoding
import Mathlib.Computability.TuringMachine.StackTuringMachine
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.List.ToFinsupp
import Mathlib.Data.Nat.Factorial.DoubleFactorial
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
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
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Polynomial.Bernstein
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.Topology.Algebra.NonUnitalStarAlgebra
import Mathlib.Topology.Algebra.StarSubalgebra
import Mathlib.Topology.ContinuousMap.Polynomial
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Ideal_exists_isMaximal_forall_mem_minimalPrimes_le_imp_eq_of_finiteType

set_option autoImplicit false

universe u v

open IsLocalRing

namespace PointChoice

theorem isJacobsonRing_of_field (K : Type u) [Field K] : IsJacobsonRing K := by
  rw [isJacobsonRing_iff_prime_eq]
  intro P hP
  have hPbot : P = ⊥ := by
    rcases Ideal.eq_bot_or_top P with h | h
    · exact h
    · exact absurd h hP.ne_top
  subst hPbot
  refine le_antisymm ?_ Ideal.le_jacobson
  exact sInf_le ⟨le_rfl, Ideal.bot_isMaximal⟩

theorem mem_of_forall_isMaximal_mem
    {R : Type u} [CommRing R] {A : Type v} [CommRing A] [Algebra R A] [Algebra.FiniteType R A]
    (𝔪₀ : Ideal R) [𝔪₀.IsMaximal] (𝔮 : Ideal A) [𝔮.IsPrime] (h𝔮 : Ideal.map (algebraMap R A) 𝔪₀ ≤ 𝔮)
    (a : A) (ha : ∀ 𝔪 : Ideal A, 𝔪.IsMaximal → 𝔮 ≤ 𝔪 → a ∈ 𝔪) : a ∈ 𝔮 := by
  classical

  have hcm : 𝔮.comap (algebraMap R A) = 𝔪₀ := by
    have hle : 𝔪₀ ≤ 𝔮.comap (algebraMap R A) := by
      rw [← Ideal.map_le_iff_le_comap]; exact h𝔮
    exact ((Ideal.IsMaximal.eq_of_le inferInstance (Ideal.comap_ne_top _ Ideal.IsPrime.ne_top') hle)).symm
  haveI : (𝔮.comap (algebraMap R A)).IsMaximal := hcm ▸ inferInstance
  letI : Field (R ⧸ 𝔮.comap (algebraMap R A)) := Ideal.Quotient.field _
  haveI : IsJacobsonRing (R ⧸ 𝔮.comap (algebraMap R A)) := isJacobsonRing_of_field _
  haveI : Algebra.FiniteType R (A ⧸ 𝔮) :=
    Algebra.FiniteType.of_surjective (Ideal.Quotient.mkₐ R 𝔮) (Ideal.Quotient.mkₐ_surjective R 𝔮)
  haveI : Algebra.FiniteType (R ⧸ 𝔮.comap (algebraMap R A)) (A ⧸ 𝔮) :=
    Algebra.FiniteType.of_restrictScalars_finiteType R (R ⧸ 𝔮.comap (algebraMap R A)) (A ⧸ 𝔮)
  haveI hJ : IsJacobsonRing (A ⧸ 𝔮) := isJacobsonRing_of_finiteType (A := R ⧸ 𝔮.comap (algebraMap R A))

  have hbot : (⊥ : Ideal (A ⧸ 𝔮)).jacobson = ⊥ :=
    (isJacobsonRing_iff_prime_eq.mp hJ) ⊥ Ideal.isPrime_bot
  have hmk : Ideal.Quotient.mk 𝔮 a ∈ (⊥ : Ideal (A ⧸ 𝔮)).jacobson := by
    rw [Ideal.jacobson, Ideal.mem_sInf]
    rintro M ⟨-, hM⟩
    have hM' : (M.comap (Ideal.Quotient.mk 𝔮)).IsMaximal := Ideal.comap_isMaximal_of_surjective _ Ideal.Quotient.mk_surjective
    have hle : 𝔮 ≤ M.comap (Ideal.Quotient.mk 𝔮) := by
      intro x hx
      rw [Ideal.mem_comap, Ideal.Quotient.eq_zero_iff_mem.mpr hx]
      exact M.zero_mem
    exact ha _ hM' hle
  rw [hbot, Ideal.mem_bot, Ideal.Quotient.eq_zero_iff_mem] at hmk
  exact hmk

end PointChoice

open PointChoice in
theorem solution
    {R : Type u} [CommRing R] [IsNoetherianRing R]
    {A : Type v} [CommRing A] [Algebra R A] [Algebra.FiniteType R A]
    (𝔪₀ : Ideal R) [𝔪₀.IsMaximal]
    (I : Ideal A) (hI : Ideal.map (algebraMap R A) 𝔪₀ ≤ I)
    (𝔮 : Ideal A) (h𝔮 : 𝔮 ∈ I.minimalPrimes) (hnm : ¬ 𝔮.IsMaximal)

    (hdim : ∀ P : Ideal A, P.IsPrime → 𝔮 < P → P.IsMaximal) :
    ∃ 𝔪 : Ideal A, 𝔪.IsMaximal ∧ 𝔮 ≤ 𝔪 ∧ ∀ 𝔮' ∈ I.minimalPrimes, 𝔮' ≤ 𝔪 → 𝔮' = 𝔮 := by
  classical
  haveI h𝔮p : 𝔮.IsPrime := h𝔮.1.1
  have hI𝔮 : I ≤ 𝔮 := h𝔮.1.2

  haveI : IsNoetherianRing A := Algebra.FiniteType.isNoetherianRing R A
  have hfin : I.minimalPrimes.Finite := Ideal.finite_minimalPrimes_of_isNoetherianRing A I
  let S : Finset (Ideal A) := hfin.toFinset.erase 𝔮
  have hS : ∀ 𝔮' ∈ S, 𝔮' ∈ I.minimalPrimes ∧ 𝔮' ≠ 𝔮 := by
    intro 𝔮' h
    rw [Finset.mem_erase, Set.Finite.mem_toFinset] at h
    exact ⟨h.2, h.1⟩
  by_contra hcon

  have hbad : ∀ 𝔪 : Ideal A, 𝔪.IsMaximal → 𝔮 ≤ 𝔪 → ∃ 𝔮' ∈ S, 𝔮' ≤ 𝔪 := by
    intro 𝔪 h𝔪 hle
    by_contra hno
    apply hcon
    refine ⟨𝔪, h𝔪, hle, fun 𝔮' h𝔮' hle' => ?_⟩
    by_contra hne
    apply hno
    refine ⟨𝔮', ?_, hle'⟩
    rw [Finset.mem_erase, Set.Finite.mem_toFinset]
    exact ⟨hne, h𝔮'⟩

  let J : Ideal A := ∏ 𝔮' ∈ S, 𝔮'
  have hJle : ∀ 𝔮' ∈ S, J ≤ 𝔮' := fun 𝔮' h => Ideal.prod_le_inf.trans (Finset.inf_le h)
  have hJ𝔮 : J ≤ 𝔮 := by
    intro a haJ
    refine mem_of_forall_isMaximal_mem 𝔪₀ 𝔮 (hI.trans hI𝔮) a ?_
    intro 𝔪 h𝔪 hle
    obtain ⟨𝔮', h𝔮'S, h𝔮'𝔪⟩ := hbad 𝔪 h𝔪 hle
    exact h𝔮'𝔪 (hJle 𝔮' h𝔮'S haJ)

  obtain ⟨𝔮', h𝔮'S, h𝔮'le⟩ := (Ideal.IsPrime.prod_le h𝔮p).mp hJ𝔮
  obtain ⟨h𝔮'min, hne⟩ := hS 𝔮' h𝔮'S
  apply hne
  exact le_antisymm h𝔮'le (h𝔮.2 ⟨h𝔮'min.1.1, h𝔮'min.1.2⟩ h𝔮'le)

end S_Ideal_exists_isMaximal_forall_mem_minimalPrimes_le_imp_eq_of_finiteType
end P2MW

-- merged from Theorems/Thm_Ideal_exists_isMaximal_forall_mem_minimalPrimes_le_imp_eq_of_finiteType.lean
section
set_option autoImplicit false

universe u v

open IsLocalRing

theorem Ideal.exists_isMaximal_forall_mem_minimalPrimes_le_imp_eq_of_finiteType
    {R : Type u} [CommRing R] [IsNoetherianRing R]
    {A : Type v} [CommRing A] [Algebra R A] [Algebra.FiniteType R A]
    (𝔪₀ : Ideal R) [𝔪₀.IsMaximal]
    (I : Ideal A) (hI : Ideal.map (algebraMap R A) 𝔪₀ ≤ I)
    (𝔮 : Ideal A) (h𝔮 : 𝔮 ∈ I.minimalPrimes) (hnm : ¬ 𝔮.IsMaximal)

    (hdim : ∀ P : Ideal A, P.IsPrime → 𝔮 < P → P.IsMaximal) :
    ∃ 𝔪 : Ideal A, 𝔪.IsMaximal ∧ 𝔮 ≤ 𝔪 ∧ ∀ 𝔮' ∈ I.minimalPrimes, 𝔮' ≤ 𝔪 → 𝔮' = 𝔮 := by p2m_exact_reverting @_root_.P2MW.S_Ideal_exists_isMaximal_forall_mem_minimalPrimes_le_imp_eq_of_finiteType.solution

end
