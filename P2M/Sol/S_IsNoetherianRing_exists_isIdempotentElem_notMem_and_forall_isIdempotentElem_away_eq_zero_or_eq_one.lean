import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Limits.Shapes.ConcreteCategory
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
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
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.SuccPred.Tree
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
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
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Category.Compactum
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Limits.Shapes.Multiequalizer
import Mathlib.CategoryTheory.Limits.Types.Coproducts
import Mathlib.CategoryTheory.Limits.Types.Pullbacks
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
import Mathlib.Combinatorics.SimpleGraph.Walk.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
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
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Category.Profinite.Basic
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_IsNoetherianRing_exists_isIdempotentElem_notMem_and_forall_isIdempotentElem_away_eq_zero_or_eq_one

set_option autoImplicit false

namespace ConnLoc

open TopologicalSpace Topology

theorem isOpen_connectedComponent_of_noetherianSpace {X : Type} [TopologicalSpace X] [NoetherianSpace X] (x : X) :
    IsOpen (connectedComponent x) := by

  have key : (connectedComponent x)ᶜ =
      ⋃ Z ∈ {Z ∈ irreducibleComponents X | ¬ Z ⊆ connectedComponent x}, Z := by
    ext y
    simp only [Set.mem_compl_iff, Set.mem_iUnion, Set.mem_setOf_eq, exists_prop]
    constructor
    · intro hy
      refine ⟨irreducibleComponent y, ⟨irreducibleComponent_mem_irreducibleComponents y, ?_⟩, mem_irreducibleComponent⟩
      intro hsub
      exact hy (hsub mem_irreducibleComponent)
    · rintro ⟨Z, ⟨hZ, hnsub⟩, hyZ⟩ hyC
      apply hnsub
      have hZirr : IsIrreducible Z := hZ.1
      have hZconn : IsPreconnected Z := hZirr.2.isPreconnected
      have hZx : Z ⊆ connectedComponent y := hZconn.subset_connectedComponent hyZ
      first | rw [connectedComponent_eq hyC] at hZx | rw [← connectedComponent_eq hyC] at hZx
      exact hZx
  have hclosed : IsClosed (connectedComponent x)ᶜ := by
    rw [key]
    refine Set.Finite.isClosed_biUnion ?_ (fun Z hZ => isClosed_of_mem_irreducibleComponents Z hZ.1)
    exact NoetherianSpace.finite_irreducibleComponents.subset (fun Z hZ => hZ.1)
  exact isClosed_compl_iff.mp hclosed

theorem isIdempotentElem_eq_zero_or_one_of_preconnectedSpace {S : Type} [CommRing S]
    [PreconnectedSpace (PrimeSpectrum S)] (x : S) (hx : IsIdempotentElem x) : x = 0 ∨ x = 1 := by
  have hclopen : IsClopen ((PrimeSpectrum.basicOpen x : Set (PrimeSpectrum S))) :=
    PrimeSpectrum.isClopen_iff.mpr ⟨x, hx, rfl⟩
  rcases isClopen_iff.mp hclopen with h | h
  · left
    have hbot : PrimeSpectrum.basicOpen x = ⊥ := by
      apply TopologicalSpace.Opens.ext
      simpa using h
    obtain ⟨n, hn⟩ := (PrimeSpectrum.basicOpen_eq_bot_iff x).mp hbot
    cases n with
    | zero =>
      have h1 : (1 : S) = 0 := by simpa using hn
      calc x = x * 1 := (mul_one x).symm
        _ = 0 := by rw [h1, mul_zero]
    | succ m => rw [← hx.pow_succ_eq m]; exact hn
  · right
    have hunit : IsUnit x := by
      by_contra hnu
      obtain ⟨m, hm, hxm⟩ := exists_max_ideal_of_mem_nonunits hnu
      have : (⟨m, hm.isPrime⟩ : PrimeSpectrum S) ∈ (PrimeSpectrum.basicOpen x : Set (PrimeSpectrum S)) := by
        rw [h]; trivial
      exact (PrimeSpectrum.mem_basicOpen x _).mp this hxm
    obtain ⟨u, rfl⟩ := hunit
    have := hx.eq

    have h2 : (u : S) * u * ↑u⁻¹ = u * ↑u⁻¹ := by rw [this]
    simpa [mul_assoc] using h2

theorem main (B : Type) [CommRing B] [IsNoetherianRing B] (𝔭 : Ideal B) [h𝔭 : 𝔭.IsPrime] :
    ∃ e : B, IsIdempotentElem e ∧ e ∉ 𝔭 ∧
      ∀ x : Localization.Away e, IsIdempotentElem x → x = 0 ∨ x = 1 := by
  let P : PrimeSpectrum B := ⟨𝔭, h𝔭⟩
  have hclopen : IsClopen (connectedComponent P) :=
    ⟨isClosed_connectedComponent, isOpen_connectedComponent_of_noetherianSpace P⟩
  obtain ⟨e, he, hC⟩ := PrimeSpectrum.isClopen_iff.mp hclopen
  refine ⟨e, he, ?_, ?_⟩
  · have hP : P ∈ (PrimeSpectrum.basicOpen e : Set (PrimeSpectrum B)) := hC ▸ mem_connectedComponent
    exact (PrimeSpectrum.mem_basicOpen e P).mp hP
  ·
    have hrange : Set.range (PrimeSpectrum.comap (algebraMap B (Localization.Away e))) = connectedComponent P := by
      rw [PrimeSpectrum.localization_away_comap_range (Localization.Away e) e, hC]
    have hind : IsInducing (PrimeSpectrum.comap (algebraMap B (Localization.Away e))) :=
      (PrimeSpectrum.localization_comap_isEmbedding (Localization.Away e) (Submonoid.powers e)).isInducing
    have hpre : IsPreconnected (Set.univ : Set (PrimeSpectrum (Localization.Away e))) := by
      rw [← hind.isPreconnected_image, Set.image_univ, hrange]
      exact isConnected_connectedComponent.isPreconnected
    haveI : PreconnectedSpace (PrimeSpectrum (Localization.Away e)) := ⟨hpre⟩
    intro x hx
    exact isIdempotentElem_eq_zero_or_one_of_preconnectedSpace x hx

end ConnLoc

theorem solution
    (B : Type) [CommRing B] [IsNoetherianRing B] (𝔭 : Ideal B) [𝔭.IsPrime] :
    ∃ e : B, IsIdempotentElem e ∧ e ∉ 𝔭 ∧
      ∀ x : Localization.Away e, IsIdempotentElem x → x = 0 ∨ x = 1 :=
  ConnLoc.main B 𝔭

end S_IsNoetherianRing_exists_isIdempotentElem_notMem_and_forall_isIdempotentElem_away_eq_zero_or_eq_one
end P2MW

-- merged from Theorems/Thm_IsNoetherianRing_exists_isIdempotentElem_notMem_and_forall_isIdempotentElem_away_eq_zero_or_eq_one.lean
section
set_option autoImplicit false

theorem IsNoetherianRing.exists_isIdempotentElem_notMem_and_forall_isIdempotentElem_away_eq_zero_or_eq_one
    (B : Type) [CommRing B] [IsNoetherianRing B] (𝔭 : Ideal B) [𝔭.IsPrime] :
    ∃ e : B, IsIdempotentElem e ∧ e ∉ 𝔭 ∧
      ∀ x : Localization.Away e, IsIdempotentElem x → x = 0 ∨ x = 1 := by p2m_exact_reverting @_root_.P2MW.S_IsNoetherianRing_exists_isIdempotentElem_notMem_and_forall_isIdempotentElem_away_eq_zero_or_eq_one.solution

end
