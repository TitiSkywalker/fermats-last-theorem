import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Limits.Shapes.ConcreteCategory
import Mathlib.CategoryTheory.MarkovCategory.Positive
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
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
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.WittVector.Compare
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
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.Order.Floor.Semifield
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
import Mathlib.CategoryTheory.CopyDiscardCategory.Deterministic
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Limits.Shapes.Multiequalizer
import Mathlib.CategoryTheory.Limits.Types.Coproducts
import Mathlib.CategoryTheory.Limits.Types.Pullbacks
import Mathlib.CategoryTheory.MarkovCategory.Basic
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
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
import Mathlib.NumberTheory.Padics.RingHoms
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.WittVector.Identities
import Mathlib.RingTheory.WittVector.Truncated
import Mathlib.Topology.Algebra.LinearMapCompletion
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_WittVector_exists_ringHom_padicInt_injective_frobenius_eq_iff_mem_range

set_option autoImplicit false

open scoped PadicInt

theorem solution
    (p : ℕ) [Fact p.Prime] (K : Type) [Field K] [CharP K p] :
    ∃ c : ℤ_[p] →+* WittVector p K, Function.Injective c ∧
      ∀ w : WittVector p K, WittVector.frobenius w = w ↔ w ∈ Set.range c := by
  classical
  haveI : Fact (1 < p) := ⟨(Fact.out : p.Prime).one_lt⟩
  let ι : ZMod p →+* K := ZMod.castHom (dvd_refl p) K
  have hι : Function.Injective ι := ι.injective

  have hroot : ∀ x : K, x ^ p = x → ∃ a : ZMod p, ι a = x := by
    intro x hx
    set f : Polynomial K := Polynomial.X ^ p - Polynomial.X with hf
    have hf0 : f ≠ 0 := FiniteField.X_pow_card_sub_X_ne_zero K (Fact.out : p.Prime).one_lt
    have hdeg : f.natDegree = p := FiniteField.X_pow_card_sub_X_natDegree_eq K (Fact.out : p.Prime).one_lt
    let S : Finset K := Finset.univ.image ι
    have hScard : S.card = p := by
      rw [Finset.card_image_of_injective _ hι, Finset.card_univ, ZMod.card]
    have hSsub : S ⊆ f.roots.toFinset := by
      intro y hy
      obtain ⟨a, -, rfl⟩ := Finset.mem_image.1 hy
      rw [Multiset.mem_toFinset, Polynomial.mem_roots hf0, Polynomial.IsRoot.def, hf, Polynomial.eval_sub,
        Polynomial.eval_pow, Polynomial.eval_X, ← map_pow, ZMod.pow_card, sub_self]
    have hcard : f.roots.toFinset.card ≤ S.card := by
      rw [hScard, ← hdeg]
      exact (Multiset.toFinset_card_le _).trans (Polynomial.card_roots' f)
    have heq : S = f.roots.toFinset := Finset.eq_of_subset_of_card_le hSsub hcard
    have hxr : x ∈ f.roots.toFinset := by
      rw [Multiset.mem_toFinset, Polynomial.mem_roots hf0, Polynomial.IsRoot.def, hf, Polynomial.eval_sub,
        Polynomial.eval_pow, Polynomial.eval_X, hx, sub_self]
    rw [← heq] at hxr
    obtain ⟨a, -, ha⟩ := Finset.mem_image.1 hxr
    exact ⟨a, ha⟩
  let c : ℤ_[p] →+* WittVector p K := (WittVector.map ι).comp (WittVector.equiv p).symm.toRingHom
  have hc : ∀ t, c t = WittVector.map ι ((WittVector.equiv p).symm t) := fun t => rfl
  refine ⟨c, ?_, ?_⟩
  · intro s t hst
    rw [hc, hc] at hst
    apply (WittVector.equiv p).symm.injective
    ext n
    apply hι
    have := congrArg (fun v => v.coeff n) hst
    simpa only [WittVector.map_coeff] using this
  · intro w
    constructor
    · intro hw
      have hcoef : ∀ n, (w.coeff n) ^ p = w.coeff n := fun n => by
        have := congrArg (fun v => v.coeff n) hw
        simpa only [WittVector.coeff_frobenius_charP] using this
      choose a ha using fun n => hroot (w.coeff n) (hcoef n)
      refine ⟨WittVector.equiv p (WittVector.mk p a), ?_⟩
      rw [hc, RingEquiv.symm_apply_apply]
      ext n
      rw [WittVector.map_coeff]
      exact ha n
    · rintro ⟨t, rfl⟩
      rw [hc]
      ext n
      rw [WittVector.coeff_frobenius_charP, WittVector.map_coeff, ← map_pow, ZMod.pow_card]

end S_WittVector_exists_ringHom_padicInt_injective_frobenius_eq_iff_mem_range
end P2MW

-- merged from Theorems/Thm_WittVector_exists_ringHom_padicInt_injective_frobenius_eq_iff_mem_range.lean
section
set_option autoImplicit false

open scoped PadicInt

theorem WittVector.exists_ringHom_padicInt_injective_frobenius_eq_iff_mem_range
    (p : ℕ) [Fact p.Prime] (K : Type) [Field K] [CharP K p] :
    ∃ c : ℤ_[p] →+* WittVector p K, Function.Injective c ∧
      ∀ w : WittVector p K, WittVector.frobenius w = w ↔ w ∈ Set.range c := by p2m_exact_reverting @_root_.P2MW.S_WittVector_exists_ringHom_padicInt_injective_frobenius_eq_iff_mem_range.solution

end
