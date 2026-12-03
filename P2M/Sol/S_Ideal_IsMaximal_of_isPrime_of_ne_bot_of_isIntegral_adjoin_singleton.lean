import Mathlib.Algebra.AffineMonoid.Basic
import Mathlib.Algebra.Azumaya.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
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
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.GroupTheory.MonoidLocalization.Order
import Mathlib.ModelTheory.Order
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.Extension.Well
import Mathlib.Order.Grade
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.Ideal.Quotient.HasFiniteQuotients
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PicardGroup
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
import Mathlib.Topology.Algebra.Ring.Compact
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Lean.Meta.Inductive
import Mathlib.Algebra.Azumaya.Defs
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
import Mathlib.Algebra.Central.End
import Mathlib.Algebra.Central.TensorProduct
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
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
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.LinearDisjoint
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
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Basic
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Etale.Field
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Flat.Rank
import Mathlib.RingTheory.Ideal.AssociatedPrime.Finiteness
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.LocalRing.Quotient
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleModule.Isotypic
import Mathlib.RingTheory.SimpleRing.Congr
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.SimpleRing.Matrix
import Mathlib.RingTheory.Smooth.Flat
import Mathlib.RingTheory.UniqueFactorizationDomain.ClassGroup
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.SetTheory.Ordinal.Rank
import Mathlib.Topology.Algebra.LinearMapCompletion
import Mathlib.Topology.Algebra.Module.Compact
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Ideal_IsMaximal_of_isPrime_of_ne_bot_of_isIntegral_adjoin_singleton

set_option autoImplicit false

theorem solution
    (R : Type) [CommRing R] (D : Type) [CommRing D] [IsDomain D] [Algebra R D]
    (hR : ∀ r : R, algebraMap R D r = 0 ∨ IsUnit (algebraMap R D r))
    (x : D) (hint : ∀ d : D, IsIntegral (Algebra.adjoin R ({x} : Set D)) d)
    (P : Ideal D) [P.IsPrime] (hP : P ≠ ⊥) :
    P.IsMaximal := by
  classical

  let I : Ideal R := RingHom.ker (algebraMap R D)
  haveI : I.IsPrime := RingHom.ker_isPrime (algebraMap R D)
  let k₀ := R ⧸ I
  haveI : IsDomain k₀ := Ideal.Quotient.isDomain I
  let g : k₀ →+* D := Ideal.Quotient.lift I (algebraMap R D) (fun r hr => hr)
  have hg_mk : ∀ r : R, g (Ideal.Quotient.mk I r) = algebraMap R D r := fun r => Ideal.Quotient.lift_mk I _ _
  have hg_inj : Function.Injective g := by
    rw [RingHom.injective_iff_ker_eq_bot, RingHom.ker_eq_bot_iff_eq_zero]
    intro y hy
    obtain ⟨r, rfl⟩ := Ideal.Quotient.mk_surjective y
    rw [hg_mk] at hy
    exact Ideal.Quotient.eq_zero_iff_mem.mpr hy
  have hg_unit : ∀ y : nonZeroDivisors k₀, IsUnit (g (y : k₀)) := by
    intro y
    obtain ⟨r, hr⟩ := Ideal.Quotient.mk_surjective (y : k₀)
    have hy0 : (y : k₀) ≠ 0 := nonZeroDivisors.coe_ne_zero y
    rcases hR r with h0 | hu
    · exfalso
      apply hy0
      rw [← hr, Ideal.Quotient.eq_zero_iff_mem]
      exact h0
    · rwa [← hr, hg_mk]
  let F := FractionRing k₀
  let φ : F →+* D := IsLocalization.lift (M := nonZeroDivisors k₀) hg_unit
  have hφ : ∀ r : R, φ (algebraMap k₀ F (Ideal.Quotient.mk I r)) = algebraMap R D r := fun r => by
    show IsLocalization.lift (M := nonZeroDivisors k₀) hg_unit (algebraMap k₀ F (Ideal.Quotient.mk I r)) = _
    rw [IsLocalization.lift_eq, hg_mk]
  letI algF : Algebra F D := φ.toAlgebra
  have halgF : ∀ r : R, algebraMap R D r ∈ Set.range (algebraMap F D) := fun r =>
    ⟨algebraMap k₀ F (Ideal.Quotient.mk I r), hφ r⟩

  let R' : Subalgebra F D := Algebra.adjoin F ({x} : Set D)
  have hle : (Algebra.adjoin R ({x} : Set D)).toSubring ≤ R'.toSubring := by
    rw [Algebra.adjoin_eq_ring_closure, Subring.closure_le]
    rintro d (⟨r, rfl⟩ | hd)
    · obtain ⟨c, hc⟩ := halgF r
      rw [← hc]
      exact R'.algebraMap_mem c
    · exact Algebra.subset_adjoin hd
  let incl : ↥(Algebra.adjoin R ({x} : Set D)) →+* ↥R' :=
    Subring.inclusion hle
  haveI hintR' : Algebra.IsIntegral R' D := by
    refine ⟨fun d => ?_⟩
    have h := (hint d).map_of_comp_eq incl (RingHom.id D) (by ext a; rfl)
    simpa using h

  let Q : Ideal R' := P.comap (algebraMap R' D)
  haveI hQp : Q.IsPrime := Ideal.comap_isPrime _ P
  have hQ : Q ≠ ⊥ := fun hQ => hP (Ideal.eq_bot_of_comap_eq_bot hQ)
  have hrange : ∀ p : Polynomial F, Polynomial.aeval x p ∈ R' := fun p => by
    change Polynomial.aeval x p ∈ Algebra.adjoin F ({x} : Set D)
    rw [Algebra.adjoin_singleton_eq_range_aeval]
    exact ⟨p, rfl⟩
  let s : Polynomial F →+* R' := (Polynomial.aeval (R := F) x).toRingHom.codRestrict R'.toSubring hrange
  have hs : Function.Surjective s := by
    rintro ⟨d, hd⟩
    have hd' : d ∈ (Polynomial.aeval (R := F) x).range := by
      change d ∈ Algebra.adjoin F ({x} : Set D) at hd
      rwa [Algebra.adjoin_singleton_eq_range_aeval] at hd
    obtain ⟨p, rfl⟩ := hd'
    exact ⟨p, rfl⟩
  have hQ' : (Q.comap s) ≠ ⊥ := by
    intro h
    apply hQ
    rw [← Ideal.map_comap_of_surjective s hs Q, h, Ideal.map_bot]
  haveI : (Q.comap s).IsPrime := Ideal.comap_isPrime s Q
  have hQmax' : (Q.comap s).IsMaximal := Ideal.IsPrime.isMaximal inferInstance hQ'
  have hQmax : Q.IsMaximal := by
    rcases Ideal.map_eq_top_or_isMaximal_of_surjective s hs hQmax' with h | h
    · exact absurd (by rwa [Ideal.map_comap_of_surjective s hs Q] at h) hQp.ne_top
    · rwa [Ideal.map_comap_of_surjective s hs Q] at h

  exact Ideal.isMaximal_of_isIntegral_of_isMaximal_comap (R := R') P hQmax

end S_Ideal_IsMaximal_of_isPrime_of_ne_bot_of_isIntegral_adjoin_singleton
end P2MW

-- merged from Theorems/Thm_Ideal_IsMaximal_of_isPrime_of_ne_bot_of_isIntegral_adjoin_singleton.lean
section
set_option autoImplicit false

theorem Ideal.IsMaximal.of_isPrime_of_ne_bot_of_isIntegral_adjoin_singleton
    (R : Type) [CommRing R] (D : Type) [CommRing D] [IsDomain D] [Algebra R D]
    (hR : ∀ r : R, algebraMap R D r = 0 ∨ IsUnit (algebraMap R D r))
    (x : D) (hint : ∀ d : D, IsIntegral (Algebra.adjoin R ({x} : Set D)) d)
    (P : Ideal D) [P.IsPrime] (hP : P ≠ ⊥) :
    P.IsMaximal := by p2m_exact_reverting @_root_.P2MW.S_Ideal_IsMaximal_of_isPrime_of_ne_bot_of_isIntegral_adjoin_singleton.solution

end
