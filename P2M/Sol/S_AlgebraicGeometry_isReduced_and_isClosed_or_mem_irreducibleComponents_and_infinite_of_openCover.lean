import Mathlib.Algebra.GradedMonoid
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Quiver.ReflQuiver
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.Nilpotent
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.SuccPred.Tree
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
import Lean.Meta.Inductive
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Monad.Types
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Commutator.Finite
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
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.Height
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Radical.Basic
import Mathlib.Topology.Category.Profinite.Basic
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_AlgebraicGeometry_isReduced_and_isClosed_or_mem_irreducibleComponents_and_infinite_of_openCover

set_option autoImplicit false

open CategoryTheory AlgebraicGeometry

universe u

theorem solution
    (X : Scheme.{u}) [JacobsonSpace X]
    (ι : Type u) (R : ι → Type u) [∀ i, CommRing (R i)]
    (g : ∀ i, Spec (CommRingCat.of (R i)) ⟶ X) (hg : ∀ i, IsOpenImmersion (g i))
    (hcov : ∀ x : X, ∃ i, x ∈ Set.range (g i).base)
    (hred : ∀ i, _root_.IsReduced (R i))
    (hdim : ∀ i (p : Ideal (R i)), p.IsPrime → p.IsMaximal ∨ p ∈ minimalPrimes (R i))
    (hinf : ∀ i (p : Ideal (R i)), p ∈ minimalPrimes (R i) → Set.Infinite {q : PrimeSpectrum (R i) | p ≤ q.asIdeal}) :
    IsReduced X ∧
      (∀ z : X, IsClosed ({z} : Set X) ∨ closure ({z} : Set X) ∈ irreducibleComponents X) ∧
      (∀ C ∈ irreducibleComponents X, Set.Infinite C) := by
  have hemb : ∀ i, Topology.IsOpenEmbedding (g i).base := fun i => (g i).isOpenEmbedding

  have hspec : ∀ i (p q : PrimeSpectrum (R i)), (g i).base q ⤳ (g i).base p ↔ q.asIdeal ≤ p.asIdeal := by
    intro i p q
    exact ((hemb i).isInducing.specializes_iff).trans
      ((PrimeSpectrum.le_iff_specializes q p).symm.trans (PrimeSpectrum.asIdeal_le_asIdeal q p).symm)

  have hlift : ∀ i (p : PrimeSpectrum (R i)) (y : X), y ⤳ (g i).base p →
      ∃ q : PrimeSpectrum (R i), (g i).base q = y ∧ q.asIdeal ≤ p.asIdeal := by
    intro i p y hy
    obtain ⟨q, rfl⟩ : y ∈ Set.range (g i).base := hy.mem_open (hemb i).isOpen_range ⟨p, rfl⟩
    exact ⟨q, rfl, (hspec i p q).mp hy⟩
  refine ⟨?_, ?_, ?_⟩
  ·
    have : ∀ x : X, _root_.IsReduced (X.presheaf.stalk x) := by
      intro x
      obtain ⟨i, p, rfl⟩ := hcov x
      haveI := hred i
      haveI : IsReduced (Spec (CommRingCat.of (R i))) := inferInstance
      exact isReduced_of_injective ((g i).stalkMap p).hom
        (asIso ((g i).stalkMap p)).commRingCatIsoToRingEquiv.injective
    exact isReduced_of_isReduced_stalk X
  · intro z
    obtain ⟨i, p, rfl⟩ := hcov z
    rcases hdim i p.asIdeal p.isPrime with hmax | hmin
    · left
      have hcl : IsClosed ({p} : Set ↥(Spec (CommRingCat.of (R i)))) :=
        (PrimeSpectrum.isClosed_singleton_iff_isMaximal p).mpr hmax
      have hp : p ∈ (g i).base ⁻¹' closedPoints ↥X := by
        rw [(hemb i).preimage_closedPoints]; exact hcl
      exact hp
    · right
      refine ⟨isIrreducible_singleton.closure, ?_⟩
      intro t ht hzt
      have hη := ht.isGenericPoint_genericPoint_closure
      have hzη : ht.genericPoint ⤳ (g i).base p := by
        rw [specializes_iff_mem_closure, hη.def]
        exact subset_closure (hzt (subset_closure (Set.mem_singleton _)))
      obtain ⟨q, hq, hqp⟩ := hlift i p _ hzη
      have hqp' : q = p := PrimeSpectrum.ext (le_antisymm hqp (hmin.2 ⟨q.isPrime, bot_le⟩ hqp))
      have hηz : ht.genericPoint = (g i).base p := by rw [← hq, hqp']
      calc t ⊆ closure t := subset_closure
        _ = closure {ht.genericPoint} := hη.def.symm
        _ = closure {(g i).base p} := by rw [hηz]
  · intro C hC
    have hCcl : IsClosed C := isClosed_of_mem_irreducibleComponents C hC
    obtain ⟨c, hc⟩ := QuasiSober.sober hC.1 hCcl
    obtain ⟨i, p, hp⟩ := hcov c
    obtain ⟨q₀, hq₀min, hq₀p⟩ := Ideal.exists_minimalPrimes_le (I := (⊥ : Ideal (R i))) (J := p.asIdeal) bot_le
    let q : PrimeSpectrum (R i) := ⟨q₀, hq₀min.1.1⟩
    have hqc : (g i).base q ⤳ c := by rw [← hp]; exact (hspec i p q).mpr hq₀p
    have hsub : C ⊆ closure {(g i).base q} := by
      rw [← hc.def]
      exact closure_minimal (Set.singleton_subset_iff.mpr (specializes_iff_mem_closure.mp hqc)) isClosed_closure
    have hsub' : closure {(g i).base q} ⊆ C := hC.2 isIrreducible_singleton.closure hsub
    have hcq : c ⤳ (g i).base q := by
      rw [specializes_iff_mem_closure, hc.def]
      exact hsub' (subset_closure (Set.mem_singleton _))
    have hpq : p.asIdeal ≤ q.asIdeal := by rw [← hp] at hcq; exact (hspec i q p).mp hcq
    have hpmin : p.asIdeal ∈ minimalPrimes (R i) := by
      have : p.asIdeal = q₀ := le_antisymm hpq hq₀p
      rw [this]; exact hq₀min
    have himage : (g i).base '' {q' : PrimeSpectrum (R i) | p.asIdeal ≤ q'.asIdeal} ⊆ C := by
      rintro _ ⟨q', hq', rfl⟩
      have : c ⤳ (g i).base q' := by rw [← hp]; exact (hspec i q' p).mpr hq'
      rw [← hc.def]; exact specializes_iff_mem_closure.mp this
    exact Set.Infinite.mono himage ((Set.infinite_image_iff (hemb i).injective.injOn).mpr (hinf i p.asIdeal hpmin))

end S_AlgebraicGeometry_isReduced_and_isClosed_or_mem_irreducibleComponents_and_infinite_of_openCover
end P2MW

-- merged from Theorems/Thm_AlgebraicGeometry_isReduced_and_isClosed_or_mem_irreducibleComponents_and_infinite_of_openCover.lean
section
set_option autoImplicit false

open CategoryTheory AlgebraicGeometry

universe u

theorem AlgebraicGeometry.isReduced_and_isClosed_or_mem_irreducibleComponents_and_infinite_of_openCover
    (X : Scheme.{u}) [JacobsonSpace X]
    (ι : Type u) (R : ι → Type u) [∀ i, CommRing (R i)]
    (g : ∀ i, Spec (CommRingCat.of (R i)) ⟶ X) (hg : ∀ i, IsOpenImmersion (g i))
    (hcov : ∀ x : X, ∃ i, x ∈ Set.range (g i).base)
    (hred : ∀ i, _root_.IsReduced (R i))
    (hdim : ∀ i (p : Ideal (R i)), p.IsPrime → p.IsMaximal ∨ p ∈ minimalPrimes (R i))
    (hinf : ∀ i (p : Ideal (R i)), p ∈ minimalPrimes (R i) → Set.Infinite {q : PrimeSpectrum (R i) | p ≤ q.asIdeal}) :
    IsReduced X ∧
      (∀ z : X, IsClosed ({z} : Set X) ∨ closure ({z} : Set X) ∈ irreducibleComponents X) ∧
      (∀ C ∈ irreducibleComponents X, Set.Infinite C) := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_isReduced_and_isClosed_or_mem_irreducibleComponents_and_infinite_of_openCover.solution

end
