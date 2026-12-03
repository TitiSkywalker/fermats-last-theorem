import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Quandle
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Scheme
import Mathlib.AlgebraicTopology.FundamentalGroupoid.SimplyConnected
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Convex.Contractible
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Limits.Sifted
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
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
import Mathlib.ModelTheory.Order
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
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
import Mathlib.Tactic.ReduceModChar
import Lean.Meta.Inductive
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.Spec
import Mathlib.AlgebraicTopology.FundamentalGroupoid.FundamentalGroup
import Mathlib.AlgebraicTopology.FundamentalGroupoid.InducedMaps
import Mathlib.AlgebraicTopology.FundamentalGroupoid.PUnit
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.FintypeCat
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Limits.IsConnected
import Mathlib.CategoryTheory.Limits.Preserves.Bifunctor
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.Closed.Types
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.ExternalProduct.Basic
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Monoidal.Limits.Preserves
import Mathlib.CategoryTheory.Preadditive.SingleObj
import Mathlib.CategoryTheory.Products.Associator
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Computability.TuringMachine.StackTuringMachine
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Matrix.DMatrix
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
import Mathlib.Order.Category.PartOrd
import Mathlib.Order.CountableDenseLinearOrder
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Homotopy.Contractible
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Finsupp_exists_eq_sum_single_of_mapDomain_eq_sum_single
set_option maxHeartbeats 6400000
set_option synthInstance.maxHeartbeats 1600000

namespace Finsupp p2m_export "Finsupp" "sub_apply sum_nonpos mapDomain_finset_sum coe_sub mapDomain_sub supported mapDomain_single sum_zero_index finset_sum_apply ext single_apply sum sum_mapDomain_index coe_zero single sum_pos' zero_apply sum_apply mapDomain sum_eq_single mem_support_iff" end Finsupp
p2m_open_scoped "Finsupp" in
theorem Finsupp.exists_eq_sum_single_of_mapDomain_eq_sum_single'
    {α β : Type*} (f : α → β) (E : α →₀ ℤ) (hE : 0 ≤ E)
    {d : ℕ} (v : Fin d → β) (hv : Function.Injective v)
    (h : Finsupp.mapDomain f E = ∑ i, Finsupp.single (v i) (1 : ℤ)) :
    ∃ Q : Fin d → α, E = ∑ i, Finsupp.single (Q i) (1 : ℤ) ∧ ∀ i, f (Q i) = v i := by
  classical

  have hmass : ∀ (D : α →₀ ℤ), (Finsupp.mapDomain f D).sum (fun _ n => n) = D.sum (fun _ n => n) :=
    fun D => Finsupp.sum_mapDomain_index (fun _ => rfl) (fun _ _ _ => rfl)

  have htarget : ∀ b, (∑ i, Finsupp.single (v i) (1 : ℤ)) b = if ∃ i, v i = b then 1 else 0 := by
    intro b
    rw [Finsupp.finset_sum_apply]
    split_ifs with hb
    · obtain ⟨i, rfl⟩ := hb
      rw [Finset.sum_eq_single i]
      · simp
      · intro j _ hj; rw [Finsupp.single_apply, if_neg (fun h => hj (hv h))]
      · simp
    · push Not at hb
      exact Finset.sum_eq_zero fun i _ => by rw [Finsupp.single_apply, if_neg (hb i)]

  have hfib : ∀ i, ∃ a, f a = v i ∧ 0 < E a := by
    intro i
    by_contra hcon
    push Not at hcon
    have h1 : (Finsupp.mapDomain f E) (v i) = 1 := by rw [h, htarget, if_pos ⟨i, rfl⟩]
    have h0 : (Finsupp.mapDomain f E) (v i) ≤ 0 := by
      rw [Finsupp.mapDomain, Finsupp.sum_apply]
      apply Finset.sum_nonpos
      intro a _
      show (Finsupp.single (f a) (E a)) (v i) ≤ 0
      rw [Finsupp.single_apply]
      split_ifs with ha
      · exact hcon a ha
      · exact le_rfl
    omega
  choose Q hQf hQpos using hfib
  have hQinj : Function.Injective Q := fun i j hij => hv (by rw [← hQf i, ← hQf j, hij])
  refine ⟨Q, ?_, hQf⟩

  set E' : α →₀ ℤ := E - ∑ i, Finsupp.single (Q i) (1 : ℤ) with hE'
  have hsumQ : ∀ a, (∑ i, Finsupp.single (Q i) (1 : ℤ)) a = if ∃ i, Q i = a then 1 else 0 := by
    intro a
    rw [Finsupp.finset_sum_apply]
    split_ifs with ha
    · obtain ⟨i, rfl⟩ := ha
      rw [Finset.sum_eq_single i]
      · simp
      · intro j _ hj; rw [Finsupp.single_apply, if_neg (fun h => hj (hQinj h))]
      · simp
    · push Not at ha
      exact Finset.sum_eq_zero fun i _ => by rw [Finsupp.single_apply, if_neg (ha i)]
  have hE'nn : 0 ≤ E' := by
    intro a
    simp only [hE', Finsupp.coe_sub, Pi.sub_apply, Finsupp.coe_zero, Pi.zero_apply, hsumQ]
    split_ifs with ha
    · obtain ⟨i, rfl⟩ := ha; have := hQpos i; omega
    · have := hE a; simp only [Finsupp.coe_zero, Pi.zero_apply] at this; omega
  have hmap : Finsupp.mapDomain f E' = 0 := by
    rw [hE', Finsupp.mapDomain_sub, h, Finsupp.mapDomain_finset_sum]
    simp only [Finsupp.mapDomain_single, hQf, sub_self]
  have hzero : E' = 0 := by
    by_contra hne
    obtain ⟨a, ha⟩ : ∃ a, E' a ≠ 0 := by
      by_contra h'; push Not at h'; exact hne (Finsupp.ext h')
    have hpos : 0 < E'.sum (fun _ n => n) := by
      rw [Finsupp.sum]
      apply Finset.sum_pos'
      · intro b _; exact hE'nn b
      · exact ⟨a, Finsupp.mem_support_iff.mpr ha, lt_of_le_of_ne (hE'nn a) (Ne.symm ha)⟩
    rw [← hmass E', hmap, Finsupp.sum_zero_index] at hpos
    exact lt_irrefl _ hpos
  have : E = ∑ i, Finsupp.single (Q i) (1 : ℤ) := by
    have := congrArg (· + ∑ i, Finsupp.single (Q i) (1 : ℤ)) hzero
    simpa [hE'] using this
  exact this

theorem solution
    {α β : Type*} (f : α → β) (E : α →₀ ℤ) (hE : 0 ≤ E)
    {d : ℕ} (v : Fin d → β) (hv : Function.Injective v)
    (h : Finsupp.mapDomain f E = ∑ i, Finsupp.single (v i) (1 : ℤ)) :
    ∃ Q : Fin d → α, E = ∑ i, Finsupp.single (Q i) (1 : ℤ) ∧ ∀ i, f (Q i) = v i :=
  Finsupp.exists_eq_sum_single_of_mapDomain_eq_sum_single' f E hE v hv h

end S_Finsupp_exists_eq_sum_single_of_mapDomain_eq_sum_single
end P2MW

-- merged from Theorems/Thm_Finsupp_exists_eq_sum_single_of_mapDomain_eq_sum_single.lean
section
theorem Finsupp.exists_eq_sum_single_of_mapDomain_eq_sum_single
    {α β : Type*} (f : α → β) (E : α →₀ ℤ) (hE : 0 ≤ E)
    {d : ℕ} (v : Fin d → β) (hv : Function.Injective v)
    (h : Finsupp.mapDomain f E = ∑ i, Finsupp.single (v i) (1 : ℤ)) :
    ∃ Q : Fin d → α, E = ∑ i, Finsupp.single (Q i) (1 : ℤ) ∧ ∀ i, f (Q i) = v i := by p2m_exact_reverting @_root_.P2MW.S_Finsupp_exists_eq_sum_single_of_mapDomain_eq_sum_single.solution

end
