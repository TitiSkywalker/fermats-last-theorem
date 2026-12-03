import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Limits.Shapes.ConcreteCategory
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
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
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Order
import Mathlib.Analysis.CStarAlgebra.SpecialFunctions.PosPart
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Field.Dense
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Limits.Shapes.Multiequalizer
import Mathlib.CategoryTheory.Limits.Types.Coproducts
import Mathlib.CategoryTheory.Limits.Types.Pullbacks
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Padics.PadicNumbers
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_AddMonoidHom_finite_setOf_pushPull_eq_zero

set_option autoImplicit false

namespace KerFin

theorem finite_ker_comp {M : Type*} [AddCommGroup M] (A B : M →+ M) (hA : {x | A x = 0}.Finite) (hB : {x | B x = 0}.Finite) :
    {x | A (B x) = 0}.Finite := by
  classical
  have hsub : {x | A (B x) = 0} ⊆ ⋃ y ∈ {y | A y = 0}, {x | B x = y} := fun x hx => by
    simp only [Set.mem_iUnion, Set.mem_setOf_eq, exists_prop]
    exact ⟨B x, hx, rfl⟩
  refine Set.Finite.subset (Set.Finite.biUnion hA fun y _ => ?_) hsub
  by_cases h : ∃ x₀, B x₀ = y
  · obtain ⟨x₀, rfl⟩ := h
    have : {x | B x = B x₀} = (fun k => x₀ + k) '' {k | B k = 0} := by
      ext x
      simp only [Set.mem_setOf_eq, Set.mem_image]
      constructor
      · intro hx; exact ⟨x - x₀, by rw [map_sub, hx, sub_self], by abel⟩
      · rintro ⟨k, hk, rfl⟩; rw [map_add, hk, add_zero]
    rw [this]; exact hB.image _
  · have : {x | B x = y} = ∅ := Set.eq_empty_of_forall_notMem fun x hx => h ⟨x, hx⟩
    rw [this]; exact Set.finite_empty

theorem det_apply_eq_zero {M : Type*} [AddCommGroup M] (p : ℕ) (F V δ δ' : M →+ M)
    (hFV : ∀ x, F (V x) = p • x) (hVF : ∀ x, V (F x) = p • x) (hδδ' : ∀ x, δ (δ' x) = x)
    (hFδ : ∀ x, F (δ x) = δ (F x)) (hFδ' : ∀ x, F (δ' x) = δ' (F x)) (hVδ' : ∀ x, V (δ' x) = δ' (V x))
    (a b : M) (ha : (1 + p) • a + (V b + F (δ b)) = 0) (hb : (F a + δ' (V a)) + (1 + p) • b = 0) :
    (a - δ' (V (V a))) - δ (F (F (a - δ' (V (V a))))) = 0 := by

  have e1 : δ (F (F (a - δ' (V (V a))))) = δ (F (F a)) - (p * p) • a := by
    rw [map_sub, map_sub, map_sub, hFδ', hFδ', hδδ', hFV, map_nsmul, hFV, smul_smul]

  have e2 : (1 + p) • ((1 + p) • a + (V b + F (δ b))) - (V (F a + δ' (V a) + (1 + p) • b) + F (δ (F a + δ' (V a) + (1 + p) • b))) = 0 := by
    rw [ha, hb, smul_zero, map_zero, map_zero, map_zero, add_zero, sub_zero]
  simp only [map_add, map_nsmul, hVF, hVδ', hFδ, hδδ', hFV] at e2
  rw [e1, ← e2]
  module

theorem _root_.P2MW.S_AddMonoidHom_finite_setOf_pushPull_eq_zero.solution {M : Type*} [AddCommGroup M] (p : ℕ) (F V δ δ' : M →+ M)
    (hFV : F.comp V = p • AddMonoidHom.id M) (hVF : V.comp F = p • AddMonoidHom.id M)
    (hδδ' : δ.comp δ' = AddMonoidHom.id M) (hδ'δ : δ'.comp δ = AddMonoidHom.id M)
    (hFδ : F.comp δ = δ.comp F) (hVδ : V.comp δ = δ.comp V) (hFδ' : F.comp δ' = δ'.comp F) (hVδ' : V.comp δ' = δ'.comp V)
    (h1 : {x | x - δ (F (F x)) = 0}.Finite) (h2 : {x | x - δ' (V (V x)) = 0}.Finite) :
    {ab : M × M | (1 + p) • ab.1 + (V ab.2 + F (δ ab.2)) = 0 ∧ (F ab.1 + δ' (V ab.1)) + (1 + p) • ab.2 = 0}.Finite := by

  have pFV : ∀ x, F (V x) = p • x := fun x => by simpa using DFunLike.congr_fun hFV x
  have pVF : ∀ x, V (F x) = p • x := fun x => by simpa using DFunLike.congr_fun hVF x
  have pδδ' : ∀ x, δ (δ' x) = x := fun x => by simpa using DFunLike.congr_fun hδδ' x
  have pδ'δ : ∀ x, δ' (δ x) = x := fun x => by simpa using DFunLike.congr_fun hδ'δ x
  have pFδ : ∀ x, F (δ x) = δ (F x) := fun x => by simpa using DFunLike.congr_fun hFδ x
  have pVδ : ∀ x, V (δ x) = δ (V x) := fun x => by simpa using DFunLike.congr_fun hVδ x
  have pFδ' : ∀ x, F (δ' x) = δ' (F x) := fun x => by simpa using DFunLike.congr_fun hFδ' x
  have pVδ' : ∀ x, V (δ' x) = δ' (V x) := fun x => by simpa using DFunLike.congr_fun hVδ' x

  let A : M →+ M := AddMonoidHom.id M - δ.comp (F.comp F)
  let B : M →+ M := AddMonoidHom.id M - δ'.comp (V.comp V)
  have hA : {x | A x = 0}.Finite := by simpa [A] using h1
  have hB : {x | B x = 0}.Finite := by simpa [B] using h2
  have hA' : {x | B x = 0}.Finite := hB
  have hAB := finite_ker_comp A B hA hB
  have hBA := finite_ker_comp B A hB hA
  refine Set.Finite.subset (hAB.prod hBA) ?_
  rintro ⟨a, b⟩ ⟨ha, hb⟩
  refine ⟨?_, ?_⟩
  ·
    show (a - δ' (V (V a))) - δ (F (F (a - δ' (V (V a))))) = 0
    exact det_apply_eq_zero p F V δ δ' pFV pVF pδδ' pFδ pFδ' pVδ' a b ha hb
  ·
    show (b - δ (F (F b))) - δ' (V (V (b - δ (F (F b))))) = 0
    refine det_apply_eq_zero p V F δ' δ pVF pFV pδ'δ pVδ' pVδ pFδ b a ?_ ?_
    · have : (1 + p) • b + (F a + V (δ' a)) = (F a + δ' (V a)) + (1 + p) • b := by rw [pVδ', add_comm]
      rw [this]; exact hb
    · have : (V b + δ (F b)) + (1 + p) • a = (1 + p) • a + (V b + F (δ b)) := by rw [pFδ, add_comm]
      rw [this]; exact ha

end KerFin

end S_AddMonoidHom_finite_setOf_pushPull_eq_zero
end P2MW

-- merged from Theorems/Thm_AddMonoidHom_finite_setOf_pushPull_eq_zero.lean
section
set_option autoImplicit false

theorem AddMonoidHom.finite_setOf_pushPull_eq_zero {M : Type*} [AddCommGroup M] (p : ℕ) (F V δ δ' : M →+ M)
    (hFV : F.comp V = p • AddMonoidHom.id M) (hVF : V.comp F = p • AddMonoidHom.id M)
    (hδδ' : δ.comp δ' = AddMonoidHom.id M) (hδ'δ : δ'.comp δ = AddMonoidHom.id M)
    (hFδ : F.comp δ = δ.comp F) (hVδ : V.comp δ = δ.comp V) (hFδ' : F.comp δ' = δ'.comp F) (hVδ' : V.comp δ' = δ'.comp V)
    (h1 : {x | x - δ (F (F x)) = 0}.Finite) (h2 : {x | x - δ' (V (V x)) = 0}.Finite) :
    {ab : M × M | (1 + p) • ab.1 + (V ab.2 + F (δ ab.2)) = 0 ∧ (F ab.1 + δ' (V ab.1)) + (1 + p) • ab.2 = 0}.Finite := by p2m_exact_reverting @_root_.P2MW.S_AddMonoidHom_finite_setOf_pushPull_eq_zero.solution

end
