import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Limits.Shapes.ConcreteCategory
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.RepresentationTheory.Continuous.TopRep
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
import Mathlib.Topology.Category.Compactum
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Limits.Shapes.Multiequalizer
import Mathlib.CategoryTheory.Limits.Types.Coproducts
import Mathlib.CategoryTheory.Limits.Types.Pullbacks
import Mathlib.CategoryTheory.Linear.LinearFunctor
import Mathlib.CategoryTheory.Monad.Types
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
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
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RingTheory.Bialgebra.Basic
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.Topology.Category.Profinite.Basic
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Subalgebra_exists_fg_le_forall_comap_inclusion_mem_of_isOpen

set_option autoImplicit false

universe u

theorem solution
    {S : Type u} [CommRing S] (S₀ : Subalgebra ℤ S) (h₀ : S₀.FG)
    (U : Set (PrimeSpectrum ↥S₀)) (hU : IsOpen U)
    (hUS : ∀ p : PrimeSpectrum S, PrimeSpectrum.comap (algebraMap ↥S₀ S) p ∈ U) :
    ∃ (S₁ : Subalgebra ℤ S) (h : S₀ ≤ S₁), S₁.FG ∧
      ∀ q : PrimeSpectrum ↥S₁, PrimeSpectrum.comap (Subalgebra.inclusion h).toRingHom q ∈ U := by
  classical
  set φ : ↥S₀ →+* S := algebraMap ↥S₀ S with hφ

  have hx : ∀ p : PrimeSpectrum S, ∃ x : ↥S₀, ((PrimeSpectrum.basicOpen x : Set (PrimeSpectrum ↥S₀)) ⊆ U) ∧ φ x ∉ p.asIdeal := by
    intro p
    obtain ⟨v, ⟨x, rfl⟩, hxv, hvU⟩ :=
      PrimeSpectrum.isTopologicalBasis_basic_opens.exists_subset_of_mem_open (hUS p) hU
    exact ⟨x, hvU, hxv⟩
  choose x hxU hxp using hx

  obtain ⟨t, ht⟩ := isCompact_univ.elim_finite_subcover
    (fun p : PrimeSpectrum S => ((PrimeSpectrum.basicOpen (φ (x p)) : TopologicalSpace.Opens (PrimeSpectrum S)) : Set (PrimeSpectrum S)))
    (fun p => (PrimeSpectrum.basicOpen (φ (x p))).isOpen)
    (fun p _ => Set.mem_iUnion_of_mem p (hxp p))

  have hspan : Ideal.span (Set.range fun i : ↥t => φ (x i)) = ⊤ := by
    by_contra hne
    obtain ⟨M, hM, hle⟩ := Ideal.exists_le_maximal _ hne
    have hmem := ht (Set.mem_univ (⟨M, hM.isPrime⟩ : PrimeSpectrum S))
    simp only [Set.mem_iUnion] at hmem
    obtain ⟨i, hi, hiM⟩ := hmem
    apply (PrimeSpectrum.mem_basicOpen _ _).mp hiM
    exact hle (Ideal.subset_span ⟨⟨i, hi⟩, rfl⟩)
  obtain ⟨a, ha⟩ := Ideal.mem_span_range_iff_exists_fun.mp (hspan.symm ▸ (Submodule.mem_top : (1 : S) ∈ ⊤))

  obtain ⟨t₀, ht₀⟩ := h₀
  let S₁ : Subalgebra ℤ S := Algebra.adjoin ℤ (↑t₀ ∪ Set.range a)
  have h01 : S₀ ≤ S₁ := by
    rw [← ht₀]
    exact Algebra.adjoin_mono Set.subset_union_left
  have haS₁ : ∀ i, a i ∈ S₁ := fun i => Algebra.subset_adjoin (Set.subset_union_right (Set.mem_range_self i))
  have hfg : S₁.FG := by
    refine ⟨t₀ ∪ (Finset.univ.image a), ?_⟩
    show Algebra.adjoin ℤ ↑(t₀ ∪ Finset.univ.image a) = Algebra.adjoin ℤ (↑t₀ ∪ Set.range a)
    rw [Finset.coe_union, Finset.coe_image, Finset.coe_univ, Set.image_univ]
  refine ⟨S₁, h01, hfg, fun q => ?_⟩

  set ψ : ↥S₀ →+* ↥S₁ := (Subalgebra.inclusion h01).toRingHom with hψ
  have hsum : ∑ i, (⟨a i, haS₁ i⟩ : ↥S₁) * ψ (x i) = 1 := by
    apply Subtype.ext
    rw [Subalgebra.coe_one]
    rw [← ha]
    simp only [AddSubmonoidClass.coe_finsetSum, Subalgebra.coe_mul]
    rfl
  have hex : ∃ i : ↥t, ψ (x i) ∉ q.asIdeal := by
    by_contra hall
    push Not at hall
    apply q.isPrime.ne_top
    rw [Ideal.eq_top_iff_one, ← hsum]
    exact Ideal.sum_mem _ fun i _ => Ideal.mul_mem_left _ _ (hall i)
  obtain ⟨i, hi⟩ := hex
  apply hxU i
  rw [SetLike.mem_coe, PrimeSpectrum.mem_basicOpen]
  exact hi

end S_Subalgebra_exists_fg_le_forall_comap_inclusion_mem_of_isOpen
end P2MW

-- merged from Theorems/Thm_Subalgebra_exists_fg_le_forall_comap_inclusion_mem_of_isOpen.lean
section
set_option autoImplicit false

universe u

theorem Subalgebra.exists_fg_le_forall_comap_inclusion_mem_of_isOpen
    {S : Type u} [CommRing S] (S₀ : Subalgebra ℤ S) (h₀ : S₀.FG)
    (U : Set (PrimeSpectrum ↥S₀)) (hU : IsOpen U)
    (hUS : ∀ p : PrimeSpectrum S, PrimeSpectrum.comap (algebraMap ↥S₀ S) p ∈ U) :
    ∃ (S₁ : Subalgebra ℤ S) (h : S₀ ≤ S₁), S₁.FG ∧
      ∀ q : PrimeSpectrum ↥S₁, PrimeSpectrum.comap (Subalgebra.inclusion h).toRingHom q ∈ U := by p2m_exact_reverting @_root_.P2MW.S_Subalgebra_exists_fg_le_forall_comap_inclusion_mem_of_isOpen.solution

end
