import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.Group.Submonoid.Saturation
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicTopology.SimplicialComplex.Basic
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Pow.NthRootLemmas
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Limits.Shapes.ConcreteCategory
import Mathlib.CategoryTheory.Limits.Sifted
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.ModelTheory.Order
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.NumberTheory.SumTwoSquares
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RepresentationTheory.Invariants
import Mathlib.RingTheory.FilteredAlgebra.Basic
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.MvPolynomial.Homogeneous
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
import Mathlib.Topology.MetricSpace.BundledFun
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Limits.Filtered
import Mathlib.CategoryTheory.Limits.IsConnected
import Mathlib.CategoryTheory.Limits.Preserves.Bifunctor
import Mathlib.CategoryTheory.Limits.Preserves.FunctorCategory
import Mathlib.CategoryTheory.Limits.Shapes.Multiequalizer
import Mathlib.CategoryTheory.Limits.Types.Coproducts
import Mathlib.CategoryTheory.Limits.Types.Pullbacks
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
import Mathlib.Computability.TuringMachine.StackTuringMachine
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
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
import Mathlib.NumberTheory.Zsqrtd.QuadraticReciprocity
import Mathlib.Order.Category.PartOrd
import Mathlib.Order.CountableDenseLinearOrder
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.Order.UpperLower.Relative
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RepresentationTheory.FDRep
import Mathlib.RepresentationTheory.Rep.Res
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.MvPolynomial.WeightedHomogeneous
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_HomogeneousIdeal_exists_homogeneous_pos_mem_forall_notMem

universe u v

p2m_open "DirectSum SetLike DirectSum.SetLike"

p2m_open "DirectSum SetLike DirectSum.SetLike"

namespace Ideal
p2m_export "Ideal" "mul_mem_right sum_mem mul_mem_left IsHomogeneous pow_mem_of_mem IsPrime eq_top_iff_one"
namespace IsHomogeneous
p2m_export "Ideal.IsHomogeneous" "mem_iff"
p2m_open "Ideal.IsHomogeneous Ideal"

variable {A σ : Type*} [CommRing A] [SetLike σ A] [AddSubgroupClass σ A] {𝒜 : ℕ → σ} [GradedRing 𝒜]

private theorem _root_.Ideal.IsHomogeneous.exists_homogeneous_mem_notMem {I : Ideal A} (hI : I.IsHomogeneous 𝒜) {p : Ideal A}
    (h : ¬ I ≤ p) : ∃ (n : ℕ) (x : A), x ∈ 𝒜 n ∧ x ∈ I ∧ x ∉ p := by
  classical
  obtain ⟨a, haI, hap⟩ := SetLike.not_le_iff_exists.mp h
  by_contra! H
  apply hap
  rw [← DirectSum.sum_support_decompose 𝒜 a]
  exact Ideal.sum_mem _ fun i _ => H i _ (SetLike.coe_mem _) (hI i haI)

p2m_export "Ideal.IsHomogeneous" "exists_homogeneous_mem_notMem"

private theorem _root_.Ideal.IsHomogeneous.exists_homogeneous_pos_mem_notMem {I : Ideal A} (hI : I.IsHomogeneous 𝒜)
    (hirr : I ≤ (HomogeneousIdeal.irrelevant 𝒜).toIdeal) {p : Ideal A} (h : ¬ I ≤ p) :
    ∃ (n : ℕ) (x : A), 0 < n ∧ x ∈ 𝒜 n ∧ x ∈ I ∧ x ∉ p := by
  classical
  obtain ⟨n, x, hxn, hxI, hxp⟩ := hI.exists_homogeneous_mem_notMem h
  refine ⟨n, x, Nat.pos_of_ne_zero ?_, hxn, hxI, hxp⟩
  rintro rfl
  apply hxp
  have hx0 : GradedRing.proj 𝒜 0 x = 0 :=
    (HomogeneousIdeal.mem_irrelevant_iff 𝒜 x).mp ((HomogeneousIdeal.mem_iff).mp (hirr hxI))
  rw [GradedRing.proj_apply, DirectSum.decompose_of_mem_same 𝒜 hxn] at hx0
  rw [hx0]
  exact p.zero_mem

p2m_export "Ideal.IsHomogeneous" "exists_homogeneous_pos_mem_notMem"

private theorem _root_.Ideal.IsHomogeneous.exists_homogeneous_pos_mem_forall_notMem {I : Ideal A} (hI : I.IsHomogeneous 𝒜)
    (hirr : I ≤ (HomogeneousIdeal.irrelevant 𝒜).toIdeal) (t : Finset (Ideal A))
    (hprime : ∀ p ∈ t, p.IsPrime) (hhom : ∀ p ∈ t, p.IsHomogeneous 𝒜) (havoid : ∀ p ∈ t, ¬ I ≤ p) :
    ∃ (n : ℕ) (x : A), 0 < n ∧ x ∈ 𝒜 n ∧ x ∈ I ∧ ∀ p ∈ t, x ∉ p := by
  classical
  induction t using Finset.strongInduction with
  | H t ih =>
    rcases t.eq_empty_or_nonempty with rfl | hne
    · exact ⟨1, 0, Nat.one_pos, zero_mem _, I.zero_mem, by simp⟩

    obtain ⟨p₀, hp₀t, hmin⟩ := t.exists_minimal hne
    have hsub : t.erase p₀ ⊂ t := Finset.erase_ssubset hp₀t
    obtain ⟨n, x, hn, hxn, hxI, hx⟩ := ih _ hsub (fun p hp => hprime p (Finset.mem_of_mem_erase hp))
      (fun p hp => hhom p (Finset.mem_of_mem_erase hp)) (fun p hp => havoid p (Finset.mem_of_mem_erase hp))
    rcases em (x ∈ p₀) with hxp₀ | hxp₀
    swap
    · refine ⟨n, x, hn, hxn, hxI, fun p hp => ?_⟩
      rcases eq_or_ne p p₀ with rfl | hne'
      · exact hxp₀
      · exact hx p (Finset.mem_erase.mpr ⟨hne', hp⟩)
    have hp₀ : p₀.IsPrime := hprime p₀ hp₀t

    obtain ⟨e₀, y₀, he₀, hy₀e, hy₀I, hy₀p⟩ := hI.exists_homogeneous_pos_mem_notMem hirr (havoid p₀ hp₀t)

    have hq : ∀ q ∈ t.erase p₀, ∃ (m : ℕ) (y : A), y ∈ 𝒜 m ∧ y ∈ q ∧ y ∉ p₀ := by
      intro q hq
      obtain ⟨hqne, hqt⟩ := Finset.mem_erase.mp hq
      refine (hhom q hqt).exists_homogeneous_mem_notMem fun hle => ?_
      exact hqne (le_antisymm hle (hmin hqt hle))
    choose! m y hym hyq hyp using hq
    set Y : A := y₀ * ∏ q ∈ t.erase p₀, y q with hYdef
    set e : ℕ := e₀ + ∑ q ∈ t.erase p₀, m q with hedef
    have hYe : Y ∈ 𝒜 e := SetLike.mul_mem_graded hy₀e (SetLike.prod_mem_graded _ _ _ fun q hq => hym q hq)
    have he : 0 < e := Nat.add_pos_left he₀ _
    have hYI : Y ∈ I := I.mul_mem_right _ hy₀I
    have hYp₀ : Y ∉ p₀ := by
      intro hY
      rcases hp₀.mem_or_mem hY with h | h
      · exact hy₀p h
      · exact (Finset.prod_induction (fun q => y q) (· ∉ p₀)
          (fun a b ha hb hab => (hp₀.mem_or_mem hab).elim ha hb)
          (fun h1 => hp₀.ne_top ((Ideal.eq_top_iff_one _).mpr h1)) (fun q hq => hyp q hq)) h
    have hYq : ∀ q ∈ t.erase p₀, Y ∈ q := by
      intro q hq
      rw [hYdef, ← Finset.mul_prod_erase _ _ hq]
      exact q.mul_mem_left _ (q.mul_mem_right _ (hyq q hq))

    refine ⟨n * e, x ^ e + Y ^ n, Nat.mul_pos hn he, ?_, ?_, ?_⟩
    · refine add_mem ?_ ?_
      · have := SetLike.pow_mem_graded e hxn
        rwa [smul_eq_mul, mul_comm] at this
      · have := SetLike.pow_mem_graded n hYe
        rwa [smul_eq_mul] at this
    · exact add_mem (I.pow_mem_of_mem hxI _ he) (I.pow_mem_of_mem hYI _ hn)
    · intro p hp
      rcases eq_or_ne p p₀ with rfl | hne'
      · intro hz
        have : Y ^ n ∈ p := by
          have h1 : x ^ e ∈ p := p.pow_mem_of_mem hxp₀ _ he
          simpa using p.sub_mem hz h1
        exact hYp₀ (hp₀.mem_of_pow_mem _ this)
      · have hp' : p ∈ t.erase p₀ := Finset.mem_erase.mpr ⟨hne', hp⟩
        intro hz
        have hpP : p.IsPrime := hprime p hp
        have : x ^ e ∈ p := by
          have h1 : Y ^ n ∈ p := p.pow_mem_of_mem (hYq p hp') _ hn
          simpa using p.sub_mem hz h1
        exact hx p hp' (hpP.mem_of_pow_mem _ this)

p2m_export "Ideal.IsHomogeneous" "exists_homogeneous_pos_mem_forall_notMem"
end Ideal.IsHomogeneous

theorem solution
    {A : Type u} {σ : Type v} [CommRing A] [SetLike σ A] [AddSubgroupClass σ A] {𝒜 : ℕ → σ} [GradedRing 𝒜]
    (I : HomogeneousIdeal 𝒜) (hirr : I ≤ HomogeneousIdeal.irrelevant 𝒜)
    (t : Finset (HomogeneousIdeal 𝒜)) (hprime : ∀ p ∈ t, p.toIdeal.IsPrime) (havoid : ∀ p ∈ t, ¬ I ≤ p) :
    ∃ (n : ℕ) (x : A), 0 < n ∧ x ∈ 𝒜 n ∧ x ∈ I ∧ ∀ p ∈ t, x ∉ p := by
  classical
  obtain ⟨n, x, hn, hxn, hxI, hx⟩ := I.isHomogeneous.exists_homogeneous_pos_mem_forall_notMem
    (I := I.toIdeal) hirr (t.image HomogeneousIdeal.toIdeal)
    (by simpa using hprime) (by simp; exact fun p _ => p.isHomogeneous)
    (by simpa using havoid)
  exact ⟨n, x, hn, hxn, hxI, fun p hp => hx _ (Finset.mem_image_of_mem _ hp)⟩

end S_HomogeneousIdeal_exists_homogeneous_pos_mem_forall_notMem
end P2MW

-- merged from Theorems/Thm_HomogeneousIdeal_exists_homogeneous_pos_mem_forall_notMem.lean
section
universe u v

theorem HomogeneousIdeal.exists_homogeneous_pos_mem_forall_notMem
    {A : Type u} {σ : Type v} [CommRing A] [SetLike σ A] [AddSubgroupClass σ A] {𝒜 : ℕ → σ} [GradedRing 𝒜]
    (I : HomogeneousIdeal 𝒜) (hirr : I ≤ HomogeneousIdeal.irrelevant 𝒜)
    (t : Finset (HomogeneousIdeal 𝒜)) (hprime : ∀ p ∈ t, p.toIdeal.IsPrime) (havoid : ∀ p ∈ t, ¬ I ≤ p) :
    ∃ (n : ℕ) (x : A), 0 < n ∧ x ∈ 𝒜 n ∧ x ∈ I ∧ ∀ p ∈ t, x ∉ p := by p2m_exact_reverting @_root_.P2MW.S_HomogeneousIdeal_exists_homogeneous_pos_mem_forall_notMem.solution

end
