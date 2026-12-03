import Mathlib.Algebra.Azumaya.Defs
import Mathlib.Algebra.Module.Lattice
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Analysis.CStarAlgebra.Classes
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.SpecialFunctions.Bernstein
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Nat.Choose.Multinomial
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.LinearAlgebra.TensorProduct.Graded.External
import Mathlib.ModelTheory.Order
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.Henselian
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
import Mathlib.Topology.Category.Compactum
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.AlgebraicGeometry.AffineScheme
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Monad.Types
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Monoidal.Skeleton
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.List.ToFinsupp
import Mathlib.Data.Nat.Factorial.DoubleFactorial
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.LinearAlgebra.LinearDisjoint
import Mathlib.LinearAlgebra.Matrix.Rank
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
import Mathlib.RingTheory.Etale.Field
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Flat.Equalizer
import Mathlib.RingTheory.Flat.Rank
import Mathlib.RingTheory.Ideal.AssociatedPrime.Finiteness
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Polynomial.Bernstein
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleModule.Isotypic
import Mathlib.RingTheory.SimpleRing.Congr
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.SimpleRing.Matrix
import Mathlib.RingTheory.Smooth.Flat
import Mathlib.RingTheory.UniqueFactorizationDomain.ClassGroup
import Mathlib.Topology.Algebra.NonUnitalStarAlgebra
import Mathlib.Topology.Algebra.StarSubalgebra
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.ContinuousMap.Polynomial
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Sol.S_TwoChartCech_isClosed_setOf_le_finrank_ker_baseChange

namespace P2MW.S_Module_isClosed_setOf_le_finrank_cohomology_baseChange_residueField_of_projective
attribute [-simp] CoherentBaseChange.FibreH0Family.mk.sizeOf_spec CoherentBaseChange.FibreH0Family.mk.injEq

set_option autoImplicit false

universe u

open TensorProduct
open CategoryTheory AlgebraicGeometry

theorem solution
    {R : Type u} [CommRing R] [IsNoetherianRing R]
    (K : ℕ → Type u) [∀ i, AddCommGroup (K i)] [∀ i, Module R (K i)]
    [∀ i, Module.Finite R (K i)] [∀ i, Module.Projective R (K i)]
    (δ : ∀ i, K i →ₗ[R] K (i + 1)) (hδδ : ∀ i, δ (i + 1) ∘ₗ δ i = 0) (r : ℕ) :
    IsClosed {q : PrimeSpectrum R | r ≤ Module.finrank q.asIdeal.ResidueField
        ↥(LinearMap.ker ((δ 0).baseChange q.asIdeal.ResidueField))} ∧
      ∀ i : ℕ, IsClosed {q : PrimeSpectrum R |
        r + Module.finrank q.asIdeal.ResidueField
            ↥((LinearMap.range ((δ i).baseChange q.asIdeal.ResidueField)).comap
              (LinearMap.ker ((δ (i + 1)).baseChange q.asIdeal.ResidueField)).subtype) ≤
          Module.finrank q.asIdeal.ResidueField
            ↥(LinearMap.ker ((δ (i + 1)).baseChange q.asIdeal.ResidueField))} := by
  classical

  have hz : ∀ (j n : ℕ), IsClosed {q : PrimeSpectrum R | n ≤ Module.finrank q.asIdeal.ResidueField ↥(LinearMap.ker ((δ j).baseChange q.asIdeal.ResidueField))} := by
    intro j n
    exact TwoChartCech.isClosed_setOf_le_finrank_ker_baseChange (δ j) (𝟙 (Spec (.of R))) n
  refine ⟨hz 0 r, fun i => ?_⟩

  have hpt : ∀ q : PrimeSpectrum R, Module.finrank q.asIdeal.ResidueField ↥((LinearMap.range ((δ i).baseChange q.asIdeal.ResidueField)).comap (LinearMap.ker ((δ (i + 1)).baseChange q.asIdeal.ResidueField)).subtype) + Module.finrank q.asIdeal.ResidueField ↥(LinearMap.ker ((δ i).baseChange q.asIdeal.ResidueField)) = Module.rankAtStalk (K i) q := by
    intro q
    have hle : LinearMap.range ((δ i).baseChange q.asIdeal.ResidueField) ≤ LinearMap.ker ((δ (i + 1)).baseChange q.asIdeal.ResidueField) := by
      rintro _ ⟨x, rfl⟩
      rw [LinearMap.mem_ker, ← LinearMap.comp_apply, ← LinearMap.baseChange_comp, hδδ i]
      simp
    rw [(Submodule.comapSubtypeEquivOfLe hle).finrank_eq, Module.rankAtStalk_eq]
    exact LinearMap.finrank_range_add_finrank_ker _

  have hset : {q : PrimeSpectrum R | r + Module.finrank q.asIdeal.ResidueField ↥((LinearMap.range ((δ i).baseChange q.asIdeal.ResidueField)).comap (LinearMap.ker ((δ (i + 1)).baseChange q.asIdeal.ResidueField)).subtype) ≤ Module.finrank q.asIdeal.ResidueField ↥(LinearMap.ker ((δ (i + 1)).baseChange q.asIdeal.ResidueField))} =
      {q : PrimeSpectrum R | r + Module.rankAtStalk (K i) q ≤ Module.finrank q.asIdeal.ResidueField ↥(LinearMap.ker ((δ (i + 1)).baseChange q.asIdeal.ResidueField)) + Module.finrank q.asIdeal.ResidueField ↥(LinearMap.ker ((δ i).baseChange q.asIdeal.ResidueField))} := by
    ext q
    simp only [Set.mem_setOf_eq]
    have h := hpt q
    constructor
    · intro h'; omega
    · intro h'; omega
  rw [hset]

  have hsum : ∀ m : ℕ, IsClosed {q : PrimeSpectrum R | m ≤ Module.finrank q.asIdeal.ResidueField ↥(LinearMap.ker ((δ (i + 1)).baseChange q.asIdeal.ResidueField)) + Module.finrank q.asIdeal.ResidueField ↥(LinearMap.ker ((δ i).baseChange q.asIdeal.ResidueField))} := by
    intro m
    have heq : {q : PrimeSpectrum R | m ≤ Module.finrank q.asIdeal.ResidueField ↥(LinearMap.ker ((δ (i + 1)).baseChange q.asIdeal.ResidueField)) + Module.finrank q.asIdeal.ResidueField ↥(LinearMap.ker ((δ i).baseChange q.asIdeal.ResidueField))} =
        ⋃ a ∈ Finset.range (m + 1),
          ({q : PrimeSpectrum R | a ≤ Module.finrank q.asIdeal.ResidueField ↥(LinearMap.ker ((δ (i + 1)).baseChange q.asIdeal.ResidueField))} ∩ {q : PrimeSpectrum R | m - a ≤ Module.finrank q.asIdeal.ResidueField ↥(LinearMap.ker ((δ i).baseChange q.asIdeal.ResidueField))}) := by
      ext q
      simp only [Set.mem_setOf_eq, Set.mem_iUnion, Set.mem_inter_iff, Finset.mem_range, exists_prop]
      constructor
      · intro h
        exact ⟨min m (Module.finrank q.asIdeal.ResidueField ↥(LinearMap.ker ((δ (i + 1)).baseChange q.asIdeal.ResidueField))), by omega, by omega, by omega⟩
      · rintro ⟨a, ha, h1, h2⟩
        omega
    rw [heq]
    exact isClosed_biUnion_finset fun a _ => (hz (i + 1) a).inter (hz i (m - a))

  haveI : Module.FinitePresentation R (K i) := Module.finitePresentation_of_projective R (K i)
  have hρ : IsLocallyConstant (Module.rankAtStalk (R := R) (K i)) := Module.isLocallyConstant_rankAtStalk
  rw [← isOpen_compl_iff]
  have hcompl : {q : PrimeSpectrum R | r + Module.rankAtStalk (K i) q ≤ Module.finrank q.asIdeal.ResidueField ↥(LinearMap.ker ((δ (i + 1)).baseChange q.asIdeal.ResidueField)) + Module.finrank q.asIdeal.ResidueField ↥(LinearMap.ker ((δ i).baseChange q.asIdeal.ResidueField))}ᶜ =
      ⋃ c : ℕ, ({q : PrimeSpectrum R | Module.rankAtStalk (K i) q = c} ∩
        {q : PrimeSpectrum R | r + c ≤ Module.finrank q.asIdeal.ResidueField ↥(LinearMap.ker ((δ (i + 1)).baseChange q.asIdeal.ResidueField)) + Module.finrank q.asIdeal.ResidueField ↥(LinearMap.ker ((δ i).baseChange q.asIdeal.ResidueField))}ᶜ) := by
    ext q
    simp only [Set.mem_compl_iff, Set.mem_setOf_eq, Set.mem_iUnion, Set.mem_inter_iff]
    constructor
    · intro h
      exact ⟨_, rfl, h⟩
    · rintro ⟨c, rfl, h⟩
      exact h
  rw [hcompl]
  exact isOpen_iUnion fun c => (hρ.isOpen_fiber c).inter (hsum (r + c)).isOpen_compl

end S_Module_isClosed_setOf_le_finrank_cohomology_baseChange_residueField_of_projective
end P2MW

-- merged from Theorems/Thm_Module_isClosed_setOf_le_finrank_cohomology_baseChange_residueField_of_projective.lean
section
attribute [-instance] TwoChartCech.Sections.M0_moduleA TwoChartCech.Sections.M1_module TwoChartCech.Cover.A01_algebra TwoChartCech.Cover.A0_algebra TwoChartCech.Cover.A1_commRing TwoChartCech.Cover.A1_algebra TwoChartCech.Sections.M01_module TwoChartCech.Sections.M0_addCommGroup TwoChartCech.Sections.M0_tower TwoChartCech.Sections.M01_addCommGroup TwoChartCech.Cover.A0_commRing TwoChartCech.Sections.M1_tower TwoChartCech.Sections.M01_moduleA TwoChartCech.Sections.M0_module TwoChartCech.Sections.M1_moduleA TwoChartCech.Sections.M1_addCommGroup TwoChartCech.Cover.A01_commRing TwoChartCech.Sections.M01_tower CoherentBaseChange.TwoTermComplex.C0_module CoherentBaseChange.TwoTermComplex.C0_addCommGroup CoherentBaseChange.TwoTermComplex.C1_module CoherentBaseChange.TwoTermComplex.C1_addCommGroup CoherentBaseChange.TwoTermComplex.C0_free CoherentBaseChange.TwoTermComplex.C1_finite CoherentBaseChange.TwoTermComplex.C0_finite CoherentBaseChange.TwoTermComplex.C1_free
attribute [-simp] TwoChartCech.Sections.mk.injEq TwoChartCech.Cover.mk.injEq TwoChartCech.GrothendieckComplex.mk.injEq TwoChartCech.Sections.mk.sizeOf_spec TwoChartCech.Cover.mk.sizeOf_spec TwoChartCech.Cover.lineBundle_r0_apply TwoChartCech.GrothendieckComplex.mk.sizeOf_spec TwoChartCech.Cover.lineBundle_r1_apply CoherentBaseChange.TwoTermComplex.mk.sizeOf_spec CoherentBaseChange.TwoTermComplex.mk.injEq CoherentBaseChange.FibreH0Family.mk.sizeOf_spec CoherentBaseChange.FibreH0Family.mk.injEq

set_option autoImplicit false

universe u

open TensorProduct

theorem Module.isClosed_setOf_le_finrank_cohomology_baseChange_residueField_of_projective
    {R : Type u} [CommRing R] [IsNoetherianRing R]
    (K : ℕ → Type u) [∀ i, AddCommGroup (K i)] [∀ i, Module R (K i)]
    [∀ i, Module.Finite R (K i)] [∀ i, Module.Projective R (K i)]
    (δ : ∀ i, K i →ₗ[R] K (i + 1)) (hδδ : ∀ i, δ (i + 1) ∘ₗ δ i = 0) (r : ℕ) :
    IsClosed {q : PrimeSpectrum R | r ≤ Module.finrank q.asIdeal.ResidueField
        ↥(LinearMap.ker ((δ 0).baseChange q.asIdeal.ResidueField))} ∧
      ∀ i : ℕ, IsClosed {q : PrimeSpectrum R |
        r + Module.finrank q.asIdeal.ResidueField
            ↥((LinearMap.range ((δ i).baseChange q.asIdeal.ResidueField)).comap
              (LinearMap.ker ((δ (i + 1)).baseChange q.asIdeal.ResidueField)).subtype) ≤
          Module.finrank q.asIdeal.ResidueField
            ↥(LinearMap.ker ((δ (i + 1)).baseChange q.asIdeal.ResidueField))} := by p2m_exact_reverting @_root_.P2MW.S_Module_isClosed_setOf_le_finrank_cohomology_baseChange_residueField_of_projective.solution

end
